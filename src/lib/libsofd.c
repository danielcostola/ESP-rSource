/* This file was based on libSOFD - Simple Open File Dialog [for X11 without toolkit] by
 * Copyright (C) 2014 Robin Gareus <robin@gareus.org>
 * Copyright of modifications (fixed dialog & indentation) by ESRU November 2024.
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in
 * all copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
 * THE SOFTWARE.
 */

/* Test and example:
 *
 * public API documentation and example code at the bottom of this file
 *
 * This small lib may one day include openGL rendering and
 * wayland window support, but not today. Today we celebrate
 * 30 years of X11.
 */

/* #ifdef SOFD_TEST
#define HAVE_X11
#include "libsofd.h"
#endif */

#define HAVE_X11
#include "libsofd.h"

#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include <unistd.h>
#include <libgen.h>
#include <limits.h>
#include <X11/extensions/Xrender.h>
#include <time.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <assert.h>


// shared 'recently used' implementation
// sadly, xbel does not qualify as simple.
// hence we use a simple format alike the
// gtk-bookmark list (one file per line)

#define MAX_RECENT_ENTRIES 24
#define MAX_RECENT_AGE (15552000) // 180 days (in sec)
#define MAX_LEN 144  // Adjust this to match the actual size allocated for file_return


typedef struct {
  char path[1024];
  time_t atime;
} FibRecentFile;

static FibRecentFile *_recentlist = NULL;
static unsigned int   _recentcnt = 0;
static uint8_t        _recentlock = 0;

static int fib_isxdigit (const char x) {
  if (
      (x >= '0' && x <= '9')
      ||
      (x >= 'a' && x <= 'f')
      ||
      (x >= 'A' && x <= 'F')
     ) return 1;
  return 0;
}

static void decode_3986 (char *str) {
  int len = strlen (str);
  int idx = 0;
  while (idx + 2 < len) {
    char *in = &str[idx];
    if (('%' == *in) && fib_isxdigit (in[1]) && fib_isxdigit (in[2])) {
      char hexstr[3];
      hexstr[0] = in[1];
      hexstr[1] = in[2];
      hexstr[2] = 0;
      long hex = strtol (hexstr, NULL, 16);
      *in = hex;
      memmove (&str[idx+1], &str[idx + 3], len - idx - 2);
      len -= 2;
    }
    ++idx;
  }
}

static char *encode_3986 (const char *str) {
  size_t alloc, newlen;
  char *ns = NULL;
  unsigned char in;
  size_t i = 0;
  size_t length;

  if (!str) return strdup ("");

  alloc = strlen (str) + 1;
  newlen = alloc;

  ns = (char*) malloc (alloc);

  length = alloc;
  while (--length) {
    in = *str;

    switch (in) {
      case '0': case '1': case '2': case '3': case '4':
      case '5': case '6': case '7': case '8': case '9':
      case 'a': case 'b': case 'c': case 'd': case 'e':
      case 'f': case 'g': case 'h': case 'i': case 'j':
      case 'k': case 'l': case 'm': case 'n': case 'o':
      case 'p': case 'q': case 'r': case 's': case 't':
      case 'u': case 'v': case 'w': case 'x': case 'y': case 'z':
      case 'A': case 'B': case 'C': case 'D': case 'E':
      case 'F': case 'G': case 'H': case 'I': case 'J':
      case 'K': case 'L': case 'M': case 'N': case 'O':
      case 'P': case 'Q': case 'R': case 'S': case 'T':
      case 'U': case 'V': case 'W': case 'X': case 'Y': case 'Z':
      case '_': case '~': case '.': case '-':
      case '/': case ',': // XXX not in RFC3986
        ns[i++] = in;
        break;
      default:
        newlen += 2; /* this'll become a %XX */
        if (newlen > alloc) {
          alloc *= 2;
          ns = (char*) realloc (ns, alloc);
        }
        snprintf (&ns[i], 4, "%%%02X", in);
        i += 3;
        break;
    }
    ++str;
  }
  ns[i] = 0;
  return ns;
}

void x_fib_free_recent () {
  free (_recentlist);
  _recentlist = NULL;
  _recentcnt = 0;
}

/* Compare timestapms of recent files. */
static int cmp_recent (const void *p1, const void *p2) {
  FibRecentFile *a = (FibRecentFile*) p1;
  FibRecentFile *b = (FibRecentFile*) p2;
  if (a->atime == b->atime) return 0;
  return a->atime < b->atime;
}

/* Add a file name to list of recent files. */
int x_fib_add_recent (const char *path, time_t atime) {
  unsigned int i;
  struct stat fs;
  if (_recentlock) { return -1; }
  if (access (path, R_OK)) {
    return -1;
  }
  if (stat (path, &fs)) {
    return -1;
  }
  if (!S_ISREG (fs.st_mode)) {
    return -1;
  }
  if (atime == 0) atime = time (NULL);
  if (MAX_RECENT_AGE > 0 && atime + MAX_RECENT_AGE < time (NULL)) {
    return -1;
  }

  for (i = 0; i < _recentcnt; ++i) {
    if (!strcmp (_recentlist[i].path, path)) {
      if (_recentlist[i].atime < atime) {
        _recentlist[i].atime = atime;
      }
      qsort (_recentlist, _recentcnt, sizeof(FibRecentFile), cmp_recent);
      return _recentcnt;
    }
  }
  _recentlist = (FibRecentFile*)realloc (_recentlist, (_recentcnt + 1) * sizeof(FibRecentFile));
  _recentlist[_recentcnt].atime = atime;
  strcpy (_recentlist[_recentcnt].path, path);
  qsort (_recentlist, _recentcnt + 1, sizeof(FibRecentFile), cmp_recent);

  if (_recentcnt >= MAX_RECENT_ENTRIES) {
    return (_recentcnt);
  }
  return (++_recentcnt);
}

#ifdef PATHSEP
#undef PATHSEP
#endif

#ifdef PLATFORM_WINDOWS
#define DIRSEP '\\'
#else
#define DIRSEP '/'
#endif

static void mkpath(const char *dir) {
  char tmp[1024];
  char *p;
  size_t len;

  snprintf (tmp, sizeof(tmp), "%s", dir);
  len = strlen(tmp);
  if (tmp[len - 1] == '/')
    tmp[len - 1] = 0;
  for (p = tmp + 1; *p; ++p)
    if(*p == DIRSEP) {
      *p = 0;
#ifdef PLATFORM_WINDOWS
      mkdir(tmp);
#else
      mkdir(tmp, 0755);
#endif
      *p = DIRSEP;
    }
#ifdef PLATFORM_WINDOWS
  mkdir(tmp);
#else
  mkdir(tmp, 0755);
#endif
}

int x_fib_save_recent (const char *fn) {
  if (_recentlock) { return -1; }
  if (!fn) { return -1; }
  if (_recentcnt < 1 || !_recentlist) { return -1; }
  unsigned int i;
  char *dn = strdup (fn);
  mkpath (dirname (dn));
  free (dn);

  FILE *rf = fopen (fn, "w");
  if (!rf) return -1;

  qsort (_recentlist, _recentcnt, sizeof(FibRecentFile), cmp_recent);
  for (i = 0; i < _recentcnt; ++i) {
    char *n = encode_3986 (_recentlist[i].path);
    fprintf (rf, "%s %lu\n", n, _recentlist[i].atime);
    free (n);
  }
  fclose (rf);
  return 0;
}

int x_fib_load_recent (const char *fn) {
  char tmp[1024];
  if (_recentlock) { return -1; }
  if (!fn) { return -1; }
  x_fib_free_recent ();
  if (access (fn, R_OK)) {
    return -1;
  }
  FILE *rf = fopen (fn, "r");
  if (!rf) return -1;
  while (fgets (tmp, sizeof(tmp), rf)
      && strlen (tmp) > 1
      && strlen (tmp) < sizeof(tmp))
  {
    char *s;
    tmp[strlen (tmp) - 1] = '\0'; // strip newline
    if (!(s = strchr (tmp, ' '))) { // find name <> atime sep
      continue;
    }
    *s = '\0';
    time_t t = atol (++s);
    decode_3986 (tmp);
    x_fib_add_recent (tmp, t);
  }
  fclose (rf);
  return 0;
}

unsigned int x_fib_recent_count () {
  return _recentcnt;
}

const char *x_fib_recent_at (unsigned int i) {
  if (i >= _recentcnt)
    return NULL;
  return _recentlist[i].path;
}

#ifdef PLATFORM_WINDOWS
#define PATHSEP "\\"
#else
#define PATHSEP "/"
#endif

const char *x_fib_recent_file(const char *appname) {
  static char recent_file[1024];
  assert(!strchr(appname, '/'));
  const char *xdg = getenv("XDG_DATA_HOME");
  if (xdg && (strlen(xdg) + strlen(appname) + 10) < sizeof(recent_file)) {
    sprintf(recent_file, "%s" PATHSEP "%s" PATHSEP "recent", xdg, appname);
    return recent_file;
  }
#ifdef PLATFORM_WINDOWS
  const char * homedrive = getenv("HOMEDRIVE");
  const char * homepath = getenv("HOMEPATH");
  if (homedrive && homepath && (strlen(homedrive) + strlen(homepath) + strlen(appname) + 29) < PATH_MAX) {
    sprintf(recent_file, "%s%s" PATHSEP "Application Data" PATHSEP "%s" PATHSEP "recent.txt", homedrive, homepath, appname);
    return recent_file;
  }
#elif defined PLATFORM_OSX
  const char *home = getenv("HOME");
  if (home && (strlen(home) + strlen(appname) + 29) < sizeof(recent_file)) {
    sprintf(recent_file, "%s/Library/Preferences/%s/recent", home, appname);
    return recent_file;
  }
#else
  const char *home = getenv("HOME");
  if (home && (strlen(home) + strlen(appname) + 22) < sizeof(recent_file)) {
    sprintf(recent_file, "%s/.local/share/%s/recent", home, appname);
    return recent_file;
  }
#endif
  return NULL;
}

#ifdef HAVE_X11
#include <mntent.h>
#include <dirent.h>

#include <X11/Xlib.h>
#include <X11/Xatom.h>
#include <X11/Xutil.h>
#include <X11/keysym.h>
#include <X11/Xos.h>
#include <X11/Xft/Xft.h>

/* style of the interface (esru_x.c) */
int ui_px(int n);
void esp_icon(Display *d, Window w);
unsigned long ui_colour(int k);
const char *ui_font(void);
void ui_round(Display *d, Drawable w, GC g, int x, int y, int wd, int h, int r,
  unsigned long edge, unsigned long fill, unsigned long out);

#ifndef MIN
#define MIN(A,B) ( (A) < (B) ? (A) : (B) )
#endif

#ifndef MAX
#define MAX(A,B) ( (A) < (B) ? (B) : (A) )
#endif

static Window   _fib_win = 0;
static GC       _fib_gc = 0;
static XColor   _c_gray0, _c_gray1, _c_gray2, _c_gray3, _c_gray4, _c_gray5, _c_gray6;
static Pixmap   _pixbuffer = None;

static int      _fib_width  = 100;
static int      _fib_height = 100;
static int      _btn_w = 0;
static int      _btn_span = 0;

static int      _fib_font_height = 0;
static int      _fib_dir_indent  = 0;
static int      _fib_spc_norm = 0;
static int      _fib_font_ascent = 0;
static int      _fib_font_vsep = 0;
static int      _fib_font_size_width = 0;
static int      _fib_font_time_width = 0;
static int      _fib_place_width  = 0;

static int      _scrl_f = 0;
static int      _scrl_y0 = -1;
static int      _scrl_y1 = -1;
static int      _scrl_my = -1;
static int      _scrl_mf = -1;
static int      _view_p = -1;

static int      _fsel = -1;
static int      _hov_b = -1;
static int      _hov_f = -1;
static int      _hov_p = -1;
static int      _hov_h = -1;
static int      _hov_l = -1;
static int      _hov_s = -1;
static int      _sort = 0;
static int      _columns = 0;
static int      _fib_filter_fn = 1;
/* static int      _fib_hidden_fn = 0;
static int      _fib_show_places = 0; */

static uint8_t  _fib_mapped = 0;
static uint8_t  _fib_resized = 0;
static unsigned long _dblclk = 0;

static int      _status = -2;
static char     _rv_open[1024] = "";

static char     _fib_cfg_custom_places[1024] = "";
static char     _fib_cfg_custom_font[256] = "";
static char     _fib_cfg_title[128] = "xjadeo - Open Video File";

typedef struct {
  char name[256];
  int x0;
  int xw;
} FibPathButton;

typedef struct {
  char name[256];
  char strtime[32];
  char strsize[32];
  int ssizew;
  off_t size;
  time_t mtime;
  uint8_t flags; // 2: selected, 4: isdir 8: recent-entry
  FibRecentFile *rfp;
} FibFileEntry;

typedef struct {
  char text[24];
  uint8_t flags; // 2: selected, 4: toggle, 8 disable
  int x0;
  int tw;
  int xw;
  void (*callback)(Display*);
} FibButton;

typedef struct {
  char name[256];
  char path[1024];
  uint8_t flags; // 1: hover, 2: selected, 4:add sep
} FibPlace;

static char           _cur_path[1024] = "";
static FibFileEntry  *_dirlist = NULL;
static FibPathButton *_pathbtn = NULL;
static FibPlace      *_placelist = NULL;
static int            _dircount = 0;
static int            _pathparts = 0;
static int            _placecnt = 0;

static int            _pick_dir = 0;   /* 1: choose a folder */
static char           _name[256] = ""; /* file name field, position of its cursor and start of its box */
static int            _name_c = 0;
static int            _name_x = 0;
static FibButton     _btn_enter;       /* open a folder when choosing one */
static FibButton     _btn_ok;
static FibButton     _btn_cancel;
static FibButton     _btn_filter;
/* static FibButton     _btn_places;
static FibButton     _btn_hidden; */
static FibButton    *_btns[] = {&_btn_filter, &_btn_cancel, &_btn_enter, &_btn_ok};
/* static FibButton    *_btns[] = {&_btn_places, &_btn_filter, &_btn_hidden, &_btn_cancel, &_btn_ok}; */

static int (*_fib_filter_function)(const char *filename);

/* hardcoded layout */
#define DSEP ui_px (6) // px; horiz space beween elements, also l+r margin for file-list
#define PSEP ui_px (4) // px; horiz space beween paths
#define FILECOLUMN (17 * _fib_dir_indent) //px;  min width of file-column
#define LISTTOP 3.1 //em;  top of the file-browser list
#define LISTBOT 7.4 //em;  bottom of the file-browers list
#define NAMETOP (_fib_height - (int) (3.9 * _fib_font_vsep)) //px; top of the name field
#define NAMEH (_fib_font_height + ui_px (6)) //px
#define BTNBTMMARGIN 0.75 //em;  height/margin of the button row
#define BTNPADDING ui_px (3) // px - only used for open/cancel buttons
#define SCROLLBARW ui_px (12) //px; - should be SCROLLBARW = (N * 2 + 3)
#define SCROLLBOXH ui_px (10) //px; arrow box top+bottom
#define PLACESW _fib_place_width //px;
#define PLACESWMAX (15 *_fib_spc_norm) //px;
#define PATHBTNTOP (_fib_font_vsep + ui_px (4)) //px; offset by (_fib_font_ascent);
#define FAREAMRGB ui_px (9) //px; base L+R margin
#define FAREAMRGR (FAREAMRGB + 1) //px; right margin of file-area + 1 (line width)
#define FAREAMRGL (FAREAMRGB) //px; left margin of file-area
#define TEXTSEP ui_px (6) //px;
#define FAREATEXTL (FAREAMRGL + TEXTSEP) //px; filename text-left FAREAMRGL + TEXTSEP
#define SORTBTNOFF -10 //px;

#ifndef DBLCLKTME
#define DBLCLKTME 200 //msec; double click time
#endif

#define DRAW_OUTLINE
#define DOUBLE_BUFFER

static XftFont *_xf = NULL;

static int query_font_geometry (Display *dpy, GC gc, const char *txt, int *w, int *h, int *a, int *d) {
  XGlyphInfo e;
  (void) gc;
  if (!_xf) { return -1; }
  XftTextExtents8 (dpy, _xf, (const FcChar8 *) txt, strlen (txt), &e);
  if (w) *w = e.xOff;
  if (h) *h = _xf->ascent + _xf->descent;
  if (a) *a = _xf->ascent;
  if (d) *d = _xf->descent;
  return 0;
}

/* Text in the colour of the GC, inside clp if given. */
static void fib_str (Display *dpy, Drawable win, GC gc, int x, int y, const char *s, int n, XRectangle *clp) {
  static XftColor c;
  XGCValues v;
  XftDraw *dw = XftDrawCreate (dpy, win, DefaultVisual (dpy, DefaultScreen (dpy)), DefaultColormap (dpy, DefaultScreen (dpy)));
  if (!dw) return;
  XGetGCValues (dpy, gc, GCForeground, &v);
  if (c.color.alpha == 0 || c.pixel != v.foreground) {
    XColor q;
    q.pixel = c.pixel = v.foreground;
    XQueryColor (dpy, DefaultColormap (dpy, DefaultScreen (dpy)), &q);
    c.color.red = q.red;  c.color.green = q.green;  c.color.blue = q.blue;  c.color.alpha = 0xffff;
  }
  if (clp) XftDrawSetClipRectangles (dw, 0, 0, clp, 1);
  XftDrawString8 (dw, &c, _xf, x, y, (const FcChar8 *) s, n);
  XftDrawDestroy (dw);
}

/* Folder: a tab and a body. */
static void fib_folder (Display *dpy, Drawable win, GC gc, int x, int y) {
  int w = ui_px (10), h = ui_px (7);
  XFillRectangle (dpy, win, gc, x, y - h - ui_px (2), w / 2, ui_px (2));
  XFillRectangle (dpy, win, gc, x, y - h, w, h);
}

static void fib_name_draw (Display *dpy, Drawable win);

static void fib_expose (Display *dpy, Window realwin) {
  int i;
  XID win;
  const unsigned long whiteColor = WhitePixel (dpy, DefaultScreen (dpy));
  const unsigned long blackColor = BlackPixel (dpy, DefaultScreen (dpy));
  if (!_fib_mapped) return;

  if (_fib_resized
#ifdef DOUBLE_BUFFER
      || !_pixbuffer
#endif
      )
  {
#ifdef DOUBLE_BUFFER
    unsigned int w = 0, h = 0;
    if (_pixbuffer != None) {
      Window ignored_w;
      int ignored_i;
      unsigned int ignored_u;
      XGetGeometry(dpy, _pixbuffer, &ignored_w, &ignored_i, &ignored_i, &w, &h, &ignored_u, &ignored_u);
      if (_fib_width != (int)w || _fib_height != (int)h) {
        XFreePixmap (dpy, _pixbuffer);
        _pixbuffer = None;
      }
    }
    if (_pixbuffer == None) {
      XWindowAttributes wa;
      XGetWindowAttributes (dpy, realwin, &wa);
      _pixbuffer = XCreatePixmap (dpy, realwin, _fib_width, _fib_height, wa.depth);
    }
#endif
    if (_pixbuffer != None) {
      XSetForeground (dpy, _fib_gc, _c_gray1.pixel);
      XFillRectangle (dpy, _pixbuffer, _fib_gc, 0, 0, _fib_width, _fib_height);
    } else {
      XSetForeground (dpy, _fib_gc, _c_gray1.pixel);
      XFillRectangle (dpy, realwin, _fib_gc, 0, 0, _fib_width, _fib_height);
    }
    _fib_resized = 0;
  }

  if (_pixbuffer == None) {
    win = realwin;
  } else {
    win = _pixbuffer;
  }

  // Top Row: dirs and up navigation

  int ppw = 0;
  int ppx = FAREAMRGB;

  for (i = _pathparts - 1; i >= 0; --i) {
    ppw += _pathbtn[i].xw + PSEP;
    if (ppw >= _fib_width - PSEP - _pathbtn[0].xw - FAREAMRGB) break; // XXX, first change is from "/" to "<", NOOP
  }
  ++i;
  // border-less "<" parent/up, IFF space is limited
  if (i > 0) {
    if (0 == _hov_p || (_hov_p > 0 && _hov_p < _pathparts - 1)) {
      XSetForeground (dpy, _fib_gc, _c_gray4.pixel);
    } else {
      XSetForeground (dpy, _fib_gc, blackColor);
    }
    fib_str (dpy, win, _fib_gc, ppx, PATHBTNTOP, "<", 1, NULL);
    ppx += _pathbtn[0].xw + PSEP;
    if (i == _pathparts) --i;
  }

  _view_p = i;

  while (i < _pathparts) {
    ui_round (dpy, win, _fib_gc, ppx, PATHBTNTOP - _fib_font_ascent - 1, _pathbtn[i].xw, _fib_font_height + 2,
        ui_px (5), ui_colour (1), (i == _hov_p) ? ui_colour (3) : whiteColor, _c_gray1.pixel);
    XSetForeground (dpy, _fib_gc, blackColor);
    fib_str (dpy, win, _fib_gc, ppx + 1 + BTNPADDING, PATHBTNTOP,
        _pathbtn[i].name, strlen (_pathbtn[i].name), NULL);
    _pathbtn[i].x0 = ppx; // current position
    ppx += _pathbtn[i].xw + PSEP;
    ++i;
  }

  // middle, scroll list of file names
  const int ltop = LISTTOP * _fib_font_vsep;
  const int llen = (_fib_height - LISTBOT * _fib_font_vsep) / _fib_font_vsep;
  const int fsel_height = 4 + llen * _fib_font_vsep;
  const int fsel_width = _fib_width - FAREAMRGL - FAREAMRGR - (llen < _dircount ? SCROLLBARW : 0);
  const int t_x = FAREATEXTL;
  int t_s = FAREATEXTL + fsel_width;
  int t_t = FAREATEXTL + fsel_width;

  // check which colums can be visible
  // depending on available width of window.
  _columns = 0;
  if (fsel_width > FILECOLUMN + _fib_font_size_width + _fib_font_time_width) {
    _columns |= 2;
    t_s = FAREAMRGL + fsel_width - _fib_font_time_width - TEXTSEP;
  }
  if (fsel_width > FILECOLUMN + _fib_font_size_width) {
    _columns |= 1;
    t_t = t_s - _fib_font_size_width - TEXTSEP;
  }

  int fstop = _scrl_f; // first entry in scroll position
  const int ttop = ltop - _fib_font_height + _fib_font_ascent;

  if (fstop > 0 && fstop + llen > _dircount) {
    fstop = MAX (0, _dircount - llen);
    _scrl_f = fstop;
  }

  // list header and files in one box, line under the header
  ui_round (dpy, win, _fib_gc, FAREAMRGL, ltop - _fib_font_vsep - ui_px (4), _fib_width - FAREAMRGL - FAREAMRGR,
      fsel_height + _fib_font_vsep + ui_px (8), ui_px (6), ui_colour (1), whiteColor, _c_gray1.pixel);

  XSetForeground (dpy, _fib_gc, ui_colour (1));
  XDrawLine (dpy, win, _fib_gc, FAREAMRGL + 1, ltop - 1, _fib_width - FAREAMRGR - 2, ltop - 1);
  switch (_hov_h) {
    case 1:
      XSetForeground (dpy, _fib_gc, _c_gray0.pixel);
      XFillRectangle (dpy, win, _fib_gc, t_x + _fib_dir_indent - TEXTSEP + 1, ltop - _fib_font_vsep, t_t - t_x - _fib_dir_indent - 1, _fib_font_vsep - 1);
      break;
    case 2:
      XSetForeground (dpy, _fib_gc, _c_gray0.pixel);
      XFillRectangle (dpy, win, _fib_gc, t_t - TEXTSEP + 1, ltop - _fib_font_vsep, _fib_font_size_width + TEXTSEP - 1, _fib_font_vsep - 1);
      break;
    case 3:
      XSetForeground (dpy, _fib_gc, _c_gray0.pixel);
      XFillRectangle (dpy, win, _fib_gc, t_s - TEXTSEP + 1, ltop - _fib_font_vsep, _fib_font_time_width + TEXTSEP - 1, _fib_font_vsep - 1);
      break;
    default:
      break;
  }

  // column headings and sort order
  int arp = MAX (2, _fib_font_height / 5); // arrow scale
  const int trioff = _fib_font_height - _fib_font_ascent - arp + 1;
  XPoint ptri[4] = { {0, ttop - trioff }, {arp, -arp - arp - 1}, {-arp - arp, 0}, {arp, arp + arp + 1}};
  if (_sort & 1) {
    ptri[0].y = ttop -arp - arp - 1;
    ptri[1].y *= -1;
    ptri[3].y *= -1;
  }
  switch (_sort) {
    case 0:
    case 1:
      ptri[0].x = t_t + SORTBTNOFF + 2 - arp;
      XSetForeground (dpy, _fib_gc, _c_gray6.pixel);
      XFillPolygon (dpy, win, _fib_gc, ptri, 3, Convex, CoordModePrevious);
      XDrawLines (dpy, win, _fib_gc, ptri, 4, CoordModePrevious);
      break;
    case 2:
    case 3:
      if (_columns & 1) {
        ptri[0].x = t_s + SORTBTNOFF + 2 - arp;
        XSetForeground (dpy, _fib_gc, _c_gray6.pixel);
        XFillPolygon (dpy, win, _fib_gc, ptri, 3, Convex, CoordModePrevious);
        XDrawLines (dpy, win, _fib_gc, ptri, 4, CoordModePrevious);
      }
      break;
    case 4:
    case 5:
      if (_columns & 2) {
        ptri[0].x = FAREATEXTL + fsel_width + SORTBTNOFF + 2 - arp;
        XSetForeground (dpy, _fib_gc, _c_gray6.pixel);
        XFillPolygon (dpy, win, _fib_gc, ptri, 3, Convex, CoordModePrevious);
        XDrawLines (dpy, win, _fib_gc, ptri, 4, CoordModePrevious);
      }
      break;
  }

  XSetForeground (dpy, _fib_gc, ui_colour (5));
  fib_str (dpy, win, _fib_gc, t_x + _fib_dir_indent, ttop, "Name", 4, NULL);

  if (_columns & 1) {
    fib_str (dpy, win, _fib_gc, t_t, ttop, "Size", 4, NULL);
  }

  if (_columns & 2) {
    if (_pathparts > 0)
      fib_str (dpy, win, _fib_gc, t_s, ttop, "Last modified", 13, NULL);
    else
      fib_str (dpy, win, _fib_gc, t_s, ttop, "Last used", 9, NULL);
  }

  // clip area for file-name
  XRectangle clp = {FAREAMRGL + 1, ltop, t_t - FAREAMRGL - TEXTSEP - TEXTSEP - 1, fsel_height};

  // list files in view
  for (i = 0; i < llen; ++i) {
    const int j = i + fstop;
    if (j >= _dircount) break;

    const int t_y = ltop + (i+1) * _fib_font_vsep - 4;

    XSetForeground (dpy, _fib_gc, blackColor);
    if (_dirlist[j].flags & 2) {
      ui_round (dpy, win, _fib_gc, FAREAMRGL + ui_px (3), t_y - _fib_font_ascent, fsel_width - ui_px (6),
          _fib_font_height, ui_px (4), ui_colour (2), ui_colour (2), whiteColor);
      XSetForeground (dpy, _fib_gc, whiteColor);
    }
    if (_hov_f == j && !(_dirlist[j].flags & 2)) {
      ui_round (dpy, win, _fib_gc, FAREAMRGL + ui_px (3), t_y - _fib_font_ascent, fsel_width - ui_px (6),
          _fib_font_height, ui_px (4), ui_colour (3), ui_colour (3), whiteColor);
      XSetForeground (dpy, _fib_gc, blackColor);
    }
    if (_dirlist[j].flags & 4) {
      if (!(_dirlist[j].flags & 2)) XSetForeground (dpy, _fib_gc, ui_colour (4));
      fib_folder (dpy, win, _fib_gc, t_x + ui_px (2), t_y);
      XSetForeground (dpy, _fib_gc, (_dirlist[j].flags & 2) ? whiteColor : blackColor);
    }
    fib_str (dpy, win, _fib_gc,
        t_x + _fib_dir_indent, t_y,
        _dirlist[j].name, strlen (_dirlist[j].name), &clp);

    if (_columns & 1) // right-aligned 'size'
      fib_str (dpy, win, _fib_gc,
          t_s - TEXTSEP - 2 - _dirlist[j].ssizew, t_y,
          _dirlist[j].strsize, strlen (_dirlist[j].strsize), NULL);
    if (_columns & 2)
      fib_str (dpy, win, _fib_gc,
          t_s, t_y,
          _dirlist[j].strtime, strlen (_dirlist[j].strtime), NULL);
  }

  // scrollbar
  if (llen < _dircount) {
    float sl = (fsel_height + _fib_font_vsep - (SCROLLBOXH + SCROLLBOXH)) / (float) _dircount;
    sl = MAX ((8. / llen), sl); // 8px min height of scroller
    const int sy1 = llen * sl;
    const float mx = (fsel_height + _fib_font_vsep - (SCROLLBOXH + SCROLLBOXH) - sy1) / (float)(_dircount - llen);
    const int sy0 = fstop * mx;
    const int sx0 = _fib_width - SCROLLBARW - FAREAMRGR;
    const int stop = ltop - _fib_font_vsep;

    _scrl_y0 = stop + SCROLLBOXH + sy0;
    _scrl_y1 = _scrl_y0 + sy1;

    assert (fstop + llen <= _dircount);
    // scroller, arrows top and bottom
    ui_round (dpy, win, _fib_gc, sx0 + ui_px (3), _scrl_y0, SCROLLBARW - ui_px (6), sy1, ui_px (3),
        ui_colour (4), ui_colour (4), whiteColor);
    const int scrw = ui_px (3), xm = sx0 + SCROLLBARW / 2, yt = stop + SCROLLBOXH / 2, yb = ltop + fsel_height - SCROLLBOXH / 2;
    XSetForeground (dpy, _fib_gc, ui_colour (4));
    XPoint ptst[3] = { {xm - scrw, yt + scrw / 2}, {scrw, -scrw}, {scrw, scrw}};
    XFillPolygon (dpy, win, _fib_gc, ptst, 3, Convex, CoordModePrevious);
    XPoint ptsb[3] = { {xm - scrw, yb - scrw / 2}, {scrw, scrw}, {scrw, -scrw}};
    XFillPolygon (dpy, win, _fib_gc, ptsb, 3, Convex, CoordModePrevious);
  } else {
    _scrl_y0 = _scrl_y1 = -1;
  }

  /* if (_fib_show_places) {
    assert (_placecnt > 0);

    // heading
    XSetForeground (dpy, _fib_gc, _c_gray3.pixel);
    XFillRectangle (dpy, win, _fib_gc, FAREAMRGB, ltop - _fib_font_vsep, PLACESW - TEXTSEP, _fib_font_vsep);

    // body
    XSetForeground (dpy, _fib_gc, _c_gray2.pixel);
    XFillRectangle (dpy, win, _fib_gc, FAREAMRGB, ltop, PLACESW - TEXTSEP, fsel_height);

#ifdef DRAW_OUTLINE
  VDrawRectangle (dpy, win, _fib_gc, FAREAMRGB, ltop - _fib_font_vsep -1, PLACESW - TEXTSEP, fsel_height + _fib_font_vsep + 1);
#endif

    XSetForeground (dpy, _fib_gc, blackColor);
    XDrawString (dpy, win, _fib_gc, FAREAMRGB + TEXTSEP, ttop, "Places", 6);

    XRectangle pclip = {FAREAMRGB + 1, ltop, PLACESW - TEXTSEP -1, fsel_height};
    XSetClipRectangles (dpy, _fib_gc, 0, 0, &pclip, 1, Unsorted);
    const int plx = FAREAMRGB + TEXTSEP;
    for (i = 0; i < llen && i < _placecnt; ++i) {
      const int ply = ltop + (i+1) * _fib_font_vsep - 4;
      if (i == _hov_l) {
        XSetForeground (dpy, _fib_gc, _c_gray4.pixel);
      } else {
        XSetForeground (dpy, _fib_gc, blackColor);
      }
      XDrawString (dpy, win, _fib_gc,
          plx, ply,
          _placelist[i].name, strlen (_placelist[i].name));
      if (_placelist[i].flags & 4) {
        XSetForeground (dpy, _fib_gc, _c_gray3.pixel);
        const int plly = ply - _fib_font_ascent + _fib_font_height;
        const int pllx0 = FAREAMRGB;
        const int pllx1 = FAREAMRGB + (PLACESW - TEXTSEP);
        XDrawLine (dpy, win, _fib_gc, pllx0, plly, pllx1, plly);
      }
    }
    XSetClipMask (dpy, _fib_gc, None);

    if (_placecnt > llen) {
      const int plly =  ltop + fsel_height - _fib_font_height + _fib_font_ascent;
      const int pllx0 = FAREAMRGB + (PLACESW - TEXTSEP) * .75;
      const int pllx1 = FAREAMRGB + (PLACESW - TEXTSEP - TEXTSEP);

      XSetForeground (dpy, _fib_gc, blackColor);
      XSetLineAttributes (dpy, _fib_gc, 1, LineOnOffDash, CapButt, JoinMiter);
      XDrawLine (dpy, win, _fib_gc, pllx0, plly, pllx1, plly);
      XSetLineAttributes (dpy, _fib_gc, 1, LineSolid, CapButt, JoinMiter);
    } 
  } */

  fib_name_draw (dpy, win);

  // Bottom Buttons
  const int numb = sizeof(_btns) / sizeof(FibButton*);
  int xtra = _fib_width - _btn_span;
  const int cbox = _fib_font_ascent - 2;
  const int bbase = _fib_height - BTNBTMMARGIN * _fib_font_vsep - BTNPADDING;
  const int cblw = cbox > 20 ? 5 : ( cbox > 9 ? 3 : 1);

  int bx = FAREAMRGB;
  for (i = 0; i < numb; ++i) {
    if (_btns[i]->flags & 8) { continue; }
    if (_btns[i]->flags & 4) {
      // checkbutton
      const int cby0 = bbase - cbox + 1 + BTNPADDING;
      XSetForeground (dpy, _fib_gc, _c_gray1.pixel);
      XFillRectangle (dpy, win, _fib_gc, bx, cby0 - 2, _btns[i]->xw + 2 * BTNPADDING, cbox + ui_px (6));
      XSetForeground (dpy, _fib_gc, blackColor);
      fib_str (dpy, win, _fib_gc, BTNPADDING + bx + _fib_font_ascent, 1 + bbase + BTNPADDING,
          _btns[i]->text, strlen (_btns[i]->text), NULL);

      if (_btns[i]->flags & 2) {
        ui_round (dpy, win, _fib_gc, bx, cby0 - 1, cbox + 2, cbox + 2, ui_px (3), ui_colour (2), ui_colour (2), _c_gray1.pixel);
        XSetLineAttributes (dpy, _fib_gc, cblw, LineSolid, CapRound, JoinRound);
        XSetForeground (dpy, _fib_gc, whiteColor);
        XDrawLine (dpy, win, _fib_gc, bx + cbox / 4, cby0 + cbox / 2, bx + cbox * 2 / 5, cby0 + cbox * 3 / 4);
        XDrawLine (dpy, win, _fib_gc, bx + cbox * 2 / 5, cby0 + cbox * 3 / 4, bx + cbox * 4 / 5, cby0 + cbox / 4);
        XSetLineAttributes (dpy, _fib_gc, 1, LineSolid, CapButt, JoinMiter);
      } else {
        ui_round (dpy, win, _fib_gc, bx, cby0 - 1, cbox + 2, cbox + 2, ui_px (3), ui_colour (4), whiteColor, _c_gray1.pixel);
      }
    } else {
      if (xtra > 0) {
        bx += xtra;
        xtra = 0;
      }
      // pushbutton

      uint8_t can_hover = 1; // special case
      if (_btns[i] == &_btn_ok) {
        if (!_pick_dir && !_name[0] && (_fsel < 0 || _fsel >= _dircount)) {
          can_hover = 0;
        }
      }
      if (_btns[i] == &_btn_enter && (_fsel < 0 || _fsel >= _dircount)) can_hover = 0;

      { int blue = (_btns[i] == &_btn_ok && can_hover);     /* Enter opens or selects */
        ui_round (dpy, win, _fib_gc, bx, bbase - _fib_font_ascent - BTNPADDING, _btn_w,
            _fib_font_height + 3 * BTNPADDING, ui_px (6), blue ? ui_colour (2) : ui_colour (1),
            blue ? ui_colour (2) : (can_hover && i == _hov_b) ? ui_colour (3) : whiteColor, _c_gray1.pixel);
        XSetForeground (dpy, _fib_gc, blue ? whiteColor : can_hover ? blackColor : ui_colour (5)); }
      fib_str (dpy, win, _fib_gc, bx + (_btn_w - _btns[i]->tw) * .5, bbase + BTNPADDING / 2,
          _btns[i]->text, strlen (_btns[i]->text), NULL);
    }
    _btns[i]->x0 = bx;
    bx += _btns[i]->xw + DSEP;
  }

  if (_pixbuffer != None) {
    XCopyArea(dpy, _pixbuffer, realwin, _fib_gc, 0, 0, _fib_width, _fib_height, 0, 0);
  }
  XFlush (dpy);
}

static void fib_reset () {
  _hov_p = _hov_f = _hov_h = _hov_l = -1;
  _scrl_f = 0;
  _fib_resized = 1;
}

static int cmp_n_up (const void *p1, const void *p2) {
  FibFileEntry *a = (FibFileEntry*) p1;
  FibFileEntry *b = (FibFileEntry*) p2;
  if ((a->flags & 4) && !(b->flags & 4)) return -1;
  if (!(a->flags & 4) && (b->flags & 4)) return 1;
  return strcmp (a->name, b->name);
}

static int cmp_n_down (const void *p1, const void *p2) {
  FibFileEntry *a = (FibFileEntry*) p1;
  FibFileEntry *b = (FibFileEntry*) p2;
  if ((a->flags & 4) && !(b->flags & 4)) return -1;
  if (!(a->flags & 4) && (b->flags & 4)) return 1;
  return strcmp (b->name, a->name);
}

static int cmp_t_up (const void *p1, const void *p2) {
  FibFileEntry *a = (FibFileEntry*) p1;
  FibFileEntry *b = (FibFileEntry*) p2;
  if ((a->flags & 4) && !(b->flags & 4)) return -1;
  if (!(a->flags & 4) && (b->flags & 4)) return 1;
  if (a->mtime == b->mtime) return 0;
  return a->mtime > b->mtime ? -1 : 1;
}

static int cmp_t_down (const void *p1, const void *p2) {
  FibFileEntry *a = (FibFileEntry*) p1;
  FibFileEntry *b = (FibFileEntry*) p2;
  if ((a->flags & 4) && !(b->flags & 4)) return -1;
  if (!(a->flags & 4) && (b->flags & 4)) return 1;
  if (a->mtime == b->mtime) return 0;
  return a->mtime > b->mtime ? 1 : -1;
}

static int cmp_s_up (const void *p1, const void *p2) {
  FibFileEntry *a = (FibFileEntry*) p1;
  FibFileEntry *b = (FibFileEntry*) p2;
  if ((a->flags & 4) && (b->flags & 4)) return 0; // dir, no size, retain order
  if ((a->flags & 4) && !(b->flags & 4)) return -1;
  if (!(a->flags & 4) && (b->flags & 4)) return 1;
  if (a->size == b->size) return 0;
  return a->size > b->size ? -1 : 1;
}

static int cmp_s_down (const void *p1, const void *p2) {
  FibFileEntry *a = (FibFileEntry*) p1;
  FibFileEntry *b = (FibFileEntry*) p2;
  if ((a->flags & 4) && (b->flags & 4)) return 0; // dir, no size, retain order
  if ((a->flags & 4) && !(b->flags & 4)) return -1;
  if (!(a->flags & 4) && (b->flags & 4)) return 1;
  if (a->size == b->size) return 0;
  return a->size > b->size ? 1 : -1;
}

static void fmt_size (Display *dpy, FibFileEntry *f) {
  if (f->size > 10995116277760) {
    sprintf (f->strsize, "%.0f TB", f->size / 1099511627776.f);
  }
  if (f->size > 1099511627776) {
    sprintf (f->strsize, "%.1f TB", f->size / 1099511627776.f);
  }
  else if (f->size > 10737418240) {
    sprintf (f->strsize, "%.0f GB", f->size / 1073741824.f);
  }
  else if (f->size > 1073741824) {
    sprintf (f->strsize, "%.1f GB", f->size / 1073741824.f);
  }
  else if (f->size > 10485760) {
    sprintf (f->strsize, "%.0f MB", f->size / 1048576.f);
  }
  else if (f->size > 1048576) {
    sprintf (f->strsize, "%.1f MB", f->size / 1048576.f);
  }
  else if (f->size > 10240) {
    sprintf (f->strsize, "%.0f KB", f->size / 1024.f);
  }
  else if (f->size >= 1000) {
    sprintf (f->strsize, "%.1f KB", f->size / 1024.f);
  }
  else {
    sprintf (f->strsize, "%.0f  B", f->size / 1.f);
  }
  int sw = 0;
  query_font_geometry (dpy, _fib_gc, f->strsize, &sw, NULL, NULL, NULL);
  if (sw > _fib_font_size_width) {
    _fib_font_size_width = sw;
  }
  f->ssizew = sw;
}

static void fmt_time (Display *dpy, FibFileEntry *f) {
  struct tm *tmp;
  tmp = localtime (&f->mtime);
  if (!tmp) {
    return;
  }
  strftime (f->strtime, sizeof(f->strtime), "%F %H:%M", tmp);

  int tw = 0;
  query_font_geometry (dpy, _fib_gc, f->strtime, &tw, NULL, NULL, NULL);
  if (tw > _fib_font_time_width) {
    _fib_font_time_width = tw;
  }
}

static void fib_resort (const char * sel) {
  if (_dircount < 1) { return; }
  int (*sortfn)(const void *p1, const void *p2);
  switch (_sort) {
    case 1: sortfn = &cmp_n_down; break;
    case 2: sortfn = &cmp_s_down; break;
    case 3: sortfn = &cmp_s_up; break;
    case 4: sortfn = &cmp_t_down; break;
    case 5: sortfn = &cmp_t_up; break;
    default:
            sortfn = &cmp_n_up;
            break;
  }
  qsort (_dirlist, _dircount, sizeof(_dirlist[0]), sortfn);
  int i;
  for (i = 0; i < _dircount && sel; ++i) {
    if (!strcmp (_dirlist[i].name, sel)) {
      _fsel = i;
      break;
    }
  }
}

static void fib_select (Display *dpy, int item) {
  if (_fsel >= 0) {
    _dirlist[_fsel].flags &= ~2;
  }
  _fsel = item;
  if (_fsel >= 0 && _fsel < _dircount) {
    _dirlist[_fsel].flags |= 2;
    if (!(_dirlist[_fsel].flags & 4)) {
      strcpy (_name, _dirlist[_fsel].name);
      _name_c = strlen (_name);
    }
    const int llen = (_fib_height - LISTBOT * _fib_font_vsep) / _fib_font_vsep;
    if (_fsel < _scrl_f) {
      _scrl_f = _fsel;
    }
    else if (_fsel >= _scrl_f + llen) {
      _scrl_f = 1 + _fsel - llen;
    }
  } else {
    _fsel = -1;
  }

  fib_expose (dpy, _fib_win);
}

static inline int fib_filter (const char *name) {
  if (_fib_filter_function) {
    return _fib_filter_function (name);
  } else {
    return 1;
  }
}

static void fib_pre_opendir (Display *dpy) {
  if (_dirlist) free (_dirlist);
  if (_pathbtn) free (_pathbtn);
  _dirlist = NULL;
  _pathbtn = NULL;
  _dircount = 0;
  _pathparts = 0;
  query_font_geometry (dpy, _fib_gc, "Size  ", &_fib_font_size_width, NULL, NULL, NULL);
  fib_reset ();
  _fsel = -1;
}

static void fib_post_opendir (Display *dpy, const char *sel) {
  _fsel = -1;
  fib_resort (sel);

  if (_dircount > 0 && _fsel >= 0) {
    fib_select (dpy, _fsel);
  } else {
    fib_expose (dpy, _fib_win);
  }
}

static int fib_dirlistadd (Display *dpy, const int i, const char* path, const char *name, time_t mtime) {
  char tp[1024];
  struct stat fs;
  if (!strcmp (name, ".")) return -1;
  if (!strcmp (name, "..")) return -1;
  if (_fib_filter_fn && name[0] == '.') return -1;   /* hidden: only with all files */
  strcpy (tp, path);
  strcat (tp, name);
  if (access (tp, R_OK)) {
    return -1;
  }
  if (stat (tp, &fs)) {
    return -1;
  }
  assert (i < _dircount); // could happen if dir changes while we're reading.
  if (i >= _dircount) return -1;
  if (S_ISDIR (fs.st_mode)) {
    _dirlist[i].flags |= 4;
  }
  else if (S_ISREG (fs.st_mode)) {
    if (!fib_filter (name)) return -1;
  }
#if 0 // only needed with lstat()
  else if (S_ISLNK (fs.st_mode)) {
    if (!fib_filter (name)) return -1;
  }
#endif
  else {
    return -1;
  }
  strcpy (_dirlist[i].name, name);
  _dirlist[i].mtime = mtime > 0 ? mtime : fs.st_mtime;
  _dirlist[i].size = fs.st_size;
  if (!(_dirlist[i].flags & 4))
    fmt_size (dpy, &_dirlist[i]);
  fmt_time (dpy, &_dirlist[i]);
  return 0;
}

static int fib_openrecent (Display *dpy, const char *sel) {
  int i;
  unsigned int j;
  assert (_recentcnt > 0);
  fib_pre_opendir (dpy);
  query_font_geometry (dpy, _fib_gc, "Last used", &_fib_font_time_width, NULL, NULL, NULL);
  _dirlist = (FibFileEntry*) calloc (_recentcnt, sizeof(FibFileEntry));
  _dircount = _recentcnt;
  for (j = 0, i = 0; j < _recentcnt; ++j) {
    char base[1024];
    char *s = strrchr (_recentlist[j].path, '/');
    if (!s || !*++s) continue;
    size_t len = (s - _recentlist[j].path);
    strncpy (base, _recentlist[j].path, len);
    base[len] = '\0';
    if (!fib_dirlistadd (dpy, i, base, s, _recentlist[j].atime)) {
      _dirlist[i].rfp = &_recentlist[j];
      _dirlist[i].flags |= 8;
      ++i;
    }
  }
  _dircount = i;
  fib_post_opendir (dpy, sel);
  return _dircount;
}

static int fib_opendir (Display *dpy, const char* path, const char *sel) {
  char *t0, *t1;
  int i;

  assert (path);

  if (strlen (path) == 0 && _recentcnt > 0) { // XXX we should use a better indication for this
    strcpy (_cur_path, "");
    return fib_openrecent (dpy, sel);
  }

  assert (strlen (path) < sizeof(_cur_path) -1);
  assert (strlen (path) > 0);
  assert (strstr (path, "//") == NULL);
  assert (path[0] == '/');

  fib_pre_opendir (dpy);

  query_font_geometry (dpy, _fib_gc, "Last modified", &_fib_font_time_width, NULL, NULL, NULL);
  DIR *dir = opendir (path);
  if (!dir) {
    strcpy (_cur_path, "/");
  } else {
    int i;
    struct dirent *de;
    if (path != _cur_path)
      strcpy (_cur_path, path);

    if (_cur_path[strlen (_cur_path) -1] != '/')
      strcat (_cur_path, "/");

    while ((de = readdir (dir))) {
      /* if (!_fib_hidden_fn && de->d_name[0] == '.') continue; */
      ++_dircount;
    }

    if (_dircount > 0)
      _dirlist = (FibFileEntry*) calloc (_dircount, sizeof(FibFileEntry));

    rewinddir (dir);

    i = 0;
    while ((de = readdir (dir))) {
      if (!fib_dirlistadd (dpy, i, _cur_path, de->d_name, 0))
        ++i;
    }
    _dircount = i;
    closedir (dir);
  }

  t0 = _cur_path;
  while (*t0 && (t0 = strchr (t0, '/'))) {
    ++_pathparts;
    ++t0;
  }
  assert (_pathparts > 0);
  _pathbtn = (FibPathButton*) calloc (_pathparts + 1, sizeof(FibPathButton));

  t1 = _cur_path;
  i = 0;
  while (*t1 && (t0 = strchr (t1, '/'))) {
    if (i == 0) {
      strcpy (_pathbtn[i].name, "/");
    } else {
      *t0 = 0;
      strcpy (_pathbtn[i].name, t1);
    }
    query_font_geometry (dpy, _fib_gc, _pathbtn[i].name, &_pathbtn[i].xw, NULL, NULL, NULL);
    _pathbtn[i].xw += BTNPADDING + BTNPADDING;
    *t0 = '/';
    t1 = t0 + 1;
    ++i;
  }
  fib_post_opendir (dpy, sel);
  return _dircount;
}

static int fib_open (Display *dpy, int item) {
  char tp[1024];
  if (_dirlist[item].flags & 8) {
    assert (_dirlist[item].rfp);
    strcpy (_rv_open, _dirlist[item].rfp->path);
    _status = 1;
    return 0;
  }
  strcpy (tp, _cur_path);
  strcat (tp, _dirlist[item].name);
  if (_dirlist[item].flags & 4) {
    fib_opendir (dpy, tp, NULL);
    return 0;
  } else {
    _status = 1;
    strcpy (_rv_open, tp);
  }
  return 0;
}

static void cb_cancel (Display *dpy) {
  _status = -1;
}

static void cb_open (Display *dpy) {
  if (_pick_dir) {   /* the selected folder, or the one shown */
    strcpy (_rv_open, _cur_path);
    if (_fsel >= 0 && _fsel < _dircount && (_dirlist[_fsel].flags & 4)) {
      strcat (_rv_open, _dirlist[_fsel].name);
      strcat (_rv_open, "/");
    }
    _status = 1;
    return;
  }
  if (_fsel >= 0 && _fsel < _dircount) {
    fib_open (dpy, _fsel);
  } else if (_name[0]) {   /* the name typed, of a file or of a folder to show */
    struct stat fs;
    char tp[1300];
    snprintf (tp, sizeof(tp), "%s%s", _name[0] == '/' ? "" : _cur_path, _name);
    if (!stat (tp, &fs) && S_ISDIR (fs.st_mode)) {
      char rp[PATH_MAX];
      if (realpath (tp, rp) && strlen (rp) < sizeof(_cur_path) - 2) {
        _name[0] = '\0';
        _name_c = 0;
        fib_opendir (dpy, rp, NULL);
      }
    } else if (strlen (tp) < sizeof(_rv_open)) {
      strcpy (_rv_open, tp);
      _status = 1;
    }
  }
}

static void cb_enter (Display *dpy) {
  if (_fsel >= 0 && _fsel < _dircount) fib_open (dpy, _fsel);
}

/* Keys of the name field: 1 if used. */
static int fib_name_key (Display *dpy, KeySym key, const char *b, int nb) {
  int n = strlen (_name), i;
  if (_pick_dir) return 0;
  if (key == XK_Left) { if (_name_c > 0) _name_c--; }
  else if (key == XK_Right) { if (_name_c < n) _name_c++; }
  else if (key == XK_Home) _name_c = 0;
  else if (key == XK_End) _name_c = n;
  else {
    if (key == XK_BackSpace) { if (_name_c > 0) { memmove (_name + _name_c - 1, _name + _name_c, n - _name_c + 1); _name_c--; } }
    else if (key == XK_Delete) { if (_name_c < n) memmove (_name + _name_c, _name + _name_c + 1, n - _name_c); }
    else {
      if (nb < 1 || (unsigned char) b[0] < 32 || b[0] == 127) return 0;
      for (i = 0; i < nb && n < (int) sizeof(_name) - 1; i++, n++) {
        memmove (_name + _name_c + 1, _name + _name_c, n - _name_c + 1);
        _name[_name_c++] = b[i];
      }
    }
    if (_fsel >= 0 && _fsel < _dircount) _dirlist[_fsel].flags &= ~2;   /* the name typed is used */
    _fsel = -1;
  }
  fib_expose (dpy, _fib_win);
  return 1;
}

/* Name field, or the folder that will be returned. */
static void fib_name_draw (Display *dpy, Drawable win) {
  char t[1300];
  const char *lab = _pick_dir ? "Folder" : "File name";
  int lw = 0, w = 0, k = 0, y = NAMETOP, x, bw;
  int base = y + (NAMEH - _xf->ascent - _xf->descent) / 2 + _xf->ascent;
  if (_pick_dir) snprintf (t, sizeof(t), "%s%s", _cur_path, (_fsel >= 0 && _fsel < _dircount) ? _dirlist[_fsel].name : "");
  else strcpy (t, _name);
  query_font_geometry (dpy, _fib_gc, lab, &lw, NULL, NULL, NULL);
  x = _name_x = FAREAMRGL + lw + ui_px (8);
  bw = _fib_width - FAREAMRGR - x;
  XSetForeground (dpy, _fib_gc, _c_gray1.pixel);
  XFillRectangle (dpy, win, _fib_gc, 0, y, _fib_width, NAMEH + 1);
  XSetForeground (dpy, _fib_gc, BlackPixel (dpy, DefaultScreen (dpy)));
  fib_str (dpy, win, _fib_gc, FAREAMRGL, base, lab, strlen (lab), NULL);
  ui_round (dpy, win, _fib_gc, x, y, bw, NAMEH, ui_px (5), ui_colour (_pick_dir ? 1 : 2),
      _pick_dir ? _c_gray1.pixel : WhitePixel (dpy, DefaultScreen (dpy)), _c_gray1.pixel);
  XSetForeground (dpy, _fib_gc, BlackPixel (dpy, DefaultScreen (dpy)));
  /* show the end of a long name */
  while (query_font_geometry (dpy, _fib_gc, t + k, &w, NULL, NULL, NULL) == 0 && w > bw - ui_px (14) && t[k] && (_pick_dir || k < _name_c)) k++;
  { XRectangle clp = {x + 1, y, bw - 2, NAMEH};
    fib_str (dpy, win, _fib_gc, x + ui_px (6), base, t + k, strlen (t + k), &clp); }
  if (!_pick_dir) {
    char c = t[_name_c];
    t[_name_c] = '\0'; w = 0;
    if (_name_c > k) query_font_geometry (dpy, _fib_gc, t + k, &w, NULL, NULL, NULL);
    t[_name_c] = c;
    XSetForeground (dpy, _fib_gc, BlackPixel (dpy, DefaultScreen (dpy)));
    XFillRectangle (dpy, win, _fib_gc, x + ui_px (6) + w, y + ui_px (4), 1, NAMEH - ui_px (8));
  }
}

static void sync_button_states () {
  /* if (_fib_show_places)
    _btn_places.flags |= 2;
  else
    _btn_places.flags &= ~2; */
  if (_fib_filter_fn) // inverse -> show all
    _btn_filter.flags &= ~2;
  else
    _btn_filter.flags |= 2;
  /* if (_fib_hidden_fn)
    _btn_hidden.flags |= 2;
  else
    _btn_hidden.flags &= ~2; */
} 

/* static void cb_places (Display *dpy) {
  _fib_show_places = ! _fib_show_places;
  if (_placecnt < 1)
    _fib_show_places = 0;
  sync_button_states ();
  _fib_resized = 1;
  fib_expose (dpy, _fib_win);
} */

static void cb_filter (Display *dpy) {
  _fib_filter_fn = ! _fib_filter_fn;
  sync_button_states ();
  char *sel = _fsel >= 0 ? strdup (_dirlist[_fsel].name) : NULL;
  fib_opendir (dpy, _cur_path, sel);
  free (sel);
}

/* static void cb_hidden (Display *dpy) {
  _fib_hidden_fn = ! _fib_hidden_fn;
  sync_button_states ();
  char *sel = _fsel >= 0 ? strdup (_dirlist[_fsel].name) : NULL;
  fib_opendir (dpy, _cur_path, sel);
  free (sel);
}
 */
static int fib_widget_at_pos (Display *dpy, int x, int y, int *it) {
  const int btop = _fib_height - BTNBTMMARGIN * _fib_font_vsep - _fib_font_ascent - BTNPADDING;
  const int bbot = btop + _fib_font_height + BTNPADDING + BTNPADDING;
  const int llen = (_fib_height - LISTBOT * _fib_font_vsep) / _fib_font_vsep;
  const int ltop = LISTTOP * _fib_font_vsep;
  const int fbot = ltop + 4 + llen * _fib_font_vsep;
  const int ptop = PATHBTNTOP - _fib_font_ascent;
  assert (it);

  // paths at top
  if (y > ptop && y < ptop + _fib_font_height && _view_p >= 0 && _pathparts > 0) {
    int i = _view_p;
    *it = -1;
    if (i > 0) { // special case '<'
      if (x > FAREAMRGB && x <= FAREAMRGB + _pathbtn[0].xw) {
        *it = _view_p - 1;
        i = _pathparts;
      }
    }
    while (i < _pathparts) {
      if (x >= _pathbtn[i].x0 && x <= _pathbtn[i].x0 + _pathbtn[i].xw) {
        *it = i;
        break;
      }
      ++i;
    }
    assert (*it < _pathparts);
    if (*it >= 0) return 1;
    else return 0;
  }

  // buttons at bottom
  if (y > btop && y < bbot) {
    size_t i;
    *it = -1;
    for (i = 0; i < sizeof(_btns) / sizeof(FibButton*); ++i) {
      const int bx = _btns[i]->x0;
      if (_btns[i]->flags & 8) { continue; }
      if (x > bx && x < bx + _btns[i]->xw) {
        *it = i;
      }
    }
    if (*it >= 0) return 3;
    else return 0;
  }

  // main file area
  if (y >= ltop - _fib_font_vsep && y < fbot && x > FAREAMRGL && x < _fib_width - FAREAMRGR) {
    // scrollbar
    if (_scrl_y0 > 0 && x >= _fib_width - (FAREAMRGR + SCROLLBARW) && x <= _fib_width - FAREAMRGR) {
      if (y >= _scrl_y0 && y < _scrl_y1) {
        *it = 0;
      } else if (y >= _scrl_y1) {
        *it = 2;
      } else {
        *it = 1;
      }
      return 4;
    }
    // file-list
    else if (y >= ltop) {
      const int item = (y - ltop) / _fib_font_vsep + _scrl_f;
      *it = -1;
      if (item >= 0 && item < _dircount) {
        *it = item;
      }
      if (*it >= 0) return 2;
      else return 0;
    }
    else {
      *it = -1;
      const int fsel_width = _fib_width - FAREAMRGL - FAREAMRGR - (llen < _dircount ? SCROLLBARW : 0);
      const int t_s = FAREAMRGL + fsel_width - _fib_font_time_width - TEXTSEP - TEXTSEP;
      const int t_t = FAREAMRGL + fsel_width - TEXTSEP - _fib_font_size_width - ((_columns & 2) ? ( _fib_font_time_width + TEXTSEP + TEXTSEP) : 0);
      if (x >= fsel_width + FAREAMRGL) ;
      else if ((_columns & 2) && x >= t_s) *it = 3;
      else if ((_columns & 1) && x >= t_t) *it = 2;
      else if (x >= FAREATEXTL + _fib_dir_indent - TEXTSEP) *it = 1;
      if (*it >= 0) return 5;
      else return 0;
    }
  }

  // places list
  if (y >= ltop && y < fbot && x > FAREAMRGB && x < FAREAMRGL - FAREAMRGB) {
      const int item = (y - ltop) / _fib_font_vsep;
      *it = -1;
      if (item >= 0 && item < _placecnt) {
        *it = item;
      }
      if (*it >= 0) return 6;
      else return 0;
  }

  return 0;
}

static void fib_update_hover (Display *dpy, int need_expose, const int type, const int item) {
  int hov_p = -1;
  int hov_b = -1;
  int hov_h = -1;
  int hov_s = -1;
#ifdef LIST_ENTRY_HOVER
  int hov_f = -1;
  int hov_l = -1;
#endif

  switch (type) {
    case 1: hov_p = item; break;
    case 3: hov_b = item; break;
    case 4: hov_s = item; break;
    case 5: hov_h = item; break;
#ifdef LIST_ENTRY_HOVER
    case 6: hov_l = item; break;
    case 2: hov_f = item; break;
#endif
    default: break;
  }
#ifdef LIST_ENTRY_HOVER
  if (hov_f != _hov_f) { _hov_f = hov_f; need_expose = 1; }
  if (hov_l != _hov_l) { _hov_l = hov_l; need_expose = 1; }
#endif
  if (hov_b != _hov_b) { _hov_b = hov_b; need_expose = 1; }
  if (hov_p != _hov_p) { _hov_p = hov_p; need_expose = 1; }
  if (hov_h != _hov_h) { _hov_h = hov_h; need_expose = 1; }
  if (hov_s != _hov_s) { _hov_s = hov_s; need_expose = 1; }

  if (need_expose) {
    fib_expose (dpy, _fib_win);
  }
}

static void fib_motion (Display *dpy, int x, int y) {
  int it = -1;

  if (_scrl_my >= 0) {
    const int sdiff = y - _scrl_my;
    const int llen = (_fib_height - LISTBOT * _fib_font_vsep) / _fib_font_vsep;
    const int fsel_height = 4 + llen * _fib_font_vsep;
    const float sl = (fsel_height + _fib_font_vsep - (SCROLLBOXH + SCROLLBOXH)) / (float) _dircount;

    int news = _scrl_mf + sdiff / sl;
    if (news < 0) news = 0;
    if (news >= (_dircount - llen)) news = _dircount - llen;
    if (news != _scrl_f) {
      _scrl_f = news;
      fib_expose (dpy, _fib_win);
    }
    return;
  }

  const int type = fib_widget_at_pos (dpy, x, y, &it);
  fib_update_hover (dpy, 0, type, it);
}

static void fib_mousedown (Display *dpy, int x, int y, int btn, unsigned long time) {
  int it;
  switch (fib_widget_at_pos (dpy, x, y, &it)) {
    case 4: // scrollbar
      if (btn == 1) {
        _dblclk = 0;
        if (it == 0) {
          _scrl_my = y;
          _scrl_mf = _scrl_f;
        } else {
          int llen = (_fib_height - LISTBOT * _fib_font_vsep) / _fib_font_vsep;
          if (llen < 2) llen = 2;
          int news = _scrl_f;
          if (it == 1) {
            news -= llen - 1;
          } else {
            news += llen - 1;
          }
          if (news < 0) news = 0;
          if (news >= (_dircount - llen)) news = _dircount - llen;
          if (news != _scrl_f && _scrl_y0 >= 0) {
            assert (news >=0);
            _scrl_f = news;
            fib_update_hover (dpy, 1, 4, it);
          }
        }
      }
      break;
    case 2: // file-list
      if (btn == 4 || btn == 5) {
        const int llen = (_fib_height - LISTBOT * _fib_font_vsep) / _fib_font_vsep;
        int news = _scrl_f + ((btn == 4) ? - 1 : 1);
        if (news < 0) news = 0;
        if (news >= (_dircount - llen)) news = _dircount - llen;
        if (news != _scrl_f && _scrl_y0 >= 0) {
          assert (news >=0);
          _scrl_f = news;
          fib_update_hover (dpy, 1, 0, 0);
        }
        _dblclk = 0;
      }
      else if (btn == 1 && it >= 0 && it < _dircount) {
        if (_fsel == it) {
          if (time - _dblclk < DBLCLKTME) {
            fib_open (dpy, it);
            _dblclk = 0;
          }
          _dblclk = time;
        } else {
          fib_select (dpy, it);
          _dblclk = time;
        }
        if (_fsel >= 0) {
          if (!(_dirlist[_fsel].flags & 4));
        }
      }
      break;
    case 1: // paths
      assert (_fsel < _dircount);
      assert (it >= 0 && it < _pathparts);
      {
        int i = 0;
        char path[1024] = "/";
        while (++i <= it) {
          strcat (path, _pathbtn[i].name);
          strcat (path, "/");
        }
        char *sel = NULL;
        if (i < _pathparts)
          sel = strdup (_pathbtn[i].name);
        else if (i == _pathparts && _fsel >= 0)
          sel = strdup (_dirlist[_fsel].name);
        fib_opendir (dpy, path, sel);
        free (sel);
      }
      break;
    case 3: // btn
      if (btn == 1 && _btns[it]->callback) {
        _btns[it]->callback (dpy);
      }
      break;
    case 5: // sort
      if (btn == 1) {
        switch (it) {
          case 1: if (_sort == 0) _sort = 1; else _sort = 0; break;
          case 2: if (_sort == 2) _sort = 3; else _sort = 2; break;
          case 3: if (_sort == 4) _sort = 5; else _sort = 4; break;
        }
        if (_fsel >= 0) {
          assert (_dirlist && _dircount >= _fsel);
          _dirlist[_fsel].flags &= ~2;
          char *sel = strdup (_dirlist[_fsel].name);
          fib_resort (sel);
          free (sel);
        } else {
          fib_resort (NULL);
          _fsel = -1;
        }
        fib_reset ();
        _hov_h = it;
        fib_select (dpy, _fsel);
      }
      break;
    case 6:
      if (btn == 1 && it >= 0 && it < _placecnt) {
        fib_opendir (dpy, _placelist[it].path, NULL);
      }
      break;
    default:
      break;
  }
}

static void fib_mouseup (Display *dpy, int x, int y, int btn, unsigned long time) {
  _scrl_my = -1;
}

static void add_place_raw (Display *dpy, const char *name, const char *path) {
  _placelist = (FibPlace*) realloc (_placelist, (_placecnt + 1) * sizeof(FibPlace));
  strcpy (_placelist[_placecnt].path, path);
  strcpy (_placelist[_placecnt].name, name);
  _placelist[_placecnt].flags = 0;

  int sw;
  query_font_geometry (dpy, _fib_gc, name, &sw, NULL, NULL, NULL);
  if (sw > _fib_place_width) {
    _fib_place_width = sw;
  }
  ++_placecnt;
}

static int add_place_places (Display *dpy, const char *name, const char *url) {
  char const * path;
  struct stat fs;
  int i;
  if (!url || strlen (url) < 1) return -1;
  if (!name || strlen (name) < 1) return -1;
  if (url[0] == '/') {
    path = url;
  }
  else if (!strncmp (url, "file:///", 8)) {
    path = &url[7];
  }
  else {
    return -1;
  }

  if (access (path, R_OK)) {
    return -1;
  }
  if (stat (path, &fs)) {
    return -1;
  }
  if (!S_ISDIR (fs.st_mode)) {
    return -1;
  }

  for (i = 0; i < _placecnt; ++i) {
    if (!strcmp (path, _placelist[i].path)) {
      return -1;
    }
  }
  add_place_raw (dpy, name, path);
  return 0;
}

static int parse_gtk_bookmarks (Display *dpy, const char *fn) {
  char tmp[1024];
  if (access (fn, R_OK)) {
    return -1;
  }
  FILE *bm = fopen (fn, "r");
  if (!bm) return -1;
  int found = 0;
  while (fgets (tmp, sizeof(tmp), bm)
      && strlen (tmp) > 1
      && strlen (tmp) < sizeof(tmp))
  {
    char *s, *n;
    tmp[strlen (tmp) - 1] = '\0'; // strip newline
    if ((s = strchr (tmp, ' '))) {
      *s = '\0';
      n = strdup (++s);
      decode_3986 (tmp);
      if (!add_place_places (dpy, n, tmp)) {
        ++found;
      }
      free (n);
    } else if ((s = strrchr (tmp, '/'))) {
      n = strdup (++s);
      decode_3986 (tmp);
      if (!add_place_places (dpy, n, tmp)) {
        ++found;
      }
      free (n);
    }
  }
  fclose (bm);
  return found;
}

static const char *ignore_mountpoints[] = {
  "/bin",  "/boot", "/dev",  "/etc",
  "/lib",  "/live", "/mnt",  "/opt",
  "/root", "/sbin", "/srv",  "/tmp",
  "/usr",  "/var",  "/proc", "/sbin",
  "/net",  "/sys"
};

static const char *ignore_fs[] = {
  "auto",      "autofs",
  "debugfs",   "devfs",
  "devpts",    "ecryptfs",
  "fusectl",   "kernfs",
  "linprocfs", "proc",
  "ptyfs",     "rootfs",
  "selinuxfs", "sysfs",
  "tmpfs",     "usbfs",
  "nfsd",      "rpc_pipefs",
};

static const char *ignore_devices[] = {
  "binfmt_",   "devpts",
  "gvfs",      "none",
  "nfsd",      "sunrpc",
  "/dev/loop", "/dev/vn"
};

static int check_mount (const char *mountpoint, const char *fs, const char *device) {
  size_t i;
  if (!mountpoint || !fs || !device) return -1;
  //printf("%s %s %s\n", mountpoint, fs, device);
  for (i = 0 ; i < sizeof(ignore_mountpoints) / sizeof(char*); ++i) {
    if (!strncmp (mountpoint, ignore_mountpoints[i], strlen (ignore_mountpoints[i]))) {
      return 1;
    }
  }
  if (!strncmp (mountpoint, "/home", 5)) {
    return 1;
  }
  for (i = 0 ; i < sizeof(ignore_fs) / sizeof(char*); ++i) {
    if (!strncmp (fs, ignore_fs[i], strlen (ignore_fs[i]))) {
      return 1;
    }
  }
  for (i = 0 ; i < sizeof(ignore_devices) / sizeof(char*); ++i) {
    if (!strncmp (device, ignore_devices[i], strlen (ignore_devices[i]))) {
      return 1;
    }
  }
  return 0;
}

static int read_mtab (Display *dpy, const char *mtab) {
  FILE *mt = fopen (mtab, "r");
  if (!mt) return -1;
  int found = 0;
  struct mntent *mntent;
  while ((mntent = getmntent (mt)) != NULL) {
    char *s;
    if (check_mount (mntent->mnt_dir, mntent->mnt_type, mntent->mnt_fsname))
      continue;

    if ((s = strrchr (mntent->mnt_dir, '/'))) {
      ++s;
    } else {
      s = mntent->mnt_dir;
    }
    if (!add_place_places (dpy, s, mntent->mnt_dir)) {
      ++found;
    }
  }
  fclose (mt);
  return found;
}

static void populate_places (Display *dpy) {
  char tmp[1024];
  int spacer = -1;
  if (_placecnt > 0) return;
  _fib_place_width = 0;

  if (_recentcnt > 0) {
    add_place_raw (dpy, "Recently Used", "");
    _placelist[0].flags |= 4;
  }

  add_place_places (dpy, "Home", getenv ("HOME"));

  if (getenv ("HOME")) {
    strcpy (tmp, getenv ("HOME"));
    strcat (tmp, "/Desktop");
    add_place_places (dpy, "Desktop", tmp);
  }

  add_place_places (dpy, "Filesystem", "/");

  if (_placecnt > 0) spacer = _placecnt -1;

  if (strlen (_fib_cfg_custom_places) > 0) {
    parse_gtk_bookmarks (dpy, _fib_cfg_custom_places);
  }

  if (read_mtab (dpy, "/proc/mounts") < 1) {
    read_mtab (dpy, "/etc/mtab");
  }

  int parsed_bookmarks = 0;
  if (!parsed_bookmarks && getenv ("HOME")) {
    strcpy (tmp, getenv ("HOME"));
    strcat (tmp, "/.gtk-bookmarks");
    if (parse_gtk_bookmarks (dpy, tmp) > 0) {
      parsed_bookmarks = 1;
    }
  }
  if (!parsed_bookmarks && getenv ("XDG_CONFIG_HOME")) {
    strcpy (tmp, getenv ("XDG_CONFIG_HOME"));
    strcat (tmp, "/gtk-3.0/bookmarks");
    if (parse_gtk_bookmarks (dpy, tmp) > 0) {
      parsed_bookmarks = 1;
    }
  }
  if (!parsed_bookmarks && getenv ("HOME")) {
    strcpy (tmp, getenv ("HOME"));
    strcat (tmp, "/.config/gtk-3.0/bookmarks");
    if (parse_gtk_bookmarks (dpy, tmp) > 0) {
      parsed_bookmarks = 1;
    }
  }
  if (_fib_place_width > 0) {
    _fib_place_width = MIN (_fib_place_width + TEXTSEP + _fib_dir_indent /*extra*/ , PLACESWMAX);
  }
  if (spacer > 0 && spacer < _placecnt -1) {
    _placelist[ spacer ].flags |= 4;
  }
}

int x_fib_show (Display *dpy, Window parent, int x, int y) {
  if (_fib_win) {
    XSetInputFocus (dpy, _fib_win, RevertToParent, CurrentTime);
    return -1;
  }

  _status = 0;
  _rv_open[0] = '\0';

  Colormap colormap = DefaultColormap (dpy, DefaultScreen (dpy));
  { XColor *c[7] = {&_c_gray0, &_c_gray1, &_c_gray2, &_c_gray3, &_c_gray4, &_c_gray5, &_c_gray6};
    unsigned long p[7] = {ui_colour (3), ui_colour (0), WhitePixel (dpy, DefaultScreen (dpy)), ui_colour (1),
      ui_colour (5), ui_colour (1), ui_colour (4)};   /* hover, background, list, header, grey text, border, sort */
    int k;
    for (k = 0; k < 7; k++) { c[k]->pixel = p[k]; XQueryColor (dpy, colormap, c[k]); } }

  XSetWindowAttributes attr;
  memset (&attr, 0, sizeof(XSetWindowAttributes));
  attr.border_pixel = _c_gray2.pixel;

  attr.event_mask = ExposureMask | KeyPressMask
    | ButtonPressMask | ButtonReleaseMask
    | ConfigureNotify | StructureNotifyMask
    | PointerMotionMask | LeaveWindowMask;

  _fib_win = XCreateWindow (
      dpy, DefaultRootWindow (dpy),
      x, y, _fib_width, _fib_height,
      1, CopyFromParent, InputOutput, CopyFromParent,
      CWEventMask | CWBorderPixel, &attr);

  if (!_fib_win) { return 1; }

  if (parent)
    XSetTransientForHint (dpy, _fib_win, parent);

  XStoreName (dpy, _fib_win, "Select File");
  esp_icon (dpy, _fib_win);

  Atom wmDelete = XInternAtom (dpy, "WM_DELETE_WINDOW", True);
  XSetWMProtocols (dpy, _fib_win, &wmDelete, 1);

  _fib_gc = XCreateGC (dpy, _fib_win, 0, NULL);
  XSetLineAttributes (dpy, _fib_gc, 1, LineSolid, CapButt, JoinMiter);
  const char dl[1] = {1};
  XSetDashes (dpy, _fib_gc, 0, dl, 1);

  _xf = XftFontOpenName (dpy, DefaultScreen (dpy), ui_font ());

  {
    query_font_geometry (dpy, _fib_gc, "D ", &_fib_dir_indent, NULL, NULL, NULL);
    query_font_geometry (dpy, _fib_gc, "_", &_fib_spc_norm, NULL, NULL, NULL);
    if (query_font_geometry (dpy, _fib_gc, "|0Yy", NULL, &_fib_font_height, &_fib_font_ascent, NULL)) {
      XFreeGC (dpy, _fib_gc);
      XDestroyWindow (dpy, _fib_win);
      _fib_win = 0;
      return -1;
    }
    _fib_font_height += ui_px (4);
    _fib_font_ascent += ui_px (2);
    if (_fib_dir_indent < ui_px (18)) _fib_dir_indent = ui_px (18);
    _fib_font_vsep = _fib_font_height + 2;
  }

  populate_places (dpy);

  strcpy (_btn_ok.text,     _pick_dir ? "Select" : "Open");
  strcpy (_btn_cancel.text, "Cancel");
  strcpy (_btn_enter.text,  "Open");
  strcpy (_btn_filter.text, "List all files");
/*   strcpy (_btn_places.text, "Show Places");
  strcpy (_btn_hidden.text, "Show Hidden"); */

  _btn_ok.callback     = &cb_open;
  _btn_cancel.callback = &cb_cancel;
  _btn_enter.callback  = &cb_enter;
  _btn_enter.flags = _pick_dir ? 0 : 8;
  _btn_filter.callback = &cb_filter;
/*   _btn_places.callback = &cb_places;
  _btn_hidden.callback = &cb_hidden; */
  _btn_filter.flags |= 4;
/*   _btn_places.flags |= 4;
  _btn_hidden.flags |= 4; */

  if (!_fib_filter_function) {
    _btn_filter.flags |= 8;
  }

  size_t i;
  int btncnt = 0;
  _btn_w = 0;
  _btn_span = 0;
  for (i = 0; i < sizeof(_btns) / sizeof(FibButton*); ++i) {
    if (_btns[i]->flags & 8) { continue; }
    query_font_geometry (dpy, _fib_gc, _btns[i]->text, &_btns[i]->tw, NULL, NULL, NULL);
    if (_btns[i]->flags & 4) {
      _btn_span += _btns[i]->tw + _fib_font_ascent + TEXTSEP;
    } else {
      ++btncnt;
      if (_btns[i]->tw > _btn_w)
        _btn_w = _btns[i]->tw;
    }
  }

  _btn_w += BTNPADDING + BTNPADDING + TEXTSEP + TEXTSEP + TEXTSEP;
  _btn_span += _btn_w  * btncnt + DSEP * (i - 1) + FAREAMRGR + FAREAMRGB;

  for (i = 0; i < sizeof(_btns) / sizeof(FibButton*); ++i) {
    if (_btns[i]->flags & 8) { continue; }
    if (_btns[i]->flags & 4) {
      _btns[i]->xw = _btns[i]->tw + _fib_font_ascent + TEXTSEP;
    } else {
      _btns[i]->xw = _btn_w;
    }
  }

  sync_button_states () ;

  _fib_height = _fib_font_vsep * (26.4);
  if (_fib_height > DisplayHeight (dpy, DefaultScreen (dpy)) - ui_px (80)) _fib_height = DisplayHeight (dpy, DefaultScreen (dpy)) - ui_px (80);
  _fib_width  = MAX (_btn_span, ui_px (460));

  x = MAX (0, MIN (x, DisplayWidth (dpy, DefaultScreen (dpy)) - _fib_width - 4));
  y = MAX (0, MIN (y, DisplayHeight (dpy, DefaultScreen (dpy)) - _fib_height - 4));
  XMoveResizeWindow (dpy, _fib_win, x, y, _fib_width, _fib_height);

  XTextProperty x_wname, x_iname;
  XSizeHints hints;
  XWMHints wmhints;

  hints.flags = PSize | PMinSize;
  hints.min_width = _btn_span;
  hints.min_height = 11 * _fib_font_vsep;

  char *w_name = & _fib_cfg_title[0];

  wmhints.input = True;
  wmhints.flags = InputHint;
  if (XStringListToTextProperty (&w_name, 1, &x_wname) &&
      XStringListToTextProperty (&w_name, 1, &x_iname))
  {
    XSetWMProperties (dpy, _fib_win, &x_wname, &x_iname, NULL, 0, &hints, &wmhints, NULL);
    XFree (x_wname.value);
    XFree (x_iname.value);
  }

  XSetWindowBackground (dpy, _fib_win, _c_gray1.pixel);

  _fib_mapped = 0;
  XMapRaised (dpy, _fib_win);

  if (!strlen (_cur_path) || !fib_opendir (dpy, _cur_path, NULL)) {
    fib_opendir (dpy, getenv ("HOME") ? getenv ("HOME") : "/", NULL);
  }

#if 0
  XGrabPointer (dpy, _fib_win, True,
      ButtonReleaseMask | ButtonPressMask | EnterWindowMask | LeaveWindowMask | PointerMotionMask | StructureNotifyMask,
      GrabModeAsync, GrabModeAsync, None, None, CurrentTime);
  XGrabKeyboard (dpy, _fib_win, True, GrabModeAsync, GrabModeAsync, CurrentTime);
  //XSetInputFocus (dpy, parent, RevertToNone, CurrentTime);
#endif
  _recentlock = 1;
  return 0;
}

void x_fib_close (Display *dpy) {
  if (!_fib_win) return;
  XFreeGC (dpy, _fib_gc);
  XDestroyWindow (dpy, _fib_win);
  _fib_win = 0;
  free (_dirlist);
  _dirlist = NULL;
  free (_pathbtn);
  _pathbtn = NULL;
  if (_xf) XftFontClose (dpy, _xf);
  _xf = NULL;
  free (_placelist);
  _placelist = NULL;
  _dircount = 0;
  _pathparts = 0;
  _placecnt = 0;
  if (_pixbuffer != None) XFreePixmap (dpy, _pixbuffer);
  _pixbuffer = None;
  _recentlock = 0;
}

int x_fib_handle_events (Display *dpy, XEvent *event) {
  if (!_fib_win) return 0;
  if (_status) return 0;
  if (event->xany.window != _fib_win) {
    return 0;
  }

  switch (event->type) {
    case MapNotify:
      _fib_mapped = 1;
      break;
    case UnmapNotify:
      _fib_mapped = 0;
      break;
    case LeaveNotify:
      fib_update_hover (dpy, 1, 0, 0);
      break;
    case ClientMessage:
      if (!strcmp (XGetAtomName (dpy, event->xclient.message_type), "WM_PROTOCOLS")) {
        _status = -1;
      }
      break;
    case ConfigureNotify:
      if (
          (event->xconfigure.width > 1 && event->xconfigure.height > 1)
          &&
          (event->xconfigure.width != _fib_width || event->xconfigure.height != _fib_height)
         )
      {
        _fib_width = event->xconfigure.width;
        _fib_height = event->xconfigure.height;
        _fib_resized = 1;
      }
      break;
    case Expose:
      if (event->xexpose.count == 0) {
        fib_expose (dpy, event->xany.window);
      }
      break;
    case MotionNotify:
      fib_motion (dpy, event->xmotion.x, event->xmotion.y);
      if (event->xmotion.is_hint == NotifyHint) {
        XGetMotionEvents (dpy, event->xany.window, CurrentTime, CurrentTime, NULL);
      }
      break;
    case ButtonPress:
      fib_mousedown (dpy, event->xbutton.x, event->xbutton.y, event->xbutton.button, event->xbutton.time);
      break;
    case ButtonRelease:
      fib_mouseup (dpy, event->xbutton.x, event->xbutton.y, event->xbutton.button, event->xbutton.time);
      break;
    case KeyRelease:
      break;
    case KeyPress:
      {
        KeySym key;
        char buf[100];
        static XComposeStatus stat;
        int nb = XLookupString (&event->xkey, buf, sizeof(buf), &key, &stat);
        if (fib_name_key (dpy, key, buf, nb)) break;
        switch (key) {
          case XK_Escape:
            _status = -1;
            break;
          case XK_Up:
            if (_fsel > 0) {
              fib_select(dpy, _fsel - 1);
            }
            break;
          case XK_Down:
            if (_fsel < _dircount - 1) {
              fib_select(dpy, _fsel + 1);
            }
            break;
          case XK_Page_Up:
            if (_fsel > 0) {
              int llen = (_fib_height - LISTBOT * _fib_font_vsep) / _fib_font_vsep;
              if (llen < 1) llen = 1; else --llen;
              int fs = MAX(0, _fsel - llen);
              fib_select(dpy, fs);
            }
            break;

          case XK_Page_Down:
            if (_fsel < _dircount) {
              int llen = (_fib_height - LISTBOT * _fib_font_vsep) / _fib_font_vsep;
              if (llen < 1) llen = 1; else --llen;
              int fs = MIN(_dircount - 1, _fsel + llen);
              fib_select(dpy, fs);
            }
            break;
          case XK_Left:
            if (_pathparts > 1) {
              int i = 0;
              char path[1024] = "/";
              while (++i < _pathparts - 1) {
                strcat(path, _pathbtn[i].name);
                strcat(path, "/");
              }
              char *sel = strdup(_pathbtn[_pathparts - 1].name);
              fib_opendir(dpy, path, sel);
              free(sel);
            }
            break;

          case XK_Right:
            if (_fsel >= 0 && _fsel < _dircount) {
              if (_dirlist[_fsel].flags & 4) {
                fib_open(dpy, _fsel);
              }
            }
            break;
          case XK_Return:
            if (_pick_dir && _fsel >= 0 && _fsel < _dircount) fib_open (dpy, _fsel);
            else cb_open (dpy);
            break;
          default:
            if ((key >= XK_a && key <= XK_z) || (key >= XK_0 && key <= XK_9)) {
              int i;
              for (i = 0; i < _dircount; ++i) {
                int j = (_fsel + i + 1) % _dircount;
                char kcmp = _dirlist[j].name[0];
                if (kcmp > 0x40 && kcmp <= 0x5A) kcmp |= 0x20;
                if (kcmp == (char)key) {
                  fib_select ( dpy, j);
                  break;
                }
              }
            }
            break;
        }
      }
      break;
  }

    if (_status == -1) {
    return -3; // User pressed cancel or closed the window
}

  if (_status) {
    x_fib_close (dpy);
  }
  return _status;
}

int x_fib_status () {
  return _status;
}

int x_fib_configure (int k, const char *v) {
  if (_fib_win) { return -1; }
  switch (k) {
    case 0:
      if (strlen (v) >= sizeof(_cur_path) -1) return -2;
      if (strlen (v) < 1) return -2;
      if (v[0] != '/') return -2;
      if (strstr (v, "//")) return -2;
      strncpy (_cur_path, v, sizeof(_cur_path));
      break;
    case 1:
      if (strlen (v) >= sizeof(_fib_cfg_title) -1) return -2;
      strncpy (_fib_cfg_title, v, sizeof(_fib_cfg_title));
      break;
    case 2:
      if (strlen (v) >= sizeof(_fib_cfg_custom_font) -1) return -2;
      strncpy (_fib_cfg_custom_font, v, sizeof(_fib_cfg_custom_font));
      break;
    case 3:
      if (strlen (v) >= sizeof(_fib_cfg_custom_places) -1) return -2;
      strncpy (_fib_cfg_custom_places, v, sizeof(_fib_cfg_custom_places));
      break;
    default:
      return -2;
  }
  return 0;
}

int x_fib_cfg_buttons (int k, int v) {
  if (_fib_win) { return -1; }
  switch (k) {
    case 1:
/*       if (v < 0) {
        _btn_hidden.flags |= 8;
      } else {
        _btn_hidden.flags &= ~8;
      }
      if (v == 1) {
        _btn_hidden.flags |= 2;
        _fib_hidden_fn = 1;
      } else if (v == 0) {
        _btn_hidden.flags &= 2;
        _fib_hidden_fn = 0;
      } */
      break;
    case 2:
/*       if (v < 0) {
        _btn_places.flags |= 8;
      } else {
        _btn_places.flags &= ~8;
      }
      if (v == 1) {
        _btn_places.flags |= 2;
        _fib_show_places = 1;
      } else if (v == 0) {
        _btn_places.flags &= ~2;
        _fib_show_places = 0;
      } */
      break;
    case 3:
      // NB. filter button is automatically hidden
      // IFF the filter-function is NULL.
      if (v < 0) {
        _btn_filter.flags |= 8;
      } else {
        _btn_filter.flags &= ~8;
      }
      if (v == 1) {
        _btn_filter.flags &= ~2; // inverse - 'show all' = !filter
        _fib_filter_fn = 1;
      } else if (v == 0) {
        _btn_filter.flags |= 2;
        _fib_filter_fn = 0;
      }
      break;
    default:
      return -2;
  }
  return 0;
}

int x_fib_cfg_filter_callback (int (*cb)(const char*)) {
  if (_fib_win) { return -1; }
  _fib_filter_function = cb;
  return 0;
}

char *x_fib_filename () {
  if (_status > 0 && !_fib_win)
    return strdup (_rv_open);
  else
    return NULL;
}
#endif // HAVE_X11

/* example usage */
/* #ifdef SOFD_TEST */

static int fib_filter_filetype(const char *name) {
    if (!_fib_filter_fn) return 1; // Return true if filtering is disabled

    const int len = strlen(name);
    if (len > 4 && !strcasecmp(&name[len - 4], ".cfg")) {
        return 1; // Accept files with .cfg extension
    }

    return 0; // Reject all other files
}

/* Extension filter for xbrowsefile_ (empty = all files). */
static char browse_ext[16] = "";
extern void ui_browse_done(void);     /* esru_x.c */
extern char esp_browse_hint[16];   /* esru_util.c, setbrowseext_ */
static int fib_filter_ext(const char *name) {
    const int len = strlen(name), le = strlen(browse_ext);
    if (_pick_dir) return 0;     /* folders only */
    if (!_fib_filter_fn) return 1;
    if (le == 0) return 1;
    return (len > le && !strcasecmp(&name[len - le], browse_ext));
}

/* xbrowsefile_: open the file browser from Fortran.
   fret  current file name (if an absolute path the browser opens in its folder);
         returned file name (absolute path), blank padded to lfret
   ext   extension to show, e.g. ".cfg" (blank = all files)
   ier   0 file selected, -3 cancelled or no display */
void xbrowsefile_(char *fret, char *ext, long int *ier, int lfret, int lext) {
  Display *dpy;
  int i, n = 0, st = 0;
  char title[48];
  struct stat fs;
  for (i = 0; i < lext && n < 15; i++) if (ext[i] != ' ') browse_ext[n++] = ext[i];
  browse_ext[n] = '\0';
  if (n == 0 && esp_browse_hint[0] != '\0') {   /* expected type set by the prompt */
    strncpy(browse_ext, esp_browse_hint, 15); browse_ext[15] = '\0'; n = (int) strlen(browse_ext);
  }
  _pick_dir = (esp_browse_hint[0] == '/');   /* folder, returned with a / at its end */
  if (_pick_dir) n = 0;
  *ier = -3;
  dpy = XOpenDisplay(0);
  if (!dpy) return; 
  /* XRender before Xft: they are closed in the reverse order, and Xft still uses XRender when it
     closes; the other way round the next connection gets wrong X requests. */
  { int a, b; XRenderQueryExtension(dpy, &a, &b); }
  x_fib_cfg_filter_callback(fib_filter_ext);
  if (_pick_dir) snprintf(title, sizeof(title), "Select folder");
  else if (n) snprintf(title, sizeof(title), "Select file (*%s)", browse_ext);
  else snprintf(title, sizeof(title), "Select file (all)");
  x_fib_configure(1, title);
  /* start in the folder of the current name, with that name in its field */
  { char nm[512], rp[PATH_MAX], *b;
    int l = lfret < 511 ? lfret : 511;
    memcpy(nm, fret, l); nm[l] = '\0';
    while (l > 0 && nm[l-1] == ' ') nm[--l] = '\0';
    if (strcmp(nm, "UNKNOWN") == 0) { nm[0] = '\0'; l = 0; }   /* no name yet */
    b = strrchr(nm, '/');
    snprintf(_name, sizeof(_name), "%s", b ? b + 1 : nm);
    _name_c = strlen(_name);
    if (b) { if (b == nm) b++; *b = '\0'; } else strcpy(nm, ".");
    if ((l > 0 || _cur_path[0] == '\0') && realpath(nm, rp) && !stat(rp, &fs) && S_ISDIR(fs.st_mode)) x_fib_configure(0, rp);
  }
  _fib_filter_fn = 1;
  x_fib_show(dpy, 0, 300, 300);
  while (st == 0) {
    XEvent event;
    while (XPending(dpy) > 0) {
      XNextEvent(dpy, &event);
      x_fib_handle_events(dpy, &event);
    }
    st = x_fib_status();
    if (st == 0) usleep(50000);
  }
  x_fib_close(dpy);                 /* the file name is available once closed */
  if (st > 0) {
    char *fn = x_fib_filename();
    if (fn != NULL && (int) strlen(fn) <= lfret) {
      for (i = 0; i < lfret; i++) fret[i] = ' ';
      memcpy(fret, fn, strlen(fn));
      *ier = 0;
    }
    if (fn != NULL) free(fn);
  }
  _pick_dir = 0;
  XCloseDisplay(dpy);
  ui_browse_done();
}

/* void xdialogfilebox_(int argc, char **argv) {  */
/* Thuis is the main interaction/polling loop which detects */
/* that a file name has been selected. */

char xdialogfilebox_(char *file_return, int argc, char *argv) {
static long int MLEN=144;
  Display* dpy = XOpenDisplay (0);
  if (!dpy) return -1;

   x_fib_cfg_filter_callback (fib_filter_filetype); 
  x_fib_configure (1, "Open cfg file");
/*   x_fib_load_recent ("/tmp/sofd.recent"); */
  x_fib_show (dpy, 0, 300, 300);

  while (1) {
    XEvent event;
    while (XPending (dpy) > 0) {
      XNextEvent (dpy, &event);
      if (x_fib_handle_events (dpy, &event)) {
        if (x_fib_status () > 0) {
          char *fn = x_fib_filename ();
          /* file_return = x_fib_filename (); */
          strncpy(file_return, x_fib_filename(), MLEN - 1);
                    file_return[MLEN - 1] = '\0';  // Null-terminate to avoid overflow
          /* strncpy(file_return, x_fib_filename ()); */        
          x_fib_add_recent (file_return, time (NULL));
        }
      }
    }
      
      if (x_fib_handle_events(dpy, &event) < 0) {
        return -3; // Indicate to Fortran that cancel was pressed or window closed
        }
    
    if (x_fib_status ()) {
      break;
    }
    usleep (80000);
  }

  x_fib_close (dpy);

  x_fib_save_recent ("/tmp/sofd.recent");

  x_fib_free_recent ();
  XCloseDisplay (dpy);
    return 0;
}
/* #endif */




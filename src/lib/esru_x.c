/*
esru_x.c	(making use of raw X calls)
These routines are called from ESP-r fortran code for
intialisation and graphics, using ww. The routines are :-

	sizeint         :- passess window size & position
	sizehwxy	:- passess window size, w/h ratio & position
	setpause_(n)	:- set length of pause
	jwinint		:- initialise X window and check fonts
	winclr		:- clears screen
	winfin		:- closes ww window
	winlod(name,ix,iy)
			:- loads an image to the screen
	windcl(n,ir,ig,ib)
			:- define the colour 'n' in RGB using ir,ig,ib
	winscl(n)	:- set current colour to n
        winenqcl(act,n,xcolid) :- enquire about forground colour
        userfonts(ifs,itfs,imfs) :- set fonts
        defaultfonts(ifsd,itfsd,imfsd):- set application default fonts
	feedbox		:- setup feedback display box
	winfnt(n)	:- changes the font (various sizes 0...7)
	wstxpt(x,y,buff,len):-outputs a string beginning at pixel x and y.
	textatxywwc(x,y,buff,act,n,len):-outputs to file a coloured string beginning at pixel x&y.
	textatxy(x,y,buff,act,n,len):-outputs a coloured string beginning at pixel x&y.
	textsizeatxy(x,y,buff,size,act,n,len):-outputs a sized coloured string beginning at pixel x&y.
	win3dwwc(menu_char,cl,cr,ct,cb,vl,vr,vt,vb,gw,gh)
                        :- opens a viewing box taking into account menu
                           width and dialogue box.
	win3d(menu_char,cl,cr,ct,cb,vl,vr,vt,vb,gw,gh)
                        :- opens a viewing box taking into account menu
                           width and dialogue box.
	win3dclr_()     :- clear viewing box.
	viewtextwwc_(msg,line,side,size,len)
                        :- writes viewtext attributes to file.
	viewtext_(msg,line,side,size,len)
                        :- displays a line of text within the viewing
                           box with size and location parameters
        abcdboxs_(msg,msglen,asklen,b_bottom,b_left_act,)
                        :- Open one of a b c d e f g box
	openaskbox_(msg1,msg2,asklen,len1,len2)
                        :- creates a text input box within the dialogue
                           area positioned to match the msg's passed.
	askdialog_(sstr,idef,iquery,asklen)
                        :- controls input of strings in the dialogue area.
	msgbox_(msg1,msg2,len1,len2)
                        :- places prompts in the dialogue box with the
                           same syntax used in USRMSG.
	continuebox_(msg1,msg2,opta,len1,len2,len3)
                        :- places prompts in dialogue box along with
                           an action choice.
	abcdefbox_(msg1,msg2,opta,optb,optc,optd,opte,optf,optg,ok,len1,len2,len3,len4,len5,len6,len7,len8,len9)
                        :- places prompts in dialogue box along with
                           two-seven user supplied choices.
	opengdisp_(menu_char,displ_l,dialogue_l,gdw,gdh)
                        :- opens a scrolling text display area.
	egdisp_(msg,iw,line,len)
                        :- writes text in the scrolling text display area.
	egdispclr_()    :- clears scrolling text display at EPAGEW.
	elinewwc_(x,y,operation)
                        :- writes eline attributes to file.
	eline_(x,y,operation)
                        :- draws or moves a line @ pixel location x y.
	edline_(x1,y1,x2,y2,ipdis)
                        :- draws a dotted line from x1 y1 to x2 y2.
	edash_(x1,y1,x2,y2,ipdis)
                        :- draws a dashed line from x1 y1 to x2 y2.
	echainwwc_(x1,y1,x2,y2,ipdis)
                        :- writes echain attributes to file.
	echain_(x1,y1,x2,y2,ipdis)
                        :- draws a chained line from x1 y1 to x2 y2.
	edwlinewwc_(x1,y1,x2,y2)
                        :- writes edwline attributes to file.
	edwline_(x1,y1,x2,y2)
                        :- draws a double width line from x1 y1 to x2 y2.
	eswlinewwc_(x1,y1,x2,y2)
                        :- writes eswline attributes to file.
	eswline_(x1,y1,x2,y2)
                        :- draws a single width line from x1 y1 to x2 y2.
	ecirc_(x,y,rad,operation)
                        :- draws a filled or open circle @ location x y.
	esymbolwwc_(x,y,sym,size)
                        :- writes esymbol attributes to file.
	esymbol_(x,y,sym,size)
                        :- draws one of 32 symbols at location x y.
	updhelp_(items,nitmsptr,iw,len_items)
                        :- updates help text for subsequent display.
	egphelp_(impx,impy)
                        :- opens and displays current help text in a box.
	axiscale_(gw,gh,xmn,xmx,ymn,ymx,xsc,ysc,sca,xadd,yadd)
                        :- determines scaling parameters for horizontal
                           and vertical axis.
	linescale-(loff,ladd,lscale,boff,badd,bscale)
                        :- stores scaling parameters for lines.
	vrtaxis_(ymn,ymx,offl,offb,offt,yadd,sca,mode,side,msg,mlen)
                        :- draws a vertical axis (tic & labels on right
                           or left side).
	horaxis_(xmn,xmx,offl,offr,offb,xadd,sca,mode,msg,mlen)
                        :- draws a horizontal axis with tic marks and
                           labels.
	labelstr(n,val,WticC,sstr)
                        :- generates an appropriate label for the value
                           passed.  INTERNAL.
	opensetup_()    :- place font button on screen.
	opencpw_()      :- place copyright button on screen.
	aux_menu()
                        :-  test for mouse click in other portions of the screen.
	refreshenv_()
                        :-  pass back window information to fortran common.

  Examples of Xft fonts that can be used:
  strncpy(font_0,"Ubuntu Mono-8:medium",20);
  strncpy(font_1,"Ubuntu Mono-9:medium",20);
  strncpy(font_2,"Ubuntu Mono-10:medium",21);
  strncpy(font_3,"Ubuntu Mono-11:medium",21);
  strncpy(font_4,"Ubuntu-8:medium",15);
  strncpy(font_5,"Ubuntu-9:medium",15);
  strncpy(font_6,"Ubuntu-10:medium",16);
  strncpy(font_7,"Ubuntu-11:medium",16);
  strncpy(font_0,"Liberation Mono-8:medium",24);
  strncpy(font_1,"Liberation Mono-9:medium",24);
  strncpy(font_2,"Liberation Mono-10:medium",25);
  strncpy(font_3,"Liberation Mono-11:medium",25);
  strncpy(font_4,"Liberation Sans-8:style=Regular",31);
  strncpy(font_5,"Liberation Sans-9:style=Regular",31);
  strncpy(font_6,"Liberation Sans-10:style=Regular",32);
  strncpy(font_7,"Liberation Sans-11:style=Regular",32);
  strncpy(font_0,"DejaVu Sans Mono-8:medium",25);
  strncpy(font_1,"DejaVu Sans Mono-9:medium",25);
  strncpy(font_2,"DejaVu Sans Mono-10:medium",26);
  strncpy(font_3,"DejaVu Sans Mono-11:medium",26);
  strncpy(font_4,"DejaVu Sans-8:style=Book",24);
  strncpy(font_5,"DejaVu Sans-9:style=Book",24);
  strncpy(font_6,"DejaVu Sans-10:style=Book",25);
  strncpy(font_7,"DejaVu Sans-11:style=Book",25);
  
*/
#include <stdio.h>
#include <math.h>
#include <string.h>
#include <strings.h>
#include <stdlib.h>
#include <ctype.h>
#include "wwcut.h"
#include "esp_icon.h"
#include <sys/types.h>
#include <sys/stat.h>
#include <time.h>
#include <utime.h>
#include <dirent.h>
#include <sys/time.h>
#include <X11/X.h>
#include <X11/Xlib.h>
#include <X11/Xft/Xft.h>
#include <X11/extensions/Xrender.h>
#include <X11/Xutil.h>
#include <X11/Xatom.h>
#include <X11/cursorfont.h>
#include <X11/keysym.h>
#include <dlfcn.h>
#include <unistd.h>
#ifndef MINGW
#include <unistd.h>
#include <sys/wait.h>
#endif
/* #include "editpop.xbm" */

/* shift this inside only the required functions 
#ifdef MINGW
#include <windows.h>
#define sleep(s) Sleep(s * 1000)
#else
#include <unistd.h>
#endif  */

#define XV_FDTYPE (fd_set *)

#define gray25_width 8
#define gray25_height 8
static unsigned char gray25_bits[] = {
   0x88, 0x22, 0x88, 0x22, 0x88, 0x22, 0x88, 0x22};

/* external definitions in the Fortran code */
extern gnwkquery_();
extern wirepk_();
extern profgrdump_();
extern cpwpk_();
extern chgazi_();     /* in esrucom/common3dv.F */
extern chgelev_();    /* in esrucom/common3dv.F */
extern chgpan_();     /* in esrucom/common3dv.F */
extern optview_();    /* in esrucom/common3dv.F */
extern chgzoom_();    /* in esrucom/common3dv.F */
extern chgeye_();     /* in esrucom/common3dv.F */
extern chgsun_();     /* in esrucom/common3dv.F */
extern chgzonpik_();  /* in esrucom/common3dv.F */
extern redraw_();    /* in esrucom/common3dv.F */
extern chgzonpikarray_();
extern proftxdump_();
extern nwkslctc_();
extern gconad_();
extern gridupdt_();
extern nwkupdtpos_();
extern icntfm_();
extern cfgpk_();
extern updview_();
extern void updmenuchw_();
extern void instdir_(char *dir, int len);
extern aux_menu();

/* global data types */
Display  *theDisp;
Colormap theCmap;
Visual *theVisual;
Window  win;
GC  theGC;
XGCValues  gcv;
XRenderColor render_color;
XftColor xft_zscale[100]; /* to match the array zscale */
XftColor xft_gscale[85];  /* to match the array gscale */
XftColor xft_cscale[50];  /* to match the array cscale */
XftColor xft_gmenuhl,xft_gmodbg,xft_gpopfr,xft_gfeedfr,xft_ginvert,xft_grey50,xft_grey43;
XftColor xft_bg,xft_white,xft_black;
XftFont  *fst,*fst_0,*fst_1,*fst_2,*fst_3,*fst_4,*fst_5,*fst_6,*fst_7;
XftDraw *ftdraw;
XftColor xft_color;
XSizeHints  xsh;
XSetWindowAttributes xswa;
XWindowAttributes xwa;
Window rootW, parent_win;
static Cursor arrow_cursor, cross_cursor, zoom_cursor, wait_cursor, inviso;

int cur_cursor = -1;

static int curstype;	/* xv cursor type */
static int mono;	/* true if displaying grayscale */
static int theScreen;
static int defaultVis = 0;         /* true if using DefaultVisual */
static int ipwait_flag = 0;        /* remember i/o mode */


static long int mdepth = 0;  /* to pass to fortran: sceen depth */
static unsigned int dispDEEP;
/* indicies used for various colours */
static unsigned long fg, bg, bd, bw, white, black, infofg, infobg;
static unsigned long gmenuhl, gpopfr, gfeedfr, ginvert, gmodbg, grey50, grey43;
static unsigned long cscale[49], zscale[100], gscale[85];

char *getenv ();

#define DEBUG 0               /* <<recompile this to 0 for silent>> */

static long int current_font;   /* standard font */
static long int disp_fnt;       /* font for text display box */
static long int box_fnt = 4;    /* font for embedded boxes     */
static long int butn_fnt = 4;   /* button font size     */
static long int axis_fnt = -1;  /* graph axis font, -1: as butn_fnt (setaxisfnt) */
static long int menu_fnt = 5;   /* preferred command menu font */
static long int small_fnt = 0;  /* smallest button or box font size.    */
extern long int d_disp_fnt = 1; /* default font for text display box */
extern long int d_butn_fnt = 4; /* default button font size */
extern long int d_menu_fnt = 5; /* default command menu font */
static int START_HEIGHT = 530;  /* nominal pixel height of window */
static int START_WIDTH = 695;   /* nominal pixel width of window */
static int START_ULX = STARTX;  /* nominal upper left pixel position of window */
static int START_ULY = STARTY;  /* nominal upper left pixel position of window */
static int xold, yold;		/* current 'pen' position */
static int pause_len;           /* pause loop length */
static int f_height,f_width;	/* of biggest char */
static int f_baseline,f_lbearing;	/* num pixels under baseline and from origin to left edge of char */
/* boxes outer viewing box, inner viewing box, dialogue box, text display, and scroll bar. */
static box	dbx1, viewbx, msgbx, askbx, disp, scroll, scrollbar;
static box      scrollv, scrollbarv,scrollh, scrollbarh;
static box      scrup, scrdn;   /* line up/down buttons at the ends of the feedback scroll bar */
static box	fbb, setup, cpw; /* feedback box background, setup, copyright */
static box	wire, capture, captext ;	/* wireframe ctl, capture graphics & capture text button */
static box	azi,aziplus,aziminus;	/* buttons for view azimuth changes */
static box	elev,elevplus,elevminus;	/* buttons for view elevation changes */
static box     altb,altc,querb,defb,okb;	/* boxes for alts,query help, default, confirm */
static box     barbx;          /* bar between graphics and text feedback: drag to resize */
static Window  barwin = 0;     /* input-only window over barbx with the resize cursor */
static box     mbarbx;         /* gap between graphics/feedback and the menu: drag to resize the menu area */
static Window  mbarwin = 0;    /* input-only window over mbarbx with the resize cursor */
static box     a,b,c,d,e,f,g,h;	                                        /* boxes for multiple choices */
static box      cfgs,cfgnet,cfgc,cfgpln,cfgeln,cfgren;	/* boxes for model features */
static box	cfgfab,cfgbeh,cfgsim;
static box	mouse,mouse1,mouse2,mouse3;	                        /* box for mouse button help */
static char mseb1h[10],mseb2h[10],mseb3h[10];                           /* mouse help strings */
static int aziplus_left,aziminus_left,azi_left,elevplus_left,elevminus_left,elev_left; /* left of azi&elev boxes */
static int b_setup, l_setup, b_cpw, l_cpw;	                        /* ll of setup, copyright boxs */
/* graph labels that can be dragged (lblbox_) */
static struct { int id; box b; char s[40]; } glab[32];
static int     nglab = 0, glab_moved = 0;
static box     kept_menubx;            /* menu left on the screen while the graph is redrawn */
static int     kept_menu = 0;
static int wire_left,capture_left,captext_left;	                        /* left of wire frame and capture control box */
static long int ocfgz,ocfgs,ocfgnet,ocfgc,ocfgpln;          /* persistant toggles for problem type boxes */
static long int ocfgeln,ocfgren,ocfgfab,ocfgbeh,ocfgsim;
static int dbx1_avail = 0;      /* flag for existance of graphic display box */
static void undo_snapshot();     /* undo/redo of model files, see undoinit_ */
static void undo_buttons();
static int undo_request(int d);
static int undo_unwind_menu(int n, long int *ino);
static int undo_unwind = 0;        /* >0: leaving menus to reach Model management */
static box undobx, redobx;
static int undo_btn = 0;           /* buttons drawn */
static box  last_menubx;         /* outer box of the last command menu drawn */
static int  last_menu_ok = 0;
static int  menu_emph = 0;       /* 1: menu below greyed, current menu with a dark border */
static int dbx1_tbot = 0;       /* bottom of the title strip at the top of the graphic box */
static int c3dcl,c3dcr,c3dct,c3dcb; /* dbx1 char offsets left, right, top, bottom */
static int disp_opened = 0;     /* flag for existance of text display box. */
static int dialogue_lines = 0;  /* number of lines of text in dialogue box */
static int disp_lines = 0;      /* number of lines of text in text display box */
static int menu_offset = 24;    /* character offset to right side of feedback  */
static int menu_offset0 = 0;    /* menu width at start: smallest width when dragging */
static int fbb_b_lines = 2;    /* character offset to bottom of feedback      */
static int setup_avail = 0;     /* setup box existence */
static int cpw_avail = 0;       /* copyright box existence */
static int wire_avail = 0;      /* wireframe adjustment box existence */
static int mouse_avail = 0;     /* mouse help box existence */
static long int cfg_boxs = -1;	/* current cfg type */
static int capture_avail = 0;   /* capture button box existence */
static int azi_avail = 0;	/* azimuth button box existence */
static int gr_drawn = 0;	/* 1 if something is drawn in the graphic area */
static int row_drawn = 0;	/* gr_drawn when the buttons under it were drawn */
#define NORTH_COL 13	/* zone colour (blue) of the arrow to the north and its name */
static int north_on = 0;	/* 1 if the arrow to the north is in the graphic area */
static int north_drawn = 0;	/* north_on when the buttons were drawn */
static char capt_wf_exe[73];	/* command to execute for capture wire frame */
static char capt_tf_file[73];	/* file for text feedback buffer dump */
static char capt_all_exe[73];	/* command for capture all of display */
FILE *tf_dump;			/* file for text dump */
static int x_off,y_off;         /* display X & Y offsets in pixels (see linescale) */
static float x_add,x_scale,y_add,y_scale;  /* X & Y axis scales and data offsets (see linescale) */
static int dash_on = 0;         /* toggle for dashed section of a line */
static int dash_rem = 0;        /* remaining pixel length in incomplete dash */
static int last_visibility_event = 0; /* keep track of previous visibility change */
static int tfb_limit,tfb_limtty,tfb_line;   /* as in spad common block */


static char help_list[HELP_LIST_LEN][73];	/* character arrays to hold help to be displayed
				   by functions which include help */
static char edisp_bold[EDISP_LIST_LEN];	/* 1 if the line is shown in bold */
static int bold_next = 0;		/* 1 the next line is in bold (egbold_) */
static char edisp_list[EDISP_LIST_LEN][145];	/* character arrays for edisp buffer */
static char edit_list[PROFMA_LEN][96];	/* character arrays to be edited in fprofma_ */
static char display_list[PROFMA_LEN][125];	/* character arrays used within fprofma_ */
static int edisp_index = 0;	/* current position in edisp past list */
static int scroll_index = 0;	/* current position in scroll for edisp past list */
static int help_width = 0;	/* current help max line length */
static int help_lines = 0;	/* current number of active help lines */
static int edit_lines = 0;	/* current number of proforma editing strings */
static int display_lines = 0;	/* current number of proforma display strings */
static char m_list[MENU_LIST_LEN][125];	/* character arrays for menu buffer */
static char mtype_list[MENU_LIST_LEN];	/* character array representing m_list array use */
static int m_width = 0;		/* current menu max line length */
static int m_lines = 0;		/* current number of active menu lines */
static char choice_list[10][42];        /* character arrays for abcdef boxes */
static char choice_type_list[10]; 
static int choice_list_w[10]; 
static int choice_width = 0;    /* current max choice character width */
static int choice_boxes = 0;    /* current number of abcdef boxes */

static char cappl[5];	/* f77 application name */
/* static char cfgroot[33];	f77 project root name    */
/* static char path[73];	f77 project path    */

/* flag for network graphics routines*/
static int network_gpc;

/* flags for network graphics - start in select mode */
static int nselect = 1;	/* if 1 then allow select or deselect of icons */
static int nconnect = 0;	/* if 1 then user in connection add mode */
static int ndata = 0;	/* if 1 allow data editing */
static long int isnap=1;
static long int igrid=1;

static int ter = -1;            /* terminal type passed on initial call (set initial
                            value to -1 which will be overwritten if run in
                            graphic mode - ie. text mode fail safe for any
                            system execution calls.  */
static int child_ter = -1;      /* child process terminal type  */

static char *fontmenu[] = {      /* \1: heading */
                    "\1Menu font",
                    "smaller",
                    "larger",
                    "\1Text feedback font",
                    "smaller",
                    "larger",
                    "\1Dialog font",
                    "smaller",
                    "larger",
                    "\1Other",
                    "reset fonts to defaults",
                    "GUI scale (next start)",
                    "IBM Plex / classic fonts",
                    "dismiss", 0 };
/* fontmenu line -> action (-1 = heading) */
static int fontmenu_act[] = {-1, 0, 1, -1, 2, 3, -1, 4, 5, -1, 6, 7, 9, 8};
static char *scalemenu[] = {"1.00         ",
                    "1.25         ",
                    "1.50         ",
                    "1.75         ",
                    "2.00         ",
                    "2.50         ",
                    "3.00         ",
                    "auto-detect  ",
                    "dismiss      ", 0 };

/* general menu to appear in network graphics mode second mouse button */
static char *netgm2menucd[] = { "functions: zoom IN  ",
                        "           zoom OUT ",
                        "           grid +   ",
                        "           grid -   ",
                        "           grid ON  ",
                        "           snap ON  ",
                        "           close    ", 0};
static char *netgm2menucc[] = { "functions: zoom IN  ",
                        "           zoom OUT ",
                        "           grid +   ",
                        "           grid -   ",
                        "           grid OFF ",
                        "           snap ON  ",
                        "           close    ", 0};
static char *netgm2menucb[] = { "functions: zoom IN  ",
                        "           zoom OUT ",
                        "           grid +   ",
                        "           grid -   ",
                        "           grid ON  ",
                        "           snap OFF ",
                        "           close    ", 0};
static char *netgm2menuca[] = { "functions: zoom IN  ",
                        "           zoom OUT ",
                        "           grid +   ",
                        "           grid -   ",
                        "           grid OFF ",
                        "           snap OFF ",
                        "           close    ", 0};

/* menu to appear in network graphics mode for a selected object second mouse button */
static char *objgphcmenu[] = { "functions: rotate     ",
                        "           flip vert  ",
                        "           flip horiz  ",
                        "           close      ", 0};

extern int  wwc_ok;   /* assume this set in esru_util.c */
extern int  wwc_macro;   /* assume this set in esru_util.c */
extern FILE *wwc;

char *t0;
static char font_0[80],font_1[80],font_2[80],font_3[80],font_4[80],font_5[80],font_6[80],font_7[80];

/* GUI scale for high-resolution screens: ESP_GUI_SCALE (0.5-4) if set, else the
 * dpi Xft uses for fonts (Xft.dpi resource, else physical dpi) / 96, in steps
 * of 0.25 and never below 1. Applied to the start window size; with
 * ESP_GUI_SCALE also to the fonts (Xft already follows Xft.dpi). */
static double gui_scale = 1.0;
static int xrt_width, xrt_height;  /* same as xsh.width and xsh.height */
#define MIN_WIDTH 860    /* smallest window, at a scale of 1 */
#define MIN_HEIGHT 520
extern void esp_error_report(const char *what);   /* esru_util.c */
static int gui_scale_env = 0;   /* 1: fonts get an explicit dpi (scale not from Xft.dpi) */

/* One button of the taskbar or dock per module. Each has its colour in the
 * icon (the text stays white); prj and modules not listed keep the blue one. */
static const struct { const char *name; unsigned char r, g, b; } esp_tint[] = {
  {"bps", 0xc8,0x55,0x1e}, {"res", 0x1c,0x8c,0x5a}, {"clm", 0x0c,0x92,0xac}, {"pdb", 0x7d,0x50,0xc4},
  {"cdb", 0xb8,0x3c,0x74}, {"mfs", 0x6a,0x94,0x1c}, {"dfs", 0xbe,0x32,0x32}, {"dfv", 0xe0,0x6c,0x6c},
  {"grd", 0x5a,0x64,0xd2}, {"enet",0xc4,0x96,0x08}, {"ish", 0xe0,0x8a,0x10}, {"mrt", 0x96,0x5a,0x32},
  {"viewer",0x50,0x70,0x80}, {"aco", 0xa0,0x34,0xa6}, {"e2r", 0xd8,0xa0,0x30}, {"mld", 0x4c,0x82,0x68},
  {"eco", 0x46,0xa0,0x3c}, {"ecnv",0x14,0x7c,0x7c}, {"b2e", 0x86,0x74,0x5c}, {"c2e", 0x68,0x58,0x90}};

/* number of this module in esp_tint, or -1 */
#ifdef __linux__
extern char *program_invocation_short_name;   /* glibc */
#else
extern const char *getprogname(void);
#endif
static int esp_module(void) {
  int i;
#ifdef __linux__
  const char *p = program_invocation_short_name;
#elif defined(MINGW)
  const char *p = NULL;
#else
  const char *p = getprogname();
#endif
  size_t n = p ? strcspn(p, ".") : 0;   /* without .exe */
  for (i = 0; i < (int)(sizeof(esp_tint)/sizeof(esp_tint[0])); i++)
    if (n == strlen(esp_tint[i].name) && !strncmp(p, esp_tint[i].name, n)) return i;
  return -1;
}

/* pixel of the blue icon in the colour of module m: the red part of the icon is
 * its white text, what is left of the blue part is the shade of the background */
static unsigned long esp_tinted(unsigned int p, int m) {
  int w = (p >> 16) & 255, s = (int)(p & 255) - w, r, g, b;
  if (s < 0) s = 0;
  r = w + esp_tint[m].r * s / 128; g = w + esp_tint[m].g * s / 128; b = w + esp_tint[m].b * s / 128;
  if (r > 255) r = 255;
  if (g > 255) g = 255;
  if (b > 255) b = 255;
  return (p & 0xff000000u) | ((unsigned)r << 16) | ((unsigned)g << 8) | (unsigned)b;
}

/* icon and class of a window (the class of prj ties it to esp-r.desktop) */
void esp_icon(Display *d, Window w) {
  unsigned long a[sizeof(esp_icon_data)/sizeof(esp_icon_data[0])];
  int i, n = sizeof(a)/sizeof(a[0]);
  XClassHint ch;
  char cls[32] = "ESP-r";
  int m = esp_module(), k;
  for (i = 0; i < n; i++) a[i] = esp_icon_data[i];
  if (m >= 0) {
    snprintf(cls, sizeof(cls), "ESP-r-%s", esp_tint[m].name);
    for (i = 0; i + 1 < n; i += 2 + k) {   /* width, height, pixels; for each size */
      int j; k = (int)(a[i] * a[i+1]);
      for (j = i + 2; j < i + 2 + k && j < n; j++) a[j] = esp_tinted(esp_icon_data[j], m);
    }
  }
  XChangeProperty(d, w, XInternAtom(d, "_NET_WM_ICON", False), XA_CARDINAL, 32,
                  PropModeReplace, (unsigned char *) a, n);
  ch.res_name = "esp-r";  ch.res_class = cls;
  XSetClassHint(d, w, &ch);
}

/* ESP-r local settings file: $XDG_CONFIG_HOME/esp-r/settings, else
   $HOME/.config/esp-r/settings. Lines "key value"; used for gui_scale. */
static void settings_path(char *p, int n)
{
  char *x = getenv("XDG_CONFIG_HOME"), *h = getenv("HOME");
  if (x != NULL && *x != '\0') snprintf(p, n, "%s/esp-r/settings", x);
  else snprintf(p, n, "%s/.config/esp-r/settings", h ? h : ".");
}
static double settings_get_scale(void)
{
  char p[512], line[256], key[64]; double v = 0.0, t; FILE *f;
  settings_path(p, sizeof(p));
  if ((f = fopen(p, "r")) == NULL) return 0.0;
  while (fgets(line, sizeof(line), f) != NULL)
    if (sscanf(line, "%63s %lf", key, &t) == 2 && strcmp(key, "gui_scale") == 0) v = t;
  fclose(f);
  return (v >= 0.5 && v <= 4.0) ? v : 0.0;
}
/* Save a line of the settings file, keeping the others; an empty value removes it. */
static void settings_put(const char *name, const char *value)
{
  char p[512], d[512], tmp[520], line[256], key[64]; FILE *f, *o; char *s;
  settings_path(p, sizeof(p));
  strncpy(d, p, sizeof(d)); d[sizeof(d)-1] = '\0';
  if ((s = strrchr(d, '/')) != NULL) { *s = '\0';
    if ((s = strrchr(d, '/')) != NULL) { *s = '\0'; mkdir(d, 0755); *s = '/'; }
    mkdir(d, 0755); }
  snprintf(tmp, sizeof(tmp), "%s.tmp", p);
  if ((o = fopen(tmp, "w")) == NULL) return;
  if ((f = fopen(p, "r")) != NULL) {
    while (fgets(line, sizeof(line), f) != NULL)
      if (!(sscanf(line, "%63s", key) == 1 && strcmp(key, name) == 0)) fputs(line, o);
    fclose(f);
  }
  if (*value) fprintf(o, "%s %s\n", name, value);
  fclose(o);
  rename(tmp, p);
}
static void settings_put_scale(double v, const char *how)
{
  char s[80];
  snprintf(s, sizeof(s), "%.2f   # %s", v, how);
  settings_put("gui_scale", (v > 0.0) ? s : "");   /* v<=0: detect again */
}
/* Font sizes set in the fonts menu, for all the ESP-r tools: lines "font_menu", "font_text" and
   "font_buttons" of the settings file, in points (8 to 11: fonts 0-3 and 4-7). */
static void settings_put_font(const char *name, long int fnt)
{
  char v[16];
  snprintf(v, sizeof(v), "%d", (int) (fnt%4) + 8);
  settings_put(name, v);
}
static long int settings_get_font(const char *name, long int fnt)   /* fnt with the saved size */
{
  char p[512], line[256], key[64]; int n; FILE *f;
  settings_path(p, sizeof(p));
  if (fnt < 0 || fnt > 7 || (f = fopen(p, "r")) == NULL) return fnt;
  while (fgets(line, sizeof(line), f) != NULL)
    if (sscanf(line, "%63s %d", key, &n) == 2 && strcmp(key, name) == 0 && n >= 8 && n <= 11) fnt = fnt - fnt%4 + n - 8;
  fclose(f);
  return fnt;
}
/* The next smaller (d=-1) or larger (d=1) font of the same kind, or fnt if there is none. */
static long int font_step(long int fnt, int d)
{
  long int n = fnt + d;
  return (n >= 0 && n/4 == fnt/4) ? n : fnt;
}
/* 1 if the settings file has the line "name value". */
static int settings_is(const char *name, const char *value)
{
  char p[512], line[256], key[64], val[64]; int is = 0; FILE *f;
  settings_path(p, sizeof(p));
  if ((f = fopen(p, "r")) == NULL) return 0;
  while (fgets(line, sizeof(line), f) != NULL)
    if (sscanf(line, "%63s %63s", key, val) == 2 && strcmp(key, name) == 0) is = (strcmp(val, value) == 0);
  fclose(f);
  return is;
}

/* Size of the window (pixels at a scale of 1) and width of the menu (characters) when the module was
   last closed: line "window_<module>_<nominal height> width height menu" of the settings file. */
static int lay_w = 0, lay_h = 0, lay_m = 0;
#define MENU_MOST 140    /* widest menu panel, characters */
static char lay_key[64] = "";
static void layout_read(void)
{
  char p[512], line[256], key[64] = "esp"; int w, h, m; FILE *f;
  sscanf(cappl, "%4s", key);
  snprintf(lay_key, sizeof(lay_key), "window_%s_%d", key, START_HEIGHT);
  settings_path(p, sizeof(p));
  if ((f = fopen(p, "r")) == NULL) return;
  while (fgets(line, sizeof(line), f) != NULL)
    if (sscanf(line, "%63s %d %d %d", key, &w, &h, &m) == 4 && strcmp(key, lay_key) == 0 &&
        w >= MIN_WIDTH && h >= MIN_HEIGHT && w < 10000 && h < 10000 && m > 0 && m <= MENU_MOST) { lay_w = w; lay_h = h; lay_m = m; }
  fclose(f);
}
static void layout_save(void)       /* at exit */
{
  char v[80];
  int w = (int) (xrt_width/gui_scale + 0.5), h = (int) (xrt_height/gui_scale + 0.5);
  if (menu_offset0 == 0 || w < MIN_WIDTH || h < MIN_HEIGHT) return;
  if (w == lay_w && h == lay_h && menu_offset == lay_m) return;
  snprintf(v, sizeof(v), "%d %d %d", w, h, menu_offset);
  settings_put(lay_key, v);
}

/* Round the lower corners of the window, as window managers do with the upper ones: the X shape
   extension cuts them (libXext is loaded at run time). A window as wide as the screen is left square. */
static void round_window(void)
{
  static void (*shape)(Display *, Window, int, int, int, XRectangle *, int, int, int) = NULL;
  static int ok = -1;
  XRectangle q[40];
  int r = (int) (12*gui_scale + 0.5), i, n = 0;
  if (ok < 0) {
    void *h = dlopen("libXext.so.6", RTLD_LAZY);
    int (*has)(Display *, int *, int *) = h ? (int (*)(Display *, int *, int *)) dlsym(h, "XShapeQueryExtension") : NULL;
    int a, b;
    if (h) shape = (void (*)(Display *, Window, int, int, int, XRectangle *, int, int, int)) dlsym(h, "XShapeCombineRectangles");
    ok = (has != NULL && shape != NULL && has(theDisp,&a,&b));
  }
  if (!ok) return;
  if (r > 39) r = 39;
  if (xrt_width >= DisplayWidth(theDisp,theScreen) || xrt_height < 4*r) r = 0;
  q[n].x = 0;  q[n].y = 0;  q[n].width = xrt_width;  q[n++].height = xrt_height - r;
  for (i = 0; i < r; i++) {
    int c = (int) (r - sqrt(r*r - (i + 0.5)*(i + 0.5)) + 0.5);
    q[n].x = c;  q[n].y = xrt_height - r + i;  q[n].width = xrt_width - 2*c;  q[n++].height = 1;
  }
  shape(theDisp,win,0 /* bounding */,0,0,q,n,0 /* set */,0 /* unsorted */);
}

/* Forget the keys and clicks given to this window while the file browser was open. */
void ui_browse_done(void)
{
  XEvent e;
  XSync(theDisp,False);
  while (XCheckMaskEvent(theDisp,KeyPressMask|KeyReleaseMask|ButtonPressMask|ButtonReleaseMask,&e));
}

/* An X request failed. Xlib would end the program: write a crash report and go on. */
static int esp_x_error(Display *d, XErrorEvent *e)
{
  static int n = 0; char t[128], m[200];
  if (n++ > 2) return 0;
  XGetErrorText(d, e->error_code, t, sizeof(t));
  snprintf(m, sizeof(m), "X error: %s (request %d.%d)", t, e->request_code, e->minor_code);
  esp_error_report(m);
  return 0;
}

/* Monitor dpi from RandR (EDID physical size of the first connected output
   with a mode). libXrandr is loaded at run time so it is not a build
   dependency; the structures are the public RandR 1.2 ones. */
typedef struct { unsigned long timestamp, configTimestamp; int ncrtc; unsigned long *crtcs;
  int noutput; unsigned long *outputs; int nmode; void *modes; } esrr_res;
typedef struct { unsigned long timestamp, crtc; char *name; int nameLen;
  unsigned long mm_width, mm_height; unsigned short connection, subpixel_order; } esrr_out;
typedef struct { unsigned long timestamp; int x, y; unsigned int width, height; } esrr_crtc;
static double randr_dpi(Display *d)
{
  void *h = dlopen("libXrandr.so.2", RTLD_LAZY);
  esrr_res *(*getres)(Display *, Window); esrr_out *(*getout)(Display *, esrr_res *, unsigned long);
  esrr_crtc *(*getcrtc)(Display *, esrr_res *, unsigned long); void (*fr)(void *), (*fo)(void *), (*fc)(void *);
  esrr_res *r; int i; double dpi = 0.0;
  if (h == NULL) return 0.0;
  getres = (esrr_res *(*)(Display *, Window)) dlsym(h, "XRRGetScreenResourcesCurrent");
  getout = (esrr_out *(*)(Display *, esrr_res *, unsigned long)) dlsym(h, "XRRGetOutputInfo");
  getcrtc = (esrr_crtc *(*)(Display *, esrr_res *, unsigned long)) dlsym(h, "XRRGetCrtcInfo");
  fr = (void (*)(void *)) dlsym(h, "XRRFreeScreenResources");
  fo = (void (*)(void *)) dlsym(h, "XRRFreeOutputInfo");
  fc = (void (*)(void *)) dlsym(h, "XRRFreeCrtcInfo");
  if (!getres || !getout || !getcrtc || !fr || !fo || !fc) { dlclose(h); return 0.0; }
  r = getres(d, DefaultRootWindow(d));
  for (i = 0; r != NULL && i < r->noutput && dpi == 0.0; i++) {
    esrr_out *o = getout(d, r, r->outputs[i]);
    if (o != NULL && o->connection == 0 && o->crtc != 0 && o->mm_height > 0) {
      esrr_crtc *c = getcrtc(d, r, o->crtc);
      if (c != NULL && c->height > 0) {
        double v = c->height * 25.4 / o->mm_height;
        if (v >= 50.0 && v <= 500.0) dpi = v;   /* reject missing or bogus EDID sizes */
      }
      if (c != NULL) fc(c);
    }
    if (o != NULL) fo(o);
  }
  if (r != NULL) fr(r);
  dlclose(h);
  return dpi;
}

/* Under WSL the X server (WSLg) reports 96 dpi: use the Windows display
   scaling (AppliedDPI, 96 = 100%) through WSL interop. */
static double wsl_dpi(void)
{
  FILE *f; char b[256]; double v = 0.0;
  if ((f = fopen("/proc/version", "r")) == NULL) return 0.0;
  b[0] = '\0'; if (fgets(b, sizeof(b), f) == NULL) b[0] = '\0'; fclose(f);
  if (strstr(b, "icrosoft") == NULL) return 0.0;
  f = popen("timeout 10 powershell.exe -NoProfile -Command \"(Get-ItemProperty "
            "'HKCU:\\Control Panel\\Desktop\\WindowMetrics').AppliedDPI\" 2>/dev/null", "r");
  if (f == NULL) return 0.0;
  if (fgets(b, sizeof(b), f) != NULL) v = atof(b);
  pclose(f);
  return (v >= 72.0 && v <= 480.0) ? v : 0.0;
}

/* GUI scale: ESP_GUI_SCALE (session override) -> saved in the settings file
   -> Xft.dpi (desktop) -> WSL Windows scaling -> monitor size (RandR/EDID)
   -> X screen size -> 1. A detected value is saved, so detection runs once. Steps of 0.25. */
static void set_gui_scale(Display *d)
{
  char *e = getenv("ESP_GUI_SCALE"), *r;
  double v = 0.0;
  const char *how = "";
  if (e != NULL && *e != '\0') {
    v = atof(e);
    if (v >= 0.5 && v <= 4.0) { gui_scale = v; gui_scale_env = 1; return; }
  }
  if ((v = settings_get_scale()) > 0.0) { gui_scale = v; gui_scale_env = 1; return; }
  v = 0.0;
  if ((r = XGetDefault(d,"Xft","dpi")) != NULL && atof(r) > 0.0) { v = atof(r); how = "detected: Xft.dpi"; }
  else if ((v = wsl_dpi()) > 0.0) { how = "detected: Windows scaling (WSL)"; gui_scale_env = 1; }
  else if ((v = randr_dpi(d)) > 0.0) { how = "detected: monitor size (RandR)"; gui_scale_env = 1; }
  else if (DisplayHeightMM(d,DefaultScreen(d)) > 0) {    /* X server screen size */
    v = DisplayHeight(d,DefaultScreen(d))*25.4/DisplayHeightMM(d,DefaultScreen(d));
    how = "detected: X screen size";
  }
  if (v <= 0.0) return;                    /* nothing found: 1.0, not saved */
  v = (int)(v/96.0*4.0+0.5)/4.0;
  if (v < 1.0) v = 1.0;
  if (v > 4.0) v = 4.0;
  gui_scale = v;
  settings_put_scale(v, how);
}
/* The window manager closes the X connection when the user closes the
   window (no WM_DELETE_WINDOW handling): end quietly instead of Xlib's
   "X connection to :0 broken" message. */
static int esp_x_closed(Display *d)
{
  (void) d;
  exit(0);
  return 0;
}
/* Fonts 0-3 are fixed width, 4-7 proportional; b_fst has the bold ones, opened when needed.
   IBM Plex, unless the fonts menu was used to choose the classic (Ubuntu) fonts. EFONT_0 to
   EFONT_7 override single fonts. */
static XftFont *b_fst[8];
static int classic_fonts = 0;
static XftFont *esp_font_open(Display *d, char *f)
{
  int l = strlen(f);
  if (gui_scale_env == 1 && strstr(f,":dpi=") == NULL && l < 68)
    sprintf(f+l,":dpi=%d",(int)(96.0*gui_scale+0.5));
  return XftFontOpenName(d,0,f);
}

/* info about root Xwindow */
static char *bgstr,  *whitestr, *blackstr; /* init default colors */
static char* zscalestr[100] = { /* 100 colour names from rgb.txt to represent zone colours */
    "red","MidnightBlue","peru","ForestGreen","khaki","grey14","turquoise","magenta","gold4","firebrick",
    "DarkCyan","khaki3","grey25","RoyalBlue","tomato","grey34","OliveDrab","PaleGreen","orange","grey40",
    "coral2","tan4","SeaGreen","grey60","maroon4","gold3","grey46","PowderBlue","sienna","azure4","grey20","burlywood2",
    "grey50","khaki2","NavyBlue","sienna3","DarkGreen","gold","magenta3","grey80","turquoise2","gold1","tomato3",
    "grey70","orange3","grey37","maroon1","grey19","tan2","green3",
    "red","MidnightBlue","peru","ForestGreen","khaki","grey14","turquoise","magenta","gold4","firebrick",
    "DarkCyan","khaki3","grey25","RoyalBlue","tomato","grey34","OliveDrab","PaleGreen","orange","grey40",
    "coral2","tan4","SeaGreen","grey60","maroon4","gold3","grey46","PowderBlue","sienna","azure4","grey20","burlywood2",
    "grey50","khaki2","NavyBlue","sienna3","DarkGreen","gold","magenta3","grey80","turquoise2","gold1","tomato3",
    "grey70","orange3","grey37","maroon1","grey19","tan2","green3" };
static char* cscalestr[49] = { /* colour scale RGB HEX values (to represent 49 steps of temperature) */
  "#FF0000","#FF1500","#FF2B00","#FF4000","#FF5500","#FF6A00","#FF8000","#FF9500","#FFAA00","#FFBF00",
  "#FFD500","#FFEA00","#FFFF00","#EAFF00","#D5FF00","#BFFF00","#AAFF00","#95FF00","#80FF00","#6AFF00",
  "#55FF00","#40FF00","#2AFF00","#15FF00","#00FF00","#00FF15","#00FF2B","#00FF40","#00FF55","#00FF6A",
  "#00FF80","#00FF95","#00FFAA","#00FFBF","#00FFD4","#00FFEA","#00FFFF","#00EAFF","#00D4FF","#00BFFF",
  "#00AAFF","#00AAFF","#00AAFF","#006AFF","#0055FF","#0040FF","#002BFF","#0015FF","#0000FF" };
/* strings to set interface greys 5 standards and 5 alternatives if allocation fails. */
static char* gintstr[13] = {
  "grey96","grey94","grey92","grey86","grey64","grey50",
  "grey95","grey93","grey91","grey85","grey63","grey49","grey43" };
/* 86 strings to set greay scale for zones if zscalestr allocation fails. */
static char* gscalestr[86] = {
  "grey97","grey96","grey95","grey94","grey93","grey92","grey91","grey90",
  "grey89","grey88","grey87","grey86","grey85","grey84","grey83","grey82","grey81","grey80",
  "grey79","grey78","grey77","grey76","grey75","grey74","grey73","grey72","grey71","grey70",
  "grey69","grey68","grey67","grey66","grey65","grey64","grey63","grey62","grey61","grey60",
  "grey59","grey58","grey57","grey56","grey55","grey54","grey53","grey52","grey51","grey50",
  "grey49","grey48","grey47","grey46","grey45","grey44","grey43","grey42","grey41","grey40",
  "grey39","grey38","grey37","grey36","grey35","grey34","grey33","grey32","grey31","grey30",
  "grey29","grey28","grey27","grey26","grey25","grey24","grey23","grey22","grey21","grey20",
  "grey19","grey18","grey17","grey16","grey15","grey14","grey13","grey12" };
static long int ncscale = 0; /* number of assigned colours in colour scale */
static long int ngscale = 0; /* number of assigned colours in grey scale */
static long int ngr = 0; /* number of assigned interface colours */
static long int izc = 0; /* number of assigned zone colours */


/* ************** Confirm string length *************** */
/*
 Find the actual string length via start at the "defined" end
 and work backwards to find the last non-blank character position.
*/
int clnblnk(msg)
  char    *msg;  /* character string */
{
  int lm, sl, n, found;       /* local string lengths found by test  */
  sl = (int) strlen(msg);
  n = sl;
  found = 0;
  lm = 0;
  while(n > 0 && found==0 ) {
    n--;
    if ( msg[n] != ' ') found = 1;
  }
  if (found==1) {
    lm = n+1;
  } else if (found==0 && n == 0) {
    lm = 1;
  }
  return lm;

} /* clnblnk */


/* *************** Initialise display size and position. *************** */
void sizeint_(size,ulx,uly)
long int *size;           /* pixel size for base window  */
long int *ulx,*uly;       /* pixel upper left corner of base window  */
{
  if ( *size >= 100 ) {
    START_HEIGHT = (int) *size;
    START_WIDTH = (int) *size*TEKX/TEKY;
  }
  if ( *ulx >= 1 )   START_ULX = (int) *ulx;
  if ( *uly >= 1 )   START_ULY = (int) *uly;
  return;
}

/* *************** Initialise display size, ratio and position. ***** */
void sizehwxy_(sizeh,sizew,ulx,uly)
long int *sizeh,*sizew;   /* pixel height & width for base window  */
long int *ulx,*uly;       /* pixel upper left corner of base window  */
{
  if ( *sizeh >= 100 ) START_HEIGHT = (int) *sizeh;
  if ( *sizew >= 100 ) START_WIDTH = (int) *sizew;
  if ( *ulx >= 1 )   START_ULX = (int) *ulx;
  if ( *uly >= 1 )   START_ULY = (int) *uly;
  return;
}


/* Colours of the interface: window background, box outlines, chosen item or main button,
   item under the pointer, scroll bar thumb; text of headings, of what is not available, chosen. */
static unsigned long ui_bg, ui_line, ui_accent, ui_hover, ui_thumb;
static XftColor xft_head, xft_off, xft_accent;
static unsigned long box_out;   /* what is outside the corners of the box being drawn */
static int px_shift[3] = {-1,-1,-1};   /* bits of red, green and blue in a pixel (-1: not known) */

static unsigned long ui_col(const char *name, XftColor *xc)
{
  XColor c; XftColor x;
  if (!XParseColor(theDisp,theCmap,name,&c)) return black;
  render_color.red = c.red; render_color.green = c.green; render_color.blue = c.blue; render_color.alpha = 0xffff;
  if (!XftColorAllocValue(theDisp,theVisual,theCmap,&render_color,&x)) return black;
  if (xc != NULL) *xc = x;
  return x.pixel;
}
static int mask_shift(unsigned long m)
{
  int s = 0;
  while (m != 0 && (m & 1) == 0) { m >>= 1; s++; }
  return (m == 0xff) ? s : -1;
}
static void ui_colours(void)
{
  ui_bg = ui_col("#F1F3F6",NULL);
  ui_line = ui_col("#D3D7DE",NULL);
  ui_accent = ui_col("#1F4FD8",&xft_accent);
  ui_hover = ui_col("#E4EAF8",NULL);
  ui_thumb = ui_col("#A3A9B3",NULL);
  ui_col("#5F6773",&xft_head);
  ui_col("#9BA1AB",&xft_off);
  if (theVisual->class == TrueColor) {
    px_shift[0] = mask_shift(theVisual->red_mask);
    px_shift[1] = mask_shift(theVisual->green_mask);
    px_shift[2] = mask_shift(theVisual->blue_mask);
  }
  box_out = ui_bg;
}

/* Pixels of a length for a scale of 1. */
static int U(int n) { return (int) (n*gui_scale + 0.5); }

/* Colour a over colour b, p the part of a (0 to 1). */
static unsigned long px_mix(unsigned long a, unsigned long b, double p)
{
  unsigned long v = 0; int i;
  if (p <= 0.0) return b;
  if (p >= 1.0) return a;
  for (i = 0; i < 3; i++) {
    int s = px_shift[i];
    if (s < 0) return (p > 0.5) ? a : b;
    v |= ((unsigned long) (((a >> s) & 0xff)*p + ((b >> s) & 0xff)*(1.0-p) + 0.5)) << s;
  }
  return v;
}

/* Box with smooth round corners of radius r (edges included in it); out is the colour around it. */
static void round_box(box b, int r, unsigned long edge, unsigned long fill, unsigned long out)
{
  int w = b.b_right-b.b_left+1, h = b.b_bottom-b.b_top+1, i, j, k, t = (gui_scale >= 2.0) ? 2 : 1;
  XRectangle q[3];
  if (w < 2 || h < 2) return;
  if (r > w/2) r = w/2;
  if (r > h/2) r = h/2;
  for (k = 0; k < 2; k++) {        /* outline, inside */
    int m = k*t;
    if (w <= 2*m || h <= 2*m) break;
    q[0].x = b.b_left+r;  q[0].y = b.b_top+m;  q[0].width = w-2*r;  q[0].height = h-2*m;
    q[1].x = b.b_left+m;  q[1].y = b.b_top+r;  q[1].width = r-m;  q[1].height = h-2*r;
    q[2] = q[1];  q[2].x = b.b_right-r+1;
    XSetForeground(theDisp,theGC,k ? fill : edge);
    XFillRectangles(theDisp,win,theGC,q,(r > m) ? 3 : 1);
  }
  if (r > 0) {
    for (j = 0; j < r; j++) for (i = 0; i < r; i++) {
      double d = sqrt((r-i-0.5)*(r-i-0.5) + (r-j-0.5)*(r-j-0.5));
      unsigned long c = px_mix(px_mix(fill,edge,r-t-d+0.5),out,r-d+0.5);
      XPoint p[4];
      p[0].x = p[2].x = b.b_left+i;  p[1].x = p[3].x = b.b_right-i;
      p[0].y = p[1].y = b.b_top+j;   p[2].y = p[3].y = b.b_bottom-j;
      XSetForeground(theDisp,theGC,c);
      XDrawPoints(theDisp,win,theGC,p,4,CoordModeOrigin);
    }
  }
  XSetForeground(theDisp,theGC,fg);
}

/* Flat rectangle. */
static void flat_box(int x, int y, int w, int h, unsigned long c)
{
  if (w <= 0 || h <= 0) return;
  XSetForeground(theDisp,theGC,c);
  XFillRectangle(theDisp,win,theGC,x,y,(unsigned int) w,(unsigned int) h);
  XSetForeground(theDisp,theGC,fg);
}

/* Width of text in the current font. */
static int txt_w(const char *s,int n){
  XGlyphInfo info;
  if (n <= 0) return 0;
  XftTextExtents8(theDisp,fst,(XftChar8 *) s,n,&info);
  return info.xOff;
}

static void put_text(XftFont *f, XftColor *c, int x, int y, const char *s, int n)
{
  static XftDraw *dw = NULL;
  if (dw == NULL) dw = XftDrawCreate(theDisp,win,theVisual,theCmap);
  if (n > 0) XftDrawString8(dw,c,f,x,y,(XftChar8 *) s,n);
}

/* Baseline that centres text of the current font between top and bottom. */
static int mid_base(int top, int bottom) { return (top + bottom + 1 + fst->ascent - fst->descent)/2; }

/* Buttons are drawn in the button font: height, width for a text, the button itself.
   style: ' ' normal, '!' pressed or main (blue), '-' not available. */
static int btn_h(void) { return f_height + U(8); }
static int btn_wid(const char *s, int n) { return txt_w(s,n) + U(18); }
static void btn_draw(box b, const char *s, int n, char style)
{
  int blue = (style == '!');
  round_box(b,U(6),blue ? ui_accent : ui_line,blue ? ui_accent : white,box_out);
  put_text(fst,blue ? &xft_white : (style == '-') ? &xft_off : &xft_color,
    b.b_left + (b.b_right-b.b_left+1-txt_w(s,n))/2,mid_base(b.b_top,b.b_bottom),s,n);
}

/* Open the eight fonts: environment variable, chosen family, DejaVu. The IBM Plex files are in
   lib/fonts of the ESP-r folder. */
static void load_fonts(void)
{
  static int added = 0;
  static char *fn[8] = {font_0,font_1,font_2,font_3,font_4,font_5,font_6,font_7};
  static XftFont **ft[8] = {&fst_0,&fst_1,&fst_2,&fst_3,&fst_4,&fst_5,&fst_6,&fst_7};
  char v[8], *e, dir[80]; int i;
  if (!added) {
    instdir_(dir,60);
    for (i = 60; i > 0 && dir[i-1] == ' '; i--);
    strcpy(dir+i,"/lib/fonts");
    FcConfigAppFontAddDir(NULL,(FcChar8 *) dir);
    added = 1;
  }
  for (i = 0; i < 8; i++) {
    if (*ft[i] != NULL) XftFontClose(theDisp,*ft[i]);
    if (b_fst[i] != NULL) XftFontClose(theDisp,b_fst[i]);
    b_fst[i] = NULL;
    sprintf(v,"EFONT_%d",i);  e = getenv(v);
    if (e != NULL && *e != '\0' && *e != ' ') snprintf(fn[i],68,"%s",e);
    else if (i < 4) sprintf(fn[i],"%s-%d",classic_fonts ? "Ubuntu Mono,Monospace" : "IBM Plex Mono,Ubuntu Mono,Monospace",i+8);
    else sprintf(fn[i],"%s-%d",classic_fonts ? "Ubuntu,Liberation Sans" : "IBM Plex Sans,Ubuntu,Liberation Sans",i+4);
#ifdef OSX
    if (i < 4 && e == NULL) sprintf(fn[i],"DejaVu Sans Mono-%d",i+7);
#endif
    if ((*ft[i] = esp_font_open(theDisp,fn[i])) == NULL) {
      sprintf(fn[i],"DejaVu Sans-%d",(i < 4) ? i+8 : i+4);
      if ((*ft[i] = esp_font_open(theDisp,fn[i])) == NULL) {
        fprintf(stderr,"display %s doesn't know font %s\n",DisplayString(theDisp),fn[i]);
        exit(1);
      }
    }
  }
}

/* Sloping line of width w with smooth edges, in the colour of theGC: each step along the longer
   side paints the pixels it touches with the part of them that is covered (8 levels).
   Returns 0, nothing drawn, for level, vertical and very short lines, dashes, inverted
   drawing or a display without the render extension: plain lines do there. */
static int smooth_line(int xa, int ya, int xb, int yb, int w)
{
  static Picture pic = None;
  static int ok = -1;
  static XRectangle q[8][512];
  int n[8], dx = abs(xb-xa), dy = abs(yb-ya), steep = (dy > dx), len = steep ? dy : dx, i, j, k, a, b, d;
  double m, h, c, v;
  XGCValues g;
  XColor q1;
  XRenderColor rc[8];
  gr_drawn = 1;
  if (dx == 0 || dy == 0 || len < 4) return 0;
  if (ok < 0) {
    XRenderPictFormat *pf = XRenderQueryExtension(theDisp,&i,&j) ? XRenderFindVisualFormat(theDisp,theVisual) : NULL;
    ok = (pf != NULL);
    if (ok) pic = XRenderCreatePicture(theDisp,win,pf,0,NULL);
  }
  if (!ok || !XGetGCValues(theDisp,theGC,GCFunction|GCForeground|GCLineStyle,&g)) return 0;
  if (g.function != GXcopy || g.line_style != LineSolid) return 0;
  for (k = 0; k < 3; k++) if (px_shift[k] < 0) return 0;
  q1.red = (unsigned short) (((g.foreground >> px_shift[0]) & 0xff)*257);
  q1.green = (unsigned short) (((g.foreground >> px_shift[1]) & 0xff)*257);
  q1.blue = (unsigned short) (((g.foreground >> px_shift[2]) & 0xff)*257);
  for (k = 0; k < 8; k++) {
    rc[k].red = (unsigned short) (q1.red*(k+1)/8);  rc[k].green = (unsigned short) (q1.green*(k+1)/8);
    rc[k].blue = (unsigned short) (q1.blue*(k+1)/8);  rc[k].alpha = (unsigned short) (65535*(k+1)/8);
    n[k] = 0;
  }
  a = steep ? ya : xa;  b = steep ? xa : ya;      /* along, across */
  d = ((steep ? yb : xb) > a) ? 1 : -1;
  m = (double) (steep ? xb-xa : yb-ya)/len;       /* across for each step along */
  h = w*sqrt(1.0 + m*m)/2.0;
  for (i = 0; i <= len; i++) {
    c = b + i*m;
    for (j = (int) floor(c-h+0.5); j <= (int) ceil(c+h-0.5); j++) {
      v = ((c+h < j+0.5) ? c+h : j+0.5) - ((c-h > j-0.5) ? c-h : j-0.5);
      k = (int) (v*8.0 + 0.5) - 1;
      if (k < 0) continue;
      if (k > 7) k = 7;
      if (n[k] == 512) { XRenderFillRectangles(theDisp,PictOpOver,pic,&rc[k],q[k],512); n[k] = 0; }
      q[k][n[k]].x = (short) (steep ? j : a+i*d);
      q[k][n[k]].y = (short) (steep ? a+i*d : j);
      q[k][n[k]].width = 1;  q[k][n[k]].height = 1;  n[k]++;
    }
  }
  for (k = 0; k < 8; k++) if (n[k] > 0) XRenderFillRectangles(theDisp,PictOpOver,pic,&rc[k],q[k],n[k]);
  return 1;
}

/* Style of the interface for the file browser (libsofd.c), which has its own connection to the
   display: scaled pixels, colours (0 background, 1 lines, 2 blue, 3 under the mouse, 4 scroll
   thumb, 5 grey text), dialog font, box with round corners. */
int ui_px(int n) { return U(n); }
unsigned long ui_colour(int k)
{
  return (k == 0) ? ui_bg : (k == 1) ? ui_line : (k == 2) ? ui_accent : (k == 3) ? ui_hover :
         (k == 4) ? ui_thumb : xft_head.pixel;
}
const char *ui_font(void)
{
  static char *fn[8] = {font_0,font_1,font_2,font_3,font_4,font_5,font_6,font_7};
  return fn[(butn_fnt >= 0 && butn_fnt < 8) ? butn_fnt : 5];
}
void ui_round(Display *d, Drawable w, GC g, int x, int y, int wd, int h, int r,
  unsigned long edge, unsigned long fill, unsigned long out)
{
  Display *sd = theDisp; Window sw = win; GC sg = theGC; box b;
  b.b_left = x;  b.b_right = x + wd - 1;  b.b_top = y;  b.b_bottom = y + h - 1;
  theDisp = d;  win = w;  theGC = g;
  round_box(b,r,edge,fill,out);
  theDisp = sd;  win = sw;  theGC = sg;
}

/* The bold version of the current font. */
static XftFont *bold_font(void)
{
  static char *fn[8] = {font_0,font_1,font_2,font_3,font_4,font_5,font_6,font_7};
  char s[100];
  int i = (int) current_font;
  if (i < 0 || i > 7) return fst;
  if (b_fst[i] == NULL) {
    snprintf(s,sizeof(s),"%s:semibold",fn[i]);
    b_fst[i] = XftFontOpenName(theDisp,0,s);
  }
  return (b_fst[i] != NULL) ? b_fst[i] : fst;
}

/* *************** Initialise display. *************** */
void jwinint_(term,msg,msglen)
long int *term;           /* terminal type from fortran  */
int msglen;         /* length of message passed from fortran */
char *msg;                /* window heading      */
{			  /* Initialize display  */
/*  unsigned long fg, bg, bd, bw, white, black; */
  int best, numvis;
  long flags;
  XEvent  event;
  XVisualInfo *vinfo, rvinfo;
  XColor ecdef;
  int argc;
  char **argv;
  XWMHints  xwmh;
  int i;               /* local string length  */
  bgstr = whitestr = blackstr = NULL;
  mono = 0;
  curstype = XC_top_left_arrow;

  theDisp = XOpenDisplay (0);
  XSetIOErrorHandler(esp_x_closed);  /* window closed: quiet exit */
/* Open the display using the $DISPLAY env variable */
  if (theDisp == NULL) {
    fprintf(stderr,"ESP-r: cannot open display %s (graphic mode needs X11; use -mode text).\n",XDisplayName(NULL));
    exit(1);
  }

/* get structure of the current visual */
theScreen = DefaultScreen(theDisp);
set_gui_scale(theDisp);

// stuff like theVisual, defaultVis, dispDEEP might need to happen
// after call to XCreateSimpleWindow
theVisual = XDefaultVisual(theDisp, theScreen);
defaultVis = (XVisualIDFromVisual(theVisual) ==
       XVisualIDFromVisual(DefaultVisual(theDisp,DefaultScreen(theDisp))));
// fprintf(stderr,"defaultVis is %d \n",defaultVis);

dispDEEP  = DisplayPlanes(theDisp,theScreen);
// fprintf(stderr,"dispDEEP is %d \n",dispDEEP);
mdepth = (long int) dispDEEP;

theCmap   = DefaultColormap(theDisp, theScreen);
rootW     = RootWindow(theDisp,theScreen);

/* colours for Xft rendering */
render_color.red = 0; render_color.green =0; render_color.blue = 0; render_color.alpha = 0xffff;;

XftColorAllocValue (theDisp,
                    DefaultVisual(theDisp, theScreen),
                    DefaultColormap(theDisp, theScreen),
                    &render_color,&xft_color);

/* Load initial fonts */
classic_fonts = settings_is("fonts","classic");
load_fonts();

/* Debug */
/*
fprintf(stderr,"startup: fonts are %s %s %s %s %s %s %s %s\n",font_0,font_1,font_2,font_3,font_4,font_5,font_6,font_7);
*/

ftdraw = XftDrawCreate(theDisp,win,theVisual,theCmap);  /* for Xft fonts */

/* set colours for the border, background and forground */
bd = WhitePixel(theDisp,theScreen);

/* init default colors (as used in Xv (RGB values as hex)) */
bgstr="#B2C0DC"; /* 198|213|226 */


/* from xv initial setup of colour data */
best = -1;
rvinfo.class  = TrueColor;
rvinfo.screen = theScreen;
flags = VisualClassMask | VisualScreenMask;

vinfo = XGetVisualInfo(theDisp, flags, &rvinfo, &numvis);
if (vinfo) {     /* look for a TrueColor, 24-bit or more (pref 24) */
  for (i=0, best = -1; i<numvis; i++) {
    if (vinfo[i].depth == 24) best = i;
    else if (vinfo[i].depth>24 && best<0) best = i;
  }
}

if (best == -1) {   /* look for a DirectColor, pref 24-bit */
  rvinfo.class = DirectColor;
  if (vinfo) XFree((char *) vinfo);
  vinfo = XGetVisualInfo(theDisp, flags, &rvinfo, &numvis);
  if (vinfo) {
    for (i=0, best = -1; i<numvis; i++) {
      if (vinfo[i].depth == 24) best = i;
      else if (vinfo[i].depth>24 && best<0) best = i;
    }
  }
}

if (vinfo) XFree((char *) vinfo);

/* create cursors as in xv */
  arrow_cursor = XCreateFontCursor(theDisp,(unsigned int) curstype);
  cross_cursor = XCreateFontCursor(theDisp,XC_crosshair);
  zoom_cursor  = XCreateFontCursor(theDisp,XC_pencil); /* XC_center_ptr */
  wait_cursor = XCreateFontCursor(theDisp,XC_watch);
  cur_cursor = -1;

  { /* create inviso cursor */
    Pixmap      pix;
    static char bits[] = {0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};
    XColor      cfg;

    cfg.red = cfg.green = cfg.blue = 0;
    pix = XCreateBitmapFromData(theDisp, rootW, bits, 8, 8);
    inviso = XCreatePixmapCursor(theDisp, pix, pix, &cfg, &cfg, 0,0);
    XFreePixmap(theDisp, pix);
  }

  /* set up white,black colors */
  if (defaultVis) {
    white = WhitePixel(theDisp,theScreen);
    render_color.red = 65535; render_color.green =65535; render_color.blue = 65535; render_color.alpha = 0xffff;
    XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_white);
    black = BlackPixel(theDisp,theScreen);
    render_color.red = 0; render_color.green =0; render_color.blue = 0; render_color.alpha = 0xffff;
    XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_black);
  }
  else {  /* also ensure there is an equivalent XftColor */
    ecdef.flags = DoRed | DoGreen | DoBlue;
    ecdef.red = ecdef.green = ecdef.blue = 0xffff;
    if (XAllocColor(theDisp, theCmap, &ecdef)) {
      white = ecdef.pixel;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_white);
    } else {
      white = 0xffffffff;    /* probably evil... */
    }
    ecdef.red = ecdef.green = ecdef.blue = 0x0000;
    if (XAllocColor(theDisp, theCmap, &ecdef)) {
      black = ecdef.pixel;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_black);
    } else {
      black = 0x00000000;    /* probably evil... */
    }
  }

  /* set up fg,bg colors */
  fg = black;   bg = white;
  if (bgstr && XParseColor(theDisp, theCmap, bgstr, &ecdef) && XAllocColor(theDisp, theCmap, &ecdef)) {
      bg = ecdef.pixel;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_bg);
  }

/* set interface grey colours using *gintstr[] (rgg.txt names = reflectance) */
  if (dispDEEP > 1) {   /* only if a reasonable display */
    if (XParseColor(theDisp,theCmap,gintstr[0],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
      gmenuhl = ecdef.pixel; ngr=ngr+1;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_gmenuhl);
    } else {
      fprintf(stderr,"Problem colour %s\n",gintstr[0]);
      if (XParseColor(theDisp,theCmap,gintstr[6],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
        gmenuhl = ecdef.pixel; ngr=ngr+1; } else { gmenuhl = white; ngr=ngr+1; }
    }
    if (XParseColor(theDisp,theCmap,gintstr[1],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
      gmodbg = ecdef.pixel; ngr=ngr+1;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_gmodbg);
    } else {
      fprintf(stderr,"Problem colour %s\n",gintstr[1]);
      if (XParseColor(theDisp,theCmap,gintstr[7],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
        gmodbg = ecdef.pixel; ngr=ngr+1; } else { gmodbg = gmenuhl; ngr=ngr+1; }
    }
    if (XParseColor(theDisp,theCmap,gintstr[2],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
      gpopfr = ecdef.pixel; ngr=ngr+1;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_gpopfr);
    } else {
      fprintf(stderr,"Problem colour %s\n",gintstr[2]);
      if (XParseColor(theDisp,theCmap,gintstr[8],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
        gpopfr = ecdef.pixel; ngr=ngr+1; } else { gpopfr = gmodbg; ngr=ngr+1; }
    }
    if (XParseColor(theDisp,theCmap,gintstr[3],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
      gfeedfr = ecdef.pixel; ngr=ngr+1;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_gfeedfr);
    } else {
      fprintf(stderr,"Problem colour %s\n",gintstr[3]);
      if (XParseColor(theDisp,theCmap,gintstr[9],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
        gfeedfr = ecdef.pixel; ngr=ngr+1; } else { gfeedfr = gpopfr; ngr=ngr+1; }
    }
    if (XParseColor(theDisp,theCmap,gintstr[4],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
      ginvert = ecdef.pixel; ngr=ngr+1;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_ginvert);
    } else {
      fprintf(stderr,"Problem colour %s\n",gintstr[4]);
      if (XParseColor(theDisp,theCmap,gintstr[10],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
        ginvert = ecdef.pixel; ngr=ngr+1; } else {  ginvert = black; ngr=ngr+1; }
    }
    if (XParseColor(theDisp,theCmap,gintstr[5],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
      grey50 = ecdef.pixel; ngr=ngr+1;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_grey50);
    } else {
      fprintf(stderr,"Problem colour %s\n",gintstr[5]);
      if (XParseColor(theDisp,theCmap,gintstr[11],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
        grey50 = ecdef.pixel; ngr=ngr+1; } else {  grey50 = black; ngr=ngr+1; }
    }
    if (XParseColor(theDisp,theCmap,gintstr[12],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
      grey43 = ecdef.pixel; ngr=ngr+1;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_grey43);
    } else {
      fprintf(stderr,"Problem colour %s\n",gintstr[12]);
      if (XParseColor(theDisp,theCmap,gintstr[11],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
        grey43 = ecdef.pixel; ngr=ngr+1; } else {  grey43 = black; ngr=ngr+1; }
    }
    ngr=ngr+2;	/* include black (ngr-1) and white (ngr) */
  }
/*  fprintf(stderr,"greys ngr %ld\n",ngr); */
  infofg = fg;  infobg = bg;
  ui_colours();

  /* if '-mono' not forced, determine if we're on a grey or color monitor */
  if (!mono) {
    if (theVisual->class == StaticGray || theVisual->class == GrayScale)
      mono = 1;
  }
  if(mono == 1) fprintf(stderr,"using monochrome mode %d \n",mono);

/* set border width and gap between text and edge */
bw = 2;

/* position and size, scaled for high-resolution screens and kept on screen */
layout_read();
xsh.flags = (PPosition | PSize | PMinSize);
xsh.height = (int)((lay_h > 0 ? lay_h : START_HEIGHT)*gui_scale);
xsh.width = (int)((lay_w > 0 ? lay_w : START_WIDTH*4/3)*gui_scale);
xsh.min_width = (int)(MIN_WIDTH*gui_scale);  xsh.min_height = (int)(MIN_HEIGHT*gui_scale);
if (xsh.min_width > DisplayWidth(theDisp,theScreen)-20) xsh.min_width = DisplayWidth(theDisp,theScreen)-20;
if (xsh.min_height > DisplayHeight(theDisp,theScreen)-60) xsh.min_height = DisplayHeight(theDisp,theScreen)-60;
if (xsh.height < xsh.min_height) xsh.height = xsh.min_height;
if (xsh.width < xsh.min_width) xsh.width = xsh.min_width;
if (xsh.height > DisplayHeight(theDisp,theScreen)-60) xsh.height = DisplayHeight(theDisp,theScreen)-60;
if (xsh.width > DisplayWidth(theDisp,theScreen)-20) xsh.width = DisplayWidth(theDisp,theScreen)-20;
xrt_width = xsh.width; xrt_height = xsh.height;  /* remember */
xsh.x = START_ULX;
xsh.y = START_ULY;
if (xsh.x + xsh.width > DisplayWidth(theDisp,theScreen)-10) xsh.x = DisplayWidth(theDisp,theScreen)-10-xsh.width;
if (xsh.y + xsh.height > DisplayHeight(theDisp,theScreen)-40) xsh.y = DisplayHeight(theDisp,theScreen)-40-xsh.height;
if (xsh.x < 0) xsh.x = 0;
if (xsh.y < 0) xsh.y = 0;

/* create window */
  win = XCreateSimpleWindow(theDisp,DefaultRootWindow(theDisp),xsh.x,xsh.y,(unsigned int)xsh.width,(unsigned int)xsh.height,0,bd,ui_bg);

  { XSetWindowAttributes a;           /* keep what is under other windows (no compositor) */
    a.backing_store = WhenMapped;
    XChangeWindowAttributes(theDisp,win,CWBackingStore,&a); }
  round_window();
  atexit(layout_save);
  XSetErrorHandler(esp_x_error);

  esp_icon(theDisp,win);

/* standard properties for the window manager */
  argv = NULL; argc = 0;
  XSetStandardProperties(theDisp,win,msg,msg,None,0,argc,&xsh);

/* structure for X window */
  xwmh.input = True;
  xwmh.initial_state = NormalState;
  xwmh.flags = (InputHint | StateHint);

  XSetWMHints(theDisp, win, &xwmh);

/* point window colourmap to the default colourmap */
  xswa.colormap = DefaultColormap(theDisp,theScreen);
  xswa.bit_gravity = NorthWestGravity;
  XChangeWindowAttributes(theDisp,win, (CWColormap | CWBitGravity), &xswa);

/* create the GC */
  gcv.foreground = fg;
  gcv.background = ui_bg;
  theGC = XCreateGC(theDisp,win, (GCForeground | GCBackground), &gcv);

/* event types */
  XSelectInput(theDisp,win, ExposureMask | ButtonPressMask | ButtonReleaseMask | KeyPressMask | PointerMotionMask | StructureNotifyMask | VisibilityChangeMask);

/* map window to make it visible */
  XMapWindow(theDisp,win);
  XWindowEvent (theDisp, win, ExposureMask | ButtonPressMask | KeyPressMask, &event);

  ipset(IPON); /* allow keyboard and mouse input */

  winclr_(); /* clear the root window */

  pause_len = 1000;  /* inital pause loop length */
  ter = (int) *term;        /* remember initial terminal type */
  child_ter = (int) *term;  /* set initial child process initial terminal type */

/* initial clear of help display list */
  for ( i = 0; i < HELP_LIST_LEN-1; i++ ) {
    strncpy(help_list[i],
      "                                                                        ",72);
  }
/* initial clear of edisp lines list */
  for ( i = 0; i < EDISP_LIST_LEN-1; i++ ) {
    strncpy(edisp_list[i],
    "                                                                                   ",82);
  }
/* initial clear of menu lines list and item type string */
  for ( i = 0; i < MENU_LIST_LEN-1; i++ ) {
    strncpy(m_list[i],
    "                                                                                   ",82);
  }
  strncpy(mtype_list,"                                        ",40);
/* initial clear of box choice lines list */
  for ( i = 0; i < 10; i++ ) {
    strncpy(choice_list[i],
    "                                         ",41);
  }

/* initial clear of proforma editing and display lists */
  for ( i = 0; i < PROFMA_LEN-1; i++ ) {
    strncpy(edit_list[i],
      "                                                                        ",72);
    strncpy(display_list[i],
    "                                                                                   ",82);
  }

/* clear event stack of initial visibility and configure events */
  if(XPending(theDisp) > 0) {
/* debug   fprintf(stderr,"winint: events remaining %d\n",XPending(theDisp));  */
    while ( XPending(theDisp) > 0) {
      XNextEvent (theDisp,&event);	/* flush events */
    }
  }
  XUndefineCursor(theDisp,win);  XDefineCursor(theDisp,win,arrow_cursor); /* turn on arrow cursor */
  return;
 }

/* ********* colour scale (50 or 25 steps) ******* */
void setcscale_() {
  int ic,ih;
  XColor ecdef;
/* assign colour scale to cscale (hex) array. */
  for (ic=0; ic<49; ic++) {
    if (XParseColor(theDisp,theCmap,cscalestr[ic],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
        cscale[ic] = ecdef.pixel; ncscale=ncscale+1;
        render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
        XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_cscale[ic]);
    } else {
/*     fprintf(stderr,"Unable to create colour %s\n",cscalestr[ic]); */
     cscale[ic] = 0;
    }
  }
/* Some colours not allocated attempt half of the colours. Begin by freeing initial allocated set. */
  if ( ncscale <= 45 ) {
    for (ic=0; ic<ncscale; ic++) {
      if( cscale[ic] >= 1 ) XFreeColors(theDisp,theCmap,&cscale[ic],1,0L);
    }
    fprintf(stderr,"Trying reduced colour set\n");
    ncscale = 0;
    ih = -1;
    for (ic=0; ic<24; ic++) {
      ih = ih + 2;
      if (XParseColor(theDisp,theCmap,cscalestr[ih],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
         cscale[ic] = ecdef.pixel; ncscale=ncscale+1;
         render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
         XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_cscale[ic]);
      } else {
/* debug fprintf(stderr,"Unable to create colour %s\n",cscalestr[ic]);  */
         cscale[ic] = 0;
      }
    }
  }
  return;
}

/* ********* clear colour scale (50 or 25 steps) ******* */
void clrcscale_() {
  int ic;
  for (ic=0; ic<ncscale; ic++) {
    if( cscale[ic] >= 1 ) XFreeColors(theDisp,theCmap,&cscale[ic],1,0L);
  }
  ncscale = 0;
  return;
}

/* ********* grey scale (84 or 42 steps) ******* */
void setgscale_() {
  int ic,ih;
  XColor ecdef;
/* assign grey scale to gscale (hex) array. */
  for (ic=0; ic<84; ic++) {
    if (XParseColor(theDisp,theCmap,gscalestr[ic],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
        gscale[ic] = ecdef.pixel;
        render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
        XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_gscale[ic]);
        ngscale=ngscale+1;
    } else {
/* debug fprintf(stderr,"Unable to create colour %s\n",gscalestr[ic]); */
     gscale[ic] = 0;
    }
  }
/* Some colours not allocated attempt half of the colours. Begin by freeing initial allocated set. */
/* debug fprintf(stderr,"Created greys %ld\n",ngscale); */
  if ( ngscale <= 83 ) {
    for (ic=0; ic<ngscale; ic++) {
      if( gscale[ic] >= 1 ) XFreeColors(theDisp,theCmap,&gscale[ic],1,0L);
    }
    fprintf(stderr,"Trying reduced grey set\n");
    ngscale = 0;
    ih = -1;
    for (ic=0; ic<40; ic++) {
      ih = ih + 2;
      if (XParseColor(theDisp,theCmap,gscalestr[ih],&ecdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
         gscale[ic] = ecdef.pixel;
         render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
         XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_gscale[ic]);
         ngscale=ngscale+1;
      } else {
/* debug fprintf(stderr,"Unable to create colour %s\n",gscalestr[ic]); */
         gscale[ic] = 0;
      }
    }
  }
  return;
}

/* Font for graph axes (0-7 as winfnt), -1 to follow the dialog font. */
void setaxisfnt_(long int *n)
{
  axis_fnt = *n;
  if (axis_fnt < -1 || axis_fnt > 7) axis_fnt = -1;
  return;
}

/* ********* clear grey scale (27 or 12 steps) ******* */
void clrgscale_() {
  int ic;
  for (ic=0; ic<ngscale; ic++) {
    if( gscale[ic] >= 1 ) XFreeColors(theDisp,theCmap,&gscale[ic],1,0L);
  }
  ngscale = 0;
  return;
}

/* ********* zone colour scale (81 steps) ******* */
void setzscale_() {
  int ic;
  XColor ecdef, sdef;
/* assign colours (zscale names) for zone graphing. */
  for (ic=0; ic<99; ic++) {
    XParseColor(theDisp,theCmap,zscalestr[ic],&ecdef);
//    fprintf(stderr,"zscale XParseColor %d %d %d %d\n",ic,ecdef.red,ecdef.green,ecdef.blue);
    if (XLookupColor(theDisp,theCmap,zscalestr[ic],&ecdef,&sdef) && XAllocColor(theDisp,theCmap,&ecdef)) {
      zscale[ic] = ecdef.pixel;
      render_color.red = ecdef.red; render_color.green =ecdef.green; render_color.blue = ecdef.blue; render_color.alpha = 0xffff;
      XftColorAllocValue (theDisp,theVisual,theCmap,&render_color,&xft_zscale[ic]);
      izc = izc + 1;
//      fprintf(stderr,"zscale %d %d %d %d\n",ic,ecdef.red,ecdef.green,ecdef.blue);
    } else {
      fprintf(stderr,"Unable to create colour %s\n",zscalestr[ic]);
      if ( ngscale >= ic && gscale[ic] >= 1 ) {
        zscale[ic] = gscale[ic];
      } else {
        zscale[ic] = black;
      }
      izc = izc + 1;
    }
  }
  // debug fprintf(stderr,"z colours %ld\n",izc);
  return;
}

/* notify fortran of monitor depth and nb interface greys, steps in colour scale, greyscale
   and zone scale */
void foundcolour_(md,nic,ncs,ngs,nzc)
  long int *md,*nic,*ncs,*ngs,*nzc;
{
  *md = mdepth;
  *nic = ngr;
  *ncs = ncscale;
  *ngs = ngscale;
  *nzc = izc;
  return;
}

/* ********** Set forground colour ************* */
/* action "g" grey scale index 0 >= n <= ngscale */
/* action "z" zone index 0 >= n <= izc */
/* action "c" colour scale index  0 >= n <= ncscale */
/* action "i" interface greys index  0 >= n <= ngr */
/* action "-" resets the forground to standard fg colour */
void winscl_(act,n)
char *act;  /* single character passed */
long int *n;
{
 int ic;
 ic = (int) *n;
/* sets the current forground colour n depending on which active colour set being used */
  if(*act == 'g') {
     if (ic >= 0 && ic <= ngscale ) {
       XSetForeground(theDisp,theGC,gscale[ic]);
     } else {
       XSetForeground(theDisp,theGC,fg);
     }
  } else if(*act == 'z') {
     if (ic >= 0 && ic <= izc ) {
       XSetForeground(theDisp,theGC,zscale[ic]);
     } else {
       XSetForeground(theDisp,theGC,fg);
     }
  } else if(*act == 'c') {
     if (ic >= 0 && ic <= ncscale ) {
       XSetForeground(theDisp,theGC,cscale[ic]);
     } else {
       XSetForeground(theDisp,theGC,fg);
     }
  } else if(*act == 'i') {
     if (ic >= 0 && ic <= ngr ) {	/* including black and white */
       if (ic == 0) XSetForeground(theDisp,theGC,gmenuhl);
       if (ic == 1) XSetForeground(theDisp,theGC,gmodbg);
       if (ic == 2) XSetForeground(theDisp,theGC,gpopfr);
       if (ic == 3) XSetForeground(theDisp,theGC,gfeedfr);
       if (ic == 4) XSetForeground(theDisp,theGC,ginvert);
       if (ic == 5) XSetForeground(theDisp,theGC,grey50);
       if (ic == 6) XSetForeground(theDisp,theGC,grey43);
       if (ic == 7) XSetForeground(theDisp,theGC,black);
       if (ic == 8) XSetForeground(theDisp,theGC,white);
     } else {
       XSetForeground(theDisp,theGC,fg);
     }
  } else if(*act == '-') {
     XSetForeground(theDisp,theGC,fg);
     XSetBackground(theDisp,theGC,bg);
  }
  return;
}

/* ********** Enquire about forground colour ************* */
/* action "g" grey scale index 0 >= n <= ngscale */
/* action "z" zone index 0 >= n <= izc */
/* action "c" colour scale index  0 >= n <= ncscale */
/* action "i" interface greys index  0 >= n <= ngr */
/* action "-" resets the forground to standard fg colour */
void winenqcl_(act,n,xcolid)
char *act;  /* single character passed */
long int *n;	/* index as in winscl_ */
long int *xcolid;	/* index of colour used by X */
{
 int ic;
 ic = (int) *n;
/* sets the current forground colour n depending on which active colour set being used */
  if(*act == 'g') {
     if (ic >= 0 && ic <= ngscale ) {
       *xcolid = (long int)gscale[ic];
     } else {
       *xcolid = (long int)fg;
     }
  } else if(*act == 'z') {
     if (ic >= 0 && ic <= izc ) {
       *xcolid = (long int)zscale[ic];
     } else {
       *xcolid = (long int)fg;
     }
  } else if(*act == 'c') {
     if (ic >= 0 && ic <= ncscale ) {
       *xcolid = (long int)cscale[ic];
     } else {
       *xcolid = (long int)fg;
     }
  } else if(*act == 'i') {
     if (ic >= 0 && ic <= ngr ) {	/* including black and white */
       if (ic == 0) *xcolid = (long int)gmenuhl;
       if (ic == 1) *xcolid = (long int)gmodbg;
       if (ic == 2) *xcolid = (long int)gpopfr;
       if (ic == 3) *xcolid = (long int)gfeedfr;
       if (ic == 4) *xcolid = (long int)ginvert;
       if (ic == 5) *xcolid = (long int)grey50;
       if (ic == 6) *xcolid = (long int)black;
       if (ic == 7) *xcolid = (long int)white;
     } else {
       *xcolid = (long int)fg;
     }
  } else if(*act == '-') {
     *xcolid = (long int)fg;
  }
  return;
}

/* *************** set fonts for common display tasks ************ */
/* Pass font preferences from fortran. ifs for buttons and graphs,
 * itfs for text feedback and dialog, imfs for command menus
 */
static int fonts_set = 0;         /* 1: set for the first time, with the sizes saved by the user */
void userfonts_(ifs,itfs,imfs)
long int *ifs,*itfs,*imfs;
{
 if (fonts_set == 0) {
   int *b = (int *) ifs, *t = (int *) itfs, *m = (int *) imfs;   /* fortran integers have 4 bytes */
   d_butn_fnt = *b;  d_disp_fnt = *t;  d_menu_fnt = *m;
   *b = (int) settings_get_font("font_buttons",*b);
   *t = (int) settings_get_font("font_text",*t);
   *m = (int) settings_get_font("font_menu",*m);
   fonts_set = 1;
 }
 butn_fnt = (int) *ifs;	/* remember the button and graph text font size */
 disp_fnt = (int) *itfs;	/* dialogue and text feedback  */
 menu_fnt = (int) *imfs;	/* prefered menu font */
 return;
}

/* *************** set default fonts for current application ******** */
/* Pass default font preferences from fortran. ifs for buttons and graphs,
 * itfs for text feedback and dialog, imfs for command menus
 */
void defaultfonts_(ifsd,itfsd,imfsd)
long int *ifsd,*itfsd,*imfsd;
{
 if (fonts_set == 1) { fonts_set = 2; return; }   /* at start: noted in userfonts, before the saved sizes */
 d_butn_fnt = (int) *ifsd;	/* remember the button and graph text font size */
 d_disp_fnt = (int) *itfsd;	/* dialogue and text feedback  */
 d_menu_fnt = (int) *imfsd;	/* prefered menu font */
 return;
}


/* *************** Release display. *************** */
void winfin_()
{
  ipset(IPOFF);
/* << this might also be the place to free any loaded fonts >> */
  return;
}

/* **************  Erase whole screen. ************* */
void winclr_()
{
  XClearWindow(theDisp,win);
  gr_drawn = 0;  north_on = 0;
  return;
}

/* ********** Define colour *********** */
void windcl_(n,ir,ig,ib)
int *n, *ir, *ig, *ib;
{
/* this routine should define the color n to RBG value ir,ig,ib */
  int def;
  def = (*ir << 16) | (*ig << 8) | *ib ;
  /* do something with def equiv to ww copack(def,*n,COSET); */
  return;
}

/*
 * copy from box to a Pixmap, assumes that the box and the Pixmap
 * are the same width & height
 */
void box_to_pix(from,frombox,to,tw,th) Pixmap *from, *to; box frombox; int tw,th; {
  int fromx,fromy,fromh,fromw,height,width;

  fromx = frombox.b_left; fromy = frombox.b_top;
  fromh = HEIGHT(frombox); fromw = WIDTH(frombox);
  height = th;
  width = tw;
  if(fromw>=width && fromh>=height){
    XCopyArea(theDisp,win,(Pixmap)to,theGC,fromx,fromy,(unsigned int)width,(unsigned int)height,0,0);
  } else {
    XSetTile(theDisp,theGC,(Pixmap)from);
    XSetFillStyle(theDisp,theGC,FillTiled);
    XFillRectangle(theDisp,(Pixmap)to,theGC,0,0,(unsigned int)fromw,(unsigned int)fromh);
  }
  return;
}

/*
 * copy from Pixmap to a box location, assumes that the box and the Pixmap
 * are the same width & height
 */
void pix_to_box(from,fw,fh,tobox,to) Pixmap *from, *to; box tobox; int fw, fh; {
  int th,tw;

  th = HEIGHT(tobox); tw = WIDTH(tobox);
  if(fw>=tw && fh>=th){
    XCopyArea(theDisp,(Pixmap)from,(Pixmap)to,theGC,0,0,(unsigned int)fw,(unsigned int)fh,tobox.b_left,tobox.b_top);
  } else {
    XSetTile(theDisp,theGC,(Pixmap)from);
    XSetFillStyle(theDisp,theGC,FillTiled);
    XFillRectangle(theDisp,(Pixmap)to,theGC,tobox.b_left,tobox.b_top,(unsigned int)tw,(unsigned int)th);
  }
  return;
}

/* ********* Loads an xbitmap file into the pixmap exbit and displays
   in the 3dviewing image area. itime is the number of miliseconds
   that bitmap should be displayed. To make persistent use itime =0
   lix is pixel offset from left of graphic display area and liy is
   ?? offset from ?? of display area. */
void winlod_(name,itime,lix,liy,len)
char *name;
long int *lix, *liy, *itime;
int len;
{
 Pixmap exbit,logobit,underit; /* bitmap from data, pixmap of logo, area under */
 long int iupx,iupy;
 box gmenubx;
 int ilen,x_hot,y_hot,result,persist;
 unsigned int iwidth,iheight;
 char name2[80];
 FILE *bf;

 iupx = *lix; iupy = *liy; persist = (int) *itime;
/*
 * Terminate at fortran length, find actual string length and then reterminate.
 */
  f_to_c_l(name,&len,&ilen); strncpy(name2,name,(unsigned int)ilen); name2[ilen]='\0';
  if ((bf = fopen(name2,"r"))==NULL) {
    fprintf(stderr,"could not open bitmap file %s\n",name2);
    fclose(bf);
    return;
  }
/* Fill bitmap exbit from data file, make pixmap for under area and to hold transformed exbit data (logobit) */
/* Use XCopyPlane to transform exbit to logobit (seems to be required) */
 result = XReadBitmapFile(theDisp,(Pixmap)win,name2,&iwidth,&iheight,&exbit,&x_hot,&y_hot);
// fprintf(stderr,"result of XReadBitmapFile %d %d %d %ld %ld %d\n",result,iwidth,iheight,iupx,iupy,persist);
 if (result == BitmapFileInvalid) fprintf(stderr,"bitmap file %s invalid\n",name2);
 else if (result == BitmapOpenFailed) fprintf(stderr,"bitmap file %s cannot be opened\n",name2);
 else if (result == BitmapNoMemory) fprintf(stderr,"not enough bitmap memory\n");
 else if (result == BitmapSuccess) {
   underit = XCreatePixmap(theDisp,win,iwidth,iheight,dispDEEP);
   logobit = XCreatePixmap(theDisp,win,iwidth,iheight,dispDEEP);
   XCopyPlane(theDisp,(Pixmap)exbit,(Pixmap)logobit,theGC,0,0,iwidth,iheight,0,0,(unsigned long) 1);
   if ((iupy - (int) iheight) <= 0) {
     gmenubx.b_top = 10; gmenubx.b_bottom= 10 + (int) iheight;
   } else {
     gmenubx.b_top = (int) iupy - (int) iheight; gmenubx.b_bottom= (int) iupy;
   }
   gmenubx.b_left  = (int) iupx;  gmenubx.b_right = (int) iupx + iwidth;
/* Save area of gmenubx to underit then copy logbit to gmenubx area and flush display */
   box_to_pix((Pixmap)win,gmenubx,(Pixmap)underit,(int) iwidth,(int) iheight);
   XFlush(theDisp); /* force drawing  */
   XCopyArea(theDisp,(Pixmap)logobit,(Pixmap)win,theGC,0,0,iwidth,iheight,gmenubx.b_left,gmenubx.b_top);
   XFlush(theDisp); /* force drawing  */
   if(persist >= 10) {
     Timer(persist);
/* Copy saved underit back to gmenubx area, force drawing and then clear the bitmaps */
     XCopyArea(theDisp,(Pixmap)underit,(Pixmap)win,theGC,0,0,iwidth,iheight,gmenubx.b_left,gmenubx.b_top);
     XFlush(theDisp);
   }
   XFreePixmap(theDisp, underit);
   XFreePixmap(theDisp, exbit);
   XFreePixmap(theDisp, logobit);
 }
 return;
}

/* ********* Loads some or all of an xbitmap file into the pixmap
   exbit and displays it in the 3dviewing image area. lreqx is the
   start x pixel in the file bitmap, lreqy is the start y pixel in
   the file bitmap, lreqwidth is the width of pixels to take from the
   file, lreqheight is the height pixels to take from the file.
   lix is pixel offset from left of graphic display area and liy is
   vertical offset from the top of display area. */

/* If the bitmap is displayed then the following data is returned
   to the calling function: boxulx,boxuly,boxlrx,boxlry with are
   the pixel coordinates of the upper left and lower right corners. */

/* note that this call does not restore the image under the bitmap. */
void winlodpart_(name,lreqx,lreqy,lreqwidth,lreqheight,lix,liy,boxulx,boxuly,boxlrx,boxlry,lc,len)
char *name;
long int *lreqx, *lreqy, *lreqwidth, *lreqheight, *lix, *liy;
long int *boxulx, *boxuly, *boxlrx, *boxlry;
long int *lc;  /* interface grey level */
int len;
{
 Pixmap exbit,logobit,underit; /* bitmap from data, pixmap of logo, area under */
 long int ilreqx,ilreqy,ilreqwidth,ilreqheight;
 long int iupx,iupy,ic;
 box gmenubx;
 int ilen,x_hot,y_hot,result;
 unsigned int iwidth,iheight;
 char name2[80];
 FILE *bf;
 ilreqx=*lreqx; ilreqy=*lreqy; ilreqwidth=*lreqwidth; ilreqheight=*lreqheight;
 iupx = *lix; iupy = *liy; ic=*lc;
/*
 * Terminate at fortran length, find actual string length and then reterminate.
 */
  f_to_c_l(name,&len,&ilen); strncpy(name2,name,(unsigned int)ilen); name2[ilen]='\0';
  if ((bf = fopen(name2,"r"))==NULL) {
    fprintf(stderr,"could not open bitmap file %s\n",name2);
    fclose(bf);
    return;
  }
/* Fill bitmap exbit from data file, make pixmap for under area and to hold transformed exbit data (logobit) */
/* Use XCopyPlane to transform exbit to logobit (seems to be required) */
 result = XReadBitmapFile(theDisp,(Pixmap)win,name2,&iwidth,&iheight,&exbit,&x_hot,&y_hot);
 // fprintf(stderr,"result of XReadBitmapFile %d %u %u %ld %ld\n",result,iwidth,iheight,iupx,iupy);

 XSetForeground(theDisp,theGC,black);
 if (ic == 5) XSetForeground(theDisp,theGC,grey50);
 if (ic == 6) XSetForeground(theDisp,theGC,grey43);
 if (ic == 7) XSetForeground(theDisp,theGC,black);
 if (ic == 8) XSetForeground(theDisp,theGC,white);
 XSetBackground(theDisp,theGC,white);

/* there are several permutations of sizes of bitmap and copy origin and
   sizes of the saved area pixmap and destination origin that need to be
   sorted out.... */
/* if bitmap is smaller than region requested use bitmap size */
 if(iwidth < (unsigned int)ilreqwidth) ilreqwidth = (long int)iwidth;
 if(iheight < (unsigned int)ilreqheight) ilreqheight = (long int)iheight;

 // fprintf(stderr,"get region is %ld %ld %ld %ld\n",ilreqx,ilreqy,ilreqwidth,ilreqheight);
 if (result == BitmapFileInvalid) fprintf(stderr,"bitmap file %s invalid\n",name2);
 else if (result == BitmapOpenFailed) fprintf(stderr,"bitmap file %s cannot be opened\n",name2);
 else if (result == BitmapNoMemory) fprintf(stderr,"not enough bitmap memory\n");
 else if (result == BitmapSuccess) {
   underit = XCreatePixmap(theDisp,win,(unsigned int)ilreqwidth,(unsigned int)ilreqheight,dispDEEP);
   logobit = XCreatePixmap(theDisp,win,(unsigned int)ilreqwidth,(unsigned int)ilreqheight,dispDEEP);
   XCopyPlane(theDisp,(Pixmap)exbit,(Pixmap)logobit,theGC,(int)ilreqx,(int)ilreqy,(unsigned int)ilreqwidth,(unsigned int)ilreqheight,0,0,(unsigned long) 1);
   if ((iupy - (int) ilreqheight) <= 0) {
     gmenubx.b_top = 15; gmenubx.b_bottom= 15 + (int) ilreqheight;
   } else {
     gmenubx.b_top = (int) iupy - (int) ilreqheight; gmenubx.b_bottom= (int) iupy;
   }
   gmenubx.b_left  = (int) iupx;  gmenubx.b_right = (int) iupx + ilreqwidth;

/* Save area of gmenubx to underit then copy logbit to gmenubx area and flush display */
   box_to_pix((Pixmap)win,gmenubx,(Pixmap)underit,(int) ilreqwidth,(int) ilreqheight);
   XFlush(theDisp); /* force drawing  */
   XCopyArea(theDisp,(Pixmap)logobit,(Pixmap)win,theGC,0,0,(unsigned int)ilreqwidth,(unsigned int)ilreqheight,gmenubx.b_left,gmenubx.b_top);
   XFlush(theDisp); /* force drawing  */
   XFreePixmap(theDisp, underit);
   XFreePixmap(theDisp, exbit);
   XFreePixmap(theDisp, logobit);

/* return information on pixel corners of the bitmap on the screen */
  *boxulx=gmenubx.b_left; *boxuly=gmenubx.b_top;
  *boxlrx=gmenubx.b_left + ilreqwidth; *boxlry=gmenubx.b_top +ilreqheight;
 }
 fclose(bf);
 return;
}

/* ********* Checks loading some or all of an xbitmap file without
   displaying it. lreqx is the start x pixel in the file bitmap,
   lreqy is the start y pixel in the file bitmap, lreqwidth is the
   width of pixels to take from the file, lreqheight is the height
   pixels to take from the file.
   lix is pixel offset from left of graphic display area and liy is
   vertical offset from the top of display area. */

/* The following data is returned to the calling function: boxulx,boxuly,boxlrx,boxlry with are
   the pixel coordinates of the upper left and lower right corners. */

/* note that this call does not restore the image under the bitmap. */
void checklodpart_(name,lreqx,lreqy,lreqwidth,lreqheight,lix,liy,boxulx,boxuly,boxlrx,boxlry,len)
char *name;
long int *lreqx, *lreqy, *lreqwidth, *lreqheight, *lix, *liy;
long int *boxulx, *boxuly, *boxlrx, *boxlry;
int len;
{
 Pixmap exbit; /* bitmap from data file */
 long int ilreqx,ilreqy,ilreqwidth,ilreqheight;
 long int iupx,iupy;
 box gmenubx;
 int ilen,in,x_hot,y_hot,result;
 unsigned int iwidth,iheight;
 char name2[80];
 FILE *bf;
 ilreqx=*lreqx; ilreqy=*lreqy; ilreqwidth=*lreqwidth; ilreqheight=*lreqheight;
 iupx = *lix; iupy = *liy;
/*
 * Terminate at fortran length, find actual string length and then reterminate.
 */
  f_to_c_l(name,&len,&ilen); strncpy(name2,name,(unsigned int)ilen); name2[ilen]='\0';
  if ((bf = fopen(name2,"r"))==NULL) {
    fprintf(stderr,"could not open bitmap file %s\n",name2);
    fclose(bf);
    return;
  }
/* Fill bitmap exbit from data file, and if the result is ok find the positions it would take. */
 result = XReadBitmapFile(theDisp,(Pixmap)win,name2,&iwidth,&iheight,&exbit,&x_hot,&y_hot);
 // fprintf(stderr,"result of XReadBitmapFile %d %u %u %ld %ld\n",result,iwidth,iheight,iupx,iupy);

/* there are several permutations of sizes of bitmap and copy origin and
   sizes of the saved area pixmap and destination origin that need to be
   sorted out.... */
/* if bitmap is smaller than region requested use bitmap size */
 if(iwidth < (unsigned int)ilreqwidth) ilreqwidth = (long int)iwidth;
 if(iheight < (unsigned int)ilreqheight) ilreqheight = (long int)iheight;

 // fprintf(stderr,"get region is %ld %ld %ld %ld\n",ilreqx,ilreqy,ilreqwidth,ilreqheight);
 if (result == BitmapFileInvalid) fprintf(stderr,"bitmap file %s invalid\n",name2);
 else if (result == BitmapOpenFailed) fprintf(stderr,"bitmap file %s cannot be opened\n",name2);
 else if (result == BitmapNoMemory) fprintf(stderr,"not enough bitmap memory\n");
 else if (result == BitmapSuccess) {
   if ((iupy - (int) ilreqheight) <= 0) {
     gmenubx.b_top = 15; gmenubx.b_bottom= 15 + (int) ilreqheight;
   } else {
     gmenubx.b_top = (int) iupy - (int) ilreqheight; gmenubx.b_bottom= (int) iupy;
   }
   gmenubx.b_left  = (int) iupx;  gmenubx.b_right = (int) iupx + ilreqwidth;

   XFreePixmap(theDisp, exbit);

/* return information on pixel corners of the bitmap on the screen */
  *boxulx=gmenubx.b_left; *boxuly=gmenubx.b_top;
  *boxlrx=gmenubx.b_left + ilreqwidth; *boxlry=gmenubx.b_top +ilreqheight;
 }
 fclose(bf);
 return;
}

/* ********* Write a string beginning at pixel x and y to file. ******* */
void wstxptwwc_(x,y,buff,len)
long int *x, *y;       /* x y is the position of the string */
char *buff;
int  len;        /* len is length passed from fortran */
{
 int ilen;
 f_to_c_l(buff,&len,&ilen);

/* If echo send parameters to wwc file */
 if ( wwc_ok == 1) {
   fprintf(wwc,"*wstxpt\n");
   fprintf(wwc,"%ld %ld\n",*x,*y);
   fprintf(wwc,"%s\n",buff);
 }
 return;
}


/* ********* Write a string beginning at pixel x and y. ******* */
void wstxpt_(x,y,buff,len)
char *buff;
long int *x, *y;       /* x y is the position of the string */
int  len;        /* len is length passed from fortran */
{
 XftDraw *draw;
 int ix = (int) *x;
 int iy = (int) *y;
 int ilen;
 f_to_c_l(buff,&len,&ilen);

// Define local drawable for Xft font.
 draw = XftDrawCreate(theDisp,win,theVisual,theCmap);
 XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
 XftDrawDestroy(draw);

/* If echo send parameters to wwc file */
 if ( wwc_ok == 1) {
   fprintf(wwc,"*wstxpt\n");
   fprintf(wwc,"%ld %ld\n",*x,*y);
   fprintf(wwc,"%s\n",buff);
 }
 return;
}

/* ********* textatxywwc_() write a string at pixel x y to file. ******* */
void textatxywwc_(x,y,buff,act,n,len)
long int *x, *y;  /* x y is the position of the string */
char *buff;
char *act;        /* single character passed for colour set */
long int *n;      /* colour index within the set */
int  len;         /* len is length passed from fortran */
{
/* If echo send parameters to wwc file */
 if ( wwc_ok == 1) {
   fprintf(wwc,"*wstxpt\n");
   fprintf(wwc,"%ld %ld\n",*x,*y);
   fprintf(wwc,"%s\n",buff);
 }
 return;
}

/* ********* textatxy_() write a string at pixel x y in colour act & n. *******
This version, as opposed to textsizeatxy, should be used when the string needs
to be clipped. The font size should be set first using winfnt, then the fortran
soubroutine CLIPST should be called, then if required this subroutine will draw
the string. This process is appropriate where clipping is likely to be required
e.g. interactive 3D graphcs displays. */

void textatxy_(x,y,buff,act,n,len)
long int *x, *y;  /* x y is the position of the string */
char *buff;
char *act;        /* single character passed for colour set */
long int *n;      /* colour index within the set */
int  len;         /* len is length passed from fortran */
{
 XftDraw *draw;
 XftColor xft_current;
 unsigned long colid;	/* local X color id */
 long int xcolid;
 int ix = (int) *x;
 int iy = (int) *y;
 int ilen;
 int ic;
 ic = (int) *n;

 f_to_c_l(buff,&len,&ilen);
 draw = XftDrawCreate(theDisp,win,theVisual,theCmap);

/* sets the current forground colour n depending on which active colour set being used */
 if(*act == 'g') {
    if (ic >= 0 && ic <= ngscale ) {
      XftDrawString8(draw, &xft_gscale[ic],fst,ix,iy,(XftChar8 *) buff,ilen);
    } else {
      XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
    }
 } else if(*act == 'z') {
    if (ic >= 0 && ic <= izc ) {
      XftDrawString8(draw, &xft_zscale[ic],fst,ix,iy,(XftChar8 *) buff,ilen);
    } else {
      XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
    }
 } else if(*act == 'c') {
    if (ic >= 0 && ic <= ncscale ) {
      XftDrawString8(draw, &xft_cscale[ic],fst,ix,iy,(XftChar8 *) buff,ilen);
    } else {
      XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
    }
 } else if(*act == 'i') {
    if (ic >= 0 && ic <= ngr ) {	/* including black and white */
      if (ic == 0) XftDrawString8(draw, &xft_gmenuhl,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 1) XftDrawString8(draw, &xft_gmodbg,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 2) XftDrawString8(draw, &xft_gpopfr,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 3) XftDrawString8(draw, &xft_gfeedfr,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 4) XftDrawString8(draw, &xft_ginvert,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 5) XftDrawString8(draw, &xft_grey50,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 6) XftDrawString8(draw, &xft_black,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 7) XftDrawString8(draw, &xft_white,fst,ix,iy,(XftChar8 *) buff,ilen);
    } else {
      XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
    }
 } else if(*act == '-') {
    XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
 }
 XftDrawDestroy(draw);
 XSetForeground(theDisp,theGC,fg);

/* If echo send parameters to wwc file */
 if ( wwc_ok == 1) {
   fprintf(wwc,"*wstxpt\n");
   fprintf(wwc,"%ld %ld\n",*x,*y);
   fprintf(wwc,"%s\n",buff);
 }
 return;
}

/* ********* textsizeatxywwc_() write to file version. ******* */
/* NOTE: different parameter list from X version */
void textsizeatxywwc_(x,y,buff,size,act,n,len)
long int *x, *y; /* x y is the position of the string */
char *buff;
long int *size;  /* font size indicator (see below) */
char *act;       /* single character passed for colour set */
long int *n;     /* colour index within the set */
int  len;        /* len is length passed from fortran */
{
 int ilen;
 f_to_c_l(buff,&len,&ilen);

/* If echo send parameters to wwc file */
 if ( wwc_ok == 1) {
   fprintf(wwc,"*wstxpt\n");
   fprintf(wwc,"%ld %ld\n",*x,*y);
   fprintf(wwc,"%s\n",buff);
 }
 return;
}

/* ********* textsizeatxy_() write a string at pixel x y in size colour act & n. *******
This version, as opposed to texteatxy, should be used when the string does not need to be
clipped. No preceding call to winfnt is required. This is appropriate where clipping is not
likely to be required e.g. drawing graphs. */
/* NOTE: different parameter list from X version */

void textsizeatxy_(x,y,buff,size,act,n,len)
long int *x, *y; /* x y is the position of the string */
char *buff;
long int *size;  /* font size indicator (see below) */
char *act;       /* single character passed for colour set */
long int *n;     /* colour index within the set */
int  len;        /* len is length passed from fortran */
{
 XftDraw *draw;
 long int fsize;
 long int saved_font;
 long int the_font;
 unsigned long colid;	/* local X color id */
 long int xcolid;
 int ix = (int) *x;
 int iy = (int) *y;
 int ilen;
 int ic;
 ic = (int) *n;
 fsize = *size;
 if(fsize == 0) the_font=4;
 if(fsize == 1) the_font=4;
 if(fsize == 2) the_font=5;
 if(fsize == 3) the_font=6;
 saved_font = current_font;	/* save current font  */
 winfnt_(&the_font);	        /* set to size        */

 f_to_c_l(buff,&len,&ilen);
 draw = XftDrawCreate(theDisp,win,theVisual,theCmap);

/* sets the current forground colour n depending on which active colour set being used */
 if(*act == 'g') {
    if (ic >= 0 && ic <= ngscale ) {
      XftDrawString8(draw, &xft_gscale[ic],fst,ix,iy,(XftChar8 *) buff,ilen);
    } else {
      XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
    }
 } else if(*act == 'z') {
    if (ic >= 0 && ic <= izc ) {
      XftDrawString8(draw, &xft_zscale[ic],fst,ix,iy,(XftChar8 *) buff,ilen);
    } else {
      XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
    }
 } else if(*act == 'c') {
    if (ic >= 0 && ic <= ncscale ) {
      XftDrawString8(draw, &xft_cscale[ic],fst,ix,iy,(XftChar8 *) buff,ilen);
    } else {
      XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
    }
 } else if(*act == 'i') {
    if (ic >= 0 && ic <= ngr ) {	/* including black and white */
      if (ic == 0) XftDrawString8(draw, &xft_gmenuhl,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 1) XftDrawString8(draw, &xft_gmodbg,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 2) XftDrawString8(draw, &xft_gpopfr,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 3) XftDrawString8(draw, &xft_gfeedfr,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 4) XftDrawString8(draw, &xft_ginvert,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 5) XftDrawString8(draw, &xft_grey50,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 6) XftDrawString8(draw, &xft_black,fst,ix,iy,(XftChar8 *) buff,ilen);
      if (ic == 7) XftDrawString8(draw, &xft_white,fst,ix,iy,(XftChar8 *) buff,ilen);
    } else {
      XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
    }
 } else if(*act == '-') {
    XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buff,ilen);
  }
 XftDrawDestroy(draw);
 XSetForeground(theDisp,theGC,fg);
 winfnt_(&saved_font);                     /* restore font */

/* If echo send parameters to wwc file */
 if ( wwc_ok == 1) {
   fprintf(wwc,"*wstxpt\n");
   fprintf(wwc,"%ld %ld\n",*x,*y);
   fprintf(wwc,"%s\n",buff);
 }
 return;
}

/* ********* Find width of string (buff) in current font. ******* */
void textpixwidth_(buff,pixelwidth,pixelheight,len)
char *buff;
long int *pixelwidth;	/* width of the string in pixels */
long int *pixelheight;	/* height of the string in pixels */
int  len;        /* len is length passed from fortran */
{
 int ilen;
 int vfw;
 XGlyphInfo info;

/* find number of characters in buff, load metrics for current font and
   the find the pixel width. */
 f_to_c_l(buff,&len,&ilen);
 XftTextExtents8(theDisp,fst,buff,ilen,&info);
 vfw = info.xOff;
 if (vfw > 1 ) *pixelwidth = (long int) vfw;
 if (vfw > 1 ) *pixelheight = (long int) f_height;
 // debug fprintf(stderr,"phrase %s is %d pixels wide\n",buff,vfw);

 return;
}

/* ************ Select a font **************** */
/* select one of the 8 fonts by its index, load it and update the graphic context.
 * for some reason font_0 has been cleared after initial jwinint call and so
 * it is refreshed. */
void winfnt_(n)
 long int *n;
{
 long int font_index;
 XGlyphInfo info;

 char *test = "_AiV_";  /* test string to get aggregate width for fix or proportionate fonts */
 int vfw,lt;
 int f_baseline;

 font_index = *n;  /* cast to local variable */
 if(font_index>=10) font_index=1;  /* in case of 64 bit huge number */

  switch (font_index) {
    case 0: fst = fst_0; break;
    case 1: fst = fst_1; break;
    case 2: fst = fst_2; break;
    case 3: fst = fst_3; break;
    case 4: fst = fst_4; break;
    case 5: fst = fst_5; break;
    case 6: fst = fst_6; break;
    case 7: fst = fst_7; break;
  }
  f_height = fst->ascent + fst->descent;
  f_baseline = fst->descent;
  current_font = font_index;
/* vfw is calculated as the average width within the test string. */
  lt=clnblnk(test);
  XftTextExtents8(theDisp,fst,test,lt,&info);
  vfw = (info.xOff/lt);
  if ( vfw > 1 ) f_width = vfw;
//  fprintf(stderr,"current font info: fh %d fb %d vfw %d fwidth %d \n",f_height,f_baseline,vfw,f_width);

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1) {
    fprintf(wwc,"*winfnt\n");
    fprintf(wwc,"%ld\n",current_font);
  }
  return;
}

/* ************ Return character width of text feedback for font **************** */
/* for for font n return how many characters will fit in text feedback (cw) as well
 * as how many lines (nlines). (return as long ints) */
void charsusingfnt_(n,cw,nlines)
 long int *n,*cw,*nlines;
{
/* XFontStruct  *tfst; */
 XftFont  *tfst;
 XGlyphInfo info;
 char *test = "_AiV_";
 int vfw,lt;
 int tf_height; /* tf_height is local font height in pixels */
 int tf_width;  /* tf_width is local font width in pixels */
 tfst = fst_0;  /* initial assumption */
  if( *n == 0 ) {
    tfst = fst_0;
  } else if( *n == 1 ) {
    tfst = fst_1;
  } else if( *n == 2 ) {
    tfst = fst_2;
  } else if( *n == 3 ) {
    tfst = fst_3;
  } else if( *n == 4 ) {
    tfst = fst_4;
  } else if( *n == 5 ) {
    tfst = fst_5;
  } else if( *n == 6 ) {
    tfst = fst_6;
  } else if( *n == 7 ) {
    tfst = fst_7;
  }
  tf_height = tfst->ascent + tfst->descent;
/* vfw is calculated as the average width within the test string. */
  lt = strlen(test);
  XftTextExtents8(theDisp,tfst,test,lt,&info);
  vfw = (info.xOff/lt);
  tf_width = 1;
  if ( vfw > 1 ) tf_width = vfw;
  *nlines = (int) ((disp.b_bottom - disp.b_top) / (tf_height+1));
  *cw = ((disp.b_right - disp.b_left) / tf_width)-2;
//  fprintf(stderr,"current font info: fh %d fw %d vfw %d nlines %ld characters %ld \n",
//    tf_height,tf_width,vfw,*nlines,*cw);

  return;
}

/* ****** box drawing ***** */
/* flags indicate clearing and/or inverting of area and whether border is drawn */
void xbox(b,fgc,bgc,flags) box b; unsigned long fgc; unsigned long bgc; int flags;{
  int width = 1;
  unsigned int wid,hight;

  hight = (unsigned int)(b.b_bottom-b.b_top);
  wid = (unsigned int)(b.b_right-b.b_left);
  if(flags & ~(BMEDGES|BMCLEAR|BMNOTALL|BMNOT|BMCLEARALL))
          fprintf(stderr,"unknown flag to xbox");
  if(WIDTH(b)<=0 || HEIGHT(b)<=0 ||
	   ((wid<=2 || hight<=2) && (flags&~(BMCLEAR|BMNOT))==0))
		return;	/* dont draw edges either! */
//  fprintf(stderr,"xbox fgc bgc is %ld %ld\n",fgc,bgc);
  if((flags&BMEDGES) && (flags&(BMCLEARALL|BMNOTALL|BMCLEAR|BMNOT))){
/* box with edges: round corners */
    round_box(b,(hight > (unsigned int) U(60)) ? U(8) : U(5),(bgc == ui_accent) ? bgc : ui_line,bgc,box_out);
    XSetBackground(theDisp,theGC, bgc);
    XFlush(theDisp);
    return;
  }
  if(flags&(BMCLEARALL|BMNOTALL)){
    flat_box(b.b_left,b.b_top,(int) wid,(int) hight,bgc);
    XSetForeground(theDisp,theGC, fgc);
    XSetBackground(theDisp,theGC, bgc);
  }
  if(flags&(BMCLEAR|BMNOT)){
    flat_box(b.b_left+1,b.b_top+1,(int) wid-1,(int) hight-1,bgc);
    XSetForeground(theDisp,theGC, fgc);
    XSetBackground(theDisp,theGC, bgc);
  }
  if(flags&BMEDGES){
    XSetForeground(theDisp,theGC,(fgc == fg) ? ui_line : fgc);
    XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter); /* set line style */
    XDrawRectangle(theDisp,win,theGC,b.b_left,b.b_top,wid,hight); /* draw bounding box */
    XSetForeground(theDisp,theGC,fgc);
  }
  XFlush(theDisp);
  return;
}

/*
 * inside: return true if point x,y is inside the box.
 *  The top left edges are inside the box, the bottom right are not.
 */
int xboxinside(b,x,y) box b; int x,y;{
	return(x>=b.b_left && x<b.b_right
	    && y>=b.b_top && y<b.b_bottom);
}

/* **************  Panels *************** */
/*
 Window: features (left, prj only), graphic, text feedback below it, menu (right) and
 at the bottom the dialog. All gaps are the same. The feature panel can be collapsed.
*/
static box pfeat, pgraph, ptext, pmenu;   /* panels; pgraph includes its title and buttons */
static int feat_wide = 1;                 /* 0 when the feature panel is collapsed */
static int n_layout = 0;                  /* counts redraws of all panels */
static int feat_w = 0;                    /* width of the feature panel set by dragging, 0 automatic */
static box feat_icon;                     /* collapse / expand button */
static int row_base;                      /* bottom of the row of buttons of the graphic */
static void row_draw(void);
static void feat_draw(void);
static int feat_click(int x, int y);
void refreshenv_();

static box lbarbx;                       /* gap right of the features: drag to resize */
static Window lbarwin = 0;

static int gap(void) { return U(9); }

/* Height of the dialog area: two lines, the lower one with buttons. */
static int dlg_h(void)
{
  long int sf = current_font; int h;
  winfnt_(&butn_fnt);
  h = f_height + U(3) + btn_h();
  winfnt_(&sf);
  return h;
}

/* The dialog area, cleared; dialogs have no border. */
static void dlg_clear(void)
{
  int g = gap();
  dialogue_lines = 2;
  msgbx.b_left = g;  msgbx.b_right = xrt_width - g;
  msgbx.b_bottom = xrt_height - g;
  msgbx.b_top = msgbx.b_bottom - dlg_h();
  box_out = ui_bg;
  flat_box(0,msgbx.b_top-g/2,xrt_width,xrt_height-msgbx.b_top+g/2,ui_bg);
}

/* The width of the menu panel is in characters of the proportional menu font, also when the menu is
   a table with the monospaced one: the panel would change with the menu. */
static void prop_font(long int f)
{
  if (f < 4) f = f + 4;
  winfnt_(&f);
}
static void panel_font(void) { prop_font(menu_fnt); }

/* Sides of the panels, for a menu of menu_char characters. */
static void panel_sides(int menu_char)
{
  long int sf = current_font;
  int g = gap(), bottom;
  bottom = xrt_height - g - (dialogue_lines != 0 ? dlg_h() + g : 0);
  panel_font();
  pmenu.b_right = xrt_width - g;
  pmenu.b_left = pmenu.b_right - f_width*menu_char - U(20);
  prop_font(disp_fnt);                     /* as feat_draw */
  pfeat.b_left = g;  pfeat.b_right = 0;
  if (cfg_boxs >= 0) {
    if (!feat_wide) pfeat.b_right = g + U(30);
    else if (feat_w > 0) pfeat.b_right = g + feat_w;
    else pfeat.b_right = g + txt_w("Enhanced fabric",15) + U(40);
  }
  winfnt_(&sf);
  pfeat.b_top = pmenu.b_top = pgraph.b_top = g;
  pfeat.b_bottom = pmenu.b_bottom = ptext.b_bottom = bottom;
  if (!feat_wide) pfeat.b_bottom = pfeat.b_top + U(34);
  pgraph.b_left = ptext.b_left = (cfg_boxs >= 0) ? pfeat.b_right + g : g;
  pgraph.b_right = ptext.b_right = pmenu.b_left - g;
}

/* Make the menu panel wide enough for lines of need pixels (as much as the window allows). 0: it was. */
static int menu_wants = 0;                /* width needed by the menu shown */
static int menu_cut = 0;                  /* the same when the user made the panel narrower than that */
static int menu_widen(int need)
{
  long int sf = current_font, lnc;
  int nc, most;
  panel_font();
  nc = (need - U(20) + f_width - 1)/f_width + 1;
  most = (xrt_width - gap() - U(20) - pgraph.b_left - U(200))/f_width;
  winfnt_(&sf);
  if (most > MENU_MOST) most = MENU_MOST;
  if (nc > most) nc = most;
  if (nc <= menu_offset) return 0;
  menu_offset = nc;
  lnc = nc;  updmenuchw_(&lnc);           /* fortran VIEWPX menuchw */
  refreshenv_();
  return 1;
}

static void draw_panel(box b) { round_box(b,U(9),ui_line,white,ui_bg); }

/* **************  Open feedback background box *************** */
/*
 Passed the character width of the main control menu, the number of
 lines of text to leave at the bottom for a dialogue box.
 dbx1 is the outer box (including axes) and viewbx is the image area.
*/
void feedbox_(menu_char,d_lines,gw,gh)
 long int	*menu_char,*d_lines,*gw,*gh;
{
  if (menu_offset0 == 0) {           /* start: the width when last closed, else wider than asked */
    menu_offset0 = (int) *menu_char;
    if (lay_m >= menu_offset0) *menu_char = (long int) lay_m;
    else {
      long int sf = current_font;  int nc;
      panel_font();
      nc = menu_offset0*7/4;            /* fits the names of the exemplars */
      if (f_width*nc > xrt_width*2/5) nc = xrt_width*2/5/f_width;
      if (nc > menu_offset0) *menu_char = (long int) nc;
      winfnt_(&sf);
    }
    updmenuchw_(menu_char);
  }
  menu_offset = (int) *menu_char;    /* remember feedbox right character offset  */
  fbb_b_lines = (int) *d_lines;     /* remember feedbox bottom character margine */
  if (*d_lines != 0) dialogue_lines = 2;
  panel_sides(menu_offset);
  fbb.b_top = pgraph.b_top;  fbb.b_bottom = ptext.b_bottom;
  fbb.b_left = ptext.b_left;  fbb.b_right = ptext.b_right;
  flat_box(0,0,xrt_width,pmenu.b_bottom+1,ui_bg);
  draw_panel(pmenu);
  *gh= fbb.b_bottom - fbb.b_top; /* feedback box pixel height  */
  *gw= fbb.b_right - fbb.b_left; /* feedback box pixel width */
  return;
} /* feedbox_ */

/* ****** scrollvh : draw scroll bars in the graphics windows ********** */
void scrollvh()
{
  long int iq;
  int height, offset, scrollset;
  float pv,tv,cv,ph,th,ch;

/* Draw scroll boxes */
  scrollv.b_left = dbx1.b_left;
  scrollv.b_right = dbx1.b_left + 9;
  scrollv.b_top = dbx1.b_top;
  scrollv.b_bottom = dbx1.b_bottom;
  xbox(scrollv,fg,white,BMCLEAR);

  scrollh.b_left = dbx1.b_left + 9;
  scrollh.b_right = dbx1.b_right;
  scrollh.b_top = dbx1.b_bottom-9;
  scrollh.b_bottom = dbx1.b_bottom;
  xbox(scrollh,fg,white,BMCLEAR);

/* query the graphical display about its current view extents and limits
this enables the size of the scroll bar to be set*/

/* Draw visible text box - make slightly narrower than scroll box */
  scrollbarv.b_left = scrollv.b_left + 1;
  scrollbarv.b_right = scrollv.b_right -1;

  scrollbarh.b_top = scrollh.b_top+1 ;
  scrollbarh.b_bottom = scrollh.b_bottom -1;

  gnwkquery_(&iq,&pv,&tv,&cv,&ph,&th,&ch);
  if(iq>0){
/* get vertical scroll bar parameters*/
  height=scrollv.b_bottom-scrollv.b_top-2;
  if(height<5) height=5;
  if(tv>pv&&pv>0.0){
    height=(int)((float)height*pv);
  }
  if(cv>0.0){
    offset=(int)(cv*(scrollv.b_bottom-scrollv.b_top-2));
    scrollset=(int)(0.5*height);
    scrollbarv.b_bottom=scrollv.b_bottom-1-offset+scrollset;
  }
  scrollbarv.b_top=scrollbarv.b_bottom-height;

/*get horizontal scroll bar parameters*/
  height=scrollh.b_right-scrollh.b_left-2;
  if(height<5) height=5;
  if(th>ph&&ph>0.0){
    height=(int)((float)height*ph);
  }
  if(ch>0.0){
    offset=(int)(ch*(scrollh.b_right-scrollh.b_left-2));
    scrollset=(int)(0.5*height);
    scrollbarh.b_left=scrollh.b_left+1+offset-scrollset;
  }
  scrollbarh.b_right=scrollbarh.b_left+height;
  }
  { box t = scrollbarh; t.b_top += 1; t.b_bottom -= 1; round_box(t,3,ui_thumb,ui_thumb,white);
    t = scrollbarv; t.b_left += 1; t.b_right -= 1; round_box(t,3,ui_thumb,ui_thumb,white); }
  return;
}


/* **************  Open a 3D viewing box attributes to file *************** */
void win3dwwc_(menu_char,cl,cr,ct,cb,vl,vr,vt,vb,gw,gwht)
 long int	*menu_char,*gw,*gwht;
 long int	*cl,*cr,*ct,*cb;
 long int	*vl,*vr,*vt,*vb;
{
/* If echo send parameters to wwc file */
 if ( wwc_ok == 1) {
   fprintf(wwc,"*win3d\n");
   fprintf(wwc,"%ld %ld %ld %ld %ld %ld %ld %ld %ld %ld %ld\n",
		*menu_char,*cl,*cr,*ct,*cb,*vl,*vr,*vt,*vb,*gw,*gwht);
 }
 return;
} /* win3dwwc_ */

/* Title line at the top of the graphic box, level with the title of the menu. */
static void dbx1_title_strip()
{
  long int sf = current_font;
  winfnt_(&menu_fnt);
  dbx1_tbot = pgraph.b_top + U(14) + f_height;
  winfnt_(&sf);
}

/* **************  Open a 3D viewing box *************** */
/*
 Passed the character width of the main control menu (menu_char),
 the width of the left (cl), right (cr) inside margins in terms of
 number of characters with the butn_fnt font and the top (ct)and bottom
 (cb)inside margins in terms of lines of characters.
 Returns the pixel coord of the viewing box left, right, top, bottom as well
 as its overall pixel width & height.
 dbx1 is the outer box (including axes) and viewbx is the image area.
*/
void win3d_(menu_char,cl,cr,ct,cb,vl,vr,vt,vb,gw,gwht)
 long int	*menu_char,*gw,*gwht;
 long int	*cl,*cr,*ct,*cb;
 long int	*vl,*vr,*vt,*vb;
{
 long int saved_font;	/* nominal font used within rest of application.  */
 int thegw,thegh;  /* local variable to take box dimensions from */

 saved_font = current_font;
 dbx1_avail = 1;        /* tell world that graphic box exists */
 gr_drawn = 0;  north_on = 0;
 c3dcl = (int) *cl; c3dcr = (int) *cr;   /* remember character offsets    */
 c3dct = (int) *ct; c3dcb = (int) *cb;
 panel_sides((int) *menu_char);
 if (disp_opened == 1) pgraph.b_bottom = ptext.b_top - gap();
 else pgraph.b_bottom = pmenu.b_bottom;
 draw_panel(pgraph);
 winfnt_(&butn_fnt);  /* button font (used for graph text).  */
 row_base = pgraph.b_bottom - U(7);
 dbx1.b_top = pgraph.b_top + U(3);
 dbx1.b_bottom = row_base - btn_h() - U(5);
 dbx1.b_left  = pgraph.b_left + U(5);
 dbx1.b_right = pgraph.b_right - U(5);
 dbx1_title_strip();                          /* model title goes here (viewtext line 1) */

 viewbx.b_top = dbx1.b_top + (f_height * (*ct));
 if (viewbx.b_top < dbx1_tbot + 4) viewbx.b_top = dbx1_tbot + 4;
 viewbx.b_bottom = dbx1.b_bottom - 9 - (f_height * (*cb));
 viewbx.b_left = dbx1.b_left + 9 + (f_width * (*cl));
 viewbx.b_right = dbx1.b_right - (f_width * (*cr));
 *vl=(long int) viewbx.b_left;                   /* pixel @ left   */
 *vr=(long int) viewbx.b_right;                  /* pixel @ right  */
 *vt=(long int) viewbx.b_top;                    /* pixel @ top    */
 *vb=(long int) viewbx.b_bottom;                 /* pixel @ bottom */
 xbox(viewbx,fg,white,BMCLEAR);	     /* clear viewing box */
 thegh= viewbx.b_bottom - viewbx.b_top;  /* viweing box pixel height  */
 thegw= viewbx.b_right -  viewbx.b_left;  /* viweing box pixel width */
 *gwht=(long int) thegh;   /* cast viweing box pixel height for return */
 *gw  =(long int) thegw;   /*  cast viweing box pixel width for return */

/* draw on the vertical and horizontal scroll bars */
  if(network_gpc)scrollvh();
  row_draw();
  winfnt_(&saved_font);

/* If echo send parameters to wwc file */
 if ( wwc_ok == 1) {
   fprintf(wwc,"*win3d\n");
   fprintf(wwc,"%ld %ld %ld %ld %ld %ld %ld %ld %ld %ld %ld\n",
		*menu_char,*cl,*cr,*ct,*cb,*vl,*vr,*vt,*vb,*gw,*gwht);
 }
 return;
} /* win3d_ */

/* ******  Routine to clear view/3d display box. ********** */
void win3dclr_()
{
  xbox(dbx1,fg,white,BMCLEAR);            /* clear graphic display box */
  gr_drawn = 0;  north_on = 0;
  dbx1_title_strip();

/* re draw on the vertical and horizontal scroll bars */
  if(network_gpc) scrollvh();
  return;
}

/* **************  Display text to file *************** */
/*
 Write viewtext attribures to file.
*/
void viewtextwwc_(msg,linep,side,size,len)
  char  *msg;              /* character string  */
  long int *linep, *side, *size;     /* position indicators */
  int len;                 /* length from f77   */
{
  int t_len;

  f_to_c_l(msg,&len,&t_len); if ( t_len < len ) msg[t_len] = '\0';

  if ( wwc_ok == 1) { /* If echo send parameters to wwc file */
    fprintf(wwc,"*viewtext\n");
    fprintf(wwc,"%ld %ld %ld\n",*linep,*side,*size);
    fprintf(wwc,"%s\n",msg);
  }
  return;
} /* viewtextwwc  */

/* **************  Display text in viewing box *************** */
/*
 Given a string 'msg' and the 'line' where the string should be written
 and whether it should be left (side = 0), centered (side = 1), or
 right justified (side = 2) as well as the font size (0=small, 1 2 =medium,
 3=large and using a proportional font).
*/
void viewtext_(msg,linep,side,size,len)
  char  *msg;              /* character string  */
  int len;                 /* length from f77   */
  long int *linep, *side, *size;     /* position indicators */
{
  XftDraw *draw;
  int ix,iy,mid,t_len,fitpix;
  long int fsize;
  long int the_font;
  long int saved_font;
  XGlyphInfo info;
  box backing;	/* area under text to clear */

  f_to_c_l(msg,&len,&t_len); if ( t_len < len ) msg[t_len] = '\0';

  if ( wwc_ok == 1) { /* If echo send parameters to wwc file */
    fprintf(wwc,"*viewtext\n");
    fprintf(wwc,"%ld %ld %ld\n",*linep,*side,*size);
    fprintf(wwc,"%s\n",msg);
  }

  fsize = *size;
  if(fsize == 0) the_font=4;
  if(fsize == 1) the_font=4;
  if(fsize == 2) the_font=5;
  if(fsize == 3) the_font=6;
  mid = dbx1.b_left + ((dbx1.b_right - dbx1.b_left)/2);
  saved_font = current_font;	/* save current font  */
  winfnt_(&the_font);	        /* set to size        */

  if (*linep == 1 && dbx1_tbot > 0) {   /* line 1 is the title */
    XftFont *bf;
    winfnt_(&menu_fnt);
    bf = bold_font();
    ix = pgraph.b_left + U(14);
    while (t_len > 1) {
      XftTextExtents8(theDisp,bf,(XftChar8 *) msg,t_len,&info);
      if (info.xOff <= pgraph.b_right - U(14) - ix) break;
      t_len--;
    }
    flat_box(ix,dbx1_tbot-f_height-U(3),pgraph.b_right-U(8)-ix,f_height+U(2),white);
    put_text(bf,&xft_color,ix,dbx1_tbot-U(5),msg,t_len);
    winfnt_(&saved_font);
    return;
  }

  if (dbx1_tbot > 0) iy = dbx1_tbot + 3 + (f_height * (*linep - 1));
  else iy = dbx1.b_top + 3 + (f_height * *linep);
  if (*side == 0) {
      ix = dbx1.b_left + 7;
  } else if (*side == 1) {
      ix = mid - (f_width * t_len / 2);
  } else if (*side == 2) {
      ix = dbx1.b_right - (f_width * (t_len+1));
  } else {
      ix = dbx1.b_left + 7;
  }
  XftTextExtents8(theDisp,fst,msg,t_len,&info);
  fitpix = info.width;
  backing.b_bottom= iy; backing.b_top = backing.b_bottom - f_height;
  backing.b_left =ix; backing.b_right = backing.b_left + fitpix;
  xbox(backing,fg,white,BMCLEAR);  /* clear area under text */
  draw = XftDrawCreate(theDisp,win,theVisual,theCmap);
  XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) msg,t_len);
  XftDrawDestroy(draw);
  winfnt_(&saved_font);                     /* restore font */
  return;
} /* viewtext  */

/* **************  Find position of display text in viewing box *************** */
/*
 Given a character position 'charpos' and the 'line' where the string should be written
 and return the pixel position that Xft should use.
*/
void findviewtext_(charposp,linep,size,irx,iry)
  long int *charposp, *linep, *size, *irx, *iry;     /* position indicators */
{
  int mid;
  long int fsize, charpos;
  long int saved_font;
  long int the_font;

  fsize = *size;
  if(fsize == 0) the_font=4;
  if(fsize == 1) the_font=4;
  if(fsize == 2) the_font=5;
  if(fsize == 3) the_font=6;
  charpos = *charposp;
  mid = dbx1.b_left + ((dbx1.b_right - dbx1.b_left)/2);
  saved_font = current_font;	/* save current font  */
  winfnt_(&the_font);	        /* set to size        */

  if (*linep == 1 && dbx1_tbot > 0) *iry = dbx1_tbot - 5;	/* y pixel at base of font */
  else if (dbx1_tbot > 0) *iry = dbx1_tbot + 3 + (f_height * (*linep - 1));
  else *iry = dbx1.b_top + 3 + (f_height * *linep);
  *irx = dbx1.b_left + 7 + (f_width * charpos);	/* x pixel at left of font (always have 7 pixels) */
  winfnt_(&saved_font);                     /* restore font */
  return;
} /* viewtext  */


/* **************  Display teklib tlabel to file ******* */
/*
 Write etlabel attributes to file.
*/
void etlabelwwc_(msg,x,y,ipos,size,len)
  char  *msg;       /* character string  */
  int len;          /* length from f77   */
  long int *size;   /* font size */
  long int *ipos;   /* 0=centred, 1=right, 2=centred top,
                       3=left,4=centered bottom.
                    */
  float *x,*y;      /* position in user units */
{
  int t_len;

  f_to_c_l(msg,&len,&t_len); if ( t_len < len ) msg[t_len] = '\0';

  if ( wwc_ok == 1) { /* If echo send parameters to wwc file */
    fprintf(wwc,"*etlabel\n");
    fprintf(wwc,"%f %f %ld %ld\n",*x,*y,*ipos,*size);
    fprintf(wwc,"%s\n",msg);
  }
  return;
} /* etlabelwwc */


/* **************  Display text as in old teklib tlabel ******* */
/*
 Given a string 'msg' and a reference position x,y in user units
 where the string should be written based on static variables from
 previous call to linescale.
*/
void etlabel_(msg,x,y,ipos,size,len)
  char  *msg;       /* character string  */
  int len;          /* length from f77   */
  long int *size;   /* font size */
  long int *ipos;   /* 0=centred, 1=right, 2=centred top,
                       3=left,4=centered bottom.
                    */
  float *x,*y;      /* position in user units */
{
  XftDraw *draw;
  float x1,y1;
  int ix,iy,mid,rig,p2,p0,t_len;
  long int fsize;
  long int saved_font,lix,liy;
  long int the_font;

  f_to_c_l(msg,&len,&t_len); if ( t_len < len ) msg[t_len] = '\0';

  if ( wwc_ok == 1) { /* If echo send parameters to wwc file */
    fprintf(wwc,"*etlabel\n");
    fprintf(wwc,"%f %f %ld %ld\n",*x,*y,*ipos,*size);
    fprintf(wwc,"%s\n",msg);
  }

  x1 = *x; y1 = *y; 
  fsize = *size;
  if(fsize == 0) the_font=4;
  if(fsize == 1) the_font=4;
  if(fsize == 2) the_font=5;
  if(fsize == 3) the_font=6;
  saved_font = current_font;	/* save current font  */
  winfnt_(&the_font);	/* set to size        */

  u2pixel_(&x1,&y1,&lix,&liy);  /* return pixel location of reference.   */
  ix = lix; iy = liy;           /* convert back to short int */

  rig = ix - (f_width * t_len);   /* right justified position */
  mid = ix - (f_width * t_len / 2); /* centred position */
  p2  = iy + f_height;                /* ref @ upper char */
  p0  = iy + (f_height / 2);          /* ref @ centred char */

// Define local drawable for Xft font.
  draw = XftDrawCreate(theDisp,win,theVisual,theCmap);

  if (*ipos == 0) {
      XftDrawString8(draw, &xft_color,fst,mid,p0,(XftChar8 *) msg,t_len);
  } else if (*ipos == 1) {
      XftDrawString8(draw, &xft_color,fst,rig,p0,(XftChar8 *) msg,t_len);
  } else if (*ipos == 2) {
      XftDrawString8(draw, &xft_color,fst,mid,p2,(XftChar8 *) msg,t_len);
  } else if (*ipos == 3) {
      XftDrawString8(draw, &xft_color,fst,ix,p0,(XftChar8 *) msg,t_len);
  } else if (*ipos == 4) {
      XftDrawString8(draw, &xft_color,fst,mid,iy,(XftChar8 *) msg,t_len);
  }
  XftDrawDestroy(draw);
  winfnt_(&saved_font); /* restore font */
  return;
} /* etlabel */

/* ************* force X buffer to flush ********* */
void forceflush_()
{
  XFlush(theDisp);
  return;
}

/* ************* pause_for_milliseconds ********* */
void Timer(msec) int msec;
{
#ifdef MINGW
#include <windows.h>
#endif 
  long usec;
  struct timeval time;

  if (msec <= 0) return;
  usec = (long) msec * 1000;

  time.tv_sec = usec / 1000000L;
  time.tv_usec = usec % 1000000L;
#ifdef MINGW
/*  Sleep((unsigned int) msec ); */
#else
  select(0, XV_FDTYPE NULL, XV_FDTYPE NULL, XV_FDTYPE NULL, &time);
#endif
  return;
}

/* ************* pause_for_milliseconds ********* */
void pausems_(msec)   /* from xvmisc.c */
 long int  *msec;
{
#ifdef MINGW
#include <windows.h>
#endif 
  int msecond;
  long usec;
  struct timeval time;

  msecond = (int) *msec;
  if (msecond <= 0) return;
  usec = (long) msecond * 1000;

  time.tv_sec = usec / 1000000L;
  time.tv_usec = usec % 1000000L;
#ifdef MINGW
/*  Sleep((unsigned int) msecond ); */
#else
  select(0, XV_FDTYPE NULL, XV_FDTYPE NULL, XV_FDTYPE NULL, &time);
#endif
  return;
}

/* ************* pause_for_seconds ********* */
void pauses_(is)
  long int *is;
{
#ifdef MINGW
#include <windows.h>
#endif
#ifdef M1
#include <unistd.h>
#endif 
  int i;
  i = (int) *is;
#ifdef MINGW
/*  Sleep((unsigned int) msecond * 1000); */
#else
  sleep((unsigned int) i );
#endif
  return;
}

/* internal line drawing functions and functions callable from fortran */

/* ***** draw a line of width 1 between two points **** */
void drawswl(xa,ya,xb,yb)
  int xa,ya,xb,yb;
{
  int width = 1;
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);
  if (!smooth_line(xa,ya,xb,yb,width)) XDrawLine(theDisp,win,theGC,xa,ya,xb,yb);
  return;
}


/* *************** ESRU symbol drawing routine to file *************** */
/*
 Write esymbol attributes to file.
*/
void esymbolwwc_(long int* x,long int* y,long int* sym,long int* size)
{

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*esymbol\n");
    fprintf(wwc,"%ld %ld %ld %ld\n",*x,*y,*sym,*size);
  }
  return;
}


/* *************** ESRU symbol drawing routine. *************** */
/*
 esymbol is passed a pixel coord, a symbol index, and a size.
 currently there are 38 symbols.
*/
void esymbol_(long int* x,long int* y,long int* sym,long int* size)
{
  int isym,isize,ix,iy,width;
  XPoint p[12];
  isym = (int) *sym;
  isize = (int) *size;
  ix = (int) *x;
  iy = (int) *y;
  width = 1;

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*esymbol\n");
    fprintf(wwc,"%ld %ld %ld %ld\n",*x,*y,*sym,*size);
  }
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);
/*
      p[0].x=; p[0].y=; p[1].x=; p[1].y=;
      p[2].x=; p[2].y=; p[3].x=; p[3].y=;
      p[4].x=; p[4].y=; p[5].x=; p[5].y=;
*/
  switch ( isym ) {    /* pick the appropriate symbol */
    case 0 :	       /* box 4 pixels wide and high */
      p[0].x=ix-2; p[0].y=iy-2; p[1].x=ix+2; p[1].y=iy-2;
      p[2].x=ix+2; p[2].y=iy+2; p[3].x=ix-2; p[3].y=iy+2;
      p[4].x=ix-2; p[4].y=iy-2;
      XDrawLines(theDisp,win,theGC,p,5,CoordModeOrigin); break;
    case 1 :  		/* triangle p[].x= ; p[].y= ; */
      p[0].x=ix; p[0].y=iy-3; p[1].x=ix+2; p[1].y=iy+2;
      p[2].x=ix-2; p[2].y=iy+2; p[3].x=ix; p[3].y=iy-3;
      XDrawLines(theDisp,win,theGC,p,4,CoordModeOrigin); break;
    case 2 : 		/* upside down triangle */
      p[0].x=ix; p[0].y=iy+3; p[1].x=ix+2; p[1].y=iy-2;
      p[2].x=ix-2; p[2].y=iy-2; p[3].x=ix; p[3].y=iy+3;
      XDrawLines(theDisp,win,theGC,p,4,CoordModeOrigin); break;
    case 3 : 		/* diamond */
      p[0].x=ix; p[0].y=iy-3; p[1].x=ix+3; p[1].y=iy;
      p[2].x=ix; p[2].y=iy+3; p[3].x=ix-3; p[3].y=iy;
      p[4].x=ix; p[4].y=iy-3; p[5].x=ix; p[5].y=iy-3;
      XDrawLines(theDisp,win,theGC,p,6,CoordModeOrigin); break;
    case 4 : 		/* lower right triangle */
      p[0].x=ix-3; p[0].y=iy+2; p[1].x=ix+2; p[1].y=iy+2;
      p[2].x=ix+2; p[2].y=iy-3; p[3].x=ix-3; p[3].y=iy+2;
      XDrawLines(theDisp,win,theGC,p,4,CoordModeOrigin); break;
    case 5 : 		/* lower left triangle */
      p[0].x=ix-2; p[0].y=iy+2; p[1].x=ix+3; p[1].y=iy+2;
      p[2].x=ix-2; p[2].y=iy-3; p[3].x=ix-2; p[3].y=iy+2;
      XDrawLines(theDisp,win,theGC,p,4,CoordModeOrigin); break;
    case 6 : 		/* upper left triangle */
      p[0].x=ix-2; p[0].y=iy+3; p[1].x=ix+3; p[1].y=iy-2;
      p[2].x=ix-2; p[2].y=iy-2; p[3].x=ix-2; p[3].y=iy+3;
      XDrawLines(theDisp,win,theGC,p,4,CoordModeOrigin); break;
    case 7 : 		/* upper right triangle */
      p[0].x=ix+2; p[0].y=iy+3; p[1].x=ix+2; p[1].y=iy-2;
      p[2].x=ix-3; p[2].y=iy-2; p[3].x=ix+2; p[3].y=iy+3;
      XDrawLines(theDisp,win,theGC,p,4,CoordModeOrigin); break;
    case 8 : 		/* size 1 = dot 2 pix wide, 3 pix high */
      if(isize==1) {
        drawswl(ix-1,iy-1,ix+1,iy-1);
        drawswl(ix-1,iy,ix+1,iy);
        drawswl(ix-1,iy+1,ix+1,iy+1);
      } else if(isize==0) {  /* dot 2 pix wide, 2 pix high (32) */
        drawswl(ix-1,iy-1,ix+1,iy-1);
        drawswl(ix-1,iy,ix+1,iy);
      } else if(isize==2) { /* dot 4 pix wide, 4 pix high (33) */
        drawswl(ix-2,iy-2,ix+2,iy-2);
        drawswl(ix-2,iy-1,ix+2,iy-1);
        drawswl(ix-2,iy,ix+2,iy);
        drawswl(ix-2,iy+1,ix+2,iy+1);
      }  break;
    case 9 : 		/* X */
      drawswl(ix-2,iy-2,ix+3,iy+3);
      drawswl(ix-2,iy+3,ix+3,iy-2);  break;
    case 10 : 		/* * asterick */
      drawswl(ix-2,iy-2,ix+3,iy+3);
      drawswl(ix-2,iy+3,ix+3,iy-2);
      drawswl(ix-2,iy,ix+3,iy);  break;
    case 11 : 		/* + */
      drawswl(ix-2,iy,ix+3,iy);
      drawswl(ix,iy-2,ix,iy+3);  break;
    case 12 : 		/* ^ up arrow */
      p[0].x=ix-2; p[0].y=iy+2; p[1].x=ix; p[1].y=iy-2;
      p[2].x=ix+3; p[2].y=iy+3;
      XDrawLines(theDisp,win,theGC,p,3,CoordModeOrigin); break;
    case 13 : 		/* v down arrow */
      p[0].x=ix-2; p[0].y=iy-2; p[1].x=ix; p[1].y=iy+2;
      p[2].x=ix+3; p[2].y=iy-3;
      XDrawLines(theDisp,win,theGC,p,3,CoordModeOrigin); break;
    case 14 : 		/* > left arrow */
      p[0].x=ix-2; p[0].y=iy+2; p[1].x=ix+2; p[1].y=iy;
      p[2].x=ix-3; p[2].y=iy-3;
      XDrawLines(theDisp,win,theGC,p,3,CoordModeOrigin); break;
    case 15 : 		/* < right arrow */
      p[0].x=ix+2; p[0].y=iy+2; p[1].x=ix-2; p[1].y=iy;
      p[2].x=ix+3; p[2].y=iy-3;
      XDrawLines(theDisp,win,theGC,p,3,CoordModeOrigin); break;
    case 16 : 		/* big dot with vertical line */
      drawswl(ix,iy-3,ix,iy+3);
      drawswl(ix-1,iy-1,ix+2,iy-1);
      drawswl(ix-1,iy,ix+2,iy);
      drawswl(ix-1,iy+1,ix+2,iy+1);  break;
    case 17 : 		/* dot with horizontal line */
      drawswl(ix-3,iy,ix+3,iy);
      drawswl(ix-1,iy-1,ix+1,iy-1);
      drawswl(ix-1,iy,ix+1,iy);
      drawswl(ix-1,iy+1,ix+1,iy+1);  break;
    case 18 :  		/* solid triangle  */
      drawswl(ix,iy-3,ix,iy+2);
      drawswl(ix-1,iy+2,ix-1,iy-1);
      drawswl(ix+1,iy+2,ix+1,iy-1);
      drawswl(ix,iy-3,ix+2,iy+2);
      drawswl(ix+2,iy+2,ix-2,iy+2);
      drawswl(ix-2,iy+2,ix,iy-3);  break;
    case 19 : 		/* solid upside down triangle */
      drawswl(ix,iy-2,ix,iy+3);
      drawswl(ix-1,iy-2,ix-1,iy+1);
      drawswl(ix+1,iy-2,ix+1,iy+1);
      drawswl(ix,iy+3,ix+2,iy-2);
      drawswl(ix+2,iy-2,ix-2,iy-2);
      drawswl(ix-2,iy-2,ix,iy+3);  break;
    case 20 : 		/* solid lower right triangle */
      drawswl(ix-1,iy+1,ix+2,iy+1);
      drawswl(ix,iy,ix+2,iy);
      drawswl(ix+1,iy-1,ix+2,iy-1);
      drawswl(ix-3,iy+2,ix+2,iy+2);
      drawswl(ix+2,iy+2,ix+2,iy-3);
      drawswl(ix+2,iy-3,ix-3,iy+2);  break;
    case 21 : 		/* solid lower left triangle */
      drawswl(ix-2,iy+1,ix+2,iy+1);
      drawswl(ix-2,iy,ix+1,iy);
      drawswl(ix-2,iy-1,ix+1,iy-1);
      drawswl(ix-2,iy+2,ix+3,iy+2);
      drawswl(ix+3,iy+2,ix-2,iy-3);
      drawswl(ix-2,iy-3,ix-2,iy+2);  break;
    case 22 : 		/* solid upper left triangle */
      drawswl(ix-2,iy+1,ix,iy+1);
      drawswl(ix-2,iy,ix+1,iy);
      drawswl(ix-2,iy-1,ix+2,iy-1);
      drawswl(ix-2,iy+3,ix+3,iy-2);
      drawswl(ix+3,iy-2,ix-2,iy-2);
      drawswl(ix-2,iy-2,ix-2,iy+3);  break;
    case 23 : 		/* solid upper right triangle */
      drawswl(ix-1,iy-1,ix+2,iy-1);
      drawswl(ix,iy,ix+2,iy);
      drawswl(ix+1,iy+1,ix+2,iy+1);
      drawswl(ix+2,iy+3,ix+2,iy-2);
      drawswl(ix+2,iy-2,ix-3,iy-2);
      drawswl(ix-3,iy-2,ix+2,iy+3);  break;
    case 24 : 		/* solid diamond */
      drawswl(ix,iy-3,ix,iy+3);
      drawswl(ix-3,iy,ix+3,iy);
      drawswl(ix-1,iy-1,ix-1,iy+2);
      drawswl(ix+1,iy-1,ix+1,iy+2);
      drawswl(ix,iy-3,ix+3,iy);
      drawswl(ix+3,iy,ix,iy+3);
      drawswl(ix,iy+3,ix-3,iy);
      drawswl(ix-3,iy,ix,iy-3);  break;
    case 25 :	       /* box 5 pixels wide and high with \ */
      drawswl(ix-2,iy-2,ix+3,iy+3);
      drawswl(ix-2,iy-2,ix+3,iy-2);
      drawswl(ix+3,iy-2,ix+3,iy+3);
      drawswl(ix+3,iy+3,ix-2,iy+3);
      drawswl(ix-2,iy+3,ix-2,iy-2);  break;
    case 26 : 		/* diamond with vertical line */
      drawswl(ix,iy-3,ix,iy+3);
      drawswl(ix,iy-3,ix+3,iy);
      drawswl(ix+3,iy,ix,iy+3);
      drawswl(ix,iy+3,ix-3,iy);
      drawswl(ix-3,iy,ix,iy-3);  break;
    case 27 :	       /* box 5 pixels wide and high with / */
      drawswl(ix-2,iy+3,ix+3,iy-2);
      drawswl(ix-2,iy-2,ix+3,iy-2);
      drawswl(ix+3,iy-2,ix+3,iy+3);
      drawswl(ix+3,iy+3,ix-2,iy+3);
      drawswl(ix-2,iy+3,ix-2,iy-2);  break;
    case 28 : 		/* diamond with horizontal line */
      drawswl(ix-3,iy,ix+3,iy);
      drawswl(ix,iy-3,ix+3,iy);
      drawswl(ix+3,iy,ix,iy+3);
      drawswl(ix,iy+3,ix-3,iy);
      drawswl(ix-3,iy,ix,iy-3);  break;
    case 29 : 		/* wireframe image control symbol */
      drawswl(ix-12,iy+2,ix-6,iy+5);	/* bounds of box */
      drawswl(ix-6,iy+5,ix-1,iy+1);
      drawswl(ix-1,iy+1,ix-1,iy-3);
      drawswl(ix-1,iy-3,ix-5,iy-5);
      drawswl(ix-6,iy-5,ix-12,iy-2);
      drawswl(ix-12,iy-2,ix-12,iy+2);
      drawswl(ix-6,iy+5,ix-6,iy);	/* inside edges */
      drawswl(ix-6,iy,ix-12,iy-2);
      drawswl(ix-6,iy,ix-2,iy-2);
      drawswl(ix+6,iy+1,ix+12,iy-4);	/* eye point */
      drawswl(ix+12,iy-4,ix+3,iy-7);
      drawswl(ix+7,iy-5,ix+6,iy-4);
      drawswl(ix+6,iy-4,ix+6,iy-2);
      drawswl(ix+6,iy-2,ix+7,iy);
      drawswl(ix+7,iy-3,ix+7,iy-1);  break;
    case 30 : 		/* > closed left arrow */
      drawswl(ix-3,iy+2,ix+2,iy);
      drawswl(ix+2,iy,ix-3,iy-3);
      drawswl(ix-3,iy-3,ix-3,iy+2);  break;
    case 31 : 		/* < closed right arrow */
      drawswl(ix+3,iy+2,ix-2,iy);
      drawswl(ix-2,iy,ix+3,iy-3);
      drawswl(ix+3,iy-3,ix+3,iy+2);  break;
    case 32 : 		/* dot 2 pix wide, 2 pix high */
      drawswl(ix-1,iy-1,ix+1,iy-1);
      drawswl(ix-1,iy,ix+1,iy); break;
    case 33 : 		/* dot 4 pix wide, 4 pix high */
      drawswl(ix-2,iy-2,ix+2,iy-2);
      drawswl(ix-2,iy-1,ix+2,iy-1);
      drawswl(ix-2,iy,ix+2,iy);
      drawswl(ix-2,iy+1,ix+2,iy+1); break;
    case 34 : 		/* flow crack --\/\--*/
      drawdwl(ix-8,iy,ix-3,iy);
      drawdwl(ix-3,iy,ix,iy-4);
      drawdwl(ix,iy-4,ix+2,iy+4);
      drawdwl(ix+2,iy+4,ix+5,iy);
      drawdwl(ix+5,iy,ix+9,iy);  break;
    case 35 : 		/* flow bi-direc via closed left & right arrows */
      drawswl(ix-1,iy+7,ix+4,iy+5);
      drawswl(ix+4,iy+5,ix-1,iy+2);  /* from left */
      drawswl(ix-1,iy+2,ix-1,iy+7);
      drawswl(ix-6,iy+5,ix-1,iy+5);  /* shaft */
      drawswl(ix+1,iy-3,ix-4,iy-5);
      drawswl(ix-4,iy-5,ix+1,iy-8);  /* from right */
      drawswl(ix+1,iy-8,ix+1,iy-3);
      drawswl(ix+1,iy-5,ix+6,iy-5); break; /* shaft */
    case 36 :	       /* flow orifice 6*6 pixels double width */
      drawdwl(ix-4,iy-4,ix+3,iy-4);
      drawdwl(ix+3,iy-4,ix+3,iy+3);
      drawdwl(ix+3,iy+3,ix-4,iy+3);
      drawdwl(ix-4,iy+3,ix-4,iy-4);  break;
    case 37 :	       /* flow conduit */
      drawswl(ix-7,iy+5,ix,iy+8);
      drawswl(ix,iy+8,ix+5,iy+7);
      drawswl(ix+5,iy+7,ix+5,iy);
      drawswl(ix+5,iy,ix-3,iy-4);
      drawswl(ix-3,iy-4,ix-7,iy-2);
      drawswl(ix-7,iy-2,ix-7,iy+5);
      drawswl(ix-7,iy-2,ix,iy+3);
      drawswl(ix,iy+3,ix+5,iy);
      drawswl(ix,iy+3,ix,iy+8);
      drawswl(ix,iy+4,ix+5,iy+7);  break;
    case 38 :	       /* flow closed box */
      drawswl(ix+3,iy-2,ix+3,iy+5);
      drawswl(ix+3,iy+5,ix-2,iy+7);
      drawswl(ix-2,iy+7,ix-7,iy+3);
      drawswl(ix-7,iy+3,ix-7,iy-2);
      drawswl(ix-7,iy-2,ix-2,iy-4);
      drawswl(ix-2,iy-4,ix+3,iy-2);
      drawswl(ix-7,iy-2,ix-2,iy+1);
      drawswl(ix+3,iy-2,ix-2,iy+1);
      drawswl(ix-2,iy+7,ix-2,iy+1);  break;
    default : 		/* big dot 2 pix wide, 3 pix high */
      drawswl(ix-1,iy-1,ix+1,iy-1);
      drawswl(ix-1,iy,ix+1,iy);
      drawswl(ix-1,iy+1,ix+1,iy+1);  break;
  }
  return;
}

/* True if a button label (not null terminated) is empty or only blanks. */
static int lbl_blank(const char *s,int n){ int i; for (i = 0; i < n; i++) if (s[i] != ' ' && s[i] != '\0') return 0; return 1; }

/* **************  Buttons of dialogs *************** */
typedef struct { box b; char s[84]; int n; char style; } dbtn;   /* style as btn_draw */

/* Set the text of a button: spelled out, starting with a capital unless it is a unit or symbol. */
static void dbtn_set(dbtn *d, const char *s, int n, char style)
{
  int i, w = 0;
  while (n > 0 && (s[n-1] == ' ' || s[n-1] == '\0')) n--;
  while (n > 0 && *s == ' ') { s++; n--; }
  if (n > 83) n = 83;
  memcpy(d->s,s,(size_t) n);  d->s[n] = '\0';
  if (strcmp(d->s,"ok") == 0) strcpy(d->s,"OK");
  else if (strcmp(d->s,"?") == 0) strcpy(d->s,"Help");
  else if (strcmp(d->s,"d") == 0) strcpy(d->s,"Default");
  else {
    for (i = 0; i < n && islower((unsigned char) s[i]); i++) w++;
    if (w == n || s[w] == ' ' || s[w] == '-' || s[w] == ',')
      if (w > 2 || (w == 2 && s[w] != '\0')) d->s[0] = (char) toupper((unsigned char) d->s[0]);
  }
  d->n = (int) strlen(d->s);
  d->style = style;
}

/* Place n buttons at the bottom right of the dialog area and draw them; returns the left of the first. */
static int dbtn_place(dbtn *d, int n)
{
  int i, w, x = msgbx.b_right, tot = 0, pad = U(18);
  for (i = 0; i < n; i++) tot += txt_w(d[i].s,d[i].n) + pad + U(6);
  if (tot > WIDTH(msgbx)*2/3) pad = U(8);
  for (i = n-1; i >= 0; i--) {
    w = txt_w(d[i].s,d[i].n) + pad;
    if (w < U(50) && pad == U(18)) w = U(50);
    d[i].b.b_right = x;  d[i].b.b_left = x - w;
    d[i].b.b_bottom = msgbx.b_bottom;  d[i].b.b_top = msgbx.b_bottom - btn_h();
    box_out = ui_bg;
    btn_draw(d[i].b,d[i].s,d[i].n,d[i].style);
    x = d[i].b.b_left - U(6);
  }
  return x + U(6);
}

/* Show that a button was chosen. */
static void dbtn_press(dbtn *d, int ms)
{
  box_out = ui_bg;
  btn_draw(d->b,d->s,d->n,'!');
  XFlush(theDisp);
  Timer(ms);
}

/* Which of n buttons is at x,y, or -1. */
static int dbtn_at(dbtn *d, int n, int x, int y)
{
  int i;
  for (i = 0; i < n; i++) if (xboxinside(d[i].b,x,y)) return i;
  return -1;
}

/* The two prompts, left of right: the first above the second, or in its place if that is blank.
   A second prompt that does not fit follows the first. */
static void dlg_prompts(const char *m1, int l1, const char *m2, int l2, int right)
{
  char s[520];
  int y2 = mid_base(msgbx.b_bottom - btn_h(),msgbx.b_bottom);
  int y1 = msgbx.b_top + fst->ascent, x, w;
  if (lbl_blank(m1,l1)) l1 = 0;
  if (lbl_blank(m2,l2)) l2 = 0;
  while (l1 > 0 && *m1 == ' ') { m1++; l1--; }
  while (l2 > 0 && *m2 == ' ') { m2++; l2--; }
  if (l1 > 255) l1 = 255;
  if (l2 > 255) l2 = 255;
  right -= U(8);
  if (l2 == 0 && right - txt_w(m1,l1) >= msgbx.b_left) { m2 = m1; l2 = l1; l1 = 0; }
  x = right - txt_w(m2,l2);
  if (x < msgbx.b_left) {
    snprintf(s,sizeof(s),"%.*s%s%.*s",l1,m1,l1 > 0 ? "  " : "",l2,m2);
    m1 = s;  l1 = (int) strlen(s);  l2 = 0;
    x = msgbx.b_left;
  }
  if (l2 > 0) put_text(fst,&xft_color,x,y2,m2,l2);
  if (l1 > 0) {
    w = txt_w(m1,l1);
    if (x + w > msgbx.b_right) x = msgbx.b_right - w;
    if (x < msgbx.b_left) x = msgbx.b_left;
    put_text(fst,&xft_color,x,y1,m1,l1);
  }
}

/* Outline of help windows and lists over the panels. */
static void pop_panel(box b) { round_box(b,U(9),ui_thumb,white,white); }

/* Bold title and light line at the top of such a window. */
static void pop_title(box b, const char *s, int n)
{
  put_text(bold_font(),&xft_color,b.b_left+U(14),b.b_top+U(9)+f_height,s,n);
  flat_box(b.b_left+U(14),b.b_top+U(14)+f_height,WIDTH(b)-2*U(14),1,ui_line);
}

/* *************** ESRU constrained floating pop-up menu. *************** */
/*
 This function takes a static list of selections and displays it in a box
 and waits for the user to click a mouse to select an item. No help or
 paging supported.
*/
#define OFFEND		(-1)	/* no item selected */

static int pop_x(char **s) { return (s[0][0] == '\1') ? U(21) : U(14); }   /* options right of the headings */

static void epopup_draw(box g, char *title, char **s, int n, int lh, int top)
{
  int i, h;
  pop_panel(g);
  pop_title(g,title,(int) strlen(title));
  for (i = 0; i < n; i++) {
    h = (s[i][0] == '\1');
    put_text(fst,h ? &xft_head : &xft_color,g.b_left+(h ? U(14) : pop_x(s)),
      mid_base(top+i*lh,top+(i+1)*lh-1),s[i]+h,(int) strlen(s[i]+h));
  }
  XFlush(theDisp);
}

void epopup_(titleptr,	/* title for menu                   */
  listptr,		/* static list                      */
  impx,impy,		/* menu position (upper right)      */
  ino			/* selected item number: if ino<0 dont show menu */
  )
char	*titleptr;
char	**listptr;
long int *impx,*impy;
int *ino;
{
/* Local variables   */
  XEvent event;
  XWindowAttributes wa;
  Pixmap under;		        /* to save image under help box  */
  int   ilen,w,i,k,y,lh,top,hot = -1;
  long int saved_font = current_font;
  int   u_height, u_width;      /* size of the under pixmap */
  box	g, r;	                /* the list, a line of it */
  int	done = FALSE,config_altered = 0;
  int   start_height,start_width;
  long int popup_font = 5;  /* one up from smallest proportional font */

  for (ilen = 0; listptr[ilen] != NULLPTR(char); ilen++);
  if (ilen == 0) {	/* don't bother if no list */
    *ino = -1;
    return;
  }
/* remember position and size of the whole module (so as to detect changes) */
  XGetWindowAttributes(theDisp,win,&wa);
  start_height = wa.height; start_width = wa.width;

  winfnt_(&popup_font);
  w = txt_w(titleptr,(int) strlen(titleptr)) + U(10);
  for (i = 0; i < ilen; i++) {
    k = txt_w(listptr[i],(int) strlen(listptr[i])) + U(14);
    if (k > w) w = k;
  }
  lh = f_height + U(4);
/* lower left at the position given, kept inside the window */
  g.b_left = (*impx == 0) ? xrt_width - w - U(36) : (int) *impx;
  g.b_right = g.b_left + w + U(28);
  if (g.b_right > xrt_width - 4) { g.b_left -= g.b_right - xrt_width + 4; g.b_right = xrt_width - 4; }
  u_height = U(20) + f_height + ilen*lh + U(8);
  g.b_bottom = (*impx == 0) ? u_height + 4 : (int) *impy;
  g.b_top = g.b_bottom - u_height;
  if (g.b_top < 4) { g.b_bottom += 4 - g.b_top; g.b_top = 4; }
  top = g.b_top + U(20) + f_height;

  u_width = WIDTH(g); u_height = HEIGHT(g); /* width & height area to save */
  under = XCreatePixmap(theDisp,win,(unsigned int) u_width,(unsigned int) u_height,dispDEEP);
  box_to_pix(win,g,under,u_width,u_height);   /* save rect under g to under */
  epopup_draw(g,titleptr,listptr,ilen,lh,top);

  while (!done) {
    XNextEvent(theDisp, &event);
    if (event.type == VisibilityNotify && event.xvisibility.state == 0) {
      refreshenv_();
      config_altered = 1;
      winfnt_(&popup_font);
      epopup_draw(g,titleptr,listptr,ilen,lh,top);
    } else if (event.type == ConfigureNotify) {  /* window resized */
      XGetWindowAttributes(theDisp,win,&wa);
      if (start_height != wa.height || start_width != wa.width) {
        start_height = wa.height; start_width = wa.width;
        config_altered = 1;
        refreshenv_();
        winfnt_(&popup_font);
        epopup_draw(g,titleptr,listptr,ilen,lh,top);
      }
    } else if (event.type == MotionNotify || event.type == ButtonPress) {
      int x = (event.type == MotionNotify) ? event.xmotion.x : event.xbutton.x;
      y = (event.type == MotionNotify) ? event.xmotion.y : event.xbutton.y;
      i = (xboxinside(g,x,y) && y >= top) ? (y - top)/lh : -1;
      if (i >= ilen || (i >= 0 && listptr[i][0] == '\1')) i = -1;
      if (event.type == ButtonPress && !xboxinside(g,x,y)) {   /* outside: as dismiss */
        *ino = -1;  done = TRUE;
      } else if (event.type == ButtonPress ? i >= 0 : i != hot) {
        epopup_draw(g,titleptr,listptr,ilen,lh,top);
        if (i >= 0) {
          int chosen = (event.type == ButtonPress);
          r.b_left = g.b_left + U(8);  r.b_right = g.b_right - U(8);
          r.b_top = top + i*lh;  r.b_bottom = r.b_top + lh - 1;
          round_box(r,U(4),chosen ? ui_accent : ui_hover,chosen ? ui_accent : ui_hover,white);
          put_text(fst,chosen ? &xft_white : &xft_color,g.b_left+pop_x(listptr),
            mid_base(r.b_top,r.b_bottom),listptr[i],(int) strlen(listptr[i]));
          XFlush(theDisp);
        }
        hot = i;
        if (event.type == ButtonPress) { *ino = i;  done = TRUE;  Timer(150); }
      }
    } else if (event.type == KeyPress) {   /* ESC: as dismiss */
      if (XLookupKeysym(&event.xkey,0) == XK_Escape) { *ino = -1;  done = TRUE; }
    }
  }

/* if root window size unchanged then restore the under pixmap otherwise refresh the display */
  if (config_altered == 0) pix_to_box(under,u_width,u_height,g,win);
  XFreePixmap(theDisp, under);
  while (XPending(theDisp) > 0) XNextEvent (theDisp,&event);	/* flush events */
  winfnt_(&saved_font);  /* Restore original font.  */
  XFlush(theDisp); /* added to force draw */
  if (config_altered == 1) refreshenv_();
  return;
}

/* **************  Row of buttons under the graphic *************** */
/*
 undo and redo at the left; azimuth, elevation, image control,
 capture and fonts at the right. The names of the azimuth and elevation arrows are
 left out when the graphic is narrow.
*/
static box azibx, elevbx;      /* outline around the arrows and their name */

/* Filled triangle centred in box b pointing 'l'eft, 'r'ight, 'u'p or 'd'own, smooth edges:
   each pixel gets the part of it (of 16) inside the triangle. */
static void sym_tri(box b, char dir, unsigned long col, unsigned long back)
{
  int w = b.b_right - b.b_left, h = b.b_bottom - b.b_top, r = (h < w ? h : w)*3/10, i, j, k, l, n;
  double cx = b.b_left + w/2.0, cy = b.b_top + h/2.0, x, y, u, v;
  if (r < 3) r = 3;
  for (j = -r-1; j <= r+1; j++) for (i = -r-1; i <= r+1; i++) {
    int px = (int) floor(cx) + i, py = (int) floor(cy) + j;
    n = 0;
    for (k = 0; k < 4; k++) for (l = 0; l < 4; l++) {
      x = px + (k + 0.5)/4.0 - cx;  y = py + (l + 0.5)/4.0 - cy;
      if (dir == 'u') { u = x; v = y; } else if (dir == 'd') { u = x; v = -y; }
      else if (dir == 'l') { u = y; v = x; } else { u = y; v = -x; }
      if (v <= 0.75*r && v >= -0.75*r && fabs(u) <= (v + 0.75*r)/1.5) n++;    /* tip at -0.75r */
    }
    if (n > 0) {
      XSetForeground(theDisp,theGC,px_mix(col,back,n/16.0));
      XDrawPoint(theDisp,win,theGC,px,py);
    }
  }
  XSetForeground(theDisp,theGC,fg);
}

static void row_btn(box *b, int *x, const char *s, char style)
{
  int n = (int) strlen(s);
  b->b_right = *x;  b->b_left = *x - btn_wid(s,n);
  b->b_bottom = row_base;  b->b_top = row_base - btn_h();
  btn_draw(*b,s,n,style);
  *x = b->b_left - U(6);
}

/* Two arrows and their name in one outline. */
static void row_arrows(box *o, box *b1, box *b2, int *x, const char *s, const char *dirs)
{
  int h = btn_h(), n = (int) strlen(s), w = h - U(3);
  o->b_right = *x;  o->b_left = *x - 2*w - U(6) - (n > 0 ? txt_w(s,n) + U(8) : 0);
  o->b_bottom = row_base;  o->b_top = row_base - h;
  round_box(*o,U(6),ui_line,white,box_out);
  *b1 = *o;  b1->b_left += U(3);  b1->b_right = b1->b_left + w;
  b1->b_top += 2;  b1->b_bottom -= 2;
  *b2 = *b1;  b2->b_left = b1->b_right;  b2->b_right = b2->b_left + w;
  sym_tri(*b1,dirs[0],gr_drawn ? fg : ui_thumb,white);  sym_tri(*b2,dirs[1],gr_drawn ? fg : ui_thumb,white);
  put_text(fst,gr_drawn ? &xft_color : &xft_off,b2->b_right+U(2),mid_base(o->b_top,o->b_bottom),s,n);
  *x = o->b_left - U(6);
}

static void row_draw(void)
{
  long int sf = current_font;
  int x, left, need, names = 1, arrows;
  if (!disp_opened) return;
  row_drawn = gr_drawn;  north_drawn = north_on;
  winfnt_(&butn_fnt);
  if (dbx1_avail != 1) row_base = ptext.b_top - U(5);
  box_out = (dbx1_avail == 1) ? white : ui_bg;
  left = ptext.b_left + U(8);  x = ptext.b_right - U(8);
  need = btn_wid("undo",4) + btn_wid("redo",4) + U(12);
  if (setup_avail == 1) need += btn_wid("fonts",5) + U(6);
  if (capture_avail >= 1) need += btn_wid("capture",7) + U(6);
  if (wire_avail >= 1) need += btn_wid("image control",13) + U(6);
  if (azi_avail >= 1) need += 4*btn_h() + U(12) + txt_w("azimuthelevation",16) + U(16) + U(12);
  if (need > x - left) names = 0;
  arrows = azi_avail >= 1 && need - txt_w("azimuthelevation",16) - U(16) <= x - left;   /* no room: keys only */
  flat_box(left-U(2),row_base-btn_h()-1,x-left+U(4),btn_h()+2,box_out);
  if (setup_avail == 1) row_btn(&setup,&x,"fonts",' ');
  if (capture_avail >= 1) row_btn(&capture,&x,"capture",gr_drawn ? ' ' : '-');
  if (wire_avail >= 1) row_btn(&wire,&x,"image control",' ');
  if (azi_avail >= 1 && !arrows) {
    aziminus.b_left = aziminus.b_right = aziplus.b_left = aziplus.b_right = -1;
    elevminus.b_left = elevminus.b_right = elevplus.b_left = elevplus.b_right = -1;
  } else if (azi_avail >= 1) {
    row_arrows(&elevbx,&elevminus,&elevplus,&x,names ? "elevation" : "","du");
    row_arrows(&azibx,&aziminus,&aziplus,&x,names ? "azimuth" : "","lr");
  }
  undo_buttons();
  if (north_on) {   /* name of the blue arrow of the site origin, midway between redo and the next button, if there is room */
    int w = txt_w("North",5), xn = left + btn_wid("undo",4) + btn_wid("redo",4) + U(6);
    winfnt_(&butn_fnt);
    if (xn + w + U(24) <= x + U(6))
      put_text(fst,&xft_zscale[NORTH_COL],(xn+x+U(6)-w)/2,mid_base(row_base-btn_h(),row_base),"North",5);
  }
  box_out = ui_bg;
  winfnt_(&sf);
  XFlush(theDisp);
}

/* fortran: call northlbl(icol) - the arrow to the north is drawn: show its name with the
   buttons; returns the zone colour to draw it with. */
void northlbl_(long int *icol) { *icol = NORTH_COL;  north_on = 1;  if (!north_drawn) row_draw(); }

/* The button that copies the text feedback, at its top right corner. */
static void captext_draw(char style)
{
  long int sf = current_font; int rb = row_base, x = scroll.b_left - U(4);
  if (capture_avail < 1) return;
  winfnt_(&butn_fnt);
  row_base = ptext.b_top + U(6) + btn_h();  box_out = white;
  row_btn(&captext,&x,"capture",style);
  row_base = rb;  box_out = ui_bg;
  winfnt_(&sf);
}

/* Do what the button is for; topic names it. */
static void do_button(const char *topic)
{
  long int saved_font = current_font;
  long int new; 	/* fonts for updating */
  long int avail_wire;	/* current value of wire_avail to pass to fortran. */
  long int iupx,iupy;	/* position of capture popup */
  long int chg,ifrlk = 0;
  int choice, x;

  winfnt_(&butn_fnt);
  if (strcmp(topic,"captext") == 0) captext_draw('!');
  else if (strncmp(topic,"azi",3) == 0 || strncmp(topic,"elev",4) == 0) {   /* arrows */
    box b = !strcmp(topic,"aziplus") ? aziplus : !strcmp(topic,"aziminus") ? aziminus :
            !strcmp(topic,"elevplus") ? elevplus : elevminus;
    char dir = !strcmp(topic,"aziplus") ? 'r' : !strcmp(topic,"aziminus") ? 'l' :
               !strcmp(topic,"elevplus") ? 'u' : 'd';
    round_box(b,U(4),ui_accent,ui_accent,white);
    sym_tri(b,dir,white,ui_accent);
  } else {
    box *b = !strcmp(topic,"wire") ? &wire : !strcmp(topic,"capture") ? &capture : &setup;
    const char *s = !strcmp(topic,"wire") ? "image control" : !strcmp(topic,"capture") ? "capture" : "fonts";
    box_out = (dbx1_avail == 1) ? white : ui_bg;
    x = b->b_right;
    row_btn(b,&x,s,'!');
    box_out = ui_bg;
  }
  XFlush(theDisp);
  winfnt_(&saved_font);  /* restore std font during action */

  if (strcmp(topic,"wire") == 0) {
    Timer(200);
    avail_wire = wire_avail;
    wirepk_(&avail_wire);  /* Deal with user selection of wireframe control  */
  } else if (strcmp(topic,"aziplus") == 0 || strcmp(topic,"aziminus") == 0) {
    Timer(200);
    chg = (topic[3] == 'p') ? -10 : 10;
    chgazi_(&chg,&ifrlk);
  } else if (strcmp(topic,"elevplus") == 0 || strcmp(topic,"elevminus") == 0) {
    Timer(200);
    chg = (topic[4] == 'p') ? 5 : -5;
    chgelev_(&chg,&ifrlk);
  } else if (strcmp(topic,"capture") == 0) {
/*
 * The tasks will be done based on information external to the application
 * (in the user's .esprc file).
 */
    profgrdump_(); /* use subroutine in esrsu_cut_lib.f to invoke graphics capture */
  } else if (strcmp(topic,"captext") == 0) {
    proftxdump_();	/* use subroutine in esru_cut_lib.f to process text buffer. */
  } else if (strcmp(topic,"setup") == 0) {
       choice = -1;
       iupx = setup.b_left - U(120);
       iupy = setup.b_top - U(6);
       epopup_("Font options",fontmenu,&iupx,&iupy,&choice);
       choice = (choice >= 0 && choice < 14) ? fontmenu_act[choice] : 8;

       switch(choice){
         case 0: case 1:  /* also this impacts menuchw */
           new = font_step(menu_fnt,choice == 0 ? -1 : 1);
           if(menu_fnt != new) { menu_fnt = new; settings_put_font("font_menu",new); refreshenv_(); }
           break;
         case 2: case 3:
           new = font_step(disp_fnt,choice == 2 ? -1 : 1);
           if (new != disp_fnt) { disp_fnt = new; settings_put_font("font_text",new); winfnt_(&disp_fnt); }
           disp_lines = (int) ((disp.b_bottom - disp.b_top) / (f_height+1));
           refreshenv_();
           break;
         case 4: case 5:
           new = font_step(butn_fnt,choice == 4 ? -1 : 1);
           if(butn_fnt != new) { butn_fnt = new; settings_put_font("font_buttons",new); refreshenv_(); }
           break;
         case 6:  /* re-establish the default fonts for the application */
           menu_fnt = d_menu_fnt;  disp_fnt = d_disp_fnt;  butn_fnt = d_butn_fnt;
           settings_put("font_menu","");  settings_put("font_text","");  settings_put("font_buttons","");
           winfnt_(&disp_fnt);
           disp_lines = (int) ((disp.b_bottom - disp.b_top) / (f_height+1));
           refreshenv_();
           break;
         case 7:  /* GUI scale for all ESP-r tools, saved in the settings file */
           { static double sv[] = {1.0,1.25,1.5,1.75,2.0,2.5,3.0,0.0};
             char m1[80], m2[80]; int c2 = -1;
             epopup_("GUI scale",scalemenu,&iupx,&iupy,&c2);
             if (c2 >= 0 && c2 <= 7) {
               settings_put_scale(sv[c2], "set by user");
               if (c2 == 7) snprintf(m1,sizeof(m1),"GUI scale will be detected at next start.");
               else snprintf(m1,sizeof(m1),"GUI scale %.2f saved (now %.2f).",sv[c2],gui_scale);
               snprintf(m2,sizeof(m2),"It applies to all ESP-r tools from their next start.");
               msgbox_(m1,m2,(int)strlen(m1),(int)strlen(m2));
             }
           }
           break;
         case 9:  /* IBM Plex or classic fonts, saved in the settings file */
           classic_fonts = !classic_fonts;
           settings_put("fonts",classic_fonts ? "classic" : "plex");
           load_fonts();
           winfnt_(&saved_font);
           refreshenv_();
           break;
         default: break;
       }

  } else {
    Timer(200);
  }
  if (strcmp(topic,"captext") == 0) disptext();
  else row_draw();
  winfnt_(&saved_font);
} /* do_button */

/* **************  Redraw edited text and cursor ***** */
void update_edit_str(ebox,edstr,xbar,lstrlen)
  char *edstr;         /* string to display */
  box ebox;            /* box to update string within */
  int *xbar,*lstrlen;   /*  | position and character width */
{
  XftDraw *draw;
  int len = *lstrlen;
  int x1 = *xbar;
  xbox(ebox,fg,white,BMCLEAR |BMEDGES);   /* clear and re-draw ebox box and text */

// Define local drawable for Xft font.
  draw = XftDrawCreate(theDisp,win,theVisual,theCmap);
  XftDrawString8(draw, &xft_color,fst,ebox.b_left+f_width,ebox.b_bottom-3,(XftChar8 *) edstr,len);
  XftDrawDestroy(draw);
  XDrawLine(theDisp,win,theGC,x1-2,ebox.b_top+1,x1+2,ebox.b_top+1); /* mark with top & bottom T bars */
  XDrawLine(theDisp,win,theGC,x1-2,ebox.b_top+2,x1+2,ebox.b_top+2);
  XDrawLine(theDisp,win,theGC,x1,ebox.b_top+1,x1,ebox.b_top+4);
  XDrawLine(theDisp,win,theGC,x1-2,ebox.b_bottom-1,x1+2,ebox.b_bottom-1);
  XDrawLine(theDisp,win,theGC,x1-2,ebox.b_bottom-2,x1+2,ebox.b_bottom-2);
  XDrawLine(theDisp,win,theGC,x1,ebox.b_bottom-1,x1,ebox.b_bottom-4);
  XFlush(theDisp);
}

/* ************** Clipboard for dialog entry boxes (copy/cut/paste) ************* */
/* True if a dialog button label (from fortran, not null terminated) reads cancel. */
static int is_cancel(const char *lab, int n)
{
  int i = 0;
  while (i < n && lab[i] == ' ') i++;
  return (n - i >= 6 && strncasecmp(lab + i, "cancel", 6) == 0);
}

/* Make text available as PRIMARY and, if clip, as CLIPBOARD. A detached child process with
   its own display connection owns the selection and serves requests until
   another client takes it over, so the text stays available after the dialog
   (and ESP-r) closes. */
static void edit_copy(const char *txt, int n, int clip)
{
  if (n <= 0) return;
  XStoreBytes(theDisp, txt, n);   /* cut buffer 0, also for old clients */
#ifndef MINGW
  {
  pid_t pid;
  pid = fork();
  if (pid < 0) return;
  if (pid > 0) { waitpid(pid, NULL, 0); return; }  /* parent: reap 1st child */
  if (fork() != 0) _exit(0);                         /* 2nd child is reparented */
  {
    Display *d = XOpenDisplay(DisplayString(theDisp));
    Window w; XEvent ev; Atom targets, utf8, sel; int owned = 1;
    if (d == NULL) _exit(0);
    w = XCreateSimpleWindow(d, DefaultRootWindow(d), 0, 0, 1, 1, 0, 0, 0);
    targets = XInternAtom(d, "TARGETS", False);
    utf8 = XInternAtom(d, "UTF8_STRING", False);
    if (clip) { XSetSelectionOwner(d, XInternAtom(d, "CLIPBOARD", False), w, CurrentTime); owned = 2; }
    XSetSelectionOwner(d, XA_PRIMARY, w, CurrentTime);
    while (owned > 0) {
      XNextEvent(d, &ev);
      if (ev.type == SelectionClear) { owned--; continue; }
      if (ev.type == SelectionRequest) {
        XSelectionRequestEvent *rq = &ev.xselectionrequest;
        XSelectionEvent re;
        sel = rq->target;
        re.type = SelectionNotify; re.display = rq->display; re.requestor = rq->requestor;
        re.selection = rq->selection; re.target = rq->target; re.time = rq->time;
        re.property = (rq->property == None) ? rq->target : rq->property;
        if (sel == targets) {
          Atom av[3]; av[0] = targets; av[1] = utf8; av[2] = XA_STRING;
          XChangeProperty(d, rq->requestor, re.property, XA_ATOM, 32, PropModeReplace, (unsigned char *) av, 3);
        } else if (sel == utf8 || sel == XA_STRING) {
          XChangeProperty(d, rq->requestor, re.property, sel, 8, PropModeReplace, (const unsigned char *) txt, n);
        } else {
          re.property = None;
        }
        XSendEvent(d, rq->requestor, False, 0, (XEvent *) &re);
        XFlush(d);
      }
    }
    XCloseDisplay(d);
    _exit(0);
  }
  }
#endif
}

/* Fetch CLIPBOARD (or PRIMARY) text (UTF8_STRING or STRING) into out, at most max chars.
   If nobody offers that one the other is used, so Ctrl+V and the middle button both work.
   Returns the number of chars, 0 if none within about a second. */
static int edit_paste(char *out, int max, int primary)
{
  Atom clip = primary ? XA_PRIMARY : XInternAtom(theDisp, "CLIPBOARD", False);
  Atom prop = XInternAtom(theDisp, "ESRU_PASTE", False);
  Atom utf8 = XInternAtom(theDisp, "UTF8_STRING", False);
  Atom type; int fmt, k, n = 0; unsigned long nitems, after; unsigned char *data = NULL;
  XEvent ev;
  if (XGetSelectionOwner(theDisp, clip) == None) {
    clip = primary ? XInternAtom(theDisp, "CLIPBOARD", False) : XA_PRIMARY;
    if (XGetSelectionOwner(theDisp, clip) == None) return 0;
  }
  XConvertSelection(theDisp, clip, utf8, prop, win, CurrentTime);
  XFlush(theDisp);
  for (k = 0; k < 100; k++) {             /* up to ~1 s */
    if (XCheckTypedWindowEvent(theDisp, win, SelectionNotify, &ev)) break;
#ifndef MINGW
    usleep(10000);
#endif
  }
  if (k == 100 || ev.xselection.property == None) return 0;
  if (XGetWindowProperty(theDisp, win, prop, 0, max, True, AnyPropertyType,
        &type, &fmt, &nitems, &after, &data) == Success && data != NULL) {
    for (k = 0; k < (int) nitems && n < max; k++)
      if (data[k] >= ' ' && data[k] < '\177') out[n++] = data[k];  /* printable ASCII only */
    XFree(data);
  }
  return n;
}

/* Text highlighted in the text feedback area, or NULL. It is copied when selected; Ctrl+C and
   the right button copy it again. Redrawing the area removes the highlight and this text. */
static char *fb_sel = NULL;
static int fb_nsel = 0;

/* Copy the highlighted text of the feedback area. Returns 0 if there is none. */
static int fb_copy(void)
{
  if (fb_sel == NULL) return 0;
  edit_copy(fb_sel, fb_nsel, 1);
  return 1;
}

/* True if a key is Ctrl+C. */
static int is_ctrl_c(XKeyEvent *ev)
{
  KeySym ks = XLookupKeysym(ev, 0);
  return ((ev->state & ControlMask) && (ks == XK_c || ks == XK_C));
}

/* *************** ESRU help message update. *************** */
/*
 This function takes an array of strings from f77 and stores
 it in the static array help_list for subsequent use by
 other functions.
*/
void updhelp_(items,nitmsptr,iw,len_items)
  char      *items;         /* f77 array of help text strings    */
  long int  *nitmsptr;      /* number of help lines to display   */
  long int  *iw;            /* actual max char width in items    */
  int  len_items;           /* length of help string from f77    */
{
  int	i,j,k;
  int	nitms = (int) *nitmsptr;
  char 	*item_local = items;	/* working copy of intput string */

  help_width = (int) *iw;	/* remember width of current help text */
  help_lines = nitms;	/* remember number of help lines */
  if(help_lines == 0)return;	/* don't bother if no help */

/* use similar logic to updmenu */
  k = 0;
  for(i = 0; i < nitms; i++) {	/* for each line...  */
    for(j = 0; j < 72; j++) {	/* for each character...  */
      help_list[i][j] = item_local[k];
      k = k +1;   /* increment for next char in items (a fortran string array does not have
                     nulls between strings in array, it just looks like one long string) */
    }
    help_list[i][71] = '\0';	/* write terminator  */
  }
  return;
}

/* *************** ESRU pop-up help box. *************** */
/*
 This function takes current help text and displays it in a box
 and waits for the user to press a key or click a mouse to get rid of it.
 If a long list paging is supported, if additional text is available
 then an extra "show me more" box is included.
 If the longest string will not fit in the width of the box then a
 smaller font will be used.
*/
static box help_sb;          /* scroll bar track of the help window */
static int hsel[4] = {0,0,0,0};   /* text selected in it: first line and column, last line and column */

/* Length of help line i without trailing blanks. */
static int help_len(int i)
{
  int n = (int) strlen(help_list[i]);
  if (n > help_width) n = help_width;
  while (n > 0 && help_list[i][n-1] == ' ') n--;
  return n;
}

/* Copy the text selected in the help window, or all of it. */
static void help_copy(int all)
{
  static char t[HELP_LIST_LEN*74];
  int i, k = 0, a, b, n;
  int l0 = all ? 0 : hsel[0], l1 = all ? help_lines-1 : hsel[2];
  for (i = l0; i <= l1; i++) {
    n = help_len(i);
    a = (!all && i == l0) ? hsel[1] : 0;  b = (!all && i == l1) ? hsel[3] : n;
    if (b > n) b = n;
    if (a < b) { memcpy(t+k,help_list[i]+a,(size_t) (b-a)); k += b-a; }
    if (i < l1) t[k++] = '\n';
  }
  edit_copy(t,k,1);
}
static dbtn help_btn[2];     /* more (if asked for), dismiss */

/* Draw the help window g: lines ist.. in the text area hb, buttons. */
static void help_draw(box g, box hb, int ist, int ilen, int more, int all)
{
  int i, m, th, tt, trk, bw, x;
  long int sf;
  if (all) {
    pop_panel(g);
    sf = current_font;  winfnt_(&butn_fnt);
    x = g.b_right - U(9);
    box_out = white;
    for (i = 1; i >= (more ? 0 : 1); i--) {
      dbtn_set(&help_btn[i],i ? "dismiss" : "more",i ? 7 : 4,i ? '!' : ' ');
      bw = btn_wid(help_btn[i].s,help_btn[i].n);
      help_btn[i].b.b_right = x;  help_btn[i].b.b_left = x - bw;
      help_btn[i].b.b_bottom = g.b_bottom - U(8);  help_btn[i].b.b_top = help_btn[i].b.b_bottom - btn_h();
      btn_draw(help_btn[i].b,help_btn[i].s,help_btn[i].n,help_btn[i].style);
      x -= bw + U(6);
    }
    box_out = ui_bg;
    winfnt_(&sf);
  } else flat_box(hb.b_left,hb.b_top,WIDTH(hb),HEIGHT(hb),white);
  for (i = ist, m = 0; i < ilen && m < 20; i++, m++) {
    x = help_len(i);
    if (i >= hsel[0] && i <= hsel[2]) {     /* selected part */
      int a = (i == hsel[0]) ? hsel[1] : 0, b = (i == hsel[2]) ? hsel[3] : x;
      if (b > x) b = x;
      if (a < b) flat_box(hb.b_left+txt_w(help_list[i],a),hb.b_top+m*(f_height+1),
        txt_w(help_list[i],b)-txt_w(help_list[i],a),f_height+1,ui_hover);
    }
    put_text(fst,&xft_color,hb.b_left,hb.b_top+m*(f_height+1)+fst->ascent,help_list[i],x);
  }
  if (ilen > 20) {
    help_sb = hb;  help_sb.b_left = hb.b_right - U(12);
    trk = help_sb.b_bottom - help_sb.b_top;
    th = trk * 20 / ilen; if (th < U(16)) th = U(16);
    tt = help_sb.b_top + (trk - th) * ist / (ilen - 20);
    { box t = help_sb; t.b_top = tt; t.b_bottom = tt + th; t.b_left += U(3); t.b_right -= U(3);
      round_box(t,U(3),ui_thumb,ui_thumb,white); }
  }
  XFlush(theDisp);
}

void egphelp_(impx,impy,ipflg,ishowmoreflg,uresp)
  long int  *impx,*impy;	/* box position (if 0,0 use default) */
  long int  *ipflg,*ishowmoreflg;	/* paging if ipflg=1, showmore box if ishowmoreflg=1 */
  long int  *uresp;		/* user response, normally 0 to end, 1 is showmore ok */
{
/* Local variables   */
  XEvent event;
  XWindowAttributes wa;
  Pixmap under;		        /* to save image under help box  */
  long int saved_font = current_font;
  int   xb,yb,x,y,i,w,h,step,more = (*ishowmoreflg == 1);
  int   u_height, u_width;      /* size of the under pixmap */
  int	ist = 0,ist0,ilen = help_lines;
  box	hb, g;	                /* text, window */
  int	done = FALSE,config_altered = 0;
  KeySym     ks;
  char  buf[80];
  int   start_height,start_width;
  long int help_font = 5;  /* one up from smallest proportional font */

  (void) ipflg;            /* more than 20 lines: scroll bar */
  if(ilen == 0)return;	/* don't bother if no help */
  hsel[0] = hsel[1] = hsel[2] = hsel[3] = 0;

/* remember position and size of the whole module (so as to detect changes) */
  XGetWindowAttributes(theDisp,win,&wa);
  start_height = wa.height; start_width = wa.width;

/* Size: the longest line, up to 20 lines, the buttons. */
  winfnt_(&butn_fnt);
  h = btn_h() + U(8) + U(8);
  winfnt_(&help_font);
  w = 0;
  for ( i = 0; i < ilen; i++ ) {
    x = (int) strlen(help_list[i]);
    if (x > help_width) x = help_width;
    x = txt_w(help_list[i],x);
    if (x > w) w = x;
  }
  if (w < U(180)) w = U(180);
  if (ilen > 20) w += U(18);   /* room for the scroll bar */
  xb = (int) *impx;  yb = (int) *impy;
  if (xb == 0) { xb = msgbx.b_left + U(70);  yb = msgbx.b_top - U(20); }
  hb.b_left = xb + U(14);  hb.b_right = hb.b_left + w;
  hb.b_bottom = yb - h;
  hb.b_top = hb.b_bottom - ((ilen > 20) ? 20 : ilen)*(f_height+1);
  if (hb.b_top < U(16)) { y = U(16) - hb.b_top; hb.b_top += y; hb.b_bottom += y; }
  if (hb.b_right > xrt_width - U(18)) {
    x = hb.b_right - xrt_width + U(18);
    if (x > hb.b_left - U(18)) x = hb.b_left - U(18);
    hb.b_left -= x;  hb.b_right -= x;
  }
  g.b_left = hb.b_left - U(14);  g.b_right = hb.b_right + U(14);
  g.b_top = hb.b_top - U(12);  g.b_bottom = hb.b_bottom + h;

  u_width = WIDTH(g); u_height = HEIGHT(g); /* width & height area to save */
  under = XCreatePixmap(theDisp,win,(unsigned int) u_width,(unsigned int) u_height,dispDEEP);
  box_to_pix(win,g,under,u_width,u_height);   /* save rect under g to under */
  help_draw(g,hb,ist,ilen,more,1);
  while (!done) {
    XNextEvent(theDisp, &event);
    step = 0;  ist0 = ist;
    switch (event.type) {
      case VisibilityNotify:
        if (event.xvisibility.state == 0) {
          refreshenv_();
          config_altered = 1;
          winfnt_(&help_font);
          help_draw(g,hb,ist,ilen,more,1);
        }
        break;
      case ConfigureNotify: /* user resized window, clear and then restore. */
        XGetWindowAttributes(theDisp,win,&wa);
        if (start_height != wa.height || start_width != wa.width) {
          start_height = wa.height; start_width = wa.width;
          config_altered = 1;
          refreshenv_();
          winfnt_(&help_font);
          help_draw(g,hb,ist,ilen,more,1);
        }
        break;
      case ButtonPress:
        x = event.xbutton.x;  y = event.xbutton.y;
        if (event.xbutton.button == 4 || event.xbutton.button == 5) {
          if (xboxinside(g,x,y)) step = (event.xbutton.button == 5) ? 3 : -3;      /* wheel: 3 lines */
        } else if (ilen > 20 && xboxinside(help_sb,x,y)) {
          int trk = help_sb.b_bottom - help_sb.b_top, th = trk * 20 / ilen, tt;
          if (th < U(16)) th = U(16);
          tt = help_sb.b_top + (trk - th) * ist / (ilen - 20);
          if (y < tt) step = -20;                       /* above the thumb: page up */
          else if (y > tt + th) step = 20;             /* below: page down */
          else {                                       /* drag the thumb */
            XEvent ev;
            do {
              XNextEvent(theDisp,&ev);
              if (ev.type == MotionNotify) {
                ist = ist0 + (ev.xmotion.y - y) * (ilen - 20) / ((trk - th) > 0 ? (trk - th) : 1);
                if (ist > ilen - 20) ist = ilen - 20;
                if (ist < 0) ist = 0;
                help_draw(g,hb,ist,ilen,more,0);
              }
            } while (ev.type != ButtonRelease);
            ist0 = ist;
          }
        } else if (xboxinside(help_btn[1].b,x,y)) {
          done = TRUE;
          *uresp = 0;
        } else if (more && xboxinside(help_btn[0].b,x,y)) {
          done = TRUE;
          *uresp = 1;
        } else if (event.xbutton.button == 3) {       /* right: copy */
          help_copy(hsel[0] == hsel[2] && hsel[1] >= hsel[3]);
        } else if (event.xbutton.button == 1 && xboxinside(hb,x,y)) {   /* drag: select and copy */
          int l0 = -1, c0 = 0, l, c, n;
          XEvent ev;
          ev = event;
          do {
            if (ev.type == MotionNotify || ev.type == ButtonPress || ev.type == ButtonRelease) {
              x = (ev.type == MotionNotify) ? ev.xmotion.x : ev.xbutton.x;
              y = (ev.type == MotionNotify) ? ev.xmotion.y : ev.xbutton.y;
              l = ist + (y < hb.b_top ? 0 : (y - hb.b_top)/(f_height+1));
              if (l > ist + 19) l = ist + 19;
              if (l > ilen - 1) l = ilen - 1;
              n = help_len(l);
              for (c = 0; c < n; c++) if (hb.b_left + (txt_w(help_list[l],c) + txt_w(help_list[l],c+1))/2 > x) break;
              if (l0 < 0) { l0 = l; c0 = c; }
              if (l < l0 || (l == l0 && c < c0)) { hsel[0] = l; hsel[1] = c; hsel[2] = l0; hsel[3] = c0; }
              else { hsel[0] = l0; hsel[1] = c0; hsel[2] = l; hsel[3] = c; }
              help_draw(g,hb,ist,ilen,more,0);
            }
            if (ev.type == ButtonRelease) break;
            XNextEvent(theDisp,&ev);
          } while (1);
          if (hsel[0] != hsel[2] || hsel[1] < hsel[3]) help_copy(0);
        }
        break;
      case KeyPress:	/* (XKeyEvent)&ev */
        i = XLookupString((XKeyEvent*)&event,buf,80,&ks,(XComposeStatus *) NULL);
        if (i > 0 && (buf[0] == '\r' || buf[0] == '\n' || buf[0] == ' ' || buf[0] == '\033')) {
          done = TRUE;
          *uresp = 0;
        } else if (i > 0 && buf[0] == '\001') {        /* Ctrl-A: select all */
          hsel[0] = hsel[1] = 0;  hsel[2] = ilen-1;  hsel[3] = help_len(ilen-1);
          help_draw(g,hb,ist,ilen,more,0);
          help_copy(1);
        } else if (i > 0 && buf[0] == '\003') {        /* Ctrl-C: copy */
          help_copy(hsel[0] == hsel[2] && hsel[1] >= hsel[3]);
        } else if (i > 0 && buf[0] == '>') step = 20;  /* page with > and < */
        else if (i > 0 && buf[0] == '<') step = -20;
        break;
    }
    if (step != 0 && ilen > 20) {
      ist += step;
      if (ist > ilen - 20) ist = ilen - 20;
      if (ist < 0) ist = 0;
      if (ist != ist0) help_draw(g,hb,ist,ilen,more,0);
    }
  }

  if (config_altered == 0) pix_to_box(under,u_width,u_height,g,win);
  XFreePixmap(theDisp, under);
  while (XPending(theDisp) > 0) XNextEvent (theDisp,&event);	/* flush events */
  winfnt_(&saved_font);  /* Restore original font.  */
  XFlush(theDisp); /* added to force draw */
  if (config_altered == 1) refreshenv_();
}

/* **************  Entry dialogs *************** */
/*
 One line entry with two prompts and the buttons OK, Default, up to two more
 with the text given (alt, alt2) and Help. The open... functions draw
 the dialog, the ask... functions edit the string. Text is measured with the
 current button font, proportional or not. Keys: arrows, Home, End (with Shift
 to select), Ctrl-A select all, Ctrl-C copy, Ctrl-X cut, Ctrl-V paste, Enter ok,
 ESC cancel. Mouse: drag or Shift-click to select, double click to select all,
 middle button to paste the text selected elsewhere.
*/
static struct {                  /* dialog as opened */
  char m1[256],m2[256],alt[80],alt2[80];
  int l1,l2,la,la2,width;        /* text lengths, width of the entry box (characters) */
} askd;
static struct {                  /* text as edited */
  char s[512];
  int len,max,cur,anc,first;     /* length, room, cursor, other end of selection, first char shown */
} asked;

/* Copy a fortran string without trailing blanks; returns its length. */
static int ask_str(char *to,int size,const char *from,int n){
  if (n > size-1) n = size-1;
  while (n > 0 && (from[n-1] == ' ' || from[n-1] == '\0')) n--;
  memcpy(to,from,(size_t)n); to[n] = '\0';
  return n;
}

static dbtn askb[5];             /* buttons shown, what each is for: k ok, d default, 2 alt, 3 alt2, ? help */
static char askb_id[6];

/* Position and draw the dialog: prompts, entry box, buttons. */
static void ask_frame(void){
  int left,w,n = 0;
  long int saved_font = current_font;
  if (saved_font != butn_fnt) winfnt_(&butn_fnt);
  dlg_clear();
  askb_id[n] = 'k';  dbtn_set(&askb[n++],"ok",2,'!');
  askb_id[n] = 'd';  dbtn_set(&askb[n++],"d",1,' ');
  if (!lbl_blank(askd.alt,askd.la)) { askb_id[n] = '2';  dbtn_set(&askb[n++],askd.alt,askd.la,' '); }
  if (!lbl_blank(askd.alt2,askd.la2)) { askb_id[n] = '3';  dbtn_set(&askb[n++],askd.alt2,askd.la2,' '); }
  askb_id[n] = '?';  dbtn_set(&askb[n++],"?",1,' ');
  askb_id[n] = '\0';
  left = dbtn_place(askb,n);
  askbx.b_top = askb[0].b.b_top;  askbx.b_bottom = askb[0].b.b_bottom;
  askbx.b_right = left - U(6);
  w = askd.width*f_width + 2*U(8);
  if (w < U(170)) w = U(170);    /* room for the placeholder */
  askbx.b_left = askbx.b_right - w;
  w = msgbx.b_left + txt_w(askd.m2,askd.l2) + U(8);   /* the lower prompt is beside the box */
  if (askbx.b_left < w) askbx.b_left = w;
  if (askbx.b_left > askbx.b_right - 10*f_width) askbx.b_left = askbx.b_right - 10*f_width;
  dlg_prompts(askd.m1,askd.l1,askd.m2,askd.l2,askbx.b_left);
  XFlush(theDisp);
  if (saved_font != butn_fnt) winfnt_(&saved_font);
}

/* Show the button for id as chosen. */
static void ask_press(char id){
  char *p = strchr(askb_id,id);
  if (p != NULL) dbtn_press(&askb[p-askb_id],150);
}

/* Draw the text (scrolled so that the cursor shows), selection and cursor. */
static void ask_text(void){
  char *s = asked.s;
  int avail = WIDTH(askbx) - 2*U(8), x0 = askbx.b_left + U(8);
  int n,a,b,x,y = mid_base(askbx.b_top,askbx.b_bottom);
  if (asked.cur < asked.first) asked.first = asked.cur;
  while (asked.first < asked.cur && txt_w(s+asked.first,asked.cur-asked.first) > avail) asked.first++;
  while (asked.first > 0 && txt_w(s+asked.first-1,asked.len-asked.first+1) <= avail) asked.first--;
  n = asked.len - asked.first;
  while (n > 0 && txt_w(s+asked.first,n) > avail) n--;
  round_box(askbx,U(6),ui_accent,white,ui_bg);
  if (n > 0) put_text(fst,&xft_color,x0,y,s+asked.first,n);
  else if (asked.len == 0) put_text(fst,&xft_off,x0,y,"enter input here",16);
  a = (asked.cur < asked.anc) ? asked.cur : asked.anc;
  b = (asked.cur < asked.anc) ? asked.anc : asked.cur;
  if (a < asked.first) a = asked.first;
  if (b > asked.first+n) b = asked.first+n;
  if (b > a) {                   /* selection: white text on a dark background */
    x = x0 + txt_w(s+asked.first,a-asked.first);
    flat_box(x,y-fst->ascent,txt_w(s+a,b-a),f_height,ui_accent);
    put_text(fst,&xft_white,x,y,s+a,b-a);
  }
  x = x0 + txt_w(s+asked.first,asked.cur-asked.first);
  flat_box(x,y-fst->ascent,U(1),f_height,fg);
  XFlush(theDisp);
}

/* Character position nearest to window position x. */
static int ask_pos(int x){
  int i,w,last = 0;
  x -= askbx.b_left + U(8);
  for (i = asked.first; i < asked.len; i++) {
    w = txt_w(asked.s+asked.first,i-asked.first+1);
    if (x < (last + w)/2) return i;
    if (last > WIDTH(askbx)) return i;
    last = w;
  }
  return asked.len;
}

/* Replace the selection, if any, by n characters of t. */
static void ask_replace(const char *t,int n){
  int a = (asked.cur < asked.anc) ? asked.cur : asked.anc;
  int b = (asked.cur < asked.anc) ? asked.anc : asked.cur;
  memmove(asked.s+a,asked.s+b,(size_t)(asked.len-b));
  asked.len -= b-a;
  if (n > asked.max - asked.len) { n = asked.max - asked.len; XBell(theDisp,50); }
  if (n > 0) {
    memmove(asked.s+a+n,asked.s+a,(size_t)(asked.len-a));
    memcpy(asked.s+a,t,(size_t)n);
    asked.len += n;
  } else n = 0;
  asked.cur = asked.anc = a+n;
}

/* Act on a key; returns 1 for enter, -1 for ESC, otherwise 0. */
static int ask_key(XKeyEvent *ev){
  KeySym ks; char buf[80],pb[512];
  int n = XLookupString(ev,buf,80,&ks,(XComposeStatus *) NULL);
  int sel = asked.cur != asked.anc, ctrl = ev->state & ControlMask, shift = ev->state & ShiftMask;
  int a = (asked.cur < asked.anc) ? asked.cur : asked.anc;
  int b = (asked.cur < asked.anc) ? asked.anc : asked.cur;
  if (ks==XK_Home || ks==XK_KP_Home || ks==XK_End || ks==XK_KP_End ||
      ks==XK_Left || ks==XK_KP_Left || ks==XK_Right || ks==XK_KP_Right) {
    if (ks==XK_Home || ks==XK_KP_Home) asked.cur = 0;
    else if (ks==XK_End || ks==XK_KP_End) asked.cur = asked.len;
    else if (ks==XK_Left || ks==XK_KP_Left) {
      if (sel && !shift) asked.cur = a;
      else if (asked.cur > 0) asked.cur--;
      else XBell(theDisp,50);
    } else {
      if (sel && !shift) asked.cur = b;
      else if (asked.cur < asked.len) asked.cur++;
      else XBell(theDisp,50);
    }
    if (!shift) asked.anc = asked.cur;
  } else if (ctrl && (ks==XK_a || ks==XK_A)) {
    asked.anc = 0; asked.cur = asked.len;
  } else if (ctrl && (ks==XK_c || ks==XK_C || ks==XK_x || ks==XK_X)) {
    if (!sel && (ks==XK_c || ks==XK_C) && fb_copy()) return 0;   /* text feedback selected */
    if (!sel) { a = 0; b = asked.len; }     /* nothing selected: the whole text */
    edit_copy(asked.s+a,b-a,1);
    if (ks==XK_x || ks==XK_X) { asked.anc = a; asked.cur = b; ask_replace("",0); }
  } else if ((ctrl && (ks==XK_v || ks==XK_V)) || (shift && ks==XK_Insert)) {
    n = edit_paste(pb,511,0);
    if (n > 0) ask_replace(pb,n);
  } else if (n < 1) return 0;
  else if (buf[0] == '\r' || buf[0] == '\n') return 1;
  else if (buf[0] == '\033') return -1;
  else if (buf[0] == '\177' || buf[0] == '\010') {
    if (!sel) {                             /* Delete: next character; Backspace: previous one */
      if (ks==XK_Delete && asked.cur < asked.len) asked.anc = asked.cur + 1;
      else if (asked.cur > 0) asked.anc = asked.cur - 1;
      else { XBell(theDisp,50); return 0; }
    }
    ask_replace("",0);
  } else if (buf[0] >= ' ' && buf[0] < '\177') ask_replace(buf,1);
  else { XBell(theDisp,50); return 0; }
  ask_text();
  return 0;
}

static void ask_open(char *m1,char *m2,char *alt,char *alt2,long int *asklen,int l1,int l2,int la,int la2){
  askd.l1 = ask_str(askd.m1,256,m1,l1);  askd.l2 = ask_str(askd.m2,256,m2,l2);
  askd.la = ask_str(askd.alt,80,alt,la); askd.la2 = ask_str(askd.alt2,80,alt2,la2);
  askd.width = (int) *asklen;
  ask_frame();
}

/* The window was covered or resized: redraw the panels and the model view. */
static void ask_uncover(){
  long int zero = 0, ifrlk = 0;
  refreshenv_();
  if (azi_avail >= 1) chgazi_(&zero,&ifrlk);
}

/* Edit sstr in the dialog opened last. Id: 1 default, 2 alt, 3 alt2 button (int: callers
   pass integer or integer*8 set to zero, and writing a long overwrote what follows it). */
static void ask_run(char *sstr,int *id,int f_len){
  XEvent event;
  XWindowAttributes wa;
  long int impx,impy,ipflg,ishowmoreflg,uresp;
  long int saved_font = current_font;
  int done = FALSE,esc = FALSE,drag = FALSE,redraw,x,y,k;
  int start_height,start_width;
  static Time click = 0;

  XGetWindowAttributes(theDisp,win,&wa);
  start_height = wa.height; start_width = wa.width;
  if (saved_font != butn_fnt) winfnt_(&butn_fnt);
  memset(asked.s,0,sizeof(asked.s));
  asked.max = (f_len > 511) ? 511 : f_len;
  asked.len = ask_str(asked.s,512,sstr,f_len);
  asked.cur = asked.anc = asked.len;  asked.first = 0;
  ask_text();
  XUndefineCursor(theDisp,win);  XDefineCursor(theDisp,win,cross_cursor);

  while (!done) {
    XNextEvent(theDisp, &event);
    redraw = FALSE;
    switch (event.type) {
      case VisibilityNotify:
        if (event.xvisibility.state == 0) { ask_uncover(); redraw = TRUE; }
        break;
      case ConfigureNotify:   /* window resized */
        XGetWindowAttributes(theDisp,win,&wa);
        if (start_height != wa.height || start_width != wa.width) {
          start_height = wa.height; start_width = wa.width;
          ask_uncover(); redraw = TRUE;
        }
        break;
      case MotionNotify:
        if (!drag) break;
        while (XCheckTypedWindowEvent(theDisp,win,MotionNotify,&event)) ;
        x = event.xmotion.x;
        k = ask_pos(x);
        if (x < askbx.b_left + 2 && asked.first > 0) k = asked.first - 1;   /* beyond the edges: scroll */
        if (x > askbx.b_right - 2 && k < asked.len) k++;
        if (k != asked.cur) { asked.cur = k; ask_text(); }
        break;
      case ButtonRelease:
        if (drag && asked.cur != asked.anc) {   /* selected text can be pasted with the middle button */
          k = (asked.cur < asked.anc) ? asked.cur : asked.anc;
          edit_copy(asked.s+k,abs(asked.cur-asked.anc),0);
        }
        drag = FALSE;
        break;
      case ButtonPress:
        x = event.xbutton.x;  y = event.xbutton.y;
        if (xboxinside(askbx,x,y)) {
          if (event.xbutton.button == 1) {
            if (event.xbutton.time - click < 350) {   /* double click */
              asked.anc = 0; asked.cur = asked.len;
            } else {
              asked.cur = ask_pos(x);
              if (!(event.xbutton.state & ShiftMask)) asked.anc = asked.cur;
            }
            click = event.xbutton.time;
            drag = TRUE;
            ask_text();
          } else if (event.xbutton.button == 2) {
            char pb[512];
            asked.cur = asked.anc = ask_pos(x);
            k = edit_paste(pb,511,1);
            if (k > 0) ask_replace(pb,k);
            ask_text();
          } else if (event.xbutton.button == 3) {   /* copy the selected text, or all of it */
            k = (asked.cur < asked.anc) ? asked.cur : asked.anc;
            if (asked.cur == asked.anc) edit_copy(asked.s,asked.len,1);
            else edit_copy(asked.s+k,abs(asked.cur-asked.anc),1);
          }
        } else if ((k = dbtn_at(askb,(int) strlen(askb_id),x,y)) >= 0) {
          ask_press(askb_id[k]);
          if (askb_id[k] == '?') {
            impx = 0; impy = 0; ishowmoreflg = 0; uresp = 0;
            ipflg = (help_lines > 20) ? 1 : 0;
            egphelp_(&impx,&impy,&ipflg,&ishowmoreflg,&uresp);
            redraw = TRUE;
          } else {
            done = TRUE;
            if (askb_id[k] == 'd') *id = 1;
            if (askb_id[k] == '2') *id = 2;
            if (askb_id[k] == '3') *id = 3;
          }
        } else {
          aux_menu((XEvent *) &event);   /* text scrolled, image control etc. */
          redraw = TRUE;
        }
        break;
      case KeyPress:
        k = ask_key((XKeyEvent *) &event);
        if (k == 1) ask_press('k');
        if (k == -1) esc = TRUE;
        if (k != 0) done = TRUE;
        break;
    }
    if (redraw) {
      if (current_font != butn_fnt) winfnt_(&butn_fnt);
      ask_frame();
      ask_text();
    }
  }
  while (XPending(theDisp) > 0) XNextEvent(theDisp,&event);   /* flush events */

  if (esc) {                     /* ESC: the cancel button, the string is not changed */
    if (is_cancel(askd.alt,askd.la)) *id = 2;
    else if (is_cancel(askd.alt2,askd.la2)) *id = 3;
  } else {
    memset(sstr,' ',(size_t) f_len);
    memcpy(sstr,asked.s,(size_t) asked.len);
  }
  XUndefineCursor(theDisp,win);  XDefineCursor(theDisp,win,arrow_cursor);
  if (saved_font != butn_fnt) winfnt_(&saved_font);
}

/* The functions called from fortran: no, one (alt or cancel) or two more buttons. */
void openaskbox_(char *msg1,char *msg2,long int *asklen,int len1,int len2)
{ ask_open(msg1,msg2,"","",asklen,len1,len2,0,0); }

void openaskaltbox_(char *msg1,char *msg2,char *alt,long int *asklen,int len1,int len2,int len3)
{ ask_open(msg1,msg2,alt,"",asklen,len1,len2,len3,0); }

void openaskcnclbox_(char *msg1,char *msg2,char *cncl,long int *asklen,int len1,int len2,int len3)
{ ask_open(msg1,msg2,cncl,"",asklen,len1,len2,len3,0); }

void openask2altbox_(char *msg1,char *msg2,char *alt,char *alt2,long int *asklen,int len1,int len2,int len3,int len4)
{ ask_open(msg1,msg2,alt,alt2,asklen,len1,len2,len3,len4); }

void askdialog_(char *sstr,int *id,long int *iq,int f_len)
{ (void) iq; ask_run(sstr,id,f_len); }

void askaltdialog_(char *sstr,char *alt,int *id,long int *iq,int f_len,int a_len)
{ (void) alt; (void) iq; (void) a_len; ask_run(sstr,id,f_len); }

void askcncldialog_(char *sstr,char *cncl,int *id,long int *iq,int f_len,int a_len)
{ (void) cncl; (void) iq; (void) a_len; ask_run(sstr,id,f_len); }

void ask2altdialog_(char *sstr,char *alt,char *alt2,int *id,long int *iq,int f_len,int a_len,int b_len)
{ (void) alt; (void) alt2; (void) iq; (void) a_len; (void) b_len; ask_run(sstr,id,f_len); }

/* **************  Write prompts in dialogue box *************** */
/*
 Passed two strings (as in USRMSG) and their lengths writes into
 dialogue box (msgbx) after clearing the box.
*/
void msgbox_(msg1,msg2,len1,len2)
  char      *msg1,*msg2;
  int  len1,len2;      /* lengths as supplied by fortran      */
{
  int lm1, lm2;     /* local string lengths found by test  */
  long int saved_font = current_font;

  winfnt_(&butn_fnt);
  f_to_c_l(msg1,&len1,&lm1);
  f_to_c_l(msg2,&len2,&lm2);
  dlg_clear();
  put_text(fst,&xft_color,msgbx.b_left+U(8),msgbx.b_top+fst->ascent,msg1,lm1);
  put_text(fst,&xft_color,msgbx.b_left+U(8),mid_base(msgbx.b_bottom-btn_h(),msgbx.b_bottom),msg2,lm2);
  XFlush(theDisp);  /* added to force draw */
  winfnt_(&saved_font);
  return;
} /* msgbox */

/* **************  Choices *************** */
/*
 The two prompts and n buttons, answered with the mouse or the keys a, b, c...
 Enter and space pick the default button (blue), if there is one.
 (any key if there is only one). Returns the number of the button from 1.
*/
static int choice_run(char *msg1, int lm1, char *msg2, int lm2, dbtn *d, int n, int anykey)
{
  XEvent event;
  XWindowAttributes wa;
  KeySym ks;
  char buf[80];
  int k, ans = 0, redraw = TRUE, iaux;
  int start_height, start_width;
  long int saved_font = current_font;

  winfnt_(&butn_fnt);
  XGetWindowAttributes(theDisp,win,&wa);
  start_height = wa.height; start_width = wa.width;
  XUndefineCursor(theDisp,win);  XDefineCursor(theDisp,win,cross_cursor);
  while (ans == 0) {
    if (redraw) {
      winfnt_(&butn_fnt);
      dlg_clear();
      dlg_prompts(msg1,lm1,msg2,lm2,dbtn_place(d,n));
      XFlush(theDisp);
      redraw = FALSE;
    }
    XNextEvent(theDisp, &event);
    switch (event.type) {
      case VisibilityNotify: /* user obscured window so refresh window and dialogue */
        if (event.xvisibility.state == 0) { ask_uncover(); redraw = TRUE; }
        break;
      case ConfigureNotify: /* window resized */
        XGetWindowAttributes(theDisp,win,&wa);
        if (start_height != wa.height || start_width != wa.width) {
          start_height = wa.height; start_width = wa.width;
          ask_uncover(); redraw = TRUE;
        }
        break;
      case ButtonPress:
        k = dbtn_at(d,n,event.xbutton.x,event.xbutton.y);
        if (k >= 0) ans = k + 1;
        else {
          iaux = aux_menu((XEvent *) &event);	/* check and see if text scrolled etc. */
          (void) iaux;
          redraw = TRUE;
        }
        break;
      case KeyPress:
        if (is_ctrl_c((XKeyEvent*)&event)) { fb_copy(); break; }
        k = XLookupString((XKeyEvent*)&event,buf,80,&ks,(XComposeStatus *) NULL);
        if (anykey) ans = 1;
        else if (k > 0) {
          k = tolower((unsigned char) buf[0]) - 'a' + 1;
          if (k >= 1 && k < n) ans = k;         /* the last one is help */
          if (buf[0] == '\r' || buf[0] == '\n' || buf[0] == ' ')
            for (k = 0; k < n; k++) if (d[k].style == '!') ans = k + 1;
        }
        break;
    }
  }
  winfnt_(&butn_fnt);
  dbtn_press(&d[ans-1],150);
  while (XPending(theDisp) > 0) XNextEvent (theDisp,&event);	/* flush events */
  XUndefineCursor(theDisp,win);  XDefineCursor(theDisp,win,arrow_cursor); /* turn on arrow cursor */
  if (anykey || ans < n) dlg_clear();
  winfnt_(&saved_font);
  XFlush(theDisp);
  return ans;
}

/* Prompts and one button (usually continue), for which any key will do. */
void continuebox_(msg1,msg2,opta,len1,len2,len3)
  char    *msg1,*msg2;         /* character strings for each line */
  char    *opta;         /* action box (usually continue) */
  int len1,len2,len3;     /* lengths as supplied by fortran (ignored) */
{
  dbtn d;
  int lm1,lm2,lm3;
  f_to_c_l(msg1,&len1,&lm1); f_to_c_l(msg2,&len2,&lm2); f_to_c_l(opta,&len3,&lm3);
  dbtn_set(&d,opta,lm3,'!');
  choice_run(msg1,lm1,msg2,lm2,&d,1,1);
} /* continuebox */

/* Two to seven choices and help, for which 8 is returned. */
void abcdefbox_(msg1,msg2,opta,optb,optc,optd,opte,optf,optg,ok,len1,len2,len3,len4,len5,len6,len7,len8,len9)
  char    *msg1,*msg2;		/* character strings for each line */
  char    *opta,*optb,*optc,*optd,*opte,*optf,*optg;	/* character strings for options */
  int len1,len2,len3,len4,len5,len6,len7,len8,len9;	/* lengths as supplied by fortran (ignored) */
  long int *ok;                /* returned 1=option a picked, 2=option b picked etc. */
{
  char *o[7]; int l[7], i, n = 1, lm, lm1, lm2;
  dbtn d[8];
  o[0] = opta; o[1] = optb; o[2] = optc; o[3] = optd; o[4] = opte; o[5] = optf; o[6] = optg;
  l[0] = len3; l[1] = len4; l[2] = len5; l[3] = len6; l[4] = len7; l[5] = len8; l[6] = len9;
  f_to_c_l(msg1,&len1,&lm1); f_to_c_l(msg2,&len2,&lm2);
  for (i = 0; i < 7; i++) {
    f_to_c_l(o[i],&l[i],&lm);
    if (i == 0 || lm > 1) { dbtn_set(&d[i],o[i],lm,' ');  n = i + 1; }
    else dbtn_set(&d[i]," ",1,' ');
  }
  dbtn_set(&d[n],"?",1,' ');
  i = choice_run(msg1,lm1,msg2,lm2,d,n+1,0);
  *ok = (long int) ((i > n) ? 8 : i);
} /* abcdefbox */

/* **************  Open a two-eight choice box *************** */
/*
 Passed the prompts; the choices are in choice_list (see upd_box_choices).
 If help is selected ok is returned as 9 which should be trapped by calling code.
*/
void openmultibox_(msg1,msg2,ok,len1,len2)
  char    *msg1,*msg2;		/* character strings for each line */
  int len1,len2;	        /* lengths as supplied by fortran (ignored) */
  long int *ok;                 /* returned 1=option a picked, 2=option b picked etc. */
{
  dbtn d[9];
  char t[84];
  int i, n = 0, lm, lm1, lm2;
  f_to_c_l(msg1,&len1,&lm1); f_to_c_l(msg2,&len2,&lm2);
  for (i = 0; i < 8; i++) {
    dbtn_set(&d[i],choice_list[i],choice_list_w[i],' ');
    if (i > 0 && choice_list_w[i] > 1) n = i + 1;
    lm = (int) strlen(d[i].s);
    if (lm > 4 && strcmp(d[i].s+lm-4," (d)") == 0) {     /* default */
      strcpy(t,d[i].s);  dbtn_set(&d[i],t,lm-4,'!');
    }
  }
  if (n < 2) return;	/* if less than 2 choices there is a problem. */
  dbtn_set(&d[n],"?",1,' ');
  i = choice_run(msg1,lm1,msg2,lm2,d,n+1,0);
  *ok = (long int) ((i > n) ? 9 : i);
} /* openmultibox */

/* ****** drscrollbar : draw scroll bar beside text feedback ********** */
/* Slim, at the right of the text, with line up and down arrows at its ends. */
void drscrollbar()
{
  int bottom, height, totsize, w = U(12);

  scroll.b_right = ptext.b_right - U(4);
  scroll.b_left = scroll.b_right - w;
  scroll.b_top = disp.b_top;
  scroll.b_bottom = disp.b_bottom;
  flat_box(scroll.b_left,scroll.b_top,w+1,scroll.b_bottom-scroll.b_top+1,white);
  scrup = scroll;  scrup.b_bottom = scroll.b_top + w;
  scrdn = scroll;  scrdn.b_top = scroll.b_bottom - w;

/* Calculate the size of the visible text wrt amount of text in buffer */
  scrollbar = scroll;
  totsize = scrdn.b_top - scrup.b_bottom - 1;
  if ( edisp_index > tfb_limtty ) {
    sym_tri(scrup,'u',ui_thumb,white);
    sym_tri(scrdn,'d',ui_thumb,white);
    height = (int) ((tfb_limtty * totsize)/edisp_index );
    if (height < U(16)) height = U(16);   /* keep the thumb visible with long feedback */
    bottom = (int) (((edisp_index-scroll_index) * totsize)/edisp_index );
    if ((bottom+height) > totsize) bottom = totsize - height;
  } else {      /* all shown: no thumb */
    scrollbar.b_top = scrup.b_bottom;  scrollbar.b_bottom = scrdn.b_top;
    return;
  }
  scrollbar.b_bottom = scrdn.b_top - bottom - 1;
  scrollbar.b_top = scrollbar.b_bottom - height;
  { box t = scrollbar;
    t.b_left += U(3);  t.b_right -= U(3);
    round_box(t,U(3),ui_thumb,ui_thumb,white); }
  return;
} /* drscrollbar */

/* An invisible window over a gap that shows a resize cursor. */
static void gap_window(Window *w, box b, unsigned int cursor)
{
  if (b.b_right <= b.b_left || b.b_bottom <= b.b_top) { if (*w != 0) XUnmapWindow(theDisp,*w); return; }
  if (*w == 0) {
    XSetWindowAttributes swa;
    swa.cursor = XCreateFontCursor(theDisp,cursor);
    *w = XCreateWindow(theDisp,win,0,0,1,1,0,0,InputOnly,CopyFromParent,CWCursor,&swa);
  }
  XMoveResizeWindow(theDisp,*w,b.b_left,b.b_top,
    (unsigned int)(b.b_right-b.b_left),(unsigned int)(b.b_bottom-b.b_top));
  XMapWindow(theDisp,*w);
}

/* **************  Open a text display box *************** */
/*
 Passed the character width of the main control menu, the number of
 lines of text to leave at the bottom for a dialogue box, the number
 of lines of text to be displayed within it, the display font to be
 used in subsequent calls to Egdisp.
 Returns the overall pixel width & height.
 disp_opend is a static flag so that other facilities know there is
 a text display box.
 Range checking to make sure that it does not squeeze any graphic
 display area beyond endurance.
*/
void opengdisp_(menu_char,displ_l,dialogue_l,gdw,gdh)
 long int *menu_char,*displ_l,*dialogue_l,*gdw,*gdh;
{
  int lines = (int) *displ_l; /* page length */
  long int saved_font = current_font;

  if (*dialogue_l != 0) dialogue_lines = 2;
  disp_opened = 1;                 /* signal that display box exists */
  panel_sides((int) *menu_char);
  disp.b_bottom = ptext.b_bottom - U(7);
  disp.b_left  = ptext.b_left + U(9);
  disp.b_right = ptext.b_right - U(4);

  winfnt_(&disp_fnt);	/* Reload the text display font. */
/*
 Make sure disp.b_top is well below the top of the window.
 If truncation pass back the number of lines allowed.
*/
  disp.b_top = disp.b_bottom - ((f_height+1) * lines) - 4;
  if (disp.b_top < U(100)) {
    disp.b_top = U(100);
    lines = (int) ((disp.b_bottom - disp.b_top) / (f_height+1));
    *displ_l = lines;
  }
  disp_lines = lines;              /* signal number of available lines */
  ptext.b_top = disp.b_top - U(7);
  draw_panel(ptext);
  drscrollbar();

/* the gaps: drag them to resize the panels */
  barbx.b_top = ptext.b_top - gap();  barbx.b_bottom = ptext.b_top;
  barbx.b_left = ptext.b_left;  barbx.b_right = ptext.b_right;
  gap_window(&barwin,barbx,XC_sb_v_double_arrow);
  mbarbx.b_left = ptext.b_right;  mbarbx.b_right = pmenu.b_left;
  mbarbx.b_top = pmenu.b_top;  mbarbx.b_bottom = pmenu.b_bottom;
  gap_window(&mbarwin,mbarbx,XC_sb_h_double_arrow);
  lbarbx = mbarbx;  lbarbx.b_left = pfeat.b_right;  lbarbx.b_right = ptext.b_left;
  if (cfg_boxs < 0 || !feat_wide) lbarbx.b_left = lbarbx.b_right;   /* none */
  gap_window(&lbarwin,lbarbx,XC_sb_h_double_arrow);

  if (dbx1_avail != 1) row_draw();
  *gdh= disp.b_bottom - disp.b_top; /* text display box pixel height  */
  *gdw= disp.b_right - disp.b_left; /* text display box pixel width   */
  winfnt_(&saved_font);  /* restore std font */
  return;
} /* opengdisp */


/* Column where text starts after the next gap of two or more blanks in s, from column c; -1 if none. */
static int next_col(const char *s, int c)
{
  int n = (int) strlen(s);
  while (n > 0 && s[n-1] == ' ') n--;
  if (c == 0) while (c < n && s[c] == ' ') c++;
  for (; c+2 < n; c++) if (s[c] == ' ' && s[c+1] == ' ') {
    while (s[c] == ' ') c++;
    return c;
  }
  return -1;
}

/* Line i of the text feedback is part of a table: two gaps or more, or a |, next to another such line. */
static int tab_line(int i)
{
  int c;
  if (i < 1 || i > edisp_index) return 0;
  if (strchr(edisp_list[i],'|') != NULL) return 1;
  c = next_col(edisp_list[i],0);
  return c > 0 && next_col(edisp_list[i],c) > 0;
}

/* Font of line i of the text feedback: tables are in the monospaced font of the same size. */
static XftFont *line_font(int i)
{
  static XftFont **ft[4] = {&fst_0,&fst_1,&fst_2,&fst_3};
  if (edisp_bold[i]) return bold_font();
  if (!classic_fonts && disp_fnt >= 4 && disp_fnt < 8 && tab_line(i) && (tab_line(i-1) || tab_line(i+1)))
    return *ft[disp_fnt-4];
  return fst;
}

static int line_w(int i, const char *s, int n)
{
  XGlyphInfo info;
  if (n <= 0) return 0;
  XftTextExtents8(theDisp,line_font(i),(XftChar8 *) s,n,&info);
  return info.xOff;
}

/* *************** display text *************** */
/*
 disptext displays the text in the text display box defined in opengdisp.
 The string passed will be displayed on a single line
 however if it will  not fit in the box it will be truncated.
*/
void disptext()
{
  int iy,lm1,i,len;
  long int saved_font;
  int j,jstart; 	/* variables for text feedback redisplay */
  char msg2[145];

  free(fb_sel);  fb_sel = NULL;   /* the highlight goes */
  saved_font = current_font;   /* save existing font  */
  if (disp_fnt != saved_font) winfnt_(&disp_fnt);

  len = 144; /* max char width to print */
  disp_lines = (int) ((disp.b_bottom - disp.b_top) / (f_height+1));
  if (disp_lines != tfb_limtty) {
    tfb_line = tfb_line - tfb_limtty + disp_lines;
    tfb_limtty = disp_lines;
  }
/*  fprintf(stderr,"spad values limit %d limtty %d line %d disp_lines %d edisp_index %d\n",
           tfb_limit,tfb_limtty,tfb_line,disp_lines,edisp_index);  */
  j = 0;
  jstart = scroll_index - tfb_line;
  if (jstart < 1) jstart = 1;

  flat_box(disp.b_left,disp.b_top,WIDTH(disp),disp.b_bottom-disp.b_top+U(5),white);  /* Clear area under text. */
  for ( i = jstart; i < (scroll_index +1); i++ ) {
    strcpy(msg2,edisp_list[i]);	/* copy to local */
    f_to_c_l(msg2,&len,&lm1);  if ( lm1 < len ) msg2[lm1] = '\0';
    while (lm1 > 1 && line_w(i,msg2,lm1) > scroll.b_left - disp.b_left - U(6)) lm1--;
    iy = disp.b_top + 1 + ((f_height+1) * (j + 1));
    put_text(line_font(i),&xft_color,disp.b_left+5,iy,msg2,lm1);
    j = j + 1;
  }

  drscrollbar();		/* Update the scroll bar. */
  captext_draw(' ');

  if (disp_fnt != saved_font) winfnt_(&saved_font);  /* Restore font.  */
  XFlush(theDisp); /* added to force draw */
  return;
} /* disptext */

/* fortran: call egbold() shows the next line of text feedback in bold */
void egbold_() { bold_next = 1; }

/* *************** text display box *************** */
/*
 egdisp takes a string from f77 and attempts to display
 it in the text display box.
*/
void egdisp_(msg,line,len)
  char  *msg;                 	 /* character string  */
  int len;              	 /* length from f77   */
  long int *line;             	 /* position indicator */
{
  int i;		 /* local string length */
  char msg2[145];

  if( len <= 1 )return; /* don`t bother if no characters */

  /* move msg to msg2, and null-terminate --- otherwise strcpy may
     do weird and not-so-wonderful things.
     Note:
       - strncpy can deal with non-null-terminated strings.
       - len <= 124 in all cases
     use of strncpy is broublesome on gcc4
  */
  // strncpy(msg2,msg,len);
  // msg2[len+1] = '\0';

/* add message to the queue */
  if(edisp_index < EDISP_LIST_LEN-1) {
    edisp_index++;
    strncpy(edisp_list[edisp_index],msg,len);	/* copy to static array */
  } else {
    for ( i = 0; i < EDISP_LIST_LEN-1; i++ ) {
      strncpy(edisp_list[i],edisp_list[i+1],144);	/* shift array up */
      edisp_bold[i] = edisp_bold[i+1];
    }
    strncpy(edisp_list[EDISP_LIST_LEN-1],msg,len);   /* copy to static array */
  }
  edisp_bold[edisp_index] = (char) bold_next;  bold_next = 0;
  scroll_index = edisp_index;		/* force scroll bar to bottom, so new line is visible */
  disptext();
  return;
} /* egdisp  */

/* ******* passes current state of spad common block (to help refresh of text feedback) */
void espad_(llimit,llimtty,lline)
  long int *llimit,*llimtty,*lline;   /* same as spad common block */
{
  tfb_limit = (int) *llimit; tfb_limtty = (int) *llimtty; tfb_line = (int) *lline;
  return;
}
/* NEXT 2 FUNCTIONS COMMENTED OUT */

/* *************** ESRU > DH. ***************
   instantiate pipe input and output channels.
 */

/* link in one of the various command.c handlers depending on the application */
/* extern void (*command)();  declare as "void command(char *, int *)" */

/* setdh_(channelin,channelout)  */
/*   long int *channelin, *channelout;    pipe in and out   */
/* {  */
/*   pipin  = *channelin;  */
/*   pipout = *channelout;  */
/*   ipcommands(pipin,command);     set handler up  */
/* }  */

/*
 todh takes a string from f77 and attempts to send it
 out channel ?? to the dialogue hander.
 The string passed will be displayed on a single line
 however if it will  not fit in the box it will be truncated.
 */

/* todh_(concept,msg,lenc,lenm)  */
/*   char  *concept, *msg;               character string  */
/*   long int *lenc, *lenm;                message lengths from f77   */
/* {
  static char	tmpstr[124];
  sprintf(tmpstr,"%s\t%s\n",concept,msg);
  write(pipout,tmpstr,(int)strlen(tmpstr));

 */

/* ******  Routine to clear text display box. ********** */
/*
 Clears text display box.
*/
void egdispclr_()
{
 flat_box(disp.b_left,disp.b_top,WIDTH(disp),disp.b_bottom-disp.b_top+U(5),white);
 drscrollbar();
 captext_draw(' ');
 return;
}

/* ***** draw a pixel point **** */
void drawpoint(xa,ya)
  int xa,ya;
{
  XDrawPoint(theDisp,win,theGC,xa,ya);
}

/* ******  Routine to track mouse in view box. ********** */
void trackview_(ichar,irx,iry)
 long int *ichar,*irx,*iry;	/* character returned, mouse position	*/
{
  XEvent event;
  XWindowAttributes wa;
  KeySym     ks;
  static char buf[80];
  int	no_valid_event;
  int	x,y;
  static int blen = 0;
  unsigned int start_height,start_width;

/* remember position and size of the whole module (so as to detect changes) */
  XGetWindowAttributes(theDisp,win,&wa);
  start_height = (unsigned int)wa.height; start_width = (unsigned int)wa.width;

  XUndefineCursor(theDisp,win);  XDefineCursor(theDisp,win,cross_cursor);
  no_valid_event = TRUE;
  while ( no_valid_event) {
    XNextEvent(theDisp, &event);
    switch (event.type) {
      case VisibilityNotify:
/* debug fprintf(stderr,"trackview: vis event %d\n",event.xvisibility.state); */
        if(event.xvisibility.state == 0 ) {
          refreshenv_();
        }
        break;
      case ConfigureNotify: /* user resized window, clear and then restore dialogue. */
        XGetWindowAttributes(theDisp,win,&wa);
        if(start_height == (unsigned int)wa.height && start_width == (unsigned int)wa.width) {	/* no need to update window */
          no_valid_event = TRUE;
        }
        if(start_height != (unsigned int)wa.height || start_width != (unsigned int)wa.width) {	/* window resized so force update */
/* debug  fprintf(stderr,"trackview detected configure event\n"); */
          refreshenv_();
        }
        break;
      case ButtonPress:
        *irx = x = event.xbutton.x;  *iry = y = event.xbutton.y;
        *ichar = (long int)event.xbutton.button;
        if (xboxinside(viewbx,x,y)){
          no_valid_event = FALSE;
          drawpoint(x,y);
          drawpoint(x+5,y+5);
          break;
        }
      case KeyPress:	/* (XKeyEvent)&ev */
        blen = XLookupString((XKeyEvent*)&event,buf,80,&ks,(XComposeStatus *) NULL);
        if(blen > 0) {
          *ichar = buf[0];
/* debug  fprintf(stderr,"in trackview %c \n",buf[0]); */
          no_valid_event = FALSE;
        }
    }
  }
  if(XPending(theDisp) > 0) {
    while ( XPending(theDisp) > 0) {
      XNextEvent (theDisp,&event);	/* flush events */
    }
  }
  XUndefineCursor(theDisp,win);  XDefineCursor(theDisp,win,arrow_cursor); /* turn on arrow cursor */
  return;
}

/* ******  Routine to allow mouse control in view box without menu. ********** */
/* assumes azi_avail is 1 (i.e. view control buttons are active) */
void controlview_()
{
  XEvent event;
  XWindowAttributes wa;
  KeySym     ks;
  static char buf[80];
  int	no_valid_event;
  int	x,y,butid;
  int x_old,y_old,ifrlk,idx,idy;
  static int blen = 0;
  unsigned int start_height,start_width;
  long int saved_font;
  int bottom,left;

/* remember position and size of the whole module (so as to detect changes) */
  XGetWindowAttributes(theDisp,win,&wa);
  start_height = (unsigned int)wa.height; start_width = (unsigned int)wa.width;

  no_valid_event = TRUE;
  while ( no_valid_event) {
    XNextEvent(theDisp, &event);
    switch (event.type) {
      case VisibilityNotify:
/* debug fprintf(stderr,"trackview: vis event %d\n",event.xvisibility.state); */
        if(event.xvisibility.state == 0 ) {
          refreshenv_();
        }
        break;
      case ConfigureNotify: /* user resized window, clear and then restore dialogue. */
        XGetWindowAttributes(theDisp,win,&wa);
        if(start_height == (unsigned int)wa.height && start_width == (unsigned int)wa.width) {	/* no need to update window */
          no_valid_event = TRUE;
        }
        if(start_height != (unsigned int)wa.height || start_width != (unsigned int)wa.width) {	/* window resized so force update */
/* debug  fprintf(stderr,"trackview detected configure event\n"); */
          refreshenv_();
        }
        break;
      case ButtonPress:
        x = event.xbutton.x;  y = event.xbutton.y;
        butid = (int)event.xbutton.button;
        if (xboxinside(viewbx,x,y)){

  /* inside graphics display */
  /* act depending on which button was pressed */

  /* left mouse click */
  /* if view controls are present, enable freelook until mouse is released */
          if (butid==1) {
            if (azi_avail >=1) {
              x_old=x;
              y_old=y;
              no_valid_event = TRUE;
              while (no_valid_event) {
                XNextEvent(theDisp,&event);
                switch (event.type) {
                  case MotionNotify: /* while mouse is moving track position  */
                    x = event.xmotion.x; y = event.xmotion.y;
                    idx=x-x_old; idy=y-y_old;
                    ifrlk=1;
                    if (abs(idx)>10) {
                      chgazi_(&idx,&ifrlk);
                      x_old=x;
                    }
                    if (abs(idy)>10) {
                      chgelev_(&idy,&ifrlk);
                      y_old=y;
                    }
                    break;
                  case ButtonRelease:   /* button released so jump out of loop  */
                    idx=0;
                    ifrlk=0;
                    chgazi_(&idx,&ifrlk);
                    no_valid_event = FALSE;
                    break;
                  default:
                    no_valid_event = TRUE;
                    break;
                }
              }
            }

  /* right mouse click */
  /* if view controls are present, enable pan until mouse is released */
          } else if (butid==3) {
            if (azi_avail >=1) {
              x_old=x;
              y_old=y;
              no_valid_event = TRUE;
              while (no_valid_event) {
                XNextEvent(theDisp,&event);
                switch (event.type) {
                  case MotionNotify: /* while mouse is moving track position  */
                    x = event.xmotion.x; y = event.xmotion.y;
                    idx=x-x_old; idy=y-y_old;
                    ifrlk=1;
                    if (abs(idx)>10 || abs(idy)>10) {
                      chgpan_(&idx,&idy,&ifrlk);
                      x_old=x; y_old=y;
                    }
                    break;
                  case ButtonRelease:   /* button released so jump out of loop  */
                    idx=0; idy=0;
                    ifrlk=0;
                    chgpan_(&idx,&idy,&ifrlk);
                    no_valid_event = FALSE;
                    break;
                  default:
                    no_valid_event = TRUE;
                    break;
                }
              }
            }

  /* middle mouse click */
  /* if view controls are present, return to optimum view bounds */
          } else if (butid==2) {
            if (azi_avail>=1) {
              optview_();
              no_valid_event = TRUE;
              while (no_valid_event) {
                XNextEvent(theDisp,&event);
                switch (event.type) {
                  case ButtonRelease:   /* button released so jump out of loop  */
                    no_valid_event = FALSE;
                    break;
                  default:
                    no_valid_event = TRUE;
                    break;
                }
              }
            }

  /* mouse wheel up/down */
  /* if view controls are present, zoom in/out */
          } else if (butid==4 || butid==5) {
            if (azi_avail>=1) {
              idx=butid-3;
              chgzoom_(&idx);
              no_valid_event = TRUE;
              while (no_valid_event) {
                XNextEvent(theDisp,&event);
                switch (event.type) {
                  case ButtonRelease:   /* button released so jump out of loop  */
                    no_valid_event = FALSE;
                    break;
                  default:
                    no_valid_event = TRUE;
                    break;
                }
              }
            }
          }
        }
        no_valid_event = TRUE;
        break;

      case KeyPress:	/* (XKeyEvent)&ev */
        blen = XLookupString((XKeyEvent*)&event,buf,80,&ks,(XComposeStatus *) NULL);

/* Space bar tells us to exit this loop and return */
        if(ks==XK_space) {
          no_valid_event = FALSE;

/* Arrow keys activate rotation buttons as normal */
        } else if (ks==XK_Left || ks==XK_KP_Left) { /* left arrow pressed */
          no_valid_event = TRUE;
          do_button("aziminus");
        } else if (ks==XK_Right || ks==XK_KP_Right) { /* right arrow pressed */
          no_valid_event = TRUE;
          do_button("aziplus");
        } else if (ks==XK_Up || ks==XK_KP_Up) { /* up arrow pressed */
          no_valid_event = TRUE;
          do_button("elevplus");
        } else if (ks==XK_Down || ks==XK_KP_Down) { /* down arrow pressed */
          no_valid_event = TRUE;
          do_button("elevminus");
        }
        break;
    }
  }
  if(XPending(theDisp) > 0) {
    while ( XPending(theDisp) > 0) {
      XNextEvent (theDisp,&event);	/* flush events */
    }
  }
  return;
}


/* *************** ESRU line drawing routine to file. *************** */
/*
 Write eline attributes to file.
*/
void elinewwc_(x,y,operation)
  long int *x, *y, *operation;
{

/* If echo send parameters to wwc file */
   if ( wwc_ok == 1) {
     fprintf(wwc,"*eline\n");
     fprintf(wwc,"%ld %ld %ld\n",*x,*y,*operation);
   }
   return;
}


/* *************** ESRU line drawing routine. *************** */
/*
 co-ords, operation flag equiv to fwwutil parameters:
	1=move to absolute pixel coord,
	0=draw line to absolute pixel coord,
	3=move to relitive pixel coord,
	2=draw line to relitive pixel coord.
*/
void eline_(long int* x,long int* y,long int* operation)
{
  int x1,y1,op;

/* If echo send parameters to wwc file */
   if ( wwc_ok == 1) {
     fprintf(wwc,"*eline\n");
     fprintf(wwc,"%ld %ld %ld\n",*x,*y,*operation);
   }
   x1 = (int) *x;
   y1 = (int) *y;
   op = (int) *operation;

   if      (op == 0) {    /* LNDRAWABS */
     if (!smooth_line(xold,yold,x1,y1,1)) XDrawLine(theDisp,win,theGC,xold,yold,x1,y1);
     xold = x1; yold = y1;
   } else if (op == 1) {  /* LNMOVEABS */
     xold = x1; yold = y1;
   } else if (op == 2) {  /* LNDRAWREL */
     if (!smooth_line(xold,yold,xold+x1,yold+y1,1)) XDrawLine(theDisp,win,theGC,xold,yold,xold+x1,yold+y1);
     xold = xold+x1; yold = yold+y1;
   } else if (op == 3) {  /* LNMOVEREL */
     xold = xold+x1; yold = yold+y1;
   }
   return;
}

/* *************** User units to pixel coords. *************** */
/*
 Based on scaling data passed to linescale this returns the pixel
 co-ords for a particular sets of user data.
*/
void u2pixel_(float* ux,float* uy,long int* ix,long int* iy)
{
  float x,y;
  x = *ux;
  y = *uy;

  x=(x + x_add) * x_scale;
  y=(y + y_add) * y_scale;

  *ix = (long int) x_off + (long int) x;
  *iy = (long int) y_off - (long int) y;
  return;
}

/* *************** pixel coords to user units  *************** */
/*
 Based on scaling data passed to linescale this returns the grid
 co-ords for a particular set of input pixcel co-ords.
*/
void pixel2u_(long int* ux,long int* uy,float* gx,float* gy)
{
  long int x,y;
  x = *ux;
  y = *uy;

  x = x -  x_off;
  y = y_off - y;

  *gx= (float) (x/x_scale) - (float) x_add;
  *gy= (float) (y/y_scale) - (float) y_add;

  return;
}

/* *************** General line plotting to wwc file. *************** */
/*
 As below, but outputs lines to wwc file without drawing them.
*/
 void etplotwwc_(ux,uy,updown,sym)
   float *ux, *uy;
   long int *updown, *sym;
 {
   float x,y;
   int isymbol,iupd,x1,x2,y1,y2;
   long int lx1,lx2,ly1,ly2,ipdis,isz,gs;

 /* If echo send parameters to wwc file */
   if ( wwc_ok == 1) {
     fprintf(wwc,"*etplot\n");
     fprintf(wwc,"%f %f %ld %ld\n",*ux,*uy,*updown,*sym);
    }
    return;
  }

/* *************** General line plotting. *************** */
/*
 Based on scaling data passed to linescale this draws a solid or
 dashed or dotted line or symbol as in tplot.
 Updown = 0 is pen up, > 0 pen down, -1 to -100 dashed line,
          -101 to -200 chain line, -201 to -300 dotted line,
 in each case the spacing of dashes etc is defined by the value
 ie. -4 is a dashed line 4 pixels long, -203 is dots @ 3 pixels.

 sym is the symbol number to plot, if 0 then no symbol, otherwise
 map tplot conventions to esymbol.

*/
void etplot_(ux,uy,updown,sym)
  float *ux, *uy;
  long int *updown, *sym;
{
  float x,y;
  int isymbol,iupd,x1,x2,y1,y2;
  long int lx1,lx2,ly1,ly2,ipdis,isz,gs;

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1) {
    fprintf(wwc,"*etplot\n");
    fprintf(wwc,"%f %f %ld %ld\n",*ux,*uy,*updown,*sym);
   }

  x = *ux;
  y = *uy;
  isymbol = (int) *sym;
  iupd = (int) *updown;

  x=(x + x_add) * x_scale;
  y=(y + y_add) * y_scale;

  x2 = x_off + (int) x;
  y2 = y_off - (int) y;

  x1 = xold;
  y1 = yold;

/* long ints for internal calls */
  lx1=x1; ly1=y1; lx2=x2; ly2=y2;
  wwc_macro = 1;    /* if echoing commands, turn off till end of etplot */
  if(iupd == 0) {
      xold = x2; yold = y2;      /* move to position */
  } else if (iupd > 0) {
      if (!smooth_line(x1,y1,x2,y2,1)) XDrawLine(theDisp,win,theGC,x1,y1,x2,y2);  /* solid line */
  } else if ((iupd < 0 && iupd > -100)) {
      ipdis= abs(iupd);
      edash_(&lx1,&ly1,&lx2,&ly2,&ipdis);           /* dashed line      */
  } else if ((iupd < -101 && iupd > -200)) {
      ipdis= abs(iupd)-100;
      echain_(&lx1,&ly1,&lx2,&ly2,&ipdis);          /* chain line       */
  } else if ((iupd < -201 && iupd > -300)) {
      ipdis= abs(iupd)-200;
      edline_(&lx1,&ly1,&lx2,&ly2,&ipdis);          /* dotted line      */
  } else if ((iupd < -301 && iupd > -400)) {
      edwline_(&lx1,&ly1,&lx2,&ly2);                /* thick line       */
  } else if ((iupd < -401 && iupd > -500)) {
      etwline_(&lx1,&ly1,&lx2,&ly2);                /* tripple line     */
  }

/* Symbol plotting */
  isz=0;
  switch ( isymbol ) {
    case 0:  gs=-1;  break;  /* nothing */
    case 1:  gs=9;   break;  /* x */
    case 2:  gs=13;  break;  /* small down arrow */
    case 3:  gs=12;  break;  /* small up arrow */
    case 4:  gs=0;   break;  /* square */
    case 5:  gs=1;   break;  /* small triangle */
    case 6:  gs=8;   break;  /* big dot */
    case 7:  gs=4;   break;  /* lw right triangle */
    case 8:  gs=5;   break;  /* lw left triangle */
    case 9:  gs=6;   break;  /* up left triangle */
    case 10: gs=7;   break;  /* up right triangle */
    case 11: gs=11;  break;  /* + */
    case 12: gs=14;  break;  /* > arrow */
    case 13: gs=15;  break;  /* < arrow */
    case 14: gs=3;   break;  /* diamond */
    case 15: gs=2;   break;  /* upside down triangle */
    case 16: gs=10;  break;  /* large * */
    case 17: gs=32;  break;  /* small dot */
    case 18: gs=16;  break;  /* dot with | */
    case 19: gs=17;  break;  /* dot with - */
    case 20: gs=18;  break;  /* solid triangle */
    case 21: gs=19;  break;  /* upside down solid triangle */
    case 22: gs=20;  break;  /* solid lower right triangle */
    case 23: gs=21;  break;  /* solid lower left triangle */
    case 24: gs=22;  break;  /* solid upper left triangle */
    case 25: gs=23;  break;  /* solid upper right triangle */
    case 26: gs=24;  break;  /* solid diamond */
    case 27: gs=26;  break;  /* diamond with | */
    case 28: gs=28;  break;  /* diamond with - */
    case 29: gs=30;  break;  /* solid left arrow */
    case 30: gs=31;  break;  /* solid right arrow */
    case 31: gs=32;  break;  /* solid 2x3 square */
    case 32: gs=33;  break;  /* solid 4x4 square */
    case 33: gs=34;  break;  /* crack flow */
    case 34: gs=35;  break;  /* bidir flow */
    case 35: gs=36;  break;  /* orifice flow */
    default: gs=-1;  break;  /* nothing */
  }
  if(gs >= 0)esymbol_(&lx2,&ly2,&gs,&isz);
  wwc_macro = 0;    /* if echoing commands, turn back on */

  xold = x2;     /* remember last point. */
  yold = y2;
  return;
}

/* *************** Dotted line drawing to file. *************** */
/*
 Write edline attributes to file.
*/
void edlinewwc_(x1,y1,x2,y2,ipdis)
  long int *x1, *y1, *x2, *y2, *ipdis;
{

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*edline\n");
    fprintf(wwc,"%ld %ld %ld %ld %ld\n",*x1,*y1,*x2,*y2,*ipdis);
  }
  return;
}

/* *************** Dotted line drawing routine. *************** */
/*
 This function is passed both sets of pixel co-ords.
 The ipdis is the number of pixels between each dot.  Typical values
 are 2 for a dense dotted line, 3 for a sparce one, values over 4 are
 probably not useful.
*/
void edline_(long int* x1,long int* y1,long int* x2,long int* y2,long int* ipdis)
{
  int ir,itrat,ix,iy,ldis,ldash;
  float xd,yd,r1,r2,xx1,xx2,yy1,yy2,xx3,yy3;
  double crow;

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*edline\n");
    fprintf(wwc,"%ld %ld %ld %ld %ld\n",*x1,*y1,*x2,*y2,*ipdis);
  }

  ldash = (int) *ipdis;
  ix = (int) *x1;         /* first point in case of short line */
  iy = (int) *y1;
  xx1 = (float) *x1;  xx2 = (float) *x2;  /* use floats for calcs */
  yy1 = (float) *y1;  yy2 = (float) *y2;

/* Begin with finding out the length of the line. */
  crow = (double) (( *x1 - *x2 ) * ( *x1 - *x2) + ( *y1 - *y2) * ( *y1 - *y2));
  ldis = (int) sqrt(crow);

/*  The number of dots in the line. */
  itrat = (int) (sqrt(crow)/ (float) ldash );

/* if distance shorter than ldash then only draw point @ start. */
  if(ldash > ldis) {
    XDrawPoint(theDisp,win,theGC,ix,iy);
  } else {                    /* do dotted line */
    r2 = (float) itrat - 1.;  /* figure stepwise offset (via ratio calc) */
    r1 = 1.;
    xx3 = ((r2 * xx1) + (r1 * xx2))/ (float) itrat;
    yy3 = ((r2 * yy1) + (r1 * yy2))/ (float) itrat;
    xd = xx3 - xx1;  yd = yy3 - yy1;	/* x & y axis step change */
    ir = 0;
    while(ir < itrat) {
      ir++;
      xx1 = xx1 + xd; yy1 = yy1 + yd;	/* increment point location */
      ix = (int) xx1; iy = (int) yy1;
      XDrawPoint(theDisp,win,theGC,ix,iy);   /* plot point   */
    }
  }
  return;
}

/* ***** draw a line of width 2 between two points **** */
void drawdwl(xa,ya,xb,yb)
  int xa,ya,xb,yb;
{
  int width = 2;
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);
  if (!smooth_line(xa,ya,xb,yb,width)) XDrawLine(theDisp,win,theGC,xa,ya,xb,yb);
  return;
}


/* *************** ESRU tripple width line to file. *************** */
/*
 Writes etwline attributes to file.
*/
void etwlinewwc_(x1,y1,x2,y2)
  long int *x1, *y1, *x2, *y2;
{

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*etwline\n");
    fprintf(wwc,"%ld %ld %ld %ld\n",*x1,*y1,*x2,*y2);
  }
  return;
}

/* *************** ESRU tripple width line drawing routine. *************** */
/*
 Draws a three pixel wide line between two pixel coordinates.
*/
void etwline_(x1,y1,x2,y2)
  long int *x1, *y1, *x2, *y2;
{
  int ix,iy,jx,jy;
  int width = 3;

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*etwline\n");
    fprintf(wwc,"%ld %ld %ld %ld\n",*x1,*y1,*x2,*y2);
  }

  ix = (int) *x1;  iy = (int) *y1;     /* convert to local variables */
  jx = (int) *x2;  jy = (int) *y2;
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);
  if (!smooth_line(ix,iy,jx,jy,width)) XDrawLine(theDisp,win,theGC,ix,iy,jx,jy);
  return;
}


/* *************** ESRU double width line to file. *************** */
/*
 Writes edwine attributest to file.
*/
void edwlinewwc_(x1,y1,x2,y2)
  long int *x1, *y1, *x2, *y2;
{

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*edwline\n");
    fprintf(wwc,"%ld %ld %ld %ld\n",*x1,*y1,*x2,*y2);
  }
  return;
}

/* *************** ESRU double width line drawing routine. *************** */
/*
 Draws a two pixel wide line between two pixel coordinates.
 Based on the slope of the line an adjacent line is drawn one pixel away.
*/
void edwline_(x1,y1,x2,y2)
  long int *x1, *y1, *x2, *y2;
{
  int ix,iy,jx,jy;
  int width = 2;

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*edwline\n");
    fprintf(wwc,"%ld %ld %ld %ld\n",*x1,*y1,*x2,*y2);
  }

  ix = (int) *x1;  iy = (int) *y1;     /* convert to local variables */
  jx = (int) *x2;  jy = (int) *y2;
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);
  if (!smooth_line(ix,iy,jx,jy,width)) XDrawLine(theDisp,win,theGC,ix,iy,jx,jy);
  return;
}


/* *************** ESRU single width line to file. *************** */
/*
 Writes eswline attributes to file.
*/
void eswlinewwc_(x1,y1,x2,y2)
  long int *x1, *y1, *x2, *y2;
{
  if ( wwc_ok == 1 && wwc_macro != 1) {	/* If echo send parameters to wwc file */
    fprintf(wwc,"*eswline\n");
    fprintf(wwc,"%ld %ld %ld %ld\n",*x1,*y1,*x2,*y2);
  }
  return;
}

/* *************** ESRU single width line drawing routine. *************** */
/*
 Draws a single pixel wide line between two pixel coordinates.
*/
void eswline_(x1,y1,x2,y2)
  long int *x1, *y1, *x2, *y2;
{
  int ix,iy,jx,jy;
  int width = 1;

  if ( wwc_ok == 1 && wwc_macro != 1) {	/* If echo send parameters to wwc file */
    fprintf(wwc,"*eswline\n");
    fprintf(wwc,"%ld %ld %ld %ld\n",*x1,*y1,*x2,*y2);
  }
  ix = (int) *x1;  iy = (int) *y1;     /* convert to local variables */
  jx = (int) *x2;  jy = (int) *y2;
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);
  if (!smooth_line(ix,iy,jx,jy,width)) XDrawLine(theDisp,win,theGC,ix,iy,jx,jy);	/* draw the line */
  return;
}

/* ***** draw a line of user defined width 2 between two points **** */
void drawvwl(xa,ya,xb,yb,width)
  int xa,ya,xb,yb,width;
{
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);
  if (!smooth_line(xa,ya,xb,yb,width)) XDrawLine(theDisp,win,theGC,xa,ya,xb,yb);
}


/* *************** ESRU dashed line drawing to file. *************** */

void edashwwc_(long int* x1,long int* y1,long int* x2,long int* y2,long int* ipdis)
{

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*edash\n");
    fprintf(wwc,"%ld %ld %ld %ld %ld\n",*x1,*y1,*x2,*y2,*ipdis);
  }
  return;
}

/* *************** ESRU dashed line drawing routine. *************** */
/*
 Edash draws a dashed line based on start and end point pixel co-ords.
 Ipdis is the number of pixels between each dot.  Typical values
 are 2 for a dense dashed line, 3 for a normal one, values over 4 are
 probably not useful. Two static values are used:
   dash_on : to say whether current increment is part of a dash,
   dash_rem: to give the pixel distance remainder.

 dash_on and dash_rem are cleared if edash call is made with ipdis = 0.

*/
void edash_(long int* x1,long int* y1,long int* x2,long int* y2,long int* ipdis)
{
  int ir1,ir2,ix1,iy1,ix2,iy2;
  int ix,iy,ixl,iyl,ix3,iy3,ldash,lrem,ldis;
  int width = 1;
  float trat,r,r1,r2,rinc;
  double crow;

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*edash\n");
    fprintf(wwc,"%ld %ld %ld %ld %ld\n",*x1,*y1,*x2,*y2,*ipdis);
  }

  ldash = (int) *ipdis;
  ix1 = ixl = (int) *x1;         /* give values to local variables */
  iy1 = iyl = (int) *y1;
  ix2 = (int) *x2;
  iy2 = (int) *y2;

  if(ldash == 0) {    /* clear dash_on & dash_rem and return */
    dash_on = 0;
    dash_rem = 0;
    return;
  }

/* find full length of the line. */
  crow = (double) ((ix1-ix2)*(ix1-ix2) + (iy1-iy2)*(iy1-iy2));
  ldis = (int) sqrt(crow);
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);

/* dots in line taking into account carry-over. << itrat not used >> */
  trat = (float) (ldis-dash_rem) / (float) ldash;
  lrem = (ldis-dash_rem)%ldash;       /* remaining pixels in line. */

  if(dash_rem >= 1) {                   /* If carry over get portion to draw */
    if (dash_rem > ldis) {

/*
 If remainder > segment length draw segment and subtract segment lenght
 from the remainder and then return without flipping status.
*/
      if(dash_on == 1)XDrawLine(theDisp,win,theGC,ixl,iyl,ix2,iy2);

      dash_rem =ldis-dash_rem;
      return;
    }
    ir2 = ldis - dash_rem;
    ir1 = dash_rem;
    ix3 = ((ir2 * ix1) + (ir1 * ix2))/ldis;
    iy3 = ((ir2 * iy1) + (ir1 * iy2))/ldis;

    if(dash_on == 1)XDrawLine(theDisp,win,theGC,ixl,iyl,ix3,iy3); /* draw non-trivial remainder */
    ixl = ix3;                                /* remember point  */
    iyl = iy3;
  }

/* do dashed line */
  if(dash_rem >= 1) {               /* If carry over redefine the increment */
    rinc = 1.+((float)dash_rem/(float)ldis);
  } else {
    rinc = 1.;
  }

  r = 0.;
  while(r+rinc <= trat) {
    dash_on++;                     /* flip status    */
    if(dash_on > 1) dash_on = 0;

    r=r+rinc;
    rinc=1.;         /* reset to standard increment */
    r2 = trat - r;
    r1 = r;
    ix = ((r2 * (float)ix1) + (r1 * (float)ix2))/trat;
    iy = ((r2 * (float)iy1) + (r1 * (float)iy2))/trat;
    if(dash_on == 1)XDrawLine(theDisp,win,theGC,ixl,iyl,ix,iy);

    ixl = ix;  /* remember point for next pass */
    iyl = iy;
  }
/*
 If not quite to the end then complete the fraction of the dash
 and remember portion of dash to be carried over.
*/
  if(lrem >= 1 || dash_rem >= 1) {      /* finish if non-trivial */
    dash_rem =ldash-lrem;             /* carry over */
    if(dash_rem < 0)dash_rem=0;
    dash_on++;                        /* flip status           */
    if(dash_on > 1) dash_on = 0;
    if(dash_on == 1)XDrawLine(theDisp,win,theGC,ixl,iyl,ix2,iy2);  /* complete frac of dash */
  }
  return;
}


/* *************** ESRU chained line drawing routine. *************** */
/*
 Echainwwc writes chained line instructions to file.
*/
void echainwwc_(long int* x1,long int* y1,long int* x2,long int* y2,long int* ipdis)
{

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*echain\n");
    fprintf(wwc,"%ld %ld %ld %ld %ld\n",*x1,*y1,*x2,*y2,*ipdis);
  }
  return;
}

/* *************** ESRU chained line drawing routine. *************** */
/*
 Echain is passed start and end point pixel co-ords.
 The ipdis is the number of pixels between each dot.  Typical values
 are 3 for a dense chain, 4 for a normal one, values over 4 are
 probably not useful. Two static values are used:
   dash_on : to say whether current increment is part of a dash,
   dash_rem: to give the pixel distance remainder.

 dash_on and dash_rem are cleared if edash call is made with ipdis = 0.

*/
void echain_(long int* x1,long int* y1,long int* x2,long int* y2,long int* ipdis)
{
  int ir1,ir2,ix1,iy1,ix2,iy2;
  int ix,iy,ixl,iyl,ix3,iy3,ldash,lrem,ldis;
  int width = 1;
  float trat,r,r1,r2,rinc;
  double crow;

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1 && wwc_macro != 1) {
    fprintf(wwc,"*echain\n");
    fprintf(wwc,"%ld %ld %ld %ld %ld\n",*x1,*y1,*x2,*y2,*ipdis);
  }

  ldash = (int) *ipdis;
  ix1 = ixl = (int) *x1;         /* give values to local variables */
  iy1 = iyl = (int) *y1;
  ix2 = (int) *x2;
  iy2 = (int) *y2;

  if(ldash == 0) {    /* clear dash_on & dash_rem and return */
    dash_on = 0;
    dash_rem = 0;
    return;
  }

/* find length of the line. */
  crow = (double) ((ix1-ix2)*(ix1-ix2) + (iy1-iy2)*(iy1-iy2));
  ldis = (int) sqrt(crow);
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);

/* dots in line taking into account carry-over. */
  trat = (float) (ldis-dash_rem) / (float) ldash;
  lrem = (ldis-dash_rem)%ldash;       /* remaining pixels in line. */

  if(dash_rem >= 1) {                   /* If carry over get portion to draw */
    if (dash_rem > ldis) {

/*
 If remainder > segment length draw segment and subtract segment lenght
 from the remainder and then return without flipping status.
*/
      if(dash_on == 1)XDrawLine(theDisp,win,theGC,ixl,iyl,ix2,iy2);
      dash_rem =ldis-dash_rem;
      return;
    }
    ir2 = ldis - dash_rem;
    ir1 = dash_rem;
    ix3 = ((ir2 * ix1) + (ir1 * ix2))/ldis;
    iy3 = ((ir2 * iy1) + (ir1 * iy2))/ldis;

    if(dash_on == 1)XDrawLine(theDisp,win,theGC,ixl,iyl,ix3,iy3); /* draw non-trivial remainder */
    ixl = ix3;                                /* remember point  */
    iyl = iy3;
  }

/* do chained line */
  if(dash_rem >= 1) {               /* If carry over redefine the increment */
    rinc = 1.+((float)dash_rem/(float)ldis);
  } else {
    rinc = 1.;
  }

  r = 0.;
  while(r+rinc <= trat) {
    dash_on++;                     /* flip status    */
    if(dash_on > 1) dash_on = 0;

    r=r+rinc;
    rinc=1.;         /* reset to standard increment */
    r2 = trat - r;
    r1 = r;
    ix = ((r2 * (float)ix1) + (r1 * (float)ix2))/trat;
    iy = ((r2 * (float)iy1) + (r1 * (float)iy2))/trat;

    if(dash_on == 1) {
      XDrawLine(theDisp,win,theGC,ixl,iyl,ix,iy);
    } else if (dash_on == 0) {
      ix3 = (ixl + ix)/2;
      iy3 = (iyl + iy)/2;
      XDrawPoint(theDisp,win,theGC,ix3,iy3);  /* if open portion then draw dot */
    }
    ixl = ix;  /* remember point for next pass */
    iyl = iy;
  }

/*
 If not quite to the end then complete the fraction of the dash
 and remember portion of dash to be carried over.
*/
  if(lrem >= 1 || dash_rem >= 1) {      /* finish if non-trivial */
    dash_rem =ldash-lrem;             /* carry over */
    if(dash_rem < 0)dash_rem=0;
    dash_on++;                        /* flip status           */
    if(dash_on > 1) dash_on = 0;

    if(dash_on == 1) {              /* complete frac of dash */
      XDrawLine(theDisp,win,theGC,ixl,iyl,ix2,iy2);
    } else if (dash_on == 0) {
      if (dash_rem >= ldash/2) {    /* if more than half of dash left */
        ir2 = dash_rem - ldash/2;   /* plot dot in this part          */
        ir1 = ldash/2;
        ix3 = ((ir2 * ixl) + (ir1 * ix2))/dash_rem;
        iy3 = ((ir2 * iyl) + (ir1 * iy2))/dash_rem;
        XDrawPoint(theDisp,win,theGC,ix3,iy3);
      }
    }
  }
  return;
}

/* ***** draw an double dashed line of user defined width between two points **** */
/* note: this leaves the gap with the underlying window colour (not necessarily the
 *       current bg colour */
void drawddash(xa,ya,xb,yb,width)
  int xa,ya,xb,yb,width;
{
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineDoubleDash,CapNotLast,JoinMiter);
  XDrawLine(theDisp,win,theGC,xa,ya,xb,yb);
}

/* ***** draw an on-off dashed line of user defined width between two points **** */
void drawoodash(xa,ya,xb,yb,width)
  int xa,ya,xb,yb,width;
{
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineOnOffDash,CapNotLast,JoinMiter);
  XDrawLine(theDisp,win,theGC,xa,ya,xb,yb);
}

/* *************** ESRU rectangle drawing routine. *************** */
/*
 This draws a rectangle based on the size and position in user units
 and transforms into pixel positions via static values passed into
 the C code via a previous call to linescale.
*/
void erectan_(x,y,dx,dy,dt)
  float *x, *y,*dx,*dy,*dt;
{
  float xo,yo,x1,y1,dx1,dy1,dt1,dd,xc,xs,yc,ys,ri;
  double xcd;
  int   ix,iy,ix1,iy1,ix2,iy2,ix3,iy3;
  int width = 1;
  long int   lix,liy;
  xo = *x;     /* origin x coord */
  yo = *y;     /* origin y coord */
  dx1 = *dx;   /* width (ie. x axis with no rotation) */
  dy1 = *dy;   /* height (ie. y axis with no rotation) */
  dt1 = *dt;   /* rotation in degrees */
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);

/* convert into pixels and move to origin*/
  u2pixel_(&xo,&yo,&lix,&liy);
  ix=(int) lix; iy=(int) liy;

/* find transforms (converting degrees into radians) */
  ri = 3.14159/180.0;
  xcd = (double) (ri * dt1);
  dd = dy1/dx1;
  xc = dx1 * (float) cos(xcd);
  xs = dx1 * (float) sin(xcd);
  yc = dd * xc;
  ys = dd * xs;

  x1=xo+xc; y1=yo+xs;
  u2pixel_(&x1,&y1,&lix,&liy);
  ix1=(int) lix; iy1=(int) liy;
  XDrawLine(theDisp,win,theGC,ix,iy,ix1,iy1);

  x1=x1-ys; y1=y1+yc;
  u2pixel_(&x1,&y1,&lix,&liy);
  ix2=(int) lix; iy2=(int) liy;
  XDrawLine(theDisp,win,theGC,ix1,iy1,ix2,iy2);

  x1=x1-xc; y1=y1-xs;
  u2pixel_(&x1,&y1,&lix,&liy);
  ix3=(int) lix; iy3=(int) liy;
  XDrawLine(theDisp,win,theGC,ix2,iy2,ix3,iy3);
  XDrawLine(theDisp,win,theGC,ix3,iy3,ix,iy);  /* back to origin  */
  return;
}

/* *************** ESRU grey box drawing routine. *************** */
/*
 This draws a grey (or coloured: gp is 1000 + zone colour) filled rectangle based on
 the size and position in user units and transforms into pixel positions via static values passed into
 the C code via a previous call to linescale.
*/
void egrbox_(x,y,dx,dy,gp)
  float *x, *y,*dx,*dy;
  long int *gp;
{
  float xo,yo,x1,y1,dx1,dy1;
  int   gpo,ix,iy,ix1,iy1;
  unsigned long col;
  box	gbox;
  long int   lix,liy;
  xo = *x;     /* origin x coord */
  yo = *y;     /* origin y coord */
  dx1 = *dx;   /* delta width (ie. x axis) */
  dy1 = *dy;   /* delta height (ie. y axis) */
  gpo = (int) *gp;   /* grey step as in gscale */

/* convert into pixels and move to origin*/
  u2pixel_(&xo,&yo,&lix,&liy);
  ix=(int) lix; iy=(int) liy;

  x1 = xo + dx1; y1 = yo + dy1;
  u2pixel_(&x1,&y1,&lix,&liy);
  ix1=(int) lix; iy1=(int) liy;

  gbox.b_bottom = iy; gbox.b_top = iy1;
  if((gbox.b_bottom-gbox.b_top)<=2)return; /* if no height return */
  gbox.b_left = ix; gbox.b_right = ix1;
  if((gbox.b_right-gbox.b_left)<=2)return; /* if no width return */
  gr_drawn = 1;
/* square corners and a thin white outline (adjacent bars share it) */
  if (gpo >= 1000 && gpo - 1000 < izc) {    /* zone colour gpo-1000 */
    col = zscale[gpo-1000];
  }else if (gpo >= 0 && gpo < ngscale) {
    col = gscale[gpo];
  }else if(gpo >= 2 && gpo < 14) {
    col = gmodbg;
  }else if(gpo >= 14 && gpo < 36) {
    col = gfeedfr;
  }else if(gpo >= 36) {
    col = black;
  }else return;
  flat_box(ix,iy1,ix1-ix,iy-iy1,col);
  XSetForeground(theDisp,theGC,white);
  XDrawRectangle(theDisp,win,theGC,ix,iy1,(unsigned int)(ix1-ix),(unsigned int)(iy-iy1));
  XSetForeground(theDisp,theGC,fg);
  XFlush(theDisp);
  return;
}

/* *************** ESRU triangle drawing routine. *************** */
/*
 This draws a triangle based on the size and position in user units
 and transforms into pixel positions via static values passed into
 the C code via a previous call to linescale.
       /|
      / |dy
     /__|
  x,y dx
*/
void etriang_(x,y,dx,dy,dt)
  float *x, *y,*dx,*dy,*dt;
{
  float xo,yo,x1,y1,dx1,dy1,dt1,dd,xc,xs,yc,ys,ri;
  double xcd;
  int   ix,iy,ix1,iy1,ix2,iy2;
  int width = 1;
  long int   lix,liy;
  xo = *x;     /* origin x coord */
  yo = *y;     /* origin y coord */
  dx1 = *dx;   /* width (ie. x axis with no rotation) */
  dy1 = *dy;   /* height (ie. y axis with no rotation) */
  dt1 = *dt;   /* rotation in degrees */
  XSetLineAttributes(theDisp,theGC,(unsigned int)width,LineSolid,CapNotLast,JoinMiter);

/* convert into pixels and move to origin*/
  u2pixel_(&xo,&yo,&lix,&liy);
  ix=(int) lix; iy=(int) liy;

/* find transforms (converting degrees into radians) */
  ri = 3.14159/180.0;
  xcd = (double) (ri * dt1);
  xc = dx1 * (float) cos(xcd);
  xs = dx1 * (float) sin(xcd);
  dd = dy1/dx1;
  yc = dd * xc;
  ys = dd * xs;

  x1=xo+xc;  y1=yo+xs;
  u2pixel_(&x1,&y1,&lix,&liy);
  ix1=(int) lix; iy1=(int) liy;
  XDrawLine(theDisp,win,theGC,ix,iy,ix1,iy1);

  x1=x1-ys;  y1=y1+yc;
  u2pixel_(&x1,&y1,&lix,&liy);
  ix2=(int) lix; iy2=(int)liy;
  XDrawLine(theDisp,win,theGC,ix1,iy1,ix2,iy2);
  XDrawLine(theDisp,win,theGC,ix2,iy2,ix,iy);  /* back to origin  */
  return;
}

/* *************** ESRU circular arc routine. *************** */
/*
 This draws a circular arc based on the size and position in user units
 and transforms into pixel positions via static values passed into
 the C code via a previous call to linescale. Note: to shade the
 edge of an arc call twice with di=0. then di=0.5.
*/
void ecirarc_(x,y,ths,thf,r,num,di)
  float *x, *y,*ths,*thf,*r,*di;
  long int *num;
{
  float xo,yo,xp,yp,ths1,thf1,di1,xc,yc;
  float ri,fn,thid,th,radius,xps,yps,xpss,ypss,xpi1,ypi1,xpi2,ypi2;
  double xcd;
  int   ix,iy,nseg,i,ix1,iy1,ix2,iy2;
  long int   lix,liy;

  xo   = *x;    /* start of arc x coord */
  yo   = *y;    /* start of arc y coord */
  ths1 = *ths;  /* angle (deg between positive x axis and start of arc */
  thf1 = *thf;  /* angle (deg between positive x axis and end of arch */
  nseg = (int) *num;  /* straight line segment resolution */
  di1  = *di;   /* line type 0. solid, > 0. dashed shading */
  radius = *r;  /* radius of arc in user units  */

/* find transforms (converting degrees into radians) */
  ri = 3.14159/180.0;
  fn=1.0/(float)nseg;
  thid=fn*(thf1-ths1);
  xcd = (double) (ri * ths1);
  xc = xo - radius * (float) cos(xcd);
  yc = yo - radius * (float) sin(xcd);
  xps=xo;
  yps=yo;

/* convert into pixels and move to origin*/
  u2pixel_(&xo,&yo,&lix,&liy);
  ix = lix; iy = liy;

  for (i=1; i<nseg; i++) {
    th=ths1+(float)i*thid;
    xcd = (double) (ri * th);
    xp  = xc + radius * (float) cos(xcd);
    yp  = yc + radius * (float) sin(xcd);
    if (di1 > 0.0) {
        xpss=xp-xps;
        ypss=yp-yps;
        xpi1=xps+0.25*xpss;
        ypi1=yps+0.25*ypss;
        xpi2=xps+0.75*xpss;
        ypi2=yps+0.75*ypss;
        u2pixel_(&xpi1,&ypi1,&lix,&liy); /* move to midpoint */
        ix1 = lix; iy1 = liy;
        u2pixel_(&xpi2,&ypi2,&lix,&liy);
        ix2 = lix; iy2 = liy;
        XDrawLine(theDisp,win,theGC,ix1,iy1,ix2,iy2);
        xps=xp;
        yps=yp;
    } else if (di1 == 0.0) {
        u2pixel_(&xp,&yp,&lix,&liy);
        ix1 = lix; iy1 = liy;
        XDrawLine(theDisp,win,theGC,ix,iy,ix1,iy1);
        ix = ix1; iy = iy1;
    }
  }
}

/* *************** ESRU circle drawing routine. *************** */
/*
 co-ords, operation flag:
	0=draw circle is drawn with clear inside.
	1=draw filled black circle.
	2=to be added...
	3=to be added...
 passed the x,y centre and the radius, this is converted into position
 of the upper left corner of the bounding box (ul & ut) and the
 bounding box width and height is rad1 * 2. Note that setting zone
 or greyscale colours essentially has no impact because the black
 circle fill will always be black.
*/
void ecirc_(x,y,rad,operation)
  long int *x, *y, *rad, *operation;
{
  int x1,y1,rad1,op,ul,ut,boxdim;
  x1 = (int) *x;
  y1 = (int) *y;
  rad1 = (int) *rad;
  op = (int) *operation;
  ul = x1 - rad1; /* left edge */
  ut = y1 - rad1; /* top edge */
  boxdim = rad1 + rad1;

  if (op == 0) {
    XDrawArc(theDisp,win,theGC,ul,ut,(unsigned int)boxdim,(unsigned int)boxdim,0, 360*64);
  } else if (op == 1) {
    XSetForeground(theDisp,theGC, fg);
    XSetBackground(theDisp,theGC, fg);
    XFillArc(theDisp,win,theGC,ul,ut,(unsigned int)boxdim,(unsigned int)boxdim,0, 360*64);
    XSetForeground(theDisp,theGC, fg);
    XSetBackground(theDisp,theGC, bg);
  }
  return;
}

/* *************** ESRU arc drawing routine. *************** */
/*
 co-ords, operation flag:
	0=draw arc is drawn with clear inside.
	1=draw filled black arc.
 passed the x,y centre (pixels) and the radius (pixels), and two
 angles, the first is degrees from 3-o'clock position (+ is
 counterclockwise) and the 2nd is degress from the first angle.
 See fig 6-1 in Xlib programming manual.
 These are converted into position of the upper left corner of the
 bounding box (ul & ut) and the bounding box width and height is rad1 * 2.
*/
void earc_(x,y,rad,ang1,ang2,operation)
  long int *x, *y, *rad, *operation, *ang1, *ang2;
{
  int x1,y1,rad1,op,ul,ut,boxdim,an1,an2;
  x1 = (int) *x;
  y1 = (int) *y;
  rad1 = (int) *rad;
  op = (int) *operation;
  an1 = (int) *ang1;
  an2 = (int) *ang2;
  ul = x1 - rad1; /* left edge */
  ut = y1 - rad1; /* top edge */
  boxdim = rad1 + rad1;

  if (op == 0) {
    XDrawArc(theDisp,win,theGC,ul,ut,(unsigned int)boxdim,(unsigned int)boxdim,an1*64, an2*64);
  } else if (op == 1) {
    XSetForeground(theDisp,theGC, fg);
    XSetBackground(theDisp,theGC, fg);
    XFillArc(theDisp,win,theGC,ul,ut,(unsigned int)boxdim,(unsigned int)boxdim,an1*64, an2*64);
    XSetForeground(theDisp,theGC, fg);
    XSetBackground(theDisp,theGC, bg);
  }
  return;
}

/* ************** AXSCALE ************************ */
/*
 Determine the scaling ratios for use by ww based on the axis range of
 XMN to XMY for the horizontal axis and YMN to YMX for the vertical
 axis within a window "gw" pixels wide by "gh" pixels high. XSC is the
 scaling factor for the horizontal axis, YSC for the vertical and SCA
 is a scaling factor which gives an equal aspect ratio.  In mixed cases
 of minimum/maximum X/Y coords being negative set a data offset Xadd &
 Yadd to assist in line drawing ( window coords are 0,0 upper left
 whereas line drawing is 0,0 in the lower left).
*/

void axiscale_(long int* gw,long int* gh,float* xmn,float* xmx,float* ymn,
	float* ymx,float* xsc,float* ysc,float* sca,float* xadd,float* yadd)
{
  float axgw, axgh, axxmn, axxmx, axymn, axymx, axxsc, axysc, axxadd, axyadd;

/* Cast to local variables */
   axgw=(float)*gw; axgh=(float)*gh;
   axxmn=(float)*xmn; axxmx=(float)*xmx;
   axymn=(float)*ymn; axymx=(float)*ymx;
   axyadd=0.0;
   axxadd=0.0;
   axysc=0.0;
   axxsc=0.0;

/* Derive factors for horizontal axis. */
    if (axxmn < 0.0 && axxmx >= 0.0) {
	axxsc = axgw / (axxmx + (-1.0 * axxmn));
	axxadd = (-1.0 * axxmn);
    } else if (axxmn < 0.0 && axxmx <= 0.0) {
	axxsc = axgw / ((-1.0 * axxmn) - (-1.0 * axxmx));
	axxadd = (-1.0 * axxmn);
    } else if (axxmn > 0.0 && axxmx > 0.0) {
	axxsc = axgw / (axxmx - axxmn);
	axxadd = -(axxmn);
    } else if ((axxmn == 0.0) && axxmx > 0.0) {
	axxsc = axgw / (axxmx - axxmn);
	axxadd = 0.0;
    }
/* Derive factors for vertical axis. */
    if (axymn < 0.0 && axymx >= 0.0) {
	axysc = axgh / (axymx + (-1.0 * axymn));
	axyadd = (-1.0 * axymn);
    } else if (axymn < 0.0 && axymx <= 0.0) {
	axysc = axgh / ((-1.0 * axymn) - (-1.0 * axymx));
	axyadd = (-1.0 * axymn);
    } else if (axymn > 0.0 && axymx > 0.0) {
	axysc = axgh / (axymx - axymn);
	axyadd = -(axymn);
    } else if ((axymn == 0.0) && axymx > 0.0) {
	axysc = axgh / (axymx - axymn);
	axyadd = 0.0;
    }
    *xsc = axxsc;  /* cast from local to parameters */
    *ysc = axysc;
    *xadd = axxadd;
    *yadd = axyadd;
/*
 Choose single scale so will have correct aspect ratio for site plans etc.
*/
    if (axxsc > 0.0 && axysc > 0.0 ) {
        *sca = axxsc;
        if (axysc < axxsc) *sca = axysc;
    } else if (axxsc == 0.0 && axysc > 0.0 ) {
       *sca = axysc;
    } else if (axxsc > 0.0 && axysc == 0.0 ) {
       *sca = axxsc;
    }

/* If echo send parameters to wwc file */
   if ( wwc_ok == 1) {
     fprintf(wwc,"*axiscale\n");
     fprintf(wwc,"%ld %ld %f %f %f %f %f %f %f %f %f \n",
	*gw,*gh,*xmn,*xmx,*ymn,*ymx,*xsc,*ysc,*sca,*xadd,*yadd);
    }
/*    fprintf(stderr,"axiscale %ld %ld %f %f %f %f %f %f %f %f %f \n",
	*gw,*gh,*xmn,*xmx,*ymn,*ymx,*xsc,*ysc,*sca,*xadd,*yadd);  */
  return;
} /* axscale_ */

/* ************** LINESCALE *********************** */
/*
 Store scaling parameters for lines so that calls to __ can be
 in user units.  The parameters are as follows and are derived
 from calles to win3d & axiscale:

   loff & boff are the pixel coords of the lower left corner of
     the drawing area is the axis origins.
   lscale & bscale are the scaling factors.
   ladd & badd are offsets in user units for each axis so that
     various data ranges can be acommodated (see axiscale).
*/
void linescale_(long int* loff,float* ladd,float* lscale,long int* boff,float* badd,
	float* bscale)
 {
/* static variables defined @ beginning of wwlib.c */
   x_off = (int) *loff;
   x_add = *ladd;
   x_scale = *lscale;
   y_off = (int) *boff;
   y_add = *badd;
   y_scale = *bscale;

/* If echo send parameters to wwc file */
  if ( wwc_ok == 1) {
    fprintf(wwc,"*linescale\n");
    fprintf(wwc,"%ld %f %f %ld %f %f\n",
		*loff,*ladd,*lscale,*boff,*badd,*bscale);
  }
  return;
}


/* ************ Generate a tic label *************** */
/*
 Generate a tic label where n is the number of decimal places,
 val is the value to be converced, Wticc is the number of pixels
 required to center the text (horizontally), sstr is the string
 returned.
*/
void labelstr(n,val,WticC,sstr)
 long int *n;
 float *val;
 long int *WticC;
 char sstr[10];
{
  int idum, n1, ticc;
  float val1;
  n1 = (int) *n;
  val1 = *val;

  if (n1==0){
    idum = (int) *val;
    sprintf(sstr,"%d",idum);
    ticc = ((int)strlen(sstr) * f_width)/2;
  } else if ( n1 == 1){
      sprintf(sstr,"%6.1f",val1);
      ticc= ((int)strlen(sstr) * f_width)/2;
  } else if ( n1 == 2){
      sprintf(sstr,"%6.2f",val1);
      ticc= ((int)strlen(sstr) * f_width)/2;
  } else {
      sprintf(sstr,"%6.1g",val1);
  }
  *WticC = ticc;
  return;
} /* labelstr */


/* ************** VRTAXISDDWWC *********************** */
/*
 Write to file vertical axis attributes.
*/

void vrtaxisddwwc_(float* ymn,float* ymx,long int* offl,long int* offb,long int* offt,
	float* yadd,float* sca,long int* mode,float *dddy, long int *nny,long int* side,char* msg,int mlen)
{
 int ilen;
 char msg2[80];

 f_to_c_l(msg,&mlen,&ilen); strncpy(msg2,msg,(unsigned int)ilen); msg2[ilen] = '\0';

/* If echo send parameters to wwc file */
 if ( wwc_ok == 1) {
    fprintf(wwc,"*vrtaxis\n");
    fprintf(wwc,"%f %f %ld %ld %ld %f %f %ld %ld\n",
		*ymn,*ymx,*offl,*offb,*offt,*yadd,*sca,*mode,*side);
    fprintf(wwc,"%s\n",msg2);
 }
 return;
} /* vrtaxisddwwc */


/* ************** VRTAXISDD *********************** */
/*
 Construct and draw a vertical axis via where: YMN,YMX are the data
 minimum & maximum values, offl & offb are the pixel coords of the
 lower start of the axis.  SCA is the scaling factor and Yadd
 is a data offset to adjust plotting for various data ranges.
 Mode = 1 for time axis, Mode = 0 for other data display types.
 Side = 0 lables and tic on left, Side = 1 labels and tic on right.
 msg is the axis label and mlen is it's length (passed from fortran).
 ddy is data interval, ny number of decimal places to use.
  TODO: pass in character offset for axis rather than assuming a
       fixed value.
*/

void vrtaxisdd_(float* ymn,float* ymx,long int* offl,long int* offb,long int* offt,
	float* yadd,float* sca,long int* mode,float *dddy, long int *nny,long int* side,char* msg,int mlen)
{
/*
 Local variables: WticL is the maximum character width of a tic label,
 ix & iy are the pixel coords, vertadj is half of the text height.
*/
 XftDraw *draw;
 int s_0,s_1, s_2, s_3, s_4, s_5;
 int ofl,ofb,oft,sid;
 char sstr[10], buf[2];
 int l, n, ix, vertadj, iy, ilen, nintvl;
 int iy1, ix1;
 int last_label_pixel, label_width, mid, mde;
 long int ny,wticc,saved_font,af;
 float yticv,ddy,rintvl,resid;
 char msg2[80];

 f_to_c_l(msg,&mlen,&ilen); strncpy(msg2,msg,(unsigned int)ilen); msg2[ilen] = '\0';
 saved_font = current_font;
 gr_drawn = 1;
 af = (axis_fnt >= 0) ? axis_fnt : butn_fnt;
 if (saved_font != af) winfnt_(&af);

/* If echo send parameters to wwc file */
 if ( wwc_ok == 1) {
    fprintf(wwc,"*vrtaxis\n");
    fprintf(wwc,"%f %f %ld %ld %ld %f %f %ld %ld\n",
		*ymn,*ymx,*offl,*offb,*offt,*yadd,*sca,*mode,*side);
    fprintf(wwc,"%s\n",msg2);
 }

 ofl = (int) *offl; ofb = (int) *offb; oft = (int) *offt;
 ny = (int) *nny; ddy = *dddy;
 mde = *mode; sid = (int) *side;

/* Find the maximum label text width.  */
 label_width = 0;
 yticv = *ymn;
 labelstr(&ny, &yticv, &wticc, sstr);
 label_width = (int) strlen(sstr);
 yticv = *ymx;
 labelstr(&ny, &yticv, &wticc, sstr);

/* Find the length of the axis label passed */
 if( (int) strlen(sstr) > label_width) label_width = (int) strlen(sstr);

// Define local drawable for Xft font.
 draw = XftDrawCreate(theDisp,win,theVisual,theCmap);

/* Draw a scale vertical axis. */
 s_0 = ix1 = ofl;
 iy = iy1 = ofb;

/*
 If mode=1 and axis does not begin on an integer the location of
 the first tic needs to be adjusted.
*/
 yticv = *ymn;
 rintvl = (*ymx - *ymn) / ddy + 1.0;
 nintvl = (int) rintvl;
 if (mde == 1) {
   resid = *ymn - (int) *ymn;
   if(*ymn < 0. && resid != 0.) {
       yticv = *ymn;
       iy = ofb - (int) (((float) yticv + *yadd) * *sca);
       XDrawLine(theDisp,win,theGC,ofl,ofb,s_0,iy);
   } else if(*ymn > 0. && resid != 0.) {
       yticv = (*ymn + ddy);
       iy = ofb - (int) (((float) yticv + *yadd) * *sca);
       XDrawLine(theDisp,win,theGC,ofl,ofb,s_0,iy);
       nintvl--;
   }
   iy1 = iy; ix1 = s_0;	/* remember position */
 }

/* Now put in the interum tic marks and labels. */
 vertadj = (f_height/2);
 s_1 = nintvl;

/* Initial label position to test against.   */
 last_label_pixel = xrt_height;

/* Loop from minimum to maximum by DDX incriments. */
 for (l = 1; l <= s_1; ++l) {

/* Based on the DINTT info generate the appropriate labels. */
   labelstr(&ny, &yticv, &wticc, sstr);
    if (sid == 0) {
      s_4 = ofl -5;
      s_2 = ofl -8;
    } else {
      s_4 = ofl +5;
      s_2 = ofl +8;
    }
    iy = ofb - (int) ((yticv + *yadd) * *sca);
    XDrawLine(theDisp,win,theGC,ix1,iy1,s_0,iy);
    XDrawLine(theDisp,win,theGC,s_0,iy,s_4,iy);
    iy1 = iy; ix1 = s_4;	/* remember position */

    s_3 = iy + vertadj;            /* font centered vertically     */
    if (sid == 0) {                /* position label left or right */
      s_5 = ofl - (((label_width+1) * f_width));
    } else {
      s_5 = ofl + f_width +4;      /* leave a bit of space between number and tic */
    }

    if (s_3 < (last_label_pixel - (f_height + vertadj))) {
      n = (int) strlen(sstr);
      XftDrawString8(draw, &xft_color,fst,s_5,s_3,(XftChar8 *) sstr,n);
      last_label_pixel = s_3;
      XDrawLine(theDisp,win,theGC,ix1,iy1,s_2,iy);	/* extra tic length at label */
    }
    ix = ix1 = ofl; iy1 = iy;	/* remember position */
    yticv += ddy;
  }

/* Finish off the rest of the axis if less than the full width  */
  ix = ofl;
  iy = ofb - (int) ((*ymx + *yadd) * *sca);
  XDrawLine(theDisp,win,theGC,ix1,iy1,ix,iy);

/*
 Print out the axis label on left or right.  Loop through each
 character in the string and placing in a buffer for printing.
 If label on right ensure a bit of space between characters and
 the right edge of box to allow for image capture. If on right
 offset by 4 characters.
*/
  if (sid == 0) {
      ix = dbx1.b_left + (2 *f_width);
  } else {
      ix = dbx1.b_right - (4 * f_width);
  }
  mid = oft + ((ofb - oft)/2);
  iy = mid - (vertadj * ilen);
  if ((ofb - oft) > (f_height * ilen)){
    for (l = 0; l < ilen; ++l) {
      buf[0] = msg[l]; buf[1] = '\0';
      XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) buf,1);
      iy = iy + f_height;
    }
  }
  if (saved_font != af) winfnt_(&saved_font);
  XftDrawDestroy(draw);
  return;
} /* vrtaxsdd_ */


/* ************** HORAXSddwwc *********************** */
/*
 Write horizontal axis attributes to file.
*/

void horaxisddwwc_(float *xmn,float *xmx,long int *offl,long int *offr,long int *offb,
        float *xadd,float *sca,long int *mode,float *dddx, long int *nnx, char* msg,int mlen)
{
 int ilen;
 char msg2[80];

 f_to_c_l(msg,&mlen,&ilen); strncpy(msg2,msg,(unsigned int)ilen); msg2[ilen] = '\0';
 if ( wwc_ok == 1) {
   fprintf(wwc,"*horaxis\n");
   fprintf(wwc,"%f %f %ld %ld %ld %f %f %ld\n",
                *xmn,*xmx,*offl,*offr,*offb,*xadd,*sca,*mode);
   fprintf(wwc,"%s\n",msg2);
 }
 return;
} /* horaxisddwwc_ */


/* ************** HORAXSdd *********************** */
/*
 Construct and draw a horizontal axis where: XMN,XMX are the data
 minimum & maximum values, offL & offB are the pixel coords of the
 left start of the axis.  SCA is the scaling factor and Xadd is a data
 offset to adjust plotting for various data ranges. mode defines how
 left starting point is adjusted. ddx is data interval, nnx number
 of decimal places to use.
*/

void horaxisdd_(float *xmn,float *xmx,long int *offl,long int *offr,long int *offb,
        float *xadd,float *sca,long int *mode,float *dddx, long int *nnx, char* msg,int mlen)
{
/*
 Local variables:
 WticC is the pixel shift (horizontal) to centre the tic label, ix & iy
 are the pixel coords.
*/
 XftDraw *draw;
 int s_1, s_2, s_3, s_4, s_5;
 int ofl,ofb,ofr;
 char sstr[10];
 int l, n, ix, iy, ix1, iy1, nintvl, ilen;
 int last_label_right_pixel, label_width, mid;
 int mde;
 long int nx,wticc,saved_font,af;
 float ddx,xticv,rintvl,resid,xxticv;
 char msg2[80];

 f_to_c_l(msg,&mlen,&ilen); strncpy(msg2,msg,(unsigned int)ilen); msg2[ilen] = '\0';
 saved_font = current_font;
 af = (axis_fnt >= 0) ? axis_fnt : butn_fnt;
 if (saved_font != af) winfnt_(&af);

 if ( wwc_ok == 1) {
   fprintf(wwc,"*horaxis\n");
   fprintf(wwc,"%f %f %ld %ld %ld %f %f %ld\n",
                *xmn,*xmx,*offl,*offr,*offb,*xadd,*sca,*mode);
   fprintf(wwc,"%s\n",msg2);
 }

 ofl = (int) *offl; ofr = (int) *offr; ofb = (int) *offb;
 mde = (int) *mode;
 nx = *nnx; ddx = *dddx;

/* Find the maximum label text width.  */
 label_width = 0;
 xticv = *xmn;
 labelstr(&nx, &xticv, &wticc, sstr);
 label_width = (int) strlen(sstr);
 xticv = *xmx;
 labelstr(&nx, &xticv, &wticc, sstr);
 if( (int) strlen(sstr) > label_width) label_width = (int) strlen(sstr);

// Define local drawable for Xft font.
 draw = XftDrawCreate(theDisp,win,theVisual,theCmap);

/* Draw a vertical axis. */
 ix = ix1 = ofl;
 iy = iy1 = ofb;

/*
 If mode=1 and axis does not begin on an integer the location of
 the first tic needs to be adjusted.
*/
 xticv = *xmn;
 xxticv = *xmn;
 rintvl = (*xmx - *xmn) / ddx + 1.0;
 nintvl = (int) rintvl;
 if (mde == 1) {
   resid = *xmn - (int) *xmn;
   if(*xmn < 0. && fabs(resid) > 0.0001) {  /* ?? fabs((double)resid) */
       xxticv = *xmn;
       xticv = *xmn;
       ix = ofl + (int) (((float) xticv + *xadd) * *sca);
       iy = ofb;
       XDrawLine(theDisp,win,theGC,ofl,ofb,ix,iy);
       XFlush(theDisp);
   } else if(*xmn > 0. && fabs(resid) > 0.0001) {  /* ?? fabs((double)resid) */
       xxticv = (*xmn + ddx);
       xticv = (*xmn + ( 0.5 * ddx));  /* start at half width */
       ix = ofl + (int) (((float) xticv + *xadd) * *sca); 
       iy = ofb;
       XDrawLine(theDisp,win,theGC,ofl,ofb,ix,iy);
       nintvl--;     /* adjust to account for shift */
       XFlush(theDisp);
   }
   iy1 = iy; ix1 = ix;	/* remember position */
 }

/* Loop from minimum to maximum by DDX incriments. */

 s_1 = nintvl;
 last_label_right_pixel = 0;
 for (l = 1; l <= s_1; ++l) {

/* Based on the DINTT info generate the appropriate tic label "sstr". */
   labelstr(&nx, &xxticv, &wticc, sstr);
   ix = ofl + (int) (((float) xticv + *xadd) * *sca); 
   iy = ofb;
   XDrawLine(theDisp,win,theGC,ix1,iy1,ix,iy);
   s_4 = iy + 5;                    /* tic descender position  */
   XDrawLine(theDisp,win,theGC,ix,iy,ix,s_4);
   XFlush(theDisp);
   s_2 = ix - wticc;                /* current label position  */
   s_5 = ix - ((label_width * f_width)/2); /* position if all label characters */
   s_3 = iy +f_height + 5; /* bottom of font  */
   n = (int) strlen(sstr);
   if (s_5 >= (last_label_right_pixel + f_width)) {
     XftDrawString8(draw, &xft_color,fst,s_2,s_3,(XftChar8 *) sstr,n);
     last_label_right_pixel = s_5 + (label_width * f_width);
     XDrawLine(theDisp,win,theGC,ix,iy,ix,s_4+2);  /* extra tic length at label */
     XFlush(theDisp);
   }
   ix = ix1 = ofl; iy1 = iy;	/* remember position */
   xticv += ddx;
   xxticv += ddx;
 }
/* Finish off the rest of the axis if less than the full width  */
   ix = ofl + (int) (((float) *xmx + *xadd) * *sca); 
/* ix = ofl + (int) ((*xmx + *xadd) * *sca); */
 iy = ofb;
 XDrawLine(theDisp,win,theGC,ix1,iy1,ix,iy);
 XFlush(theDisp);

/* Print out the axis label. */
 iy = dbx1.b_bottom-10;
 mid = ofl + ((ofr - ofl)/2);
 ix = mid - (f_width * ilen /2);
 if (ix > 5){
   XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) msg2,ilen);
 }
 if (saved_font != af) winfnt_(&saved_font);
 XFlush(theDisp);
 XftDrawDestroy(draw);
 return;
} /* horaxisdd_ */


/* ************** HORAXSHDWDD *********************** */
/*
 Construct and draw a hour/day/week horizontal axis where: XMN,XMX are the data
 minimum & maximum values, offL & offB are the pixel coords of the
 left start of the axis.  SCA is the scaling factor and Xadd is a data
 offset to adjust plotting for various data ranges. mode defines how
 left starting point is adjusted. ddx is data interval, nx number
 of decimal places to use.
 ind = 0 display & tics per timestep, 1 display & tics per hour,
       2 display & tics per day, 3 display & tics per week,
       4 display & tics day-of-the-week
 idiv is the divisor for data values to get tic character e.g. when
      ind is zero idiv is one, when ind is one idiv is the number of
      timesteps per hour etc.
 isjday is the julian day of the year at the left of the axis in the
      case of ind = 2 or 4 (otherwise ignored)
*/

void horaxishdwdd_(float *xmn,float *xmx,long int *offl,long int *offr,long int *offb,
        float *xadd,float *sca,long int *mode,float *dddx, long int *nnx,long int *ind,
	long int *idiv,long int *isjday,char* msg,int mlen)
{
/*
 Local variables:
 WticC is the pixel shift (horizontal) to centre the tic label, ix & iy
 are the pixel coords.
*/
 XftDraw *draw;
 int s_1, s_2, s_3, s_4, s_5;
 int ofl,ofb,ofr;
 char sstr[10];
 int l, n, ix, iy, ix1, iy1, nintvl, ilen,iind,iidiv,iisjday;
 int last_label_right_pixel, label_width, mid, mde;
 long int nx,wticc,saved_font,af;
/* xticv is actual timestep value, xxticv is for converted tic */
 float xticv,xxticv,ddx,rintvl,resid;
 char msg2[80];

 f_to_c_l(msg,&mlen,&ilen); strncpy(msg2,msg,(unsigned int)ilen); msg2[ilen] = '\0';
 saved_font = current_font;
 af = (axis_fnt >= 0) ? axis_fnt : butn_fnt;
 if (saved_font != af) winfnt_(&af);

 if ( wwc_ok == 1) {
   fprintf(wwc,"*horaxishdw\n");
   fprintf(wwc,"%f %f %ld %ld %ld %f %f %ld\n",
                *xmn,*xmx,*offl,*offr,*offb,*xadd,*sca,*mode);
   fprintf(wwc,"%s\n",msg2);
 }

 ofl = (int) *offl; ofr = (int) *offr; ofb = (int) *offb;
 mde = (int) *mode;
 nx = (int) *nnx; ddx = *dddx;
 iind = (int) *ind; iidiv = (int) *idiv; iisjday = (int) *isjday;

/* Find the maximum label text width based on which ind.  */
 label_width = 0;
 if(iind == 0) {
   xticv = *xmn/(float)iidiv;
 } else if (iind == 1) {
   xticv = *xmn/(float)iidiv;
 } else if (iind == 2) {
   xticv = *xmn/(float)iidiv;
 } else if (iind == 3) {
   xticv = *xmn/(float)iidiv;
 } else if (iind == 4) {
   xticv = *xmn;
 }
 labelstr(&nx, &xticv, &wticc, sstr);
 label_width = (int) strlen(sstr);
 if(iind == 0) {
   xticv = *xmx/(float)iidiv;
 } else if (iind == 1) {
   xticv = *xmx/(float)iidiv;
 } else if (iind == 2) {
   xticv = *xmx/(float)iidiv;
 } else if (iind == 3) {
   xticv = *xmx/(float)iidiv;
 } else if (iind == 4) {
   xticv = *xmx;
 }
 labelstr(&nx, &xticv, &wticc, sstr);
 if( (int) strlen(sstr) > label_width) label_width = (int) strlen(sstr);

// Define local drawable for Xft font.
 draw = XftDrawCreate(theDisp,win,theVisual,theCmap);

/* Draw a vertical axis. */
 ix = ix1 = ofl;
 iy = iy1 = ofb;

/*
 If mode=1 and axis does not begin on an integer the location of
 the first tic needs to be adjusted.
*/
 xticv = *xmn;
 rintvl = (*xmx - *xmn) / ddx + 1.0;
 nintvl = (int)rintvl;
 if (mde == 1) {
   resid = *xmn - (int) *xmn;
   if(*xmn < 0. && fabs(resid) > 0.0001) {  /* ?? fabs((double)resid) */
       xticv = *xmn;
       ix = ofl + (int) (((float) xticv + *xadd) * *sca);
       iy = ofb;
       XDrawLine(theDisp,win,theGC,ofl,ofb,ix,iy);
   } else if(*xmn > 0. && fabs(resid) > 0.0001) {  /* ?? fabs((double)resid) */
       xticv = (*xmn + ddx);
       ix = ofl + (int) (((float) xticv + *xadd) * *sca);
       iy = ofb;
       XDrawLine(theDisp,win,theGC,ofl,ofb,ix,iy);
       nintvl--;     /* adjust to account for shift */
   }
   iy1 = iy; ix1 = ix;	/* remember position */
 }

/* Loop from minimum to maximum by DDX incriments. */

 s_1 = nintvl;
 last_label_right_pixel = 0;
 for (l = 1; l <= s_1; ++l) {

/* Based on the DINTT info generate the appropriate tic label "sstr". */
   if(iind == 0) {
     xxticv = xticv/(float)iidiv;
   } else if (iind == 1) {
     xxticv = xticv/(float)iidiv;
   } else if (iind == 2) {
     xxticv = xticv/(float)iidiv;
   } else if (iind == 3) {
     xxticv = xticv/(float)iidiv;
   } else if (iind == 4) {
     xxticv = xticv;
   }
   labelstr(&nx, &xxticv, &wticc, sstr);
   ix = ofl + (int) ((xticv + *xadd) * *sca);
   iy = ofb;
   XDrawLine(theDisp,win,theGC,ix1,iy1,ix,iy);
   s_4 = iy + 5;                    /* tic descender position  */
   XDrawLine(theDisp,win,theGC,ix,iy,ix,s_4);
   s_2 = ix - wticc;                /* current label position  */
   s_5 = ix - ((label_width * f_width)/2); /* position if all label characters */
   s_3 = iy +f_height + 5; /* bottom of font  */
   n = (int) strlen(sstr);
   if (s_5 >= (last_label_right_pixel + f_width)) {
     XftDrawString8(draw, &xft_color,fst,s_2,s_3,(XftChar8 *) sstr,n);
     last_label_right_pixel = s_5 + (label_width * f_width);
     XDrawLine(theDisp,win,theGC,ix,iy,ix,s_4+2);  /* extra tic length at label */
   }
   ix = ix1 = ofl; iy1 = iy;	/* remember position */
   xticv += ddx;
 }
/* Finish off the rest of the axis if less than the full width  */
 ix = ofl + (int) ((*xmx + *xadd) * *sca);
 iy = ofb;
 XDrawLine(theDisp,win,theGC,ix1,iy1,ix,iy);

/* Print out the axis label. */
 iy = dbx1.b_bottom-10;
 mid = ofl + ((ofr - ofl)/2);
 ix = mid - (f_width * ilen /2);
 if (ix > 5){
   XftDrawString8(draw, &xft_color,fst,ix,iy,(XftChar8 *) msg2,ilen);
 }
 if (saved_font != af) winfnt_(&saved_font);
 XFlush(theDisp);
 XftDrawDestroy(draw);
 return;
} /* horaxishdwdd_ */

/* *************** ESRU menu text update. *************** */
/*
 This function takes an array of strings from f77 and stores
 it in the static array m_list for subsequent use by other functions.
*/
/* char m_list[MENU_LIST_LEN][125]; character arrays for menu buffer */
/* char mtype_list[MENU_LIST_LEN]; character array representing m_list array use */
/* int m_width = 0; current menu max line length */
/* int m_lines = 0; current number of active menu lines */
void updmenu_(items,itypes,nitmsptr,iw,len_items)
  char      *items;         /* f77 array of menu text strings    */
  char      *itypes;        /* f77 character array (nitmsptr wide)    */
  long int  *nitmsptr;      /* number of menu lines to display   */
  long int  *iw;            /* actual max char width in items    */
  int  len_items;           /* length of menu string from f77    */
{
  int	i, j, k;
  int	m_line = *nitmsptr;

  m_width = *iw;	/* remember width of menu text */
  m_lines = m_line;	/* remember number of lines */
  if(m_lines == 0)return;	/* don't bother if no lines */
  strncpy(mtype_list,itypes,(unsigned int)m_lines);	/* copy to static array */

  k = 0;
  for(i = 0; i < m_lines; i++) {	/* for each line...  */
    for(j = 0; j < len_items; j++) {	/* for each character...  */
      m_list[i][j] = items[k];
      k = k +1;   /* increment for next char in items (a fortran string array does not have
                     nulls between strings in array, it just looks like one long string) */
    }
    m_list[i][len_items] = '\0';	/* write terminator  */
/* debug  fprintf(stderr,"m_list %s %d %d %d %d\n",m_list[i],i,k,m_width,len_items); */
  }
  return;
}


/* *************** ESRU choice box text update. *************** */
/*
 This function takes an array of strings from f77 and stores
 it in the static array choice_list for subsequent use by other functions.
*/
/* char choice_list[10][42]; character arrays for choices */
/* char choice_type_list[10]; character array representing choice_list array use */
/* int choice_width = 0; current menu max line length */
/* int choice_boxes = 0; current number of active boxes */
void upd_box_choices_(items,itypes,nitmsptr,iw,len_items)
  char      *items;         /* f77 array of box text strings    */
  char      *itypes;        /* f77 character array (nitmsptr wide)    */
  long int  *nitmsptr;      /* number of choice boxes   */
  long int  *iw;            /* actual max char width in choices    */
  int  len_items;           /* length of string from f77    */
{
  int	i, j, k;
  int	m_line = *nitmsptr;
  int l_m1;

  choice_width = *iw;	/* remember width of choice text */
  choice_boxes = m_line;	/* remember number of choices */
  if(m_line == 0)return;	/* don't bother if no lines */
  strncpy(choice_type_list,itypes,(unsigned int)m_line);	/* copy to static array */

  for(i = 0; i < 10; i++) {	/* clear prior widths...  */
    choice_list_w[i] = 0;
  }
  k = 0;
  for(i = 0; i < choice_boxes; i++) {	/* for each choice...  */
    for(j = 0; j < len_items; j++) {	/* for each character...  */
      choice_list[i][j] = items[k];
      k = k +1;   /* increment for next char in items (a fortran string array does not have
                     nulls between strings in array, it just looks like one long string) */
    }
    choice_list[i][len_items] = '\0';	        /* write terminator          */
    f_to_c_l(choice_list[i],&len_items,&l_m1);  /* find actual length l_m1)  */
    choice_list_w[i] = l_m1;                /* save to choice_list_w */
//    fprintf(stderr,"choice_list %s %d %d %d %d %d %d\n",choice_list[i],i,k,choice_list_w[i],choice_width,len_items,l_m1); 
  }
  return;
}


/* ******  Draw mouse help on screen, right side at mouse.b_right ********** */
/* A small mouse with its three buttons; the one pressed (1 to 3, or 0) is blue. */
static void mouse_draw(int pressed)
{
  long int saved_font = current_font;
  int k, w = U(14), h;
  box *b[3] = {&mouse1, &mouse2, &mouse3};
  winfnt_(&butn_fnt);
  h = U(12);
  mouse.b_bottom = dbx1.b_bottom - U(4);
  mouse.b_top = mouse.b_bottom - h - f_height - U(10);
  mouse.b_left = mouse.b_right - 3*w - U(16);
  round_box(mouse,U(6),ui_line,white,white);
  for (k = 0; k < 3; k++) {
    b[k]->b_left = mouse.b_left + U(5) + k*(w + U(3));  b[k]->b_right = b[k]->b_left + w;
    b[k]->b_top = mouse.b_top + U(5);  b[k]->b_bottom = b[k]->b_top + h;
    round_box(*b[k],U(3),(pressed == k+1) ? ui_accent : ui_thumb,(pressed == k+1) ? ui_accent : white,white);
  }
  put_text(fst,&xft_color,(mouse.b_left + mouse.b_right + 1 - txt_w("mouse",5))/2,
    mouse.b_bottom - U(3) - fst->descent,"mouse",5);
  mouse_avail = 1;             /* tell the world that mouse help is available */
  winfnt_(&saved_font);
  XFlush(theDisp);
}

/* Box covered by menu -> move to the left. */
void movemse() { mouse_draw(0); }

/* ******  Remove mouse help button on screen ********** */
void closemouse_()
{
  mouse_avail = 0;             /* tell the world that mouse help is not available */
  mouse.b_bottom = mouse.b_bottom + 1;
  mouse.b_right = mouse.b_right + 1;
  xbox(mouse,fg,white, BMCLEARALL);

  return;
} /* closemouse */

/* Grey the last command menu (stipple) before a menu shown over it, e.g. image
   control; that menu then gets a dark border. greymenuoff_ ends this. */
void greymenuon_()
{
  static char st[] = {0x01,0x02};
  Pixmap sp;
  if (menu_emph || !last_menu_ok) { menu_emph = 1; return; }
  sp = XCreateBitmapFromData(theDisp,win,st,2,2);
  XSetStipple(theDisp,theGC,sp);
  XSetFillStyle(theDisp,theGC,FillStippled);
  XSetForeground(theDisp,theGC,white);
  XFillRectangle(theDisp,win,theGC,last_menubx.b_left+U(3),last_menubx.b_top+U(3),
    (unsigned int)(last_menubx.b_right-last_menubx.b_left-2*U(3)),(unsigned int)(last_menubx.b_bottom-last_menubx.b_top-2*U(3)));
  XSetFillStyle(theDisp,theGC,FillSolid);
  XSetForeground(theDisp,theGC,fg);
  XFreePixmap(theDisp,sp);
  XFlush(theDisp);
  menu_emph = 1;
}
void greymenuoff_() { menu_emph = 0; }

/* *************** ESRU pop-up menu box. *************** */
/* fortran: call lblbox(id,ix,iy,text) - label id is drawn at ix,iy (as textsizeatxy, size 0)
   and can be dragged; id 0 forgets all labels. */
void lblbox_(int *id, int *ix, int *iy, char *t, int lt)
{
  long int sf = current_font, fn = 4;
  XGlyphInfo info;
  int i, n = 0;
  if (*id == 0) {
    nglab = 0;
    return;
  }
  for (i = 0; i < nglab && glab[i].id != *id; i++);
  if (i >= 32) return;
  while (n < lt && n < 39) { glab[i].s[n] = t[n]; n++; }
  while (n > 0 && glab[i].s[n-1] == ' ') n--;
  glab[i].s[n] = '\0';
  glab[i].id = *id;
  winfnt_(&fn);
  XftTextExtents8(theDisp,fst,(XftChar8 *) glab[i].s,n,&info);
  glab[i].b.b_left = *ix - 2;  glab[i].b.b_right = *ix + info.xOff + 2;
  glab[i].b.b_top = *iy - f_height;  glab[i].b.b_bottom = *iy + 4;
  winfnt_(&sf);
  if (i == nglab) nglab++;
}

/* fortran: call lblmoved(id) - the label that was dragged. */
void lblmoved_(int *id) { *id = glab_moved; }

static int glab_at(int x, int y)
{
  int i;
  for (i = nglab - 1; i >= 0; i--) if (xboxinside(glab[i].b,x,y)) return i;
  return -1;
}

/* Drag label k from x,y until the button is released: 1 and its new position in *nx,*ny if moved. */
static int glab_drag(int k, int x, int y, long int *nx, long int *ny)
{
  XEvent ev;
  XftDraw *draw = XftDrawCreate(theDisp,win,theVisual,theCmap);
  long int sf = current_font, fn = 4;
  int w = dbx1.b_right - dbx1.b_left - 1, h = dbx1.b_bottom - dbx1.b_top - 1;
  int lx = glab[k].b.b_left + 2, ly = glab[k].b.b_bottom - 4;   /* where the text is drawn */
  int bw = glab[k].b.b_right - glab[k].b.b_left, bh = glab[k].b.b_bottom - glab[k].b.b_top;
  int cx = lx, cy = ly, moved = 0;
  Pixmap pm = XCreatePixmap(theDisp,win,(unsigned int) w,(unsigned int) h,dispDEEP);
  XCopyArea(theDisp,win,pm,theGC,dbx1.b_left+1,dbx1.b_top+1,(unsigned int) w,(unsigned int) h,0,0);
  winfnt_(&fn);
  do {
    XNextEvent(theDisp,&ev);
    if (ev.type == MotionNotify) {
      while (XCheckTypedEvent(theDisp,MotionNotify,&ev));   /* the latest position */
      XCopyArea(theDisp,pm,win,theGC,cx-2-dbx1.b_left-1,cy+4-bh-dbx1.b_top-1,
        (unsigned int) bw+1,(unsigned int) bh+1,cx-2,cy+4-bh);
      cx = lx + ev.xmotion.x - x;  cy = ly + ev.xmotion.y - y;
      if (cx > dbx1.b_right - bw) cx = dbx1.b_right - bw;
      if (cx < dbx1.b_left + 4) cx = dbx1.b_left + 4;
      if (cy > dbx1.b_bottom - 6) cy = dbx1.b_bottom - 6;
      if (cy < dbx1.b_top + bh) cy = dbx1.b_top + bh;
      if (abs(cx - lx) > 2 || abs(cy - ly) > 2) moved = 1;
      XftDrawString8(draw, &xft_color,fst,cx,cy,(XftChar8 *) glab[k].s,(int) strlen(glab[k].s));
      XFlush(theDisp);
    }
  } while (ev.type != ButtonRelease);
  winfnt_(&sf);
  XFreePixmap(theDisp,pm);
  XftDrawDestroy(draw);
  *nx = (long int) cx;  *ny = (long int) cy;
  glab_moved = glab[k].id;
  return moved;
}

/* Headings, separators and options not available start with a blank or a line of dots etc. */
static int menu_selectable(char *s)
{
  return (s[0] != ' ' && s[0] != '\0' && !(ispunct((unsigned char) s[0]) && s[1] == s[0]));
}

/* fortran: call capwin(id,ix,iy,iw,ih) - window id and extents of the graphics box (iw 0 if none). */
void capwin_(long int *id, long int *ix, long int *iy, long int *iw, long int *ih)
{
  *id = (long int) win;
  *ix = dbx1.b_left; *iy = dbx1.b_top; *iw = 0; *ih = 0;
  if (dbx1_avail != 1) return;
  *iw = dbx1.b_right - dbx1.b_left; *ih = dbx1.b_bottom - dbx1.b_top;
  XSync(theDisp,False);
}

/*
 This function takes current menu text and displays it in a box
 and waits for the user to press a key or click a mouse to select
 a command choice. A long list paging is supported, by returning
 control to calling code to supply revised menu array.
 If the menu will not fit in the width of the box then a
 smaller font will be used.
*/
#define OFFEND		(-1)	/* no menu item selected */

/* As next_col for a column of a table: values (label : value, label >> value) are not columns. */
static int tab_col(const char *s, int c)
{
  int k;
  while ((c = next_col(s,c)) > 0) {
    for (k = c-1; k > 0 && s[k] == ' '; k--);
    if (s[k] != ':' && s[c] != ':' && strncmp(s+c,">>",2) != 0) break;
  }
  return c;
}

/* A menu has a table if in three lines or more text starts at the same column after a gap. The table
   (m_tab) is these lines, those with a | and the lines next to them up to a separator or heading. */
static char m_tab[MENU_LIST_LEN];
static int menu_table(void)
{
  int i, c, n[145], any = 0;
  char *s;
  memset(n,0,sizeof(n));  memset(m_tab,0,sizeof(m_tab));
  for (i = 0; i < m_lines; i++)
    for (c = 0; (c = tab_col(m_list[i],c)) > 0; ) if (c > 4 && c < 145) n[c]++;
  for (i = 0; i < m_lines; i++)
    for (c = 0; (c = tab_col(m_list[i],c)) > 0; ) if (c > 4 && c < 145 && n[c] > 2) m_tab[i] = any = 1;
  if (!any) return 0;
  for (i = 0; i < m_lines; i++) {
    for (s = m_list[i]; *s == ' '; s++);
    if (*s == '\0' || (ispunct((unsigned char) *s) && s[1] == *s)) m_tab[i] = 2;    /* separator or heading */
    else if (strchr(s,'|') || (i > 0 && m_tab[i-1] == 1)) m_tab[i] = 1;
  }
  for (i = m_lines-2; i >= 0; i--) if (m_tab[i] == 0 && m_tab[i+1] == 1) m_tab[i] = 1;
  return 1;
}

typedef struct { box in; int lh, n, tx; long int font; } mgeo;   /* items: area, line height, number,
                                       offset of the text after the key letter, font */

/* Text of a heading, without the dots, dashes or colon around it; 0 if s is not a heading. */
static int menu_heading(const char *s, char *out)
{
  int i = 0, j, n = (int) strlen(s), k = 0;
  while (n > 0 && s[n-1] == ' ') n--;
  while (i < n && s[i] == ' ') i++;
  if (i == n) return 0;
  if (!(strchr(".-_=",s[i]) && s[i+1] == s[i]) && !(i > 0 && s[n-1] == ':')) return 0;
  if (s[n-1] == ':') n--;
  while (i < n) {
    j = i;
    while (j < n && s[j] == s[i]) j++;
    if (j - i > 1 && strchr(".-_=",s[i])) { while (i < j) { if (k > 0) out[k++] = ' '; i++; } }
    else { if (s[i] != ' ' || (k > 0 && out[k-1] != ' ' && out[k-1] != '(')) out[k++] = s[i]; i++; }
  }
  while (k > 0 && out[k-1] == ' ') k--;
  out[k] = '\0';
  return k;
}

/* Text at x,y, cut with dots at the right edge xr if it is longer. */
static void put_cut(XftFont *f, XftColor *col, int x, int y, const char *s, int n, int xr)
{
  if (x + txt_w(s,n) > xr) {
    int d = txt_w("...",3);
    while (n > 0 && x + txt_w(s,n) + d > xr) n--;
    put_text(f,col,x+txt_w(s,n),y,"...",3);
  }
  put_text(f,col,x,y,s,n);
}

/* Draw item k; style ' ' normal, 'h' under the pointer, '!' chosen. Headings are at the left, the
   key letters one character to the right and all the names, chosen or not available, in line. */
static void mi_draw(mgeo *g, int k, char style)
{
  char s[145], t[145];
  int n = 0, i, y = g->in.b_top + k*g->lh, x, tx, yb, xr;
  long int sf = current_font, fn = g->font;
  XftColor *col = (style == '!') ? &xft_white : &xft_color;
  box b;
  strncpy(s,m_list[k],144); s[144] = '\0';
  n = (int) strlen(s);
  while (n > 0 && s[n-1] == ' ') n--;
  s[n] = '\0';
  b.b_left = g->in.b_left;  b.b_right = g->in.b_right;  b.b_top = y;  b.b_bottom = y + g->lh - 1;
  if (style == ' ') flat_box(b.b_left,y,b.b_right-b.b_left+1,g->lh,white);
  else round_box(b,U(4),(style == 'h') ? ui_hover : ui_accent,(style == 'h') ? ui_hover : ui_accent,white);
  if (n == 0) return;
  for (i = 0; i < n && s[i] == ' '; i++);          /* a row of the same sign: a line */
  if (ispunct((unsigned char) s[i]) && n - i > 4) {
    int j = i;
    while (j < n && s[j] == s[i]) j++;
    if (j == n) { flat_box(b.b_left+U(4),y+g->lh/2,b.b_right-b.b_left-U(8),1,ui_line); return; }
  }
  x = b.b_left+U(13);  tx = x + g->tx;  xr = b.b_right-U(2);
  if (g->font < 4 && m_tab[k] != 1) fn += 4;       /* options of a menu with a table */
  winfnt_(&fn);
  yb = mid_base(y,y+g->lh-1);
  if (!menu_selectable(s) && (n = menu_heading(s,t)) > 0) put_cut(fst,&xft_head,b.b_left+U(6),yb,t,n,xr);
  else {
    n = (int) strlen(s);
    if (fn < 4) put_cut(fst,col,x,yb,s,n,xr);       /* line of a table */
    else if (s[0] != ' ' && s[1] == ' ') { put_text(fst,col,x,yb,s,1);  put_cut(fst,col,tx,yb,s+2,n-2,xr); }
    else if (s[0] == ' ') { i = (s[1] == ' ') ? 2 : 1;  put_cut(fst,col,tx,yb,s+i,n-i,xr); }
    else put_cut(fst,col,x,yb,s,n,xr);
  }
  winfnt_(&sf);
}

/* Font of the menu (monospaced for tables) and width its lines need. */
static int menu_need(long int *font)
{
  int i, k, len, iy, w, need = 0;
  *font = menu_fnt;
  if (!menu_table()) memset(m_tab,1,sizeof(m_tab));          /* all in the menu font */
  else if (*font >= 4 && !classic_fonts) *font -= 4;         /* tables: monospaced font */
  winfnt_(font);
  for (i = 0; i < m_lines; i++) {
    len = 124;
    f_to_c_l(m_list[i],&len,&iy);
    for (k = 0; k < iy && m_list[i][k] == ' '; k++);
    if (k < iy && ispunct((unsigned char) m_list[i][k]) && m_list[i][k+1] == m_list[i][k]) {
      char t[145], u[145];                                   /* separator or heading: drawn without its dots */
      snprintf(t,sizeof(t),"%.*s",iy,m_list[i]);
      w = txt_w(u,menu_heading(t,u));
    } else w = txt_w(m_list[i],iy);
    if (w > need) need = w;
  }
  return need + 2*U(17) + U(14);
}

void evwmenu_(titleptr,	/* title for menu                   */
  impx,impy,		/* menu position (upper right)      */
  iwth,			/* menu character width to print    */
  irpx,irpy,		/* selected x and y mouse position  */
  ino,			/* selected item number: if ino<0 dont show menu */
  ipflg,uresp,		/* implement paging, miscel user response */
  len_title		/* length of title (from f77 compiler) */
  )
char	*titleptr;
long int	*impx,*impy,*iwth,*irpx,*irpy;
long int	*ino,*ipflg,*uresp;
int		len_title;
{
/* Local variables   */
  XEvent event;
  XWindowAttributes wa;
  Pixmap under;		        /* to save image under help box  */
  KeySym     ks;
  static char buf[80];
  static int blen = 0;
  char	keypressed,menuentry;
  long int saved_font, use_font, changed_font, label_font;
  int bottom,left;   /* ll of capture box */
  int   mob_height, mob_width,xb,yb,x,y,i,iy,pflg,lt1,iw,index;
  int   u_height, u_width;      /* size of the under pixmap */
  box	menubx, gmenubx;	/* menu display, outer box */
  long int start_ino;
  int	no_valid_event,config_altered,iaux,butid,had_graph;
  int   oldi;          /* last motion hilight (OFFEND if none) */
  int   overlab = 0;   /* mouse over a graph label */
  int   start_layout = n_layout;      /* to detect new panels, e.g. after a drag */
  mgeo  geo;
  int   title_h, lic = 0;             /* title height, line of the licence in the main menu */
  int   lic_on = 0;                   /* 1 if it was chosen */
  int   drawn = gr_drawn;
  unsigned int start_height,start_width;

  if(m_lines == 0)return;	/* don't bother if no menu */
  iw = (int) *iwth;  /* character width to display */
  if (undo_unwind && undo_unwind_menu(m_lines,ino)) return;   /* leaving menus for undo/redo */

  xb = (int) *impx;  yb = (int) *impy; pflg = (int) *ipflg;
  f_to_c_l(titleptr,&len_title,&lt1);  /* get actual width of title xrt_height*/
  changed_font = 0; label_font = 0;
  saved_font = use_font = current_font; /* save existing font  */
  *irpx = (long int) 0;
  *irpy = (long int) 0;

/* remember position and size of the whole module (so as to detect changes) */
  XGetWindowAttributes(theDisp,win,&wa);
  start_height = (unsigned int)wa.height; start_width = (unsigned int)wa.width; config_altered = 0;
  had_graph = (nglab > 0);  start_ino = *ino;  *uresp = 0;
/* debug  fprintf(stderr,"evwmenu: sh sw sx sy %d %d \n",start_height,start_width); */

/* Begin by changing to the current menu font. */
  if(saved_font != menu_fnt) { winfnt_(&menu_fnt); use_font = menu_fnt; }

/* A menu wider than its panel: make the panel wider, for good, unless the user made it narrower
   than such a menu before or there is a graph, which cannot be drawn again here (lines are cut). */
  if (pmenu.b_right <= pmenu.b_left) panel_sides(iw);
  mob_width = menu_need(&use_font);
  if (xb == 0 && mob_width > WIDTH(pmenu) && mob_width > menu_cut && !network_gpc &&
      !had_graph && (!drawn || azi_avail >= 1) && menu_widen(mob_width)) {
    long int no = 0;
    if (drawn) chgazi_(&no,&no);         /* model image */
    start_layout = n_layout;
  }
  menu_wants = mob_width;
  if (cpw_avail >= 1 && strncmp(m_list[m_lines-1],"- quit",6) == 0) {   /* main menu: licence above quit */
    lic = m_lines++;
    strcpy(m_list[lic],m_list[lic-1]);  strcpy(m_list[lic-1],"# license");
    mob_width = menu_need(&use_font);
  }
  winfnt_(&use_font);
  changed_font = 1;

/* The font stays the same: if the lines do not fit in the height of the panel the space between
   them gets smaller, then the menu goes over the dialog area. Only a window too low for that
   makes the font smaller. */
  geo.n = m_lines;
  for (;;) {
    int w, h = pmenu.b_bottom - pmenu.b_top, low;
    long int tf = (use_font < 4) ? use_font + 4 : use_font;
    geo.font = use_font;
    geo.tx = 0;                          /* the widest key and a blank */
    for (i = 0; i < m_lines; i++) if (m_list[i][0] != ' ' && m_list[i][1] == ' ') {
      w = txt_w(m_list[i],1) + txt_w("  ",2);
      if (w > geo.tx) geo.tx = w;
    }
    winfnt_(&tf);
    title_h = f_height + U(20);          /* title, line */
    winfnt_(&use_font);
    low = f_height*9/10;
    geo.lh = (h - title_h - U(6))/geo.n;
    if (geo.lh > f_height + U(4)) geo.lh = f_height + U(4);
    if (geo.lh >= low) break;
    geo.lh = (xrt_height - gap() - pmenu.b_top - title_h - U(6))/geo.n;
    if (geo.lh > low) geo.lh = low;
    if (geo.lh == low || use_font == 0 || use_font == 4) break;
    use_font--;
    winfnt_(&use_font);
  }
  gmenubx = pmenu;
  mob_height = title_h + geo.n*geo.lh + U(6);
  if (xb != 0) {                        /* a position was given: lower left */
    gmenubx.b_left = xb;  gmenubx.b_right = xb + mob_width;
    gmenubx.b_bottom = yb;  gmenubx.b_top = yb - mob_height;
  } else if (gmenubx.b_top + mob_height > gmenubx.b_bottom) gmenubx.b_bottom = gmenubx.b_top + mob_height;
  menubx = gmenubx;
  menubx.b_top = gmenubx.b_top + title_h;  menubx.b_bottom = menubx.b_top + geo.n*geo.lh;
  menubx.b_left += U(8);  menubx.b_right -= U(8);
  geo.in = menubx;

/* Check to see if menu is over mouse help button */
  if (mouse_avail > 0) {
    if (gmenubx.b_bottom>mouse.b_top&&gmenubx.b_left<mouse.b_right) {
      closemouse_();
      mouse.b_right = gmenubx.b_left - 4;
      movemse();
    }
  }

  if (kept_menu) {   /* left there after a label was dragged */
    XClearArea(theDisp,win,kept_menubx.b_left,kept_menubx.b_top,(unsigned int) WIDTH(kept_menubx),
      (unsigned int) HEIGHT(kept_menubx),False);
    kept_menu = 0;
  }
  u_width = WIDTH(gmenubx); u_height = HEIGHT(gmenubx); /* width & height area to save */
  under = XCreatePixmap(theDisp,win,(unsigned int) u_width,(unsigned int) u_height,dispDEEP);
  box_to_pix(win,gmenubx,under,u_width,u_height);   /* save rect under gmenubx to under */

  if (menu_emph) round_box(gmenubx,U(9),grey43,white,ui_bg);   /* dark outline (menu over a greyed menu) */
  else { draw_panel(gmenubx); last_menubx = gmenubx; last_menu_ok = 1; }
  { long int tf = (use_font < 4) ? use_font + 4 : use_font;    /* title: bold, proportional */
    winfnt_(&tf);
    put_text(bold_font(),&xft_color,gmenubx.b_left+U(14),gmenubx.b_top+U(9)+f_height,titleptr,lt1);
    winfnt_(&use_font); }
  flat_box(gmenubx.b_left+U(14),menubx.b_top-U(6),WIDTH(gmenubx)-2*U(14),1,ui_line);

/* display lines of text.  */
  for ( i = 0; i < geo.n; i++ ) mi_draw(&geo,i,' ');
  if (dbx1_avail == 1 && (row_drawn != gr_drawn || north_drawn != north_on)) row_draw();
  undo_snapshot();   /* store model file changes made since the last menu */
  XFlush(theDisp); /* force drawing of menu text */

  oldi = OFFEND;
  no_valid_event = TRUE;
  while ( no_valid_event) {
    XNextEvent(theDisp, &event);
    switch (event.type) {
      case Expose:
/* debug  fprintf(stderr,"evwmenu: exp event x %d y %d w %d h %d \n",event.xexpose.x,
            event.xexpose.y,event.xexpose.width,event.xexpose.height); */
   	break;
      case VisibilityNotify:
        if(event.xvisibility.state == 0 ) {
          no_valid_event = FALSE;
          iaux = aux_menu((XEvent *) &event);
          i = OFFEND;
        }
   	break;
      case ConfigureNotify:

/* This returns the absolute upper left pixel position on the monitor of the application. */
/* debug fprintf(stderr,"evwmenu: ev sx sy %d %d \n",event.xconfigure.x,event.xconfigure.y);  */

        XGetWindowAttributes(theDisp,win,&wa);
/* debug  fprintf(stderr,"evwmenu: xwa sh sw sx sy %d %d %d %d \n",wa.height,wa.width,wa.x,wa.y); */
        if(start_height == (unsigned int)wa.height && start_width == (unsigned int)wa.width) {	/* no need to update window */
          no_valid_event = TRUE;
        }
        if(start_height != (unsigned int)wa.height || start_width != (unsigned int)wa.width) {	/* window resized so force update */
          config_altered = 1;
          no_valid_event = FALSE;
          iaux = aux_menu((XEvent *) &event);
          i = OFFEND;
        }
        no_valid_event = FALSE;
        break;
      case ButtonPress:
        x = event.xbutton.x;  y = event.xbutton.y;  butid = (int)event.xbutton.button;
        if (xboxinside(menubx,x,y)){

/* user has clicked within the bounds of a item, confirm by hilighting item */
           i = (y - menubx.b_top)/geo.lh;
           if ( i < geo.n ) {	/* i.e. one of the items */
             no_valid_event = FALSE;
             if (oldi != OFFEND && oldi != i) mi_draw(&geo,oldi,' ');
             if (menu_selectable(m_list[i])) mi_draw(&geo,i,'!');
             XFlush(theDisp);
             Timer(200);
             *ino = (long int) i + (long int) 1;  /* compensate for c starting at zero */
             *uresp = (long int) 0;
   	     break;
           }
         } else if (nglab > 0 && butid == 1 && glab_at(x,y) >= 0) {

/* a graph label dragged to a new position (uresp 6) */
           if (!glab_drag(glab_at(x,y),x,y,irpx,irpy)) break;
           *uresp = (long int) 6;
           kept_menu = 1; kept_menubx = gmenubx;
           *ino = (long int) -1;
           no_valid_event = FALSE;
           break;
         } else if (!xboxinside(gmenubx,x,y)){   /* outside menu - check aux menu */
           no_valid_event = FALSE;
/* debug   fprintf(stderr,"outside menu at x %d y %d\n",x,y); */
           iaux = aux_menu((XEvent *) &event);
           i = OFFEND;
/* set the results after aux_menu: a menu opened from it (e.g. image control) uses
   the same fortran (static) variables, so its choice must not be returned here */
           *ino = (long int) -1;
           *irpx=(long int) x;
           *irpy=(long int) y;
           *uresp = (long int) 0;
           if (undo_unwind) undo_unwind_menu(m_lines,ino);   /* undo/redo button: leave this menu */
           if ( iaux == 5 ) {
/* debug     fprintf(stderr,"Inside graphics display x %d y %d button %d\n",x,y,butid); */
             *uresp=(long int) butid;    /* Set to id of button pressed */
           }
           break;
         }
      case MotionNotify:	/* (XKeyEvent)&ev  */
        x = event.xmotion.x;  y = event.xmotion.y;
        if (nglab > 0) {   /* a cursor of its own over the labels */
          static Cursor move_cursor = 0;
          int over = (glab_at(x,y) >= 0);
          if (!move_cursor) move_cursor = XCreateFontCursor(theDisp,XC_fleur);
          if (over != overlab) XDefineCursor(theDisp,win,over ? move_cursor : arrow_cursor);
          overlab = over;
        }
        i = xboxinside(menubx,x,y) ? (y - menubx.b_top)/geo.lh : geo.n;
        if (i >= geo.n || !menu_selectable(m_list[i])) i = OFFEND;
        if (oldi != i) {	/* restore the previous item and hilight the current one */
          if (oldi != OFFEND) mi_draw(&geo,oldi,' ');
          if (i != OFFEND) mi_draw(&geo,i,'h');
          XFlush(theDisp);
          oldi = i;
        }
        break;
      case KeyPress:	/* (XKeyEvent)&ev */
        blen = XLookupString((XKeyEvent*)&event,buf,80,&ks,(XComposeStatus *) NULL);
        if(blen > 0) {
          if (buf[0] == '\r' || buf[0] == '\n' ) {
            no_valid_event = FALSE;
            *uresp = (long int) 0;
   	    break;
          } else if (buf[0] == '\010') {  /*  buf[0] is BS  */
            XBell(theDisp, 50);  /*  buf[0] is BS but at left edge  */
   	    break;
          } else if (buf[0] == '\177') {  /*  buf[0] is DEL  */
            XBell(theDisp, 50);  /*  buf[0] is BS but at left edge  */
   	    break;
          } else if (buf[0] == '\011') {
            XBell(theDisp, 50);
   	    break;
          } else if (buf[0] == '\033') {
            XBell(theDisp, 50);
   	    break;
          } else if (buf[0] == '\003') {   /* Ctrl+C: text selected in the feedback area */
            fb_copy();
   	    break;
          } else if (buf[0] == '\032' || buf[0] == '\031') {   /* Ctrl+Z undo, Ctrl+Y redo */
            if (undo_request(buf[0] == '\032' ? -1 : 1)) {
              if (undo_unwind && !undo_unwind_menu(m_lines,ino)) break;   /* this menu: its exit item */
              no_valid_event = FALSE;
            }
   	    break;
          } else if (buf[0] >= ' ' && buf[0] < '\177') {
/* debug    fprintf(stderr,"buf[0] is key %c \n",buf[0]); */
            for ( index = 0; index < geo.n; index++ ) {
              keypressed = isupper (buf[0]) ?
		tolower(buf[0]) : buf[0];
              menuentry = isupper (m_list[index][0]) ?
		tolower (m_list[index][0]) : m_list[index][0];
              if ( keypressed == menuentry ) {

/* user has pressed a key equivalent to an item first character, confirm by hilighting item */
                no_valid_event = FALSE;
                *ino = (long int) index + (long int) 1;   /* add 1 to compensate for c starting at zero */
                *uresp = (long int) 0;
/* debug        fprintf(stderr,"key %s %d %d\n",m_list[index],index,*ino); */
                if (oldi != OFFEND && oldi != index) mi_draw(&geo,oldi,' ');
                mi_draw(&geo,index,'!');
                XFlush(theDisp);
                Timer(200);
   	        break;
              }
            }
   	    break;
          }
        } else {
          if (azi_avail >=1) {
            if (ks==XK_Left || ks==XK_KP_Left) { /* left arrow pressed */
              no_valid_event = FALSE;
              do_button("aziminus");
            break;
            } else if (ks==XK_Right || ks==XK_KP_Right) { /* right arrow pressed */
              no_valid_event = FALSE;
              do_button("aziplus");
            break;
            } else if (ks==XK_Up || ks==XK_KP_Up) { /* up arrow pressed */
              no_valid_event = FALSE;
              do_button("elevplus");
            break;
            } else if (ks==XK_Down || ks==XK_KP_Down) { /* down arrow pressed */
              no_valid_event = FALSE;
              do_button("elevminus");
            break;
            }
          }
        }
        break;
    }
  }

  if (overlab) XDefineCursor(theDisp,win,arrow_cursor);
  if (n_layout != start_layout) config_altered = 1;
  if (had_graph && (config_altered || nglab == 0) && *ino == start_ino && *uresp == 0) {   /* resized or uncovered: ask res to redraw its graph */
    *ino = -1;  *uresp = (long int) 8;  *irpx = 0;  *irpy = 0;
  }
  if (config_altered) kept_menu = 0;
  if(config_altered == 0 && !kept_menu)pix_to_box(under,u_width,u_height,gmenubx,win);
  XFreePixmap(theDisp, under);
  if(XPending(theDisp) > 0) {
/* debug  fprintf(stderr,"evwmenu: events remaining %d\n",XPending(theDisp)); */
    while ( XPending(theDisp) > 0) {
      XNextEvent (theDisp,&event);	/* flush events */
    }
  }
  if (changed_font == 1) winfnt_(&saved_font);  /* Restore font.  */
  XFlush(theDisp); /* added to force draw */
  if (lic > 0) {   /* back to the lines of the fortran menu */
    strcpy(m_list[lic-1],m_list[lic]);  m_lines = lic;
    if (*ino == (long int) lic) lic_on = 1;
    else if (*ino > (long int) lic) *ino -= 1;
  }
  if (config_altered == 1) {
    long int no = 0;
    refreshenv_();
    if (drawn && azi_avail >= 1 && !had_graph && !network_gpc) chgazi_(&no,&no);   /* model image */
  }
  if (lic_on) {
    long int avail_cpw = cpw_avail;
    *ino = (long int) -1;
    cpwpk_(&avail_cpw);
  }
  return;
}

/* *************** Extents of ESRU pop-up menu box. *************** */
/*
 This function takes current menu text and returns the width of the
 active menu area and the pixel width of the longest line of text.
*/

void extentsvwmenu_(titleptr,	/* title for menu                   */
  iwth,			/* menu character width to print    */
  ipixwthma,ipixwthll,  /* pixel with allocated for menu area and longest line  */
  ivfw,ivfwsp,ivfwul,   /* avg character widths */
  len_title		/* length of title (from f77 compiler) */
  )
char	*titleptr;
long int   *iwth,*ipixwthma,*ipixwthll;
long int   *ivfw,*ivfwsp,*ivfwul; /* avarage font widths */
int        len_title;
{
/* Local variables   */
  char *test = "_A_V_";
  char *testsp = "     ";
  char *testul = "_____";
  KeySym     ks;
  XGlyphInfo info;
  long int saved_font, use_font, changed_font, label_font;
  int   mib_width,i,iy,lt1,iw;
  int   lt,ltsp,ltul;  /* lengths of test strings */
  int   vfw,vfwsp,vfwul; /* avarage font widths */
  int fonth,imw,foundul;
  int pixwthll,pixwthbl,pixwthul;
  
  if(m_lines == 0)return;	/* don't bother if no menu */
  iw = (int) *iwth;  /* character width to display */
  pixwthll=0,pixwthbl=0,pixwthul=0;     /* initially zero */ 
  changed_font = 0; label_font = 0;
  saved_font = use_font = current_font; /* save existing font  */

/* Begin by changing to the current menu font. */
  if(saved_font != menu_fnt) { winfnt_(&menu_fnt); use_font = menu_fnt; }

  mib_width = (iw*f_width+2);	/* inner pixel width */

// Get width of the title
  lt1=clnblnk(titleptr);
  XftTextExtents8(theDisp,fst,titleptr,lt1,&info);
  fonth = fst->ascent + fst->descent;
// debug fprintf(stderr,"fst XftTextExtents8 %ld %d %d %d %d avgfw %d\n",strlen(titleptr),lt1,fonth,info.width,info.xOff,info.xOff/lt1);
//  fprintf(stderr,"of %s\n",titleptr);

/* for each of the menu items... Find a way to exlude lines with lots of _ */
  for ( i = 0; i < m_lines; i++ ) {
    foundul=0;
    if (strstr(m_list[i],"______")) foundul = 1;
    if (foundul==1){
    } else {
      imw=clnblnk(m_list[i]);
      XftTextExtents8(theDisp,fst, m_list[i],imw,&info);
      fonth = fst->ascent + fst->descent;
//      fprintf(stderr,"menu XftTextExtents8 %d %d %d %d %d %d %d %d avgfw %d\n",iw,imw,fonth,info.width,info.height,info.x,info.y,info.xOff,info.xOff/imw);
//      fprintf(stderr,"of %s\n",m_list[i]);
      if(info.xOff > pixwthll) pixwthll = info.xOff;
    }
  }
//  fprintf(stderr,"pixels for widest line %d\n",pixwthll);
//  fprintf(stderr,"menu pixels allocated %d\n",mib_width);

/* Get average width of test strings. */
  lt=clnblnk(test);
  XftTextExtents8(theDisp,fst,test,lt,&info);
  vfw = (info.xOff/lt);
  ltsp=clnblnk(testsp);
  XftTextExtents8(theDisp,fst,testsp,ltsp,&info);
  vfwsp = (info.xOff/ltsp);
  ltul=clnblnk(testul);
  XftTextExtents8(theDisp,fst,testul,ltul,&info);
  vfwul = (info.xOff/ltul);
  fprintf(stderr,"average font width %d spaces %d _ %d\n",vfw,vfwsp,vfwul);

  if (changed_font == 1) winfnt_(&saved_font);  /* Restore font.  */
  *ipixwthma=(long int)mib_width;  /* allocated width */
  *ipixwthll=(long int)pixwthll;   /* pixels for longest line */
  *ivfw=(long int)vfw;             /* average test characters pixel width */
  *ivfwsp=(long int)vfwsp;         /* average for spaces pixel width */
  *ivfwul=(long int)vfwul;         /* average for _ pixel width */
  return;
}

/* ****************** auxulliary menu
  Used to test for mouse click in other portions of the screen.
*/
/* ****** Undo/redo of model files (prj, X11) ******
 The model folder is scanned each time a command menu is drawn; a change since the
 last state is stored as a new state (git-like: file contents once in
 <root>/.esp-r-undo/blobs/<hash>, the list of files per state in .../states/<n>).
 Undo/redo rewrite the files of the previous/next state; prj then reads the model
 again. They act only from the Model management menu (undotop_), where no model
 file is open. See docs/undo_plan.md. */
typedef struct { char p[256]; long long sz, mt; unsigned long long h; } uent;
static char undo_root[1024] = "";
static char undo_dir[1100];
static uent *ucur = NULL;          /* files of the current state, sorted by path */
static int nucur = 0;
static int undo_cur = 0, undo_last = 0;   /* current and last state (0: none) */
static int undo_first = 1;          /* oldest state kept */
#define UNDO_MAX 50                 /* states kept; older ones are dropped */
static int undo_top = 0, undo_pend = 0;

static int ucmp(const void *a, const void *b) { return strcmp(((const uent *)a)->p, ((const uent *)b)->p); }

static int undo_skip(const char *n) {   /* files not tracked */
  size_t l = strlen(n);
  if (n[0] == '.') return 1;
  if (l > 4 && (!strcmp(n+l-4,".res") || !strcmp(n+l-4,".mfr") || !strcmp(n+l-4,".fsr"))) return 1;
  if (l > 7 && !strcmp(n+l-7,".tar.gz")) return 1;
  return 0;
}

static void undo_scan_dir(const char *rel, uent **a, int *n, int *cap) {
  char d[1400], f[1400];
  DIR *dp; struct dirent *de; struct stat st;
  snprintf(d, sizeof(d), "%s%s%s", undo_root, rel[0] ? "/" : "", rel);
  if ((dp = opendir(d)) == NULL) return;
  while ((de = readdir(dp)) != NULL) {
    char r[1100];
    if (undo_skip(de->d_name)) continue;
    snprintf(r, sizeof(r), "%s%s%s", rel, rel[0] ? "/" : "", de->d_name);
    snprintf(f, sizeof(f), "%s/%s", undo_root, r);
    if (lstat(f, &st) != 0) continue;
    if (S_ISDIR(st.st_mode)) { undo_scan_dir(r, a, n, cap); continue; }
    if (!S_ISREG(st.st_mode) || st.st_size > 20000000 || strlen(r) >= 256) continue;
    if (*n >= *cap) { *cap = *cap ? 2 * *cap : 512; *a = realloc(*a, (size_t)*cap * sizeof(uent)); }
    strcpy((*a)[*n].p, r); (*a)[*n].sz = st.st_size; (*a)[*n].mt = st.st_mtime; (*a)[*n].h = 0;
    (*n)++;
  }
  closedir(dp);
}

static unsigned long long undo_hash(const char *rel) {   /* FNV-1a 64 of the contents */
  char f[1400]; unsigned long long h = 1469598103934665603ULL; int c; FILE *fp;
  snprintf(f, sizeof(f), "%s/%s", undo_root, rel);
  if ((fp = fopen(f, "rb")) == NULL) return 0;
  while ((c = getc(fp)) != EOF) { h ^= (unsigned char)c; h *= 1099511628211ULL; }
  fclose(fp);
  return h;
}

static int undo_copy(const char *from, const char *to) {
  FILE *a, *b; char buf[65536]; size_t n;
  if ((a = fopen(from, "rb")) == NULL) return 1;
  if ((b = fopen(to, "wb")) == NULL) { fclose(a); return 1; }
  while ((n = fread(buf, 1, sizeof(buf), a)) > 0) fwrite(buf, 1, n, b);
  fclose(a); return fclose(b) != 0;
}

static void undo_blob(const uent *e) {   /* store the contents once */
  char b[1400], f[1400]; struct stat st;
  snprintf(b, sizeof(b), "%s/blobs/%016llx", undo_dir, e->h);
  if (stat(b, &st) == 0) return;
  snprintf(f, sizeof(f), "%s/%s", undo_root, e->p);
  undo_copy(f, b);
}

static void undo_write_state(int k, uent *a, int n) {
  char s[1400]; FILE *fp; int i, old; struct stat st; struct utimbuf t;
  snprintf(s, sizeof(s), "%s/states/%d", undo_dir, k);
  old = (stat(s, &st) == 0);
  if ((fp = fopen(s, "w")) == NULL) return;
  for (i = 0; i < n; i++) fprintf(fp, "%lld %lld %016llx %s\n", a[i].sz, a[i].mt, a[i].h, a[i].p);
  fclose(fp);
  if (old) { t.actime = t.modtime = st.st_mtime; utime(s, &t); }   /* keep the date of the state */
  snprintf(s, sizeof(s), "%s/HEAD", undo_dir);
  if ((fp = fopen(s, "w")) != NULL) { fprintf(fp, "%d %d %d\n", undo_cur, undo_last, undo_first); fclose(fp); }
}

static int undo_read_state(int k, uent **a, int *n) {
  char s[1400], line[1400]; FILE *fp; int cap = 0;
  *a = NULL; *n = 0;
  snprintf(s, sizeof(s), "%s/states/%d", undo_dir, k);
  if ((fp = fopen(s, "r")) == NULL) return 1;
  while (fgets(line, sizeof(line), fp)) {
    uent e; int off = 0;
    if (sscanf(line, "%lld %lld %llx %n", &e.sz, &e.mt, &e.h, &off) < 3 || off == 0) continue;
    line[strcspn(line, "\n")] = '\0';
    snprintf(e.p, sizeof(e.p), "%s", line + off);
    if (*n >= cap) { cap = cap ? 2 * cap : 512; *a = realloc(*a, (size_t)cap * sizeof(uent)); }
    (*a)[(*n)++] = e;
  }
  fclose(fp);
  qsort(*a, (size_t)*n, sizeof(uent), ucmp);
  return 0;
}

/* Draw the undo and redo buttons at the left end of the bar above the text feedback
   (grey when there is nothing to undo / redo). */
static void undo_buttons() {
  int i, x = ptext.b_left + U(8);
  const char *lab[2] = {"undo", "redo"};
  long int sf = current_font;
  if (!disp_opened || !undo_root[0]) return;
  winfnt_(&butn_fnt);
  box_out = (dbx1_avail == 1) ? white : ui_bg;
  for (i = 0; i < 2; i++) {
    box *b = (i == 0) ? &undobx : &redobx;
    int ok = (i == 0) ? (undo_cur > undo_first) : (undo_cur < undo_last);
    b->b_left = x;  b->b_right = x + btn_wid(lab[i],4);
    b->b_bottom = row_base;  b->b_top = row_base - btn_h();
    btn_draw(*b,lab[i],4,ok ? ' ' : '-');
    x = b->b_right + U(6);
  }
  box_out = ui_bg;
  undo_btn = 1;
  winfnt_(&sf);
  XFlush(theDisp);
}

static int hcmp(const void *a, const void *b) {
  unsigned long long x = *(const unsigned long long *)a, y = *(const unsigned long long *)b;
  return x < y ? -1 : x > y;
}

/* Delete stored contents no kept state refers to. */
static void undo_prune() {
  unsigned long long *h = NULL, v; int nh = 0, cap = 0, k, i, n; uent *a;
  char d[1400], f[1500]; DIR *dp; struct dirent *de;
  for (k = undo_first; k <= undo_last; k++) {
    if (undo_read_state(k, &a, &n) != 0) continue;
    for (i = 0; i < n; i++) {
      if (nh >= cap) { cap = cap ? 2 * cap : 1024; h = realloc(h, (size_t)cap * sizeof(*h)); }
      h[nh++] = a[i].h;
    }
    free(a);
  }
  qsort(h, (size_t)nh, sizeof(*h), hcmp);
  snprintf(d, sizeof(d), "%s/blobs", undo_dir);
  if ((dp = opendir(d)) == NULL) { free(h); return; }
  while ((de = readdir(dp)) != NULL) {
    if (de->d_name[0] == '.' || sscanf(de->d_name, "%llx", &v) != 1) continue;
    if (nh == 0 || bsearch(&v, h, (size_t)nh, sizeof(*h), hcmp) == NULL) {
      snprintf(f, sizeof(f), "%s/%s", d, de->d_name); unlink(f);
    }
  }
  closedir(dp); free(h);
}

/* Right-click on undo/redo: clear the history (the current files become state 1). */
static void undo_clear() {
  char s[1400], m[120]; int k; long int l = 0;
  for (k = undo_first; k <= undo_last; k++) { snprintf(s, sizeof(s), "%s/states/%d", undo_dir, k); unlink(s); }
  undo_first = 1; undo_cur = undo_last = 0;
  undo_prune();                       /* no state left: all contents go */
  free(ucur); ucur = NULL; nucur = 0;
  undo_snapshot();
  snprintf(m, sizeof(m), "Undo history cleared.");
  egdisp_(m, &l, (int)strlen(m));
}

/* Right-click on undo/redo: list in the text feedback the files changed at each state. */
static void undo_list() {
  uent *a = NULL, *b = NULL; int na = 0, nb = 0, k, i, j, any = 0;
  char m[340], s[1400], when[40]; struct stat st; long int l = 0;
  for (k = undo_first; k <= undo_last; k++) {
    if (undo_read_state(k, &b, &nb) != 0) continue;
    snprintf(s, sizeof(s), "%s/states/%d", undo_dir, k);
    when[0] = '\0';
    if (stat(s, &st) == 0) strftime(when, sizeof(when), "%d %b %Y %H:%M", localtime(&st.st_mtime));
    if (k > undo_first) {
      if (!any) { snprintf(m, sizeof(m), "Modifications of the model files, oldest first:"); egdisp_(m, &l, (int)strlen(m)); }
      any = 1;
      snprintf(m, sizeof(m), "%d  %s%s", k - 1, when, (k > undo_cur) ? "  (undone)" : "");
      egdisp_(m, &l, (int)strlen(m));
      for (i = j = 0; i < na || j < nb; ) {
        int c = (i >= na) ? 1 : (j >= nb) ? -1 : strcmp(a[i].p, b[j].p);
        m[0] = '\0';
        if (c < 0) snprintf(m, sizeof(m), "     deleted  %s", a[i].p);
        else if (c > 0) snprintf(m, sizeof(m), "     new  %s", b[j].p);
        else if (a[i].h != b[j].h) snprintf(m, sizeof(m), "     changed  %s", b[j].p);
        if (m[0]) egdisp_(m, &l, (int)strlen(m));
        if (c <= 0) i++;
        if (c >= 0) j++;
      }
    }
    free(a);  a = b;  na = nb;  b = NULL;
  }
  free(a);
  if (!any) { snprintf(m, sizeof(m), "No modifications of the model files."); egdisp_(m, &l, (int)strlen(m)); }
}

/* Store a new state if the model files changed since the current one. */
static void undo_snapshot() {
  uent *a = NULL; int n = 0, cap = 0, i, j, changed = 0, touched = 0;
  if (!undo_root[0]) return;
  undo_scan_dir("", &a, &n, &cap);
  qsort(a, (size_t)n, sizeof(uent), ucmp);
  for (i = 0, j = 0; i < n; i++) {
    int c = 1;
    while (j < nucur && (c = strcmp(ucur[j].p, a[i].p)) < 0) { j++; changed = 1; }   /* deleted */
    if (j < nucur && c == 0) {
      if (ucur[j].sz == a[i].sz && ucur[j].mt == a[i].mt) a[i].h = ucur[j].h;
      else {
        a[i].h = undo_hash(a[i].p);
        if (a[i].h == ucur[j].h) touched = 1; else { changed = 1; undo_blob(&a[i]); }
      }
      j++;
    } else { a[i].h = undo_hash(a[i].p); changed = 1; undo_blob(&a[i]); }   /* new file */
  }
  if (j < nucur) changed = 1;
  if (undo_cur == 0) changed = 1;
  if (changed) {
    char s[1400];
    for (i = undo_cur + 1; i <= undo_last; i++) {     /* a new change drops the redo states */
      snprintf(s, sizeof(s), "%s/states/%d", undo_dir, i); unlink(s);
    }
    undo_cur++; undo_last = undo_cur;
    if (undo_last - undo_first + 1 > UNDO_MAX) {      /* drop the oldest states */
      while (undo_last - undo_first + 1 > UNDO_MAX) {
        snprintf(s, sizeof(s), "%s/states/%d", undo_dir, undo_first); unlink(s);
        undo_first++;
      }
      undo_write_state(undo_cur, a, n);
      undo_prune();
    } else undo_write_state(undo_cur, a, n);
  } else if (touched) undo_write_state(undo_cur, a, n);
  free(ucur); ucur = a; nucur = n;
  undo_buttons();
}

/* fortran: call undoinit(cfgfile) - track the model of this cfg file (blank: none). */
void undoinit_(char *cfg, int len) {
  char c[1100], d[1100], r[4096], s[1400]; struct stat st; int l = len; char *sl; FILE *fp;
  while (l > 0 && (cfg[l-1] == ' ' || cfg[l-1] == '\0')) l--;
  if (l <= 0 || l >= (int)sizeof(c)) { undo_root[0] = '\0'; return; }
  memcpy(c, cfg, (size_t)l); c[l] = '\0';
  if (stat(c, &st) != 0 || !S_ISREG(st.st_mode)) { undo_root[0] = '\0'; return; }
  snprintf(d, sizeof(d), "%s", c);
  sl = strrchr(d, '/');
  if (sl) *sl = '\0'; else strcpy(d, ".");
  if (realpath(d, r) == NULL) { undo_root[0] = '\0'; return; }
  sl = strrchr(r, '/');
  if (sl && !strcmp(sl + 1, "cfg") && sl != r) *sl = '\0';   /* model root above cfg/ */
  if (!strcmp(r, undo_root)) return;
  snprintf(undo_root, sizeof(undo_root), "%s", r);
  snprintf(undo_dir, sizeof(undo_dir), "%s/.esp-r-undo", undo_root);
  mkdir(undo_dir, 0755);
  snprintf(s, sizeof(s), "%s/blobs", undo_dir);  mkdir(s, 0755);
  snprintf(s, sizeof(s), "%s/states", undo_dir);
  if (mkdir(s, 0755) != 0 && stat(s, &st) != 0) { undo_root[0] = '\0'; return; }   /* read-only model */
  free(ucur); ucur = NULL; nucur = 0; undo_cur = undo_last = 0; undo_first = 1;
  snprintf(s, sizeof(s), "%s/HEAD", undo_dir);
  if ((fp = fopen(s, "r")) != NULL) {
    int k = fscanf(fp, "%d %d %d", &undo_cur, &undo_last, &undo_first);
    if (k < 2) undo_cur = undo_last = 0;
    if (k < 3 || undo_first < 1) undo_first = 1;
    fclose(fp);
    if (undo_cur > 0 && undo_read_state(undo_cur, &ucur, &nucur) != 0) undo_cur = undo_last = 0;
  }
  undo_snapshot();
}

/* fortran: call undotop(1) while the Model management menu is shown, 0 after. */
void undotop_(int *t) { undo_top = *t; }

/* fortran: call undopending(iu) - -1 undo / 1 redo requested in that menu, else 0. */
void undopending_(int *iu) { *iu = undo_pend; undo_pend = 0; }

/* Button or Ctrl+Z / Ctrl+Y: 1 if the menu should return to do it. */
static int undo_request(int d) {
  char m[160]; long int l = 0;
  if (!undo_root[0]) return 0;
  if (d < 0 && undo_cur <= undo_first) snprintf(m, sizeof(m), "Nothing to undo.");
  else if (d > 0 && undo_cur >= undo_last) snprintf(m, sizeof(m), "Nothing to redo.");
  else {
    undo_pend = d;
    if (!undo_top) {   /* leave the open menus first (their exit items), then act */
      undo_unwind = 1;
      snprintf(m, sizeof(m), "%s must return to the Model management menu.", d < 0 ? "Undo" : "Redo");
      egdisp_(m, &l, (int)strlen(m));
    }
    return 1;
  }
  egdisp_(m, &l, (int)strlen(m));
  return 0;
}

/* While unwinding: a menu returns its last item if it is an exit ("- ..."), Model
   management returns no item (prj then does the undo/redo). 1: return now. */
static int undo_unwind_menu(int n, long int *ino) {
  const char *s = m_list[n-1]; long int l = 0; char m[160];
  if (undo_top) { undo_unwind = 0; *ino = -1; return 1; }
  while (*s == ' ') s++;
  if (*s == '-' && undo_unwind++ < 40) { *ino = (long int) n; return 1; }
  undo_unwind = 0; undo_pend = 0;
  snprintf(m, sizeof(m), "Undo/redo stopped: go back to Model management and use it there.");
  egdisp_(m, &l, (int)strlen(m));
  return 0;
}

/* fortran: call undostep(iu,msg,ier) - go to the previous (-1) or next (1) state:
   rewrite its files, delete files it does not have; msg lists the files. */
void undostep_(int *iu, char *msg, int *ier, int mlen) {
  uent *t = NULL, *a = NULL; int nt = 0, n = 0, cap = 0, i, j, k, nch = 0;
  char f[1400], b[1400], m[400], names[300] = "";
  int target;
  undo_snapshot();   /* changes saved while leaving the menus */
  target = undo_cur + *iu;
  *ier = 1;
  memset(msg, ' ', (size_t)mlen);
  if (!undo_root[0] || target < 1 || target > undo_last || undo_read_state(target, &t, &nt) != 0) return;
  for (i = 0, j = 0; i < nt; i++) {       /* files of the target state */
    int c = 1;
    while (j < nucur && (c = strcmp(ucur[j].p, t[i].p)) < 0) {   /* not in target: delete */
      snprintf(f, sizeof(f), "%s/%s", undo_root, ucur[j].p); unlink(f);
      if (nch++ < 3) { strncat(names, " ", sizeof(names)-strlen(names)-1); strncat(names, ucur[j].p, sizeof(names)-strlen(names)-1); }
      j++;
    }
    if (j < nucur && c == 0 && ucur[j].h == t[i].h) { j++; continue; }
    if (j < nucur && c == 0) j++;
    snprintf(f, sizeof(f), "%s/%s", undo_root, t[i].p);
    snprintf(b, sizeof(b), "%s/blobs/%016llx", undo_dir, t[i].h);
    for (k = (int)strlen(undo_root) + 1; f[k]; k++)   /* make missing folders */
      if (f[k] == '/') { f[k] = '\0'; mkdir(f, 0755); f[k] = '/'; }
    undo_copy(b, f);
    if (nch++ < 3) { strncat(names, " ", sizeof(names)-strlen(names)-1); strncat(names, t[i].p, sizeof(names)-strlen(names)-1); }
  }
  for (; j < nucur; j++) {
    snprintf(f, sizeof(f), "%s/%s", undo_root, ucur[j].p); unlink(f);
    if (nch++ < 3) { strncat(names, " ", sizeof(names)-strlen(names)-1); strncat(names, ucur[j].p, sizeof(names)-strlen(names)-1); }
  }
  undo_cur = target;
  undo_scan_dir("", &a, &n, &cap);       /* new mtimes, same contents as the target */
  qsort(a, (size_t)n, sizeof(uent), ucmp);
  for (i = 0, j = 0; i < n; i++) {
    while (j < nt && strcmp(t[j].p, a[i].p) < 0) j++;
    a[i].h = (j < nt && !strcmp(t[j].p, a[i].p)) ? t[j].h : undo_hash(a[i].p);
  }
  undo_write_state(undo_cur, a, n);
  free(ucur); ucur = a; nucur = n; free(t);
  snprintf(m, sizeof(m), "%s: state %d of %d; %s%s%s%s%s", (*iu < 0) ? "Undo" : "Redo", undo_cur, undo_last,
    nch ? "most recent changes in the following file(s) were " : "no file changed",
    nch ? (*iu < 0 ? "undone" : "redone") : "", nch ? ":" : "", names, nch > 3 ? " ..." : "");
  memcpy(msg, m, strlen(m) < (size_t)mlen ? strlen(m) : (size_t)mlen);
  *ier = 0;
  undo_buttons();
}

/* ************** Select and copy text in the text feedback area ************* */
/* First buffer line shown in the feedback box, as in disptext(). */
static int fb_first_line(void)
{
  int jstart = scroll_index - tfb_line;
  if (jstart < 1) jstart = 1;
  return jstart;
}

/* Trimmed copy of feedback buffer line i into out (max 144 chars); returns length. */
static int fb_line_text(int i, char *out)
{
  int len = 144, lm1 = 0;
  strncpy(out, edisp_list[i], 144); out[144] = '\0';
  f_to_c_l(out, &len, &lm1);
  if (lm1 < 0) lm1 = 0;
  out[lm1] = '\0';
  return lm1;
}

/* Buffer line and character column at window position x,y (disp font active). */
static void fb_pos(int x, int y, int *line, int *col)
{
  char s[145];
  int j, n, c;
  j = (y - disp.b_top - 4) / (f_height + 1);
  if (j < 0) j = 0;
  *line = fb_first_line() + j;
  if (*line > scroll_index) *line = scroll_index;
  n = fb_line_text(*line, s);
  for (c = 0; c < n; c++) {
    if (disp.b_left + 5 + line_w(*line,s,c + 1) > x) break;
  }
  *col = c;
}

/* Redraw the feedback text with l0/c0 .. l1/c1 highlighted. */
static void fb_draw_sel(int l0, int c0, int l1, int c1)
{
  char s[145];
  int i, n, a, b, xa, xb, iy, first = fb_first_line();
  disptext();
  if (l0 > l1 || (l0 == l1 && c0 >= c1)) return;
  for (i = l0; i <= l1; i++) {
    if (i < first || i > scroll_index) continue;
    n = fb_line_text(i, s);
    a = (i == l0) ? c0 : 0;  b = (i == l1) ? c1 : n;
    if (b > n) b = n;
    if (a >= b) continue;
    xa = disp.b_left + 5 + line_w(i,s,a);  xb = disp.b_left + 5 + line_w(i,s,b);
    if (xb > scroll.b_left - U(4)) xb = scroll.b_left - U(4);
    iy = disp.b_top + 1 + ((f_height + 1) * (i - first + 1));
    XSetForeground(theDisp, theGC, ui_hover);
    XFillRectangle(theDisp, win, theGC, xa, iy - f_height + 2, (unsigned int) (xb - xa), (unsigned int) (f_height + 1));
    XSetForeground(theDisp, theGC, fg);
    put_text(line_font(i),&xft_color,xa,iy,s + a,b - a);
  }
  XFlush(theDisp);
}

/* Press-drag-release in the feedback box highlights text and copies it to
   CLIPBOARD and PRIMARY, one line per feedback line. Returns 1 if copied. */
static int fb_select_copy(int x, int y)
{
  XEvent ev;
  long int saved_font = current_font;
  int l0, c0, l1, c1, sl, sc, el, ec, i, n, a, b, k = 0, dragging = 1;
  char s[145], *buf;
  if (disp_fnt != saved_font) winfnt_(&disp_fnt);
  fb_pos(x, y, &l0, &c0); l1 = l0; c1 = c0;
  while (dragging) {
    XNextEvent(theDisp, &ev);
    if (ev.type == MotionNotify || ev.type == ButtonRelease) {
      int ex = (ev.type == MotionNotify) ? ev.xmotion.x : ev.xbutton.x;
      int ey = (ev.type == MotionNotify) ? ev.xmotion.y : ev.xbutton.y;
      if (ey < disp.b_top) ey = disp.b_top;
      if (ey > disp.b_bottom - 2) ey = disp.b_bottom - 2;
      fb_pos(ex, ey, &l1, &c1);
      if (l1 < l0 || (l1 == l0 && c1 < c0)) fb_draw_sel(l1, c1, l0, c0);
      else fb_draw_sel(l0, c0, l1, c1);
      if (ev.type == ButtonRelease) dragging = 0;
    }
  }
  if (l1 < l0 || (l1 == l0 && c1 < c0)) { sl = l1; sc = c1; el = l0; ec = c0; }
  else { sl = l0; sc = c0; el = l1; ec = c1; }
  if (sl == el && sc >= ec) {            /* plain click: nothing selected */
    disptext();
    if (disp_fnt != saved_font) winfnt_(&saved_font);
    return 0;
  }
  buf = (char *) malloc((size_t) (el - sl + 1) * 146 + 1);
  if (buf == NULL) k = -1;
  else {
    for (i = sl; i <= el; i++) {
      n = fb_line_text(i, s);
      a = (i == sl) ? sc : 0;  b = (i == el) ? ec : n;
      if (b > n) b = n;
      if (a < b) { memcpy(buf + k, s + a, (size_t) (b - a)); k += b - a; }
      if (i < el) buf[k++] = '\n';
    }
    buf[k] = '\0';
    fb_sel = buf;  fb_nsel = k;
    fb_copy();
  }
  if (disp_fnt != saved_font) winfnt_(&saved_font);
  return (k >= 0);
}

int aux_menu(event)  XEvent *event; {

  XftDraw *draw;
  int x,y,k,x_old,y_old,win_x,win_y,idiff,butid;     /* current cursor postion and pressed button id */
  int vert,no_valid_event;
  long int saved_font;
  char avail_cfg;	/* current char of config button to pass to fortran. */
  int len_avail = 1;    /* length of character passed back */
  long int eyex,eyey;  /* centre for image symbols and symbol index and size */
  long int sym,sz;      /* symbol and symbol size      */
  int but_rlse = 0;
  int bottom,left;	/* ll of capture box */
  int bh;
  int scrlold,scrlast;		/* old position of scroll bar */
  box msehbx;

  int iline=0;
  long int stype=0;
  int pixs=16;
  int choice;  /* graphic pop up menu returned choice */

  long int iugx,iugy;  /* graphic pop up menu position */
  long int is,isa; /* IS = index of the icon, ISA = index of the connection waypoint. */

/* graphics update options */
  long int zoom=0;
  long int grid_rz=0;
  long int grid_oo=0;
  long int snap=0;
  long int ipan=0;
  long int tfm=0;
  long int nselect2=0;
  long int nselect3=0;
  long int active=0;
  float dx=0.0;
  float dy=0.0;
  long int idx=0;
  long int idy=0;
  long int ifrlk=0;

// Define local drawable for Xft font.
   draw = XftDrawCreate(theDisp,win,theVisual,theCmap);

/* debug  fprintf(stderr,"aux_menu event type %d\n",event->type);  */
  switch (event->type) {
    case VisibilityNotify:
      if(event->xvisibility.state == 0 ) {
        refreshenv_();
      }
      break;
    case ConfigureNotify:
      refreshenv_();
      break;
    case ButtonPress:
      x = event->xbutton.x;  y = event->xbutton.y;  butid = (int)event->xbutton.button;
/* mouse wheel over the text feedback area: scroll 3 lines (4 = up, 5 = down) */
      if ((butid == 4 || butid == 5) && disp_opened &&
          (xboxinside(disp,x,y) || xboxinside(scroll,x,y))) {
        scroll_index = scroll_index + ((butid == 5) ? 3 : -3);
        if ( scroll_index > edisp_index ) scroll_index = edisp_index;
        if ( scroll_index < tfb_limtty ) scroll_index = tfb_limtty;
        disptext();
        XftDrawDestroy(draw);
        return (2);
      }
      if (dbx1_avail == 1 && xboxinside(dbx1,x,y)) {

/* The following code is used only if network graphics is on. */
/* Check if button press inside the graphics area. */
        if(network_gpc){

/* Add in a pointer motion mask so that mouse movement is regarded as an event */
         XSelectInput(theDisp,win, ExposureMask | ButtonPressMask | ButtonReleaseMask | KeyPressMask | PointerMotionMask | ButtonMotionMask |StructureNotifyMask | VisibilityChangeMask);

/* Case of first mouse click (with shift) return x-y to the fortran side */
          if(butid==1){

/* fprintf(stderr," inside graphic display at: xpos %d ypos %d button %ld \n",x,y,butid);*/
            x = event->xbutton.x;  y = event->xbutton.y;
            iugx=x; iugy=y;
            x_old=iugx; y_old=iugy;
            is=0;
            stype=0;
            nwkslctc_(&iugx,&iugy,&stype,&is,&isa,&nselect,&active);
            if(is>0&&nconnect){
              gconad_(&iugx,&iugy,&win_x,&win_y,&butid);
              iugx=win_x;
              iugy=win_y;
            }

/* If a component has been selected and mouse is moving, draw a moving connection
line button 1 = start button2 = intermediate point button3 = end */
/* fprintf(stderr," tracking position: xpos %d ypos %d is %ld \n",x,y,is); */
            no_valid_event = TRUE;
            butid=0;
            if(is>0&&stype==1&&nconnect){
              iline=1;
              x_old=iugx;y_old=iugy;
              while (butid!=3&&butid!=1){
                XNextEvent(theDisp,event);   /* get next event */
                switch(event->type) {
                  case ButtonPress:	/* check what button was pressed and act accordingly */
                    butid = (int)event->xbutton.button;
                    if(butid==2){
                      iugx=event->xbutton.x;
                      iugy=event->xbutton.y;
                      gconad_(&iugx,&iugy,&win_x,&win_y,&butid);
                      x=win_x;
                      y=win_y;
                      XDrawLine(theDisp,win,theGC,iugx,iugy,x,y);
                      iugx=x;
                      iugy=y;
                    }
                    if(butid==3){
                      iugx=event->xbutton.x;
                      iugy=event->xbutton.y;
                      gconad_(&iugx,&iugy,&win_x,&win_y,&butid);
                      x=win_x;
                      y=win_y;
                      XDrawLine(theDisp,win,theGC,iugx,iugy,x,y);
                      iugx=x;
                      iugy=y;
                    }
                    break;
                } /* end switch */
                x=event->xmotion.x;
                y=event->xmotion.y;

/* draw the new line setting GXxor, re-drawn lines, will produce a copy of
the screen below linux uses GxorReversed or GXinvert with X11R6*/
#ifdef CYGW
                XSetFunction(theDisp,theGC,GXinvert); /*  X11R6 */
#endif
#ifdef LIN
                XSetFunction(theDisp,theGC,GXinvert); /*  X11R6 */
#endif
#ifdef OSX
                XSetFunction(theDisp,theGC,GXinvert); /*  X11R6 */
#endif
#ifdef WIN
   /* probably no need to do anything */
#endif
                XSetForeground(theDisp,theGC, fg);
                XDrawLine(theDisp,win,theGC,iugx,iugy,x_old,y_old);
                XFlush(theDisp);
                XDrawLine(theDisp,win,theGC,iugx,iugy,x,y);
                iline=0;
                x_old=x;
                y_old=y;

/*                default:
                  no_valid_event = FALSE;
                  break; */

              } /* end while */

/* Re-set the button id */
              butid=0;

/* Re-set GXxor or GXinvert to GXcopy */
              XSetFunction(theDisp,theGC,GXcopy);
              XSetForeground(theDisp,theGC,fg); XSetBackground(theDisp,theGC,bg);

/*refresh the grid display */
              gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
              nconnect=0;
              nselect=1;
              ndata=0;
            } /* end if */
/* reset connect option */
          }

          if(butid==3){
/*Check if the button has been clicked inside a component icon or a connection intermediate
point*/
            x = event->xbutton.x;  y = event->xbutton.y; butid = (int)event->xbutton.button;
            iugx=x; iugy=y;
            x_old=iugx;y_old=iugy;
            is=0;
            stype=0;
            nwkslctc_(&iugx,&iugy,&stype,&is,&isa,&nselect3,&active);
            if(is>0&&active>0){
              no_valid_event=TRUE;
              if(stype!=1){
                pixs=5;
              }else{
                pixs=16;
              }
/* Draw a square, move with the cursor until the button is released. */
              while(no_valid_event){
                XNextEvent(theDisp,event);
                switch(event->type){
                  case MotionNotify:
                    x=event->xmotion.x;
                    y=event->xmotion.y;
#ifdef CYGW
                    XSetFunction(theDisp,theGC,GXinvert); /*  X11R6 */
#endif
#ifdef LIN
                    XSetFunction(theDisp,theGC,GXinvert); /*  X11R6 */
#endif
#ifdef OSX
                    XSetFunction(theDisp,theGC,GXinvert); /*  X11R6 */
#endif
#ifdef WIN
   /* probably no need to do anything */
#endif
                    XSetForeground(theDisp,theGC,fg);
                    XDrawLine(theDisp,win,theGC,x_old-pixs,y_old-pixs,x_old+pixs,y_old-pixs);
                    XDrawLine(theDisp,win,theGC,x_old+pixs,y_old-pixs,x_old+pixs,y_old+pixs);
                    XDrawLine(theDisp,win,theGC,x_old+pixs,y_old+pixs,x_old-pixs,y_old+pixs);
                    XDrawLine(theDisp,win,theGC,x_old-pixs,y_old+pixs,x_old-pixs,y_old-pixs);
                    XFlush(theDisp);
                    XDrawLine(theDisp,win,theGC,x-pixs,y-pixs,x+pixs,y-pixs);
                    XDrawLine(theDisp,win,theGC,x+pixs,y-pixs,x+pixs,y+pixs);
                    XDrawLine(theDisp,win,theGC,x+pixs,y+pixs,x-pixs,y+pixs);
                    XDrawLine(theDisp,win,theGC,x-pixs,y+pixs,x-pixs,y-pixs);
                    x_old=x;
                    y_old=y;
                    butid = (int)event->xbutton.button;
                    no_valid_event=TRUE;
                  break;
                  case ButtonRelease:
                    no_valid_event=FALSE;
                    break;
                }
              }
/* Re-set GXxor to GXcopy */
              XSetFunction(theDisp,theGC,GXcopy);
              XSetForeground(theDisp,theGC,fg); XSetBackground(theDisp,theGC,bg);
              x = event->xbutton.x; y = event->xbutton.y;
              iugx=x; iugy=y;
              nwkupdtpos_(&is,&isa,&stype,&x,&y);
/* unselect the component */
              nwkslctc_(&iugx,&iugy,&stype,&is,&isa,&nselect3,&active);
            }
          }

          if(butid==2){   /* middle button on icon for flip rotate */
            iugx = x; iugy=y;
            is = 0;
            nwkslctc_(&iugx,&iugy,&stype,&is,&isa,&nselect2,&active);
            if(is>0&&stype==1&&active>0){
              epopup_("Transform",objgphcmenu,&iugx,&iugy,&choice);
              switch(choice){
                case 0:	/* rotate */
                  tfm=1; icntfm_(&tfm); break;
                case 1: /* flip vertical */
                  tfm=2; icntfm_(&tfm); break;
                case 2: /* flip horizontal */
                  tfm=3; icntfm_(&tfm); break;
                case 3:
                  break;
              }
            }else{
              fprintf(stderr," menu: display grid %ld snap %ld \n",grid_oo,snap);
              if(igrid>0&&isnap>0){
              epopup_("Display control",netgm2menuca,&iugx,&iugy,&choice);
              }else if(igrid>0&&isnap<1){
              epopup_("Display control",netgm2menucc,&iugx,&iugy,&choice);
              }else if(igrid<1&&isnap>0){
              epopup_("Display control",netgm2menucb,&iugx,&iugy,&choice);
              }else{
              epopup_("Display control",netgm2menucd,&iugx,&iugy,&choice);
              }
              switch(choice){
                case 0: /* zoom in */
                  zoom = 1;
                  gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
                  zoom = 0;
                  break;
                case 1: /* zoom out */
                  zoom = -1;
                  gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
                  zoom = 0;
                  break;
                case 2: /* grid spacing ++ */
                  grid_rz = 1;
                  gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
                  grid_rz = 0;
                  break;
                case 3: /* grid spacing -- */
                  grid_rz = -1;
                  gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
                  grid_rz = 0;
                  break;
                case 4: /* grid on/off */
                  if(igrid>0){
                    grid_oo=-1;
                    igrid=0;
                  }else{
                    grid_oo=1;
                    igrid=1;
                  }
                  gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
                  grid_oo=0;
                  break;
                case 5: /* snap on/off */
                  if(isnap>0){
                    snap=-1;
                    isnap=0;
                  }else{
                    snap=1;
                    isnap=1;
                  }
                  gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
                  snap=0;
                  break;
                case 6:
                  break;
              }
            }
          }
/* button click inside graphics area 3rd mouse button */

        } /* -> end of network graphics here */
/* debug  fprintf(stderr," inside graphic display at: xpos %d ypos %d \n",x,y); */
      }
      if (undo_btn && (xboxinside(undobx,x,y) || xboxinside(redobx,x,y))) {
        if (butid == 3) {   /* right-click: list the changes or clear the history */
          static char *um[] = {"list modifications", "clear undo history", "cancel", 0};
          long int ux = undobx.b_left + 200, uy = dbx1.b_bottom - 25;
          int uc = -1;   /* epopup_ returns an int index */
          epopup_("Undo",um,&ux,&uy,&uc);
          if (uc == 0) undo_list();
          else if (uc == 1) undo_clear();
          return (0);
        }
        undo_request(xboxinside(undobx,x,y) ? -1 : 1);   /* acted on by prj after the menu returns */
        return (0);
      }
      if (disp_opened && (xboxinside(mbarbx,x,y) || xboxinside(lbarbx,x,y))) {
/* drag the gap left of the menu or right of the features: an inverted line follows the
   mouse, release sets the new width (menu: in menu font characters, from the start width to 90) */
        int x0 = x, lx = -1, moved = 0, mfw, nc, menu = !xboxinside(lbarbx,x,y);
        long int sf = current_font;
        GC xgc = XCreateGC(theDisp,win,0,NULL);
        panel_font(); mfw = f_width; winfnt_(&sf);
        XSetFunction(theDisp,xgc,GXinvert);
        no_valid_event = TRUE;
        while ( no_valid_event) {
          XNextEvent(theDisp,event);
          if (event->type == MotionNotify) {
            x = event->xmotion.x;
            if (menu) {
              nc = xrt_width - gap() - U(20) - menu_offset0*mfw;
              if (x > nc) x = nc;
              if (x < xrt_width - gap() - U(20) - MENU_MOST*mfw) x = xrt_width - gap() - U(20) - MENU_MOST*mfw;
              if (x < pgraph.b_left + U(200)) x = pgraph.b_left + U(200);
            } else {
              if (x < U(90)) x = U(90);
              if (x > pgraph.b_right - U(200)) x = pgraph.b_right - U(200);
            }
            if (lx >= 0) XDrawLine(theDisp,win,xgc,lx,pmenu.b_top,lx,pmenu.b_bottom);
            XDrawLine(theDisp,win,xgc,x,pmenu.b_top,x,pmenu.b_bottom);
            lx = x; XFlush(theDisp);
            if (abs(x - x0) > 2) moved = 1;
          } else if (event->type == ButtonRelease) {
            no_valid_event = FALSE;
          }
        }
        if (lx >= 0) XDrawLine(theDisp,win,xgc,lx,pmenu.b_top,lx,pmenu.b_bottom);
        XFreeGC(theDisp,xgc);
        if (!moved) return (0);
        if (menu) {
          nc = (xrt_width - gap() - U(20) - lx) / mfw;
          if (nc < menu_offset0) nc = menu_offset0;
          if (nc > MENU_MOST) nc = MENU_MOST;
          menu_offset = nc;
          menu_cut = (U(20) + nc*mfw < menu_wants) ? menu_wants : 0;
          { long int lnc = nc; updmenuchw_(&lnc); }   /* fortran VIEWPX menuchw */
        } else feat_w = lx - gap();
        but_rlse = 2;    /* signal change in image as well as mouse  */
        refreshenv_();
        return (but_rlse);
      }
      if (disp_opened && xboxinside(barbx,x,y)) {
/* drag the bar: an inverted line follows the mouse, release sets the new top of the text feedback */
        int y0 = y, ly = -1, moved = 0;
        GC xgc = XCreateGC(theDisp,win,0,NULL);
        XSetFunction(theDisp,xgc,GXinvert);
        no_valid_event = TRUE;
        while ( no_valid_event) {
          XNextEvent(theDisp,event);
          if (event->type == MotionNotify) {
            y = event->xmotion.y;
            if (y < U(110)) y = U(110);
            if (y > disp.b_bottom - 3*(f_height+1)) y = disp.b_bottom - 3*(f_height+1);
            if (ly >= 0) XDrawLine(theDisp,win,xgc,disp.b_left,ly,disp.b_right,ly);
            XDrawLine(theDisp,win,xgc,disp.b_left,y,disp.b_right,y);
            ly = y; XFlush(theDisp);
            if (abs(y - y0) > 2) moved = 1;
          } else if (event->type == ButtonRelease) {
            no_valid_event = FALSE;
          }
        }
        if (ly >= 0) XDrawLine(theDisp,win,xgc,disp.b_left,ly,disp.b_right,ly);
        XFreeGC(theDisp,xgc);
        if (!moved) return (0);
        but_rlse = 2;    /* signal change in image as well as mouse  */
        disp.b_top = ly + U(7);
        refreshenv_();
        return (but_rlse);
      } else if (xboxinside(scroll,x,y)) {
        if (xboxinside(scrup,x,y) || xboxinside(scrdn,x,y)) {	/* one line up/down */
            scroll_index = scroll_index + (xboxinside(scrdn,x,y) ? 1 : -1);
            if ( scroll_index > edisp_index ) scroll_index = edisp_index;
            if ( scroll_index < tfb_limtty ) scroll_index = tfb_limtty;
            disptext();
        } else if (xboxinside(scrollbar,x,y)) {
          vert = y;
          scrlold = scroll_index;
          no_valid_event = TRUE;
          while ( no_valid_event) {
            scrlast = scroll_index;
            XNextEvent(theDisp,event);
            switch (event->type) {
              case MotionNotify:	/* while mouse is moving track position  */
                y = event->xmotion.y;
                idiff = vert - y;
                scroll_index = scrlold - (int) ((idiff*edisp_index)/(disp.b_bottom - disp.b_top - 2));
                if ( scroll_index > edisp_index ) scroll_index = edisp_index;
                if ( scroll_index < tfb_limtty ) scroll_index = tfb_limtty;
                if (scroll_index != scrlast) disptext();
                break;
              case ButtonRelease:	/* button released so jump out of loop  */
                no_valid_event = FALSE;
                break;
              default:
                no_valid_event = TRUE;
                break;
            }
          }
        } else if (y > scrollbar.b_bottom) {		/* page up */
            scroll_index = scroll_index + tfb_limtty - 1;
            if ( scroll_index > edisp_index ) scroll_index = edisp_index;
            disptext();
        } else if (y < scrollbar.b_top) {		/* page down */
            scroll_index = scroll_index - tfb_limtty + 1;
            if ( scroll_index < tfb_limtty ) scroll_index = tfb_limtty;
            disptext();
        }
        but_rlse = 2;    /* signal change in image as well as mouse  */
        return (but_rlse);
      } else if (disp_opened && xboxinside(disp,x,y)) {

/* drag in the text feedback area: select text and copy it; right button: copy it again */
        if (butid == 3) fb_copy();
        else if (butid == 1) fb_select_copy(x,y);
        but_rlse = 2;
        return (but_rlse);
      } else if (xboxinside(scrollv,x,y)) {
        if (xboxinside(scrollbarv,x,y)) {
          vert=y;
          no_valid_event = TRUE;
          while ( no_valid_event) {
            XNextEvent(theDisp,event);
            switch (event->type) {
              case MotionNotify:	/* while mouse is moving track position  */
                y = event->xmotion.y;
                ipan=2;
                dy=((float)(vert-y)/(float)(scrollbarv.b_bottom-scrollbarv.b_top));
                gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
                dy=0.0;
                ipan=0;
                vert=event->xmotion.y;
/* update the network on the screen */
                break;
              case ButtonRelease:	/* button released so jump out of loop  */
                no_valid_event = FALSE;
                break;
              default:
                no_valid_event = TRUE;
                break;
            }
          }
        } else if (y > scrollbarv.b_bottom) {		/* pan down */
             ipan=1;
             dy=(0.1);
             gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
             dy=0.0;
             ipan=0;
        } else if (y < scrollbarv.b_top) {		/* pan up */
             ipan=1;
             dy=(-0.1);
             gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
             dy=0.0;
             ipan=0;
        }
        but_rlse = 2;    /* signal change in image as well as mouse  */
        return (but_rlse);
      } else if (xboxinside(scrollh,x,y)) {
        if (xboxinside(scrollbarh,x,y)) {
          vert=x;
          no_valid_event = TRUE;
          while ( no_valid_event) {
            XNextEvent(theDisp,event);
            switch (event->type) {
              case MotionNotify:	/* while mouse is moving track position  */
                x = event->xmotion.x;
                ipan=2;
                dx=((float)(vert-x)/(float)(scrollbarh.b_left-scrollbarh.b_right));
                gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
                dx=0.0;
                ipan=0;
                vert=event->xmotion.x;
/* update the network on the screen */
                break;
              case ButtonRelease:	/* button released so jump out of loop  */
                no_valid_event = FALSE;
                break;
              default:
                no_valid_event = TRUE;
                break;
            }
          }
        } else if (x > scrollbarh.b_right) {		/* pan right */
             ipan=1;
             dx=(0.1);
             gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
             dx=0.0;
             ipan=0;
        } else if (x < scrollbarh.b_left) {		/* pan left */
             ipan=1;
             dx=(-0.1);
             gridupdt_(&zoom,&grid_rz,&grid_oo,&snap,&ipan,&dx,&dy);
             dx=0.0;
             ipan=0;
        }
        but_rlse = 2;    /* signal change in image as well as mouse  */
        return (but_rlse);
      } else if (wire_avail >=1 && xboxinside(wire,x,y)) {

/* selected wire frame control */
        do_button("wire");
      } else if (!gr_drawn && dbx1_avail == 1 && ((capture_avail >= 1 && xboxinside(capture,x,y)) ||
                 (azi_avail >= 1 && (xboxinside(azibx,x,y) || xboxinside(elevbx,x,y))))) {
        return (0);                       /* nothing to turn or capture */
      } else if(capture_avail >= 1 && xboxinside(capture,x,y)) {

/* capture image button */
        do_button("capture");
        but_rlse = 1;
      } else if(capture_avail >= 1 && xboxinside(captext,x,y)) {

/* capture text button */
        do_button("captext");
        but_rlse = 1;
      } else if (azi_avail >=1 && xboxinside(aziplus,x,y)) {

/* selected azimuth +  control */
        do_button("aziplus");
      } else if (azi_avail >=1 && xboxinside(aziminus,x,y)) {

/* selected azimuth -  control */
        do_button("aziminus");
      } else if (azi_avail >=1 && xboxinside(elevplus,x,y)) {

/* selected elev +  control */
        do_button("elevplus");
      } else if (azi_avail >=1 && xboxinside(elevminus,x,y)) {

/* selected elev -  control */
        do_button("elevminus");
      } else if (setup_avail == 1 && xboxinside(setup,x,y)) {

/* selected fonts display */
        do_button("setup");
      } else if ((k = feat_click(x,y)) != 0) {

/* model features */
        if (k == 2) but_rlse = 2;
      } else if (mouse_avail > 0 && xboxinside(mouse,x,y)) {

/* if in mouse box - help on mouse button clicks */
        saved_font = current_font;
        if (saved_font != butn_fnt) winfnt_(&butn_fnt);
        { char *t = (butid == 1) ? mseb1h : (butid == 2) ? mseb2h : mseb3h;
          int w = txt_w(t,(int) strlen(t));
          msehbx.b_bottom = mouse.b_top - U(4);
          msehbx.b_top = msehbx.b_bottom - f_height - U(4);
          msehbx.b_right = mouse.b_right;
          msehbx.b_left = msehbx.b_right - w - U(12);
          mouse_draw(butid);
          round_box(msehbx,U(4),ui_line,white,white);
          put_text(fst,&xft_color,msehbx.b_left+U(6),mid_base(msehbx.b_top,msehbx.b_bottom),t,(int) strlen(t));
          XFlush(theDisp); }
        no_valid_event = TRUE;
        while (no_valid_event) {
          XNextEvent(theDisp,event);
          switch (event->type) {
            case ButtonRelease:
              no_valid_event = FALSE;
              break;
            default:
              break;
          }
        }
        xbox(msehbx,fg,white, BMCLEAR);
        mouse_draw(0);
        if (saved_font != disp_fnt) winfnt_(&saved_font);  /* restore std font */
      } else if (xboxinside(viewbx,x,y)){

/* inside graphics display */
/* act depending on which button was pressed */

/* left mouse click */
/* if view controls are present, enable freelook until mouse is released */
        if (butid==1) {
          if (azi_avail >=1) {
            x_old=x;
            y_old=y;
            no_valid_event = TRUE;
            while (no_valid_event) {
              XNextEvent(theDisp,event);
              switch (event->type) {
                case MotionNotify: /* while mouse is moving track position  */
                  x = event->xmotion.x; y = event->xmotion.y;
                  idx=x-x_old; idy=y-y_old;
                  ifrlk=1;
                  if (abs(idx)>10) {
                    chgazi_(&idx,&ifrlk);
                    x_old=x;
                  }
                  if (abs(idy)>10) {
                    chgelev_(&idy,&ifrlk);
                    y_old=y;
                  }
                  break;
                case ButtonRelease:   /* button released so jump out of loop  */
                  idx=0;
                  ifrlk=0;
                  chgazi_(&idx,&ifrlk);
                  no_valid_event = FALSE;
                  break;
                default:
                  no_valid_event = TRUE;
                  break;
              }
            }
          }
          but_rlse=5;

/* right mouse click */
/* if view controls are present, enable pan until mouse is released */
        } else if (butid==3) {
          if (azi_avail >=1) {
            x_old=x;
            y_old=y;
            no_valid_event = TRUE;
            while (no_valid_event) {
              XNextEvent(theDisp,event);
              switch (event->type) {
                case MotionNotify: /* while mouse is moving track position  */
                  x = event->xmotion.x; y = event->xmotion.y;
                  idx=x-x_old; idy=y-y_old;
                  ifrlk=1;
                  if (abs(idx)>10 || abs(idy)>10) {
                    chgpan_(&idx,&idy,&ifrlk);
                    x_old=x; y_old=y;
                  }
                  break;
                case ButtonRelease:   /* button released so jump out of loop  */
                  idx=0; idy=0;
                  ifrlk=0;
                  chgpan_(&idx,&idy,&ifrlk);
                  no_valid_event = FALSE;
                  break;
                default:
                  no_valid_event = TRUE;
                  break;
              }
            }
          }
          but_rlse=5;

/* middle mouse click */
/* if view controls are present, return to optimum view bounds */
        } else if (butid==2) {
          if (azi_avail>=1) {
            optview_();
            no_valid_event = TRUE;
            while (no_valid_event) {
              XNextEvent(theDisp,event);
              switch (event->type) {
                case ButtonRelease:   /* button released so jump out of loop  */
                  no_valid_event = FALSE;
                  break;
                default:
                  no_valid_event = TRUE;
                  break;
              }
            }
          }
          but_rlse=5;

/* mouse wheel up/down */
/* if view controls are present, zoom in/out */
        } else if (butid==4 || butid==5) {
          if (azi_avail>=1) {
            idx=butid-3;
            chgzoom_(&idx);
            no_valid_event = TRUE;
            while (no_valid_event) {
              XNextEvent(theDisp,event);
              switch (event->type) {
                case ButtonRelease:   /* button released so jump out of loop  */
                  no_valid_event = FALSE;
                  break;
                default:
                  no_valid_event = TRUE;
                  break;
              }
            }
          }
          but_rlse=5;
        }

      }
    XftDrawDestroy(draw);
    return (but_rlse);
  }
  XftDrawDestroy(draw);
  return (but_rlse);
} /* aux_menu */

/* ********** refresh display *************** */
void refreshenv_()
{
   long int ifsc,itfsc,imfsc,lttyc,ltfont;           /* parameters must be  */
   long int menu_char,d_lines,displ_l,dialogue_l;  /* long ints to match  */
   long int gw,gh,gdw,gdh,g3w,g3h;                 /* fortran conventions */
   long int cl,cr,ct,cb,vl,vr,vt,vb;
   long int saved_font,avail;
   char blank[2];
   int i,j,len;	/* variables for text feedback redisplay */

/* re-establish how many lines that can be drawn (in case of resize) */
   saved_font = current_font;				/* save existing font */
   if (disp_fnt != saved_font) winfnt_(&disp_fnt);
   len = 124; 						/* max char width to print */
   disp_lines = (int) ((disp.b_bottom - disp.b_top) / (f_height+1));
   if (disp_lines != tfb_limtty) {
     tfb_line = tfb_line - tfb_limtty + disp_lines;
     tfb_limtty = disp_lines;
   }
   if (disp_fnt != saved_font) winfnt_(&saved_font); 	/* Restore font. */

/* Update position and size */
   XGetWindowAttributes(theDisp,win,&xwa);
   xsh.flags = (PPosition | PSize);
   xsh.height = xwa.height; xsh.width = xwa.width;
   xrt_width = xsh.width; xrt_height = xsh.height;  /* remember */
   xsh.x = xwa.x; xsh.y = xwa.y;
   round_window();
   XClearWindow(theDisp,win); /* clear the root window */
   n_layout++;
   nglab = 0;   /* no graph until it is drawn again */

   menu_char=menu_offset;                        /* redraw feedbox  */
   d_lines=fbb_b_lines;
   feedbox_(&menu_char,&d_lines,&gw,&gh);

   if(dialogue_lines == 2) {                     /* if text feedback box redraw it */
      displ_l=disp_lines;
      dialogue_l=dialogue_lines;
      opengdisp_(&menu_char,&displ_l,&dialogue_l,&gdw,&gdh);
      strncpy(blank,"  ",2);
      msgbox_(blank,blank,strlen(blank),strlen(blank));      /* clear dialogue box  */
   }
   if(dbx1_avail == 1) {                       /* if graphic feedback clear it */
      cl=c3dcl; cr=c3dcr; ct=c3dct; cb=c3dcb;
      win3d_(&menu_char,&cl,&cr,&ct,&cb,&vl,&vr,&vt,&vb,&g3w,&g3h);
   }
   if(edisp_index >= 1 && tfb_line >= 1) {	/* if feedback lines redraw them */
     disptext();
   }

/* pass back information to fortran common (as long int`s)
 * but only if using libesru_ter */
   ifsc=butn_fnt; itfsc=disp_fnt; imfsc=menu_fnt;
   lttyc=disp_lines;
   updview_(&ifsc,&itfsc,&imfsc,&vl,&vr,&vt,&vb,&g3w,&g3h,&lttyc);

/* If showing feature boxes call Fortran opencfg and get back indicators of */
/* which features are active in this model. The returned items are held globally. */
   if(cfg_boxs >= 0) {
     ltfont = butn_fnt;
     opencfg_(&cfg_boxs,&ocfgz,&ocfgs,&ocfgnet,&ocfgc,&ocfgpln,&ocfgeln,
              &ocfgren,&ocfgfab,&ocfgbeh,&ocfgsim);
   }
   return;
} /* refreshenv */

/* ******  Licence ********** */
/* An item of the main menu (see evwmenu). */
void opencpw_()
{
 cpw_avail = 1;             /* tell the world that licence is available */
 return;
} /* opencpw */

/* ******  Model features (left panel) ********** */
/* Name, code for cfgpk, toggle (>= 1 the model has it) and box of each. */
static struct { const char *name; char code; long int *on; box *b; } feat[9] = {
  {"Context",'s',&ocfgs,&cfgs}, {"Plant",'p',&ocfgpln,&cfgpln}, {"Electrical",'e',&ocfgeln,&cfgeln},
  {"Renewables",'t',&ocfgren,&cfgren}, {"Fluid flow",'n',&ocfgnet,&cfgnet}, {"Control",'c',&ocfgc,&cfgc},
  {"Enhanced fabric",0,&ocfgfab,&cfgfab}, {"Behaviour",'o',&ocfgbeh,&cfgbeh}, {"Automation",'a',&ocfgsim,&cfgsim} };

static void feat_btn(int k, char style)
{
  int on = (*feat[k].on >= 1);
  XftFont *f = on ? bold_font() : fst;
  box b = *feat[k].b;
  round_box(b,U(6),(style == '!') ? ui_accent : ui_line,(style == '!') ? ui_accent : white,white);
  put_text(f,(style == '!') ? &xft_white : on ? &xft_color : &xft_off,b.b_left+U(9),
    mid_base(b.b_top,b.b_bottom),feat[k].name,(int) strlen(feat[k].name));
}

/* Icon: a line and an arrow to it (collapse) or away from it (expand). */
static void feat_draw(void)
{
  long int sf = current_font;
  int k, h, dy, y, m, ll;
  box a;
  if (cfg_boxs < 0) return;
  draw_panel(pfeat);
  panel_font();
  y = pfeat.b_top + U(9) + f_height;   /* base of the title, as in the menu */
  ll = U(14);
  feat_icon.b_right = pfeat.b_right - U(8);  feat_icon.b_left = feat_icon.b_right - ll;
  feat_icon.b_bottom = y + U(2);  feat_icon.b_top = feat_icon.b_bottom - ll;
  if (!feat_wide) { feat_icon.b_top = pfeat.b_top + (pfeat.b_bottom-pfeat.b_top-ll)/2;
    feat_icon.b_bottom = feat_icon.b_top + ll; }
  a = feat_icon;  m = (a.b_top + a.b_bottom)/2;
  flat_box(feat_wide ? a.b_left : a.b_right-U(1),a.b_top,U(1),ll,black);
  flat_box(a.b_left+U(feat_wide ? 4 : 0),m,U(9),U(1),black);
  a.b_top = m - U(4);  a.b_bottom = m + U(5);
  if (feat_wide) { a.b_left += U(2);  a.b_right = a.b_left + U(9); }
  else { a.b_right -= U(2);  a.b_left = a.b_right - U(9); }
  sym_tri(a,feat_wide ? 'l' : 'r',black,white);
  if (feat_wide) {
    put_text(bold_font(),&xft_color,pfeat.b_left+U(12),y,"Features",8);
    prop_font(disp_fnt);
    h = f_height + U(9);  dy = h + U(7);
    y += U(14);
    if (y + 9*dy > pfeat.b_bottom - U(4)) {     /* low window */
      dy = (pfeat.b_bottom - U(4) - y)/9;
      if (h > dy - 2) h = dy - 2;
    }
    for (k = 0; k < 9; k++) {
      box *b = feat[k].b;
      b->b_left = pfeat.b_left + U(9);  b->b_right = pfeat.b_right - U(9);
      b->b_top = y + k*dy;  b->b_bottom = b->b_top + h;
      feat_btn(k,' ');
    }
  }
  winfnt_(&sf);
  XFlush(theDisp);
}

/* Act on a click at x,y: 1 if it was on a feature, 2 if the panels changed, else 0. */
static int feat_click(int x, int y)
{
  long int sf = current_font;
  int k;
  box b = pfeat;
  if (cfg_boxs < 0 || !xboxinside(pfeat,x,y)) return 0;
  if (feat_wide) { b = feat_icon; b.b_left -= U(6); b.b_right += U(6); b.b_top -= U(6); b.b_bottom += U(6); }
  if (xboxinside(b,x,y)) {
    feat_wide = !feat_wide;
    refreshenv_();
    return 2;
  }
  if (!feat_wide) return 0;
  for (k = 0; k < 9; k++) if (*feat[k].on >= 1 && feat[k].code && xboxinside(*feat[k].b,x,y)) {
    prop_font(disp_fnt);
    feat_btn(k,'!');  XFlush(theDisp);
    winfnt_(&sf);
    cfgpk_(&feat[k].code,1);	/* tell fortran */
    prop_font(disp_fnt);
    feat_btn(k,' ');  XFlush(theDisp);
    winfnt_(&sf);
    return 1;
  }
  return 0;
}

void opencfg_(cfg_type,icfgz,icfgs,icfgnet,icfgc,icfgpln,icfgeln,icfgren,
              icfgfab,icfgbeh,icfgsim)
  long int *cfg_type;	/* type of problem configuration */
  long int *icfgz,*icfgs,*icfgnet,*icfgc,*icfgpln,*icfgeln;       /* toggles for model feature boxes */
  long int *icfgren,*icfgfab,*icfgbeh,*icfgsim;
{
 int was = (cfg_boxs >= 0);
 ocfgz = *icfgz;  ocfgs = *icfgs;  ocfgnet = *icfgnet;  ocfgc = *icfgc;  /* remember toggles at global level */
 ocfgpln = *icfgpln;  ocfgeln = *icfgeln;  ocfgren = *icfgren;
 ocfgfab = *icfgfab;  ocfgbeh = *icfgbeh;  ocfgsim = *icfgsim;
 cfg_boxs = *cfg_type;	/* tell the world that config boxes are available */
 if ((cfg_boxs >= 0) != was) {      /* the panel appears: new layout */
   refreshenv_();
   return;
 }
 feat_draw();
 return;
} /* opencfg */

/* ******  Fonts button ********** */
void opensetup_()
{
 setup_avail = 1;             /* tell the world that setup is available */
 row_draw();
 return;
} /* opensetup */

/* ******  Notify level for wireframe button ********** */
// Typically passed the current number of zones. The logic only tests
// for non-zero state.  Zero would be initial state.
void updwire_(avail)
  long int *avail;
{
  int was = wire_avail;
  wire_avail = (int) *avail;         /* tell the world it is available */
  if ((was >= 1) != (wire_avail >= 1)) row_draw();
  return;
} /* updwire_ */


/* ******  Notify level for capture button ********** */
void updcapt_(avail)
  long int *avail;
{
  int was = capture_avail;
  capture_avail = (int) *avail;         /* tell the world it is available */
  if ((was >= 1) != (capture_avail >= 1)) { row_draw(); if (disp_opened) disptext(); }
  return;
} /* updcapt_ */

/* ******  Notify level for azimuth button ********** */
void updazi_(avail)
  long int *avail;
{
  int was = azi_avail;
  azi_avail = (int) *avail;         /* tell the world it is available */
  if ((was >= 1) != (azi_avail >= 1)) row_draw();
  return;
} /* updazi_ */

/* functions for passing .esprc capture commands */
/* capexgf - rectangular graphic capture feedback command */
void capexgf_(cmd,len_cmd)
  char      *cmd;         /* f77 message    */
  int  len_cmd;           /* length of string from f77    */
{
  int  l_m;
  f_to_c_l(cmd,&len_cmd,&l_m); strncpy(capt_wf_exe,cmd,(unsigned int)l_m);	/* copy to static array */
  capt_wf_exe[l_m] = '\0';
  return;
}

/* capextf - text feedback dump file */
void capextf_(cmd,len_cmd)
  char      *cmd;         /* f77 message    */
  int  len_cmd;           /* length of string from f77    */
{
  int  l_m;
  f_to_c_l(cmd,&len_cmd,&l_m); strncpy(capt_tf_file,cmd,(unsigned int)l_m);	/* copy to static array */
  capt_tf_file[l_m] = '\0';
  return;
}

/* capexall - save whole display image */
void capexall_(cmd,len_cmd)
  char      *cmd;         /* f77 message    */
  int  len_cmd;           /* length of string from f77    */
{
  int  l_m;
  f_to_c_l(cmd,&len_cmd,&l_m); strncpy(capt_all_exe,cmd,(unsigned int)l_m);	/* copy to static array */
  capt_all_exe[l_m] = '\0';
  return;
}

/* ******  Place mouse help button on screen ********** */
/* Place towards the right side of window and just above text feedback box. */
void openmouse_(mseb1,mseb2,mseb3,len1,len2,len3)
  char	*mseb1,*mseb2,*mseb3;
  int   len1,len2,len3;
/* local variables */
{
  int l_m1,l_m2,l_m3;

/* copy messages to C strings. */
  f_to_c_l(mseb1,&len1,&l_m1); strncpy(mseb1h,mseb1,(unsigned int)l_m1);	/* copy to static array */
  mseb1h[l_m1] = '\0';
  f_to_c_l(mseb2,&len2,&l_m2); strncpy(mseb2h,mseb2,(unsigned int)l_m2);	/* copy to static array */
  mseb2h[l_m2] = '\0';
  f_to_c_l(mseb3,&len3,&l_m3); strncpy(mseb3h,mseb3,(unsigned int)l_m3);	/* copy to static array */
  mseb3h[l_m3] = '\0';

  mouse.b_right = dbx1.b_right - U(4);
  mouse_draw(0);

  return;
} /* openmouse */

/* notify pixel position of right edge of graphic display
   note that the fbb box structure contains int data types
   and these need to be explicitly cast to long int */
void findrtb_(long int* right,long int* top,long int* bottom)
{
  *bottom = (long int) fbb.b_bottom;
  *right = (long int) fbb.b_right;
  *top = (long int) fbb.b_top;
  return;
}

/* curmodule - pass in info on the current application from fortran */
extern void esp_crash_init_(void);
void curmodule_(fcmodule,len_fcmodule)
  char *fcmodule;	/* f77 application name */
  int  len_fcmodule;	/* length of string passed */
{
  int  l_fcmodule;	/* local length */

/* use the same logic as in curproject_ */
  strncpy(cappl,"    ",4);
  f_to_c_l(fcmodule,&len_fcmodule,&l_fcmodule); strncpy(cappl,fcmodule,(unsigned int)l_fcmodule);	/* copy to static */
  cappl[l_fcmodule] = '\0';
  esp_crash_init_();	/* local crash reports (esru_util.c) */
}


/* instruct which interaction mode to use */
void ipset(flag) int flag;{
 ipwait_flag = flag;
}

/* return structure of the current event. */
/* int inpwait(event)  XEvent *event; {

  if(ipwait_flag==0) {
    fprintf(stderr,"inpwait 0: no ipset on?\n");
    exit(1);
  }
  XFlush(theDisp);
  XNextEvent(theDisp, &event);

  return (inpwait);
}
*/

/* ****** Switch network graphics ON or off ****** */
void nwkgflg_(ngf)
long int *ngf;
{
network_gpc= (int) *ngf;
}
/********* Switch between network drawing modes *********/
void nwksmod_(sel,con,dat)
long int *sel;
long int *con;
long int *dat;
{
nselect= (int) *sel;	/* if 1 then user can select/unselect icons */
nconnect=(int) *con;
ndata= (int) *dat;
}

/* *************** ESRU fortan callable proforma for checkboxs and editing. *************** */
/* A button of the proforma; act '!' is a brief hilight. */
static void pf_btn(box *b, const char *s, int bottom, int left, char act)
{
  int n = (int) strlen(s);
  b->b_left = left;  b->b_right = left + btn_wid(s,n);
  b->b_bottom = bottom;  b->b_top = bottom - btn_h();
  box_out = white;
  btn_draw(*b,s,n,act);
  if (act == '!') { XFlush(theDisp); Timer(200); btn_draw(*b,s,n,' '); }
  box_out = ui_bg;
}

/*
 This function takes fortran strings to display and edit, arrays indicating which items
 are labels, which are associated with tick boxes and which are to be edited. It then
 builds the proforma and waits for the user to select one or more tick boxes and editing one or
 more items. No paging supported.
*/
void fprofma_(sstr,nstr,title,list,nlist,listtypes,impx,impy,impcwth,swidth,listact,ino,nhelp,lensstr,lentitle,lenlist)
char	*sstr;	/* f77 array of strings to edit */
long int *nstr;	/* number of strings to edit */
char	*title;	/* title   */
char	*list;	/* f77 array of displayed text */
long int *nlist;	/* number of strings to display */
char	*listtypes;	/* characters representing how each item is treated
			t = tickbox, e = edit string, l = label (no action),
			- = horizontal separator (no action), c = call-back
			which returns listact[] of 2 for processing by calling code. */
long int *impx,*impy;	/* popup position (lower left)      */
long int *impcwth;	/* width (chars) of the proforma */
long int swidth[];	/* array of user specified max editing display width (chars) for sstr */
long int listact[];	/* array of ints (matching list) which are set=1
                   if tick boxes are checked and returned to calling
                   function for decoding */
long int *ino;	/* item selected if >-1 and <=ilen, ino= -1 nothing, ino=ilen+1 ok button */
long int *nhelp; /* number of help_lines */
int lensstr,lentitle,lenlist;	/* fortrant passed lengths */
{
/* Local variables   */
  XEvent event;
  KeySym     ks;
  Pixmap under;		        /* to save image under proforma  */
  XftDraw *draw;
  int  u_height, u_width;      /* size of the under pixmap */
  int  num,ipos;	/* length of lists    */
  int  eoffset;	/* pixel offset to edited text */
  long int saved_font, changed_font;
  int  mob_height,mob_width,mib_height,mib_width;	/* widths & height of outer & inner boxes */
  int  xb,yb,x,y,i,j,k,iy,lt1,lineheight,edhight;
  int  okbox_left,qbox_left;	/* position of ok box and query box */
  int  w_edit,c_edit;	/* which editing item is associated with current position */
  long int  ipflg,ishowmoreflg;	/* help paging if ipflg=1, showmore box if ishowmoreflg=1 */
  long int  uresp;		/* help response, normally 0 to end, 1 is showmore ok */
  long int imx,imy;	/* position for popup help */
  box menubx, gmenubx;	/* inner display, outer boxes */
  box tk_box[PROFMA_LEN];    /* array of tick boxes */
  box edit_box[PROFMA_LEN];    /* array of editing boxes */
  int lt2[PROFMA_LEN];	/* lengths of edit strings */
  int cwidth[PROFMA_LEN];	/* array of width (chars) for list (to position editing text) */
  int list2edit[PROFMA_LEN];	/* pointer from list position to index of editing string */
  int b_width;   /* b_width  pixels w/in editing box */
  int fitchars,offsc,x1,x2;  /* chars able to fit within editing box, chars between left
                                       of string & cursor */
  int lstrlen;
  int	initial_button_in = FALSE;
  Bool exp = 1;
  int	no_valid_event;
  static char sbuf[124];	/* editing buffer */
  static char buf[80];	/* keystroke buffer */
  static int blen = 0;	/* number of pending keystrokes */

/* local working string arrays */
char *locsstr = sstr;
int locnstr = (int) *nstr;
char *loctitle = title;
char *loclist = list;
int ilen = (int) *nlist;
char *loclisttypes = listtypes;
int iwhich;	/* local indicator of what has been selected */
int iwth = (int) *impcwth;	/* character width of proforma */

  if(ilen == 0){	/* don't bother if no list */
    if(XPending(theDisp) > 0) {
      XNextEvent (theDisp,&event);	/* flush events */
    }
    return;
  }
  help_lines = (int) *nhelp; /* set number of help lines setup for this display */

  /* loop through text to display pass fortran array of strings into static
     display_list using same logic as updmenu_ */
  k = 0;
  for(num = 0; num < ilen; num++) {	/* for each display line...  */
    for(j = 0; j < lenlist; j++) {	/* for each character...  */
      display_list[num][j] = loclist[k];
      k = k +1;   /* increment for next char in items (a fortran string array does not have
                     nulls between strings in array, it just looks like one long string) */
    }
    display_list[num][lenlist] = '\0';	/* write terminator  */
    f_to_c_l(display_list[num],&lenlist,&cwidth[num]);	/* declared width and actual length of item */
    if (listact[num] < 0 || listact[num] > 1) listact[num] = 0;	/* if listact has
	been defined in the calling routine as 0 or 1 then use otherwise set to zero */
    list2edit[num] = 0;
/* debug  fprintf(stderr,"fprofma: width %d item %s\n",cwidth[num],display_list[num]); */
  }
  display_lines = ilen;

  k = 0;
  for(num = 0; num < locnstr; num++) {	/* for each edit string...  */
    for(j = 0; j < lensstr; j++) {	/* for each character...  */
      edit_list[num][j] = locsstr[k];
      k = k +1;   /* increment for next char in items (a fortran string array does not have
                     nulls between strings in array, it just looks like one long string) */
    }
    edit_list[num][lensstr] = '\0';	/* write terminator  */
    f_to_c_l(edit_list[num],&lensstr,&lt2[num]);	/* declared width and actual length of item */
  }
  edit_lines = locnstr;

  *ino = -1;	/* initial setting of parameter and local return index */
  iwhich = -1;

  xb = (int) *impx;  yb = (int) *impy;
  lt1 = (int) strlen(loctitle);  /* width of title */
  changed_font = 0;
  saved_font = current_font; /* save existing font  */

  /* having established a font, figure out heights and widths of outer and inner box */
  mib_height = (ilen+1)*(f_height+4);   /* inner pixel height */
  mob_height = mib_height + (btn_h() + 8 + 5);  /* include space for bottom buttons  */
  mib_width = (iwth*f_width);	/* inner pixel width */
  mob_width = mib_width +20;	/* outer box slightly wider */
  edhight = f_height;
/*
 If a specific box starting point has been passed then try to honor
 this otherwise place it slightly above the dialogue area.
*/
  if (xb == 0) {
    xb= 110;  yb = xsh.height-70;
  }

/* Create the outer and inner boxs. */
  gmenubx.b_top   = yb - mob_height;  gmenubx.b_bottom= yb;
  gmenubx.b_left  = xb;  gmenubx.b_right = xb + mob_width;
  qbox_left = gmenubx.b_right - 5 - btn_wid("Help",4);
  okbox_left = qbox_left - U(6) - btn_wid("OK",2);
  menubx.b_top   = gmenubx.b_top + 5;
  menubx.b_bottom= gmenubx.b_bottom - (btn_h() + 8);
  menubx.b_left  = gmenubx.b_left + 5;  menubx.b_right = gmenubx.b_right - 5;
  lineheight = f_height+4;

  u_width = WIDTH(gmenubx); u_height = HEIGHT(gmenubx); /* width & height area to save */
  under = XCreatePixmap(theDisp,win,(unsigned int) u_width,(unsigned int) u_height,dispDEEP);
  box_to_pix(win,gmenubx,under,u_width,u_height);   /* save rect under gmenubx to under */

  for ( i = 0; i < ilen; i++ ) {	/* initial left and right tick box positions */
    tk_box[i].b_left = menubx.b_left + 5;
    tk_box[i].b_right = menubx.b_left + 15;
  }

// Define local drawable for Xft font.
  draw = XftDrawCreate(theDisp,win,theVisual,theCmap);

/* display outer and inner boxes and controls */
  pop_panel(gmenubx);
  xbox(menubx,fg,white,BMCLEAR);	/* draw inner box  */
  pf_btn(&okb,"OK",gmenubx.b_bottom-4,okbox_left,'-');	/* draw ok box  */
  pf_btn(&querb,"Help",gmenubx.b_bottom-4,qbox_left,'-');	/* draw ? box  */
  XftDrawString8(draw, &xft_color,fst,gmenubx.b_left+10,gmenubx.b_bottom-5,(XftChar8 *) loctitle,lt1);

/* build up display, note which are editable items.  */
  w_edit = -1;
  for ( i = 0; i < ilen; i++ ) {
    iy = menubx.b_top + ((i + 1) * (f_height+4)) + 5;
    if( loclisttypes[i] == 't' ) {  /* print text after tick */
      tk_box[i].b_bottom = iy; tk_box[i].b_top = iy -edhight;
      if ( listact[i] == 1 ) {
        xbox(tk_box[i],fg,white,BMCLEAR|BMEDGES);	/* draw open tick box  */
        xbox(tk_box[i],fg,ginvert, BMCLEAR | BMNOT );	/* then grey tick box  */
      } else if ( listact[i] == 0 ) {
        xbox(tk_box[i],fg,white,BMCLEAR|BMEDGES);	/* draw open tick box  */
      }
      XftDrawString8(draw, &xft_color,fst,menubx.b_left+20,iy,(XftChar8 *) display_list[i],cwidth[i]);
    } else if( loclisttypes[i] == 'e' ) {  /* print editing label and editing text */
      w_edit = w_edit +1;
      list2edit[i] = w_edit;
      XftDrawString8(draw, &xft_color,fst,menubx.b_left+5,iy,(XftChar8 *) display_list[i],cwidth[i]);
      eoffset = (cwidth[i] * f_width) + 5;
      edit_box[w_edit].b_bottom = iy+2; edit_box[w_edit].b_top = iy -edhight;
      edit_box[w_edit].b_left = menubx.b_left+eoffset;
      edit_box[w_edit].b_right = edit_box[w_edit].b_left + ( (int)swidth[w_edit] * f_width) +5;
      xbox(edit_box[w_edit],fg,white,BMCLEAR|BMEDGES);	/* draw edit box  */
      XftDrawString8(draw, &xft_color,fst,edit_box[w_edit].b_left+5,edit_box[w_edit].b_bottom-3,(XftChar8 *) edit_list[w_edit],lt2[w_edit]);
    } else if( loclisttypes[i] == '-' ) {
      XSetForeground(theDisp,theGC, ginvert);
      drawvwl(menubx.b_left + 15,iy-5,menubx.b_right - 15,iy-5,2);
      XSetForeground(theDisp,theGC, fg);
    } else if( listtypes[i] == 'l' ) {
      XftDrawString8(draw, &xft_color,fst,menubx.b_left+15,iy,(XftChar8 *) display_list[i],cwidth[i]);
    } else if( listtypes[i] == 'c' ) {
      XftDrawString8(draw, &xft_color,fst,menubx.b_left+5,iy,(XftChar8 *) display_list[i],cwidth[i]);
    } else {
      XftDrawString8(draw, &xft_color,fst,menubx.b_left+5,iy,(XftChar8 *) display_list[i],cwidth[i]);
    }
  }
  XFlush(theDisp); /* force drawing of text */
  no_valid_event = TRUE;
  while ( no_valid_event) {

/* << this might be place to put code for refreshing the display for visibility/configure notify >>
   << rather than repeated within the case statements >> */
    XNextEvent(theDisp, &event);
    switch (event.type) {
      case Expose:
        break;
      case VisibilityNotify:
/* debug      fprintf(stderr,"fprofma: vis event %d\n",event.xvisibility.state); */
        if(event.xvisibility.state == 0 ) {
          refreshenv_();
          pop_panel(gmenubx);
          xbox(menubx,fg,white,BMCLEAR);	/* draw inner box  */
          pf_btn(&okb,"OK",gmenubx.b_bottom-4,okbox_left,'-');
          pf_btn(&querb,"Help",gmenubx.b_bottom-4,qbox_left,'-');
          XftDrawString8(draw, &xft_color,fst,gmenubx.b_left+10,gmenubx.b_bottom-5,(XftChar8 *) loctitle,lt1);

/* rebuild display.  */
          for ( i = 0; i < ilen; i++ ) {
            iy = menubx.b_top + ((i + 1) * (f_height+4)) + 5;
            if( loclisttypes[i] == 't' ) {	/* print text after tick */
              tk_box[i].b_bottom = iy; tk_box[i].b_top = iy -edhight;
              if ( listact[i] == 1 ) {
                xbox(tk_box[i],fg,white,BMCLEAR|BMEDGES);	/* draw open tick box  */
                xbox(tk_box[i],fg,ginvert, BMCLEAR | BMNOT );	/* then grey tick box  */
              } else if ( listact[i] == 0 ) {
                xbox(tk_box[i],fg,white,BMCLEAR|BMEDGES);	/* draw open tick box  */
              }
              XftDrawString8(draw, &xft_color,fst,menubx.b_left+20,iy,(XftChar8 *) display_list[i],cwidth[i]);
            } else if( loclisttypes[i] == 'e' ) {	/* print editing label and editing text */
              w_edit = list2edit[i];
              XftDrawString8(draw, &xft_color,fst,menubx.b_left+5,iy,(XftChar8 *) display_list[i],cwidth[i]);
              eoffset = (cwidth[i] * f_width) + 5;
              edit_box[w_edit].b_bottom = iy+2; edit_box[w_edit].b_top = iy -edhight;
              edit_box[w_edit].b_left = menubx.b_left+eoffset;
              edit_box[w_edit].b_right = edit_box[w_edit].b_left + ((int)swidth[w_edit] * f_width) +5;
              xbox(edit_box[w_edit],fg,white,BMCLEAR|BMEDGES);	/* draw edit box  */
              XftDrawString8(draw, &xft_color,fst,edit_box[w_edit].b_left+5,edit_box[w_edit].b_bottom-3,(XftChar8 *) edit_list[w_edit],lt2[w_edit]);
            } else if( loclisttypes[i] == '-' ) {
              XSetForeground(theDisp,theGC, ginvert);
              drawvwl(menubx.b_left + 15,iy-5,menubx.b_right - 15,iy-5,2);
              XSetForeground(theDisp,theGC, fg);
            } else if( listtypes[i] == 'l' ) {
              XftDrawString8(draw, &xft_color,fst,menubx.b_left+15,iy,(XftChar8 *) display_list[i],cwidth[i]);
            } else if( listtypes[i] == 'c' ) {
              XftDrawString8(draw, &xft_color,fst,menubx.b_left+5,iy,(XftChar8 *) display_list[i],cwidth[i]);
            } else {
              XftDrawString8(draw, &xft_color,fst,menubx.b_left+10,iy,(XftChar8 *) display_list[i],cwidth[i]);
            }
          }
          XFlush(theDisp);
        }
        break;
      case ConfigureNotify: /* user resized window, clear and then restore dialogue. */
/* debug       fprintf(stderr,"fprofma detected configure event\n");  */
        refreshenv_();
        pop_panel(gmenubx);
        xbox(menubx,fg,white,BMCLEAR);	/* draw inner box  */
        pf_btn(&okb,"OK",gmenubx.b_bottom-4,okbox_left,'-');
        pf_btn(&querb,"Help",gmenubx.b_bottom-4,qbox_left,'-');
        XftDrawString8(draw, &xft_color,fst,gmenubx.b_left+10,gmenubx.b_bottom-5,(XftChar8 *) loctitle,lt1);

/* rebuild display. */
        for ( i = 0; i < ilen; i++ ) {
          iy = menubx.b_top + ((i + 1) * (f_height+4)) + 5;
          if( loclisttypes[i] == 't' ) {  /* print text after tick */
            tk_box[i].b_bottom = iy; tk_box[i].b_top = iy -edhight;
            if ( listact[i] == 1 ) {
              xbox(tk_box[i],fg,white,BMCLEAR|BMEDGES);	/* draw open tick box  */
              xbox(tk_box[i],fg,ginvert, BMCLEAR | BMNOT );	/* then grey tick box  */
            } else if ( listact[i] == 0 ) {
              xbox(tk_box[i],fg,white,BMCLEAR|BMEDGES);	/* draw open tick box  */
            }
            XftDrawString8(draw, &xft_color,fst,menubx.b_left+20,iy,(XftChar8 *) display_list[i],cwidth[i]);
          } else if( loclisttypes[i] == 'e' ) {	/* print editing label and edit text */
            w_edit = list2edit[i];
            XftDrawString8(draw, &xft_color,fst,menubx.b_left+5,iy,(XftChar8 *) display_list[i],cwidth[i]);
            eoffset = (cwidth[i] * f_width) + 5;
            edit_box[w_edit].b_bottom = iy+2; edit_box[w_edit].b_top = iy -edhight;
            edit_box[w_edit].b_left = menubx.b_left+eoffset;
            edit_box[w_edit].b_right = edit_box[w_edit].b_left + ((int)swidth[w_edit] * f_width) +5;
            xbox(edit_box[w_edit],fg,white,BMCLEAR|BMEDGES);	/* draw edit box  */
            XftDrawString8(draw, &xft_color,fst,edit_box[w_edit].b_left+5,edit_box[w_edit].b_bottom-3,(XftChar8 *) edit_list[w_edit],lt2[w_edit]);
          } else if( loclisttypes[i] == '-' ) {
            XSetForeground(theDisp,theGC, ginvert);
            drawvwl(menubx.b_left + 15,iy-5,menubx.b_right - 15,iy-5,2);
             XSetForeground(theDisp,theGC, fg);
          } else if( listtypes[i] == 'l' ) {
            XftDrawString8(draw, &xft_color,fst,menubx.b_left+15,iy,(XftChar8 *) display_list[i],cwidth[i]);
          } else if( listtypes[i] == 'c' ) {
            XftDrawString8(draw, &xft_color,fst,menubx.b_left+5,iy,(XftChar8 *) display_list[i],cwidth[i]);
          } else {
            XftDrawString8(draw, &xft_color,fst,menubx.b_left+10,iy,(XftChar8 *) display_list[i],cwidth[i]);
          }
        }
        XFlush(theDisp);
        break;
      case ButtonPress:
        x = event.xbutton.x;  y = event.xbutton.y;
        if (xboxinside(menubx,x,y)){

/* User has clicked within the bounds of a item, if a tick type then hilight the box,
   if an editing entry invoke editing function. */
          i = (( y - menubx.b_top) / lineheight);
/* debug */  fprintf(stderr,"fprofma: i %d y %d lineheight %d\n",i,y,lineheight);
          if ( loclisttypes[i] == 't' ) {
            if ( listact[i] == 0 ) {
              xbox(tk_box[i],fg,ginvert, BMCLEAR | BMNOT );	/* draw grey tick box  */
              listact[i] = 1;	/* note that this tick box has been checked. */
            } else if ( listact[i] == 1 ) {
              xbox(tk_box[i],fg,white,BMCLEAR|BMEDGES);	/* draw open tick box  */
              listact[i] = 0;	/* note that this tick box has been checked. */
            }
            iwhich = i;
            no_valid_event = FALSE;	/* mark for return once logic sorted on recalling in fortran */
            XFlush(theDisp);
            Timer(300);
          } else if( loclisttypes[i] == '-' ) {
            Timer(300);
          } else if( loclisttypes[i] == 'l' ) {
            Timer(300);
          } else if( listtypes[i] == 'c' ) {	/* call back item selected */
            iwhich = i;
            Timer(300);
            listact[i] = 2;
            no_valid_event = FALSE;
          } else if (loclisttypes[i] == 'e') {
/* Edit function: use sbuf for editing, copy current edit string to it */
            c_edit = list2edit[i];
            if (xboxinside(edit_box[c_edit],x,y)){
              strncpy(sbuf,"                                                                                  ",82);
              strncpy(sbuf,edit_list[c_edit],(unsigned int)lt2[c_edit]);
/* debug fprintf(stderr,"i %d cur_ed %d lt2 %d swidth %l\n",i,c_edit,lt2[c_edit],swidth[c_edit]); */

              b_width = WIDTH(edit_box[c_edit]);
              fitchars = ((b_width - 5) / f_width);
              if ((lt2[c_edit]+2) > fitchars ) { lstrlen = fitchars; } else { lstrlen = lt2[c_edit]; }
              offsc = ((x - (edit_box[c_edit].b_left+5)) / f_width);
              x1 = (edit_box[c_edit].b_left+5) + (offsc * f_width);
              x2 = (edit_box[c_edit].b_left+5) + (lstrlen * f_width);
/* debug fprintf(stderr,"textfollow a: x %d y %d x1 %d x2 %d offsc %d %c\n",
                 x,y,x1,x2,offsc,sbuf[offsc]); */
              if( lstrlen == 1 ) {
                offsc = 1;
                x1 = (edit_box[c_edit].b_left+5) + (offsc * f_width);
              }
              if (x2 < x1 ) {
                offsc = lstrlen;
                x1 = (edit_box[c_edit].b_left+5) + (offsc * f_width);
              }
              update_edit_str(edit_box[c_edit],sbuf,&x1,&lstrlen);  /* re-draw askbx box and text */
              initial_button_in = TRUE;
              iwhich = i;	/* note which item is being edited */
              break;
            }
            XFlush(theDisp);
            Timer(900);
          }
          XSetForeground(theDisp,theGC, fg); XSetBackground(theDisp,theGC, bg);
   	  break;
        } else if (xboxinside(querb,x,y)){
           pf_btn(&querb,"Help",gmenubx.b_bottom-4,qbox_left,'!'); /* brief hilight */
	   imx = gmenubx.b_left-10; imy = gmenubx.b_top-25; ishowmoreflg = 0; uresp = 0;
           if (help_lines <= 20) ipflg = 0;
           if (help_lines > 20) ipflg = 1;
           egphelp_(&imx,&imy,&ipflg,&ishowmoreflg,&uresp);
           break;
        } else if (xboxinside(okb,x,y)){
          pf_btn(&okb,"OK",gmenubx.b_bottom-4,okbox_left,'!'); /* brief hilight */
          no_valid_event = FALSE;
          iwhich = ilen + 1;	/* indicate ok button pressed */
          break;
        }
      case KeyPress:	/* (XKeyEvent)&ev */
        if (initial_button_in) {	/* after each bit of editing update the string */
          blen = XLookupString((XKeyEvent*)&event,buf,80,&ks,(XComposeStatus *) NULL);
          if (ks==XK_Left || ks==XK_KP_4) {  /* left arrow pressed */
            if((x1-f_width) > edit_box[c_edit].b_left) {
              x1 = x1 - f_width; offsc = offsc - 1;
              update_edit_str(edit_box[c_edit],sbuf,&x1,&lstrlen);  /* clear & re-draw askbx box & text */
            } else {
             XBell(theDisp, 50);  /*  buf[0] is left arrow but at left edge  */
            }
          } else if (ks==XK_Right || ks==XK_KP_6) {  /* right arrow pressed */
            if((x1+f_width) < edit_box[c_edit].b_right) {
              x1 = x1 + f_width; offsc = offsc + 1;
              update_edit_str(edit_box[c_edit],sbuf,&x1,&lstrlen);  /* clear & re-draw askbx box & text */
            } else {
             XBell(theDisp, 50);  /* buf[0] is right arrow but at right edge */
            }
          }
          if(blen > 0) {
            if (buf[0] == '\r' || buf[0] == '\n' ) {	/* if return redraw box & text to remove bar */
              xbox(edit_box[c_edit],fg,white,BMCLEAR|BMEDGES);	/* draw edit box  */
              XftDrawString8(draw, &xft_color,fst,edit_box[c_edit].b_left+5,edit_box[c_edit].b_bottom-3,(XftChar8 *) edit_list[c_edit],lt2[c_edit]);
              initial_button_in = FALSE;
            } else if (buf[0] == '\177' || buf[0] == '\010') {  /*  buf[0] is DEL or BS  */
              if((x1-f_width) > edit_box[c_edit].b_left) {
/* debug fprintf(stderr,"track_edit_str *** sbuf %s char @ %c offsc %d\n",sbuf,sbuf[offsc],offsc);  */
                for (i=offsc; i<(int)swidth[c_edit]; i++) sbuf[i-1] = sbuf[i];  /* shift characters above offsc << */
                if(offsc <= lt2[c_edit]) {
                  sbuf[lt2[c_edit]]=' ';  /* last nonblank char becomes a space if | within string */
                  lt2[c_edit] = lt2[c_edit] - 1;  /* decrement lt2[c_edit] */
                }
                x1 = x1 - f_width; offsc = offsc - 1;  /* shift pointers */
/* debug fprintf(stderr,"track_edit_str now sbuf %s char @ %c offsc %d\n",sbuf,sbuf[offsc],offsc); */
                if ((lt2[c_edit]+2) > fitchars ) { lstrlen = fitchars; } else { lstrlen = lt2[c_edit]; }
                update_edit_str(edit_box[c_edit],sbuf,&x1,&lstrlen);  /* clear and re-draw askbx box and text */
              } else {
                XBell(theDisp, 50);  /* buf[0] is DEL but at left edge  */
              }
            } else if (buf[0] == '\011') {
              XBell(theDisp, 50);
            } else if (buf[0] == '\033') {
              XBell(theDisp, 50);
            } else if (buf[0] >= ' ' && buf[0] < '\177') {
/* debug fprintf(stderr,"track_edit_str buf[0] is insert %c \n",buf[0]);   */
              if ((lt2[c_edit]+1) <= (int)swidth[c_edit]) {
                for (i=(int)swidth[c_edit]; i>offsc; i--) sbuf[i] = sbuf[i-1];  /* shift char above offsc >> */
                sbuf[offsc] = buf[0];  /* insert the new character */
                x1 = x1 + f_width; offsc = offsc + 1; lt2[c_edit] = lt2[c_edit] + 1;
/* debug fprintf(stderr,"track_edit_str now sbuf %s char @ %c %d %d \n",sbuf,sbuf[offsc],offsc,lt2[c_edit]);  */
                if ((lt2[c_edit]+2) > fitchars ) { lstrlen = fitchars; } else { lstrlen = lt2[c_edit]; }
                update_edit_str(edit_box[c_edit],sbuf,&x1,&lstrlen);  /* clear and re-draw askbx box and text */
              } else {
                XBell(theDisp, 50);
                fprintf(stderr,"editing: char string is full.\n");
              }
            }
            if(blen >1) fprintf(stderr,"track_edit_str 2nd buf char %c \n",buf[1]);
            if(blen >2) fprintf(stderr,"track_edit_str 3rd buf char %c \n",buf[2]);
          } else {
/* debug  fprintf(stderr,"track_edit_str nothing in buf \n");  */
          }	/* copy buffer back to edit_list */
          strncpy(edit_list[c_edit],sbuf,(unsigned int)lensstr);
        }
        break;
    }
  }

/* user has clicked on ok button or a call back function so: */
/* get edited text back into the original fortran array */
  ipos = 0;
  strncpy(locsstr,
  "                                                                         ",72);
  for(num = 0; num < locnstr; num++) {	/* for each edit string...  */
    strncpy(&locsstr[ipos],edit_list[num],(unsigned int)lensstr);	/* copy to local array */
    ipos=ipos+lensstr;
    locsstr[ipos] = '\0';	/* write terminator  */
  }
  *sstr = *locsstr;	/* copy locsstr back to sstr */
/* debug fprintf(stderr,"revised sstr %s \n",locsstr); */

/* clean up display */
  XClearArea(theDisp,win,gmenubx.b_left,gmenubx.b_top,(unsigned int) u_width,(unsigned int) u_height,exp);
  pix_to_box(under,u_width,u_height,gmenubx,win);
  XFreePixmap(theDisp, under);
  XftDrawDestroy(draw);
  if(XPending(theDisp) > 0) {
    while ( XPending(theDisp) > 0) {
      XNextEvent (theDisp,&event);	/* flush events */
    }
  }
  if (changed_font == 1) winfnt_(&saved_font);  /* Restore font.  */
  XFlush(theDisp); /* added to force draw */
  *ino = iwhich;	/* << >> set return value */
  return;
}

/*********** xavail_ *************************************** *
 * Function indicating if X libraries are available (GTK/X11)
 */
int ixavail_()
{
  return 1;
}

/*********** igraphiclib_ *************************************** *
 * Function indicating if raw X!! libraries are used
 * use a one for X11 and in esru.c set two and in esru_fc.f set 3.
 */
int igraphiclib_()
{
  return 1;  /* use a one for X11 */
}


/* ************** notifydismiss: small message window with a dismiss button ************** */
/* A separate small window, kept above the ESP-r window, with up to two lines
   of text (split at the first ". " if long) and a single "dismiss" button.
   Returns when the button (or Return, Escape, or the window close box) is used. */
void notifydismiss_(char *msg, int len)
{
  Window nw;
  XEvent ev;
  XftDraw *draw;
  XGlyphInfo info;
  XWindowAttributes wa;
  XSizeHints hints;
  Atom wm_del, st, above;
  char l1[256], l2[256];
  int n, i, cut = -1, w1, w2, bw, bh, ww, wh, bx, by, x, y, done = 0;
  long int saved_font = current_font;

  if (theDisp == NULL) return;
  if (saved_font != butn_fnt) winfnt_(&butn_fnt);
  n = len; while (n > 0 && (msg[n-1] == ' ' || msg[n-1] == '\0')) n--;
  if (n > 255) n = 255;
  for (i = 0; i + 1 < n; i++) if (msg[i] == '.' && msg[i+1] == ' ' && i > 10) { cut = i + 1; break; }
  if (cut > 0 && n > 50) {
    memcpy(l1, msg, (size_t) cut); l1[cut] = '\0';
    i = cut; while (i < n && msg[i] == ' ') i++;
    memcpy(l2, msg + i, (size_t) (n - i)); l2[n - i] = '\0';
  } else { memcpy(l1, msg, (size_t) n); l1[n] = '\0'; l2[0] = '\0'; }
  XftTextExtents8(theDisp, fst, (XftChar8 *) l1, (int) strlen(l1), &info); w1 = info.xOff;
  XftTextExtents8(theDisp, fst, (XftChar8 *) l2, (int) strlen(l2), &info); w2 = info.xOff;
  bw = btn_wid("Dismiss", 7); bh = btn_h();
  ww = (w1 > w2 ? w1 : w2) + 4 * f_width; if (ww < bw + 4 * f_width) ww = bw + 4 * f_width;
  wh = (l2[0] ? 2 : 1) * (f_height + 4) + bh + 2 * f_height + U(12);
  XGetWindowAttributes(theDisp, win, &wa);
  { Window ch; XTranslateCoordinates(theDisp, win, wa.root, 0, 0, &x, &y, &ch); }
  x += (wa.width - ww) / 2; y += (wa.height - wh) / 2;
  nw = XCreateSimpleWindow(theDisp, wa.root, x, y, (unsigned) ww, (unsigned) wh, 1, ui_thumb, white);
  XStoreName(theDisp, nw, "File name");
  esp_icon(theDisp, nw);
  XSetTransientForHint(theDisp, nw, win);
  hints.flags = PPosition | PMinSize | PMaxSize; hints.x = x; hints.y = y;
  hints.min_width = hints.max_width = ww; hints.min_height = hints.max_height = wh;
  XSetWMNormalHints(theDisp, nw, &hints);
  wm_del = XInternAtom(theDisp, "WM_DELETE_WINDOW", False);
  XSetWMProtocols(theDisp, nw, &wm_del, 1);
  st = XInternAtom(theDisp, "_NET_WM_STATE", False); above = XInternAtom(theDisp, "_NET_WM_STATE_ABOVE", False);
  XChangeProperty(theDisp, nw, st, XA_ATOM, 32, PropModeReplace, (unsigned char *) &above, 1);
  XSelectInput(theDisp, nw, ExposureMask | ButtonPressMask | KeyPressMask | StructureNotifyMask);
  XMapRaised(theDisp, nw);
  bx = ww - bw - U(12); by = wh - bh - U(12);
  draw = XftDrawCreate(theDisp, nw, theVisual, theCmap);
  while (!done) {
    XNextEvent(theDisp, &ev);
    if (ev.xany.window != nw) continue;
    switch (ev.type) {
      case Expose:
        if (ev.xexpose.count) break;
        XClearWindow(theDisp, nw);
        XftDrawString8(draw, &xft_color, fst, 2 * f_width, f_height + 6, (XftChar8 *) l1, (int) strlen(l1));
        if (l2[0]) XftDrawString8(draw, &xft_color, fst, 2 * f_width, 2 * f_height + 10, (XftChar8 *) l2, (int) strlen(l2));
        ui_round(theDisp, nw, theGC, bx, by, bw, bh, U(6), ui_accent, ui_accent, white);
        XftDrawString8(draw, &xft_white, fst, bx + U(9), mid_base(by, by + bh - 1), (XftChar8 *) "Dismiss", 7);
        XFlush(theDisp);
        break;
      case ButtonPress:
        if (ev.xbutton.x >= bx && ev.xbutton.x <= bx + bw && ev.xbutton.y >= by && ev.xbutton.y <= by + bh) done = 1;
        break;
      case KeyPress: {
        KeySym ks = XLookupKeysym(&ev.xkey, 0);
        if (ks == XK_Return || ks == XK_KP_Enter || ks == XK_Escape) done = 1;
        break; }
      case ClientMessage:
        if ((Atom) ev.xclient.data.l[0] == wm_del) done = 1;
        break;
    }
  }
  XftDrawDestroy(draw);
  XDestroyWindow(theDisp, nw);
  XFlush(theDisp);
  if (saved_font != butn_fnt) winfnt_(&saved_font);
}

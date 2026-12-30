C This file is part of the ESP-r system.
C Copyright Energy Systems Research Unit, University of
C Strathclyde, Glasgow Scotland, 2001.

C ESP-r is free software.  You can redistribute it and/or
C modify it under the terms of the GNU General Public
C License as published by the Free Software Foundation
C (version 2 or later).

C ESP-r is distributed in the hope that it will be useful
C but WITHOUT ANY WARRANTY; without even the implied
C warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR
C PURPOSE. See the GNU General Public License for more
C details.

C Tests that run the ESP-r programs on a copy of the validation models
C and compare the results with limits kept in text files:
C  TSTMENU - menus of the test suite, ASHRAE 140-2023 and CIBSE TM33
C  TSASHR  - ASHRAE 140-2023 cases
C  TSTM33  - CIBSE TM33 tests
C  TSCEN   - CEN tests of validation/stds_list
C  TSEXEM  - exemplars, one day each
C  TSCHK   - compare the results with a limits file
C To add a result: store it with TSVAL and add a line to the limits file.
C  TSOPEN TSCLOSE TSSAY TSCMD TSJOB TSJOBS - work folder, report, programs
C  TSVAL TSNUM TSWORD TSDATE TSCSV - results

C ************** TSTMENU ***************
C iset=1: ASHRAE 140-2023, 2: CIBSE TM33, 3: test suite.
      subroutine tstmenu(iset)
#include "help.h"
      integer lnblnk  ! function definition
      integer iset
      common/OUTIN/IUOUT,IUIN,IEOUT
      integer MA,MT,MS
      parameter (MA=7,MT=16,MS=9)
      character itema(MA)*42,itemt(MT)*42,items(MS)*42
      character argt(MT)*4,sel*72
      logical ok,all
      integer INO,i

      data itema/'a building fabric (52 cases)',
     &  'b cooling and heating equipment (15)',
     &  'c air-side equipment (15)',
     &  '* all (82 cases)',
     &  '  _______________________________',
     &  '? help','- exit menu'/
      data itemt/'a G1A  material properties','b G1B  weather data',
     &  'c G2   solar position','d G3.1 U-values',
     &  'e G3.2 dynamic conduction','f G4   solar shading',
     &  'g G5   glazing g-values','h G6   room heat loss',
     &  'i G7   annual heating and cooling',
     &  'j G8   overheating hours','k G9   air flow network',
     &  'l G10  air handling units','* all',
     &  '  _______________________________',
     &  '? help','- exit menu'/
      data argt/'G1A','G1B','G2','G3.1','G3.2','G4','G5','G6','G7',
     &  'G8','G9','G10','all',3*' '/
      data items/'a quick check (CEN and 4 exemplars)',
     &  'b CEN standards','c ASHRAE 140-2023','d CIBSE TM33',
     &  'e exemplars, one day each','* all of b to e',
     &  '  _______________________________',
     &  '? help','- exit menu'/

      helpinsub='mvalid'  ! set for subroutine
   10 INO=-2
      if(iset.eq.1)then
        helptopic='ashrae140-2023'
        call gethelptext(helpinsub,helptopic,nbhelp)
        CALL EMENU('ASHRAE 140-2023',itema,MA,INO)
        if(INO.eq.MA)return
        if(INO.eq.MA-1)CALL PHELPD('ashrae 140',nbhelp,'-',0,0,IER)
        if(INO.lt.1.or.INO.gt.MA-3)goto 10
        sel=' fabric equipment airside '
        if(INO.eq.1)sel=' fabric '
        if(INO.eq.2)sel=' equipment '
        if(INO.eq.3)sel=' airside '
        call tsopen('ashrae140',ok)
        if(ok)call tsashr(sel)
      elseif(iset.eq.2)then
        helptopic='cibse-tm33'
        call gethelptext(helpinsub,helptopic,nbhelp)
        CALL EMENU('CIBSE TM33',itemt,MT,INO)
        if(INO.eq.MT)return
        if(INO.eq.MT-1)CALL PHELPD('tm33',nbhelp,'-',0,0,IER)
        if(INO.lt.1.or.INO.gt.MT-3)goto 10
        sel=' '
        do 20 i=1,MT-4
          if(INO.eq.i.or.INO.eq.MT-3)then
            sel(lnblnk(sel)+2:)=argt(i)
          endif
  20    continue
        call tsopen('tm33',ok)
        if(ok)call tstm33(sel)
      else
        helptopic='test-suite'
        call gethelptext(helpinsub,helptopic,nbhelp)
        CALL EMENU('Test suite',items,MS,INO)
        if(INO.eq.MS)return
        if(INO.eq.MS-1)CALL PHELPD('test suite',nbhelp,'-',0,0,IER)
        if(INO.lt.1.or.INO.gt.MS-3)goto 10
        all=INO.eq.6
        call tsopen('test_suite',ok)
        if(ok)then
          if(all.or.INO.eq.1.or.INO.eq.2)call tscen
          if(all.or.INO.eq.3)call tsashr(' fabric equipment airside ')
          if(all.or.INO.eq.4)call tstm33(
     &      ' G1A G1B G2 G3.1 G3.2 G4 G5 G6 G7 G8 G9 G10 ')
          if(all.or.INO.eq.1.or.INO.eq.5)call tsexem(INO.eq.1)
        endif
      endif
      if(ok)call tsclose
      goto 10
      end

C ************** TSOPEN ***************
C Work folder of the tests and report file (name.txt). The folder is
C deleted by TSCLOSE.
      subroutine tsopen(name,ok)
#include "espriou.h"
      integer lnblnk  ! function definition
      character*(*) name
      logical ok
      common/OUTIN/IUOUT,IUIN,IEOUT
      common/FILEP/IFIL
      common/vldlst/vldlbl,vldfl
      character vldlbl*20,vldfl*96
      common/deflt4/dinstpath
      character dinstpath*60

C work: folder of the copies, vld: installed models, tbin: programs,
C trep: report, itrep: its unit; sums: lines of the summary.
      common/tstrun/work,vld,tbin,trep
      character work*72,vld*96,tbin*72,trep*72
      common/tstrep/itrep,nsum
      integer itrep,nsum
      character user*32,line*400,dstmp*24,cVnum*38
      integer ios

      user=' '
      call usrname(user)
      itrep=IFIL+4
      nsum=0
      write(trep,'(5a)') '/tmp/esp-r_tests_',user(1:lnblnk(user)),'/',
     &  name,'.txt'
      write(work,'(5a,i7.7,a)') '/tmp/esp-r_tests_',
     &  user(1:lnblnk(user)),'/',name(1:4),'_',getpid(),'/'
      vld=vldfl(1:index(vldfl,'/',.true.))
      write(tbin,'(2a)') dinstpath(1:lnblnk(dinstpath)),'/bin'
      write(line,'(3a)') 'mkdir -p ''',work(1:lnblnk(work)),''''
      call execute_command_line(line,cmdstat=ios)
      open(itrep,file=trep,status='REPLACE',iostat=ios)
      ok=ios.eq.0
      if(.not.ok)then
        call usrmsg('Cannot write the report:',trep,'W')
        return
      endif
      call ESPrVersionNum(cVnum)
      call dstamp(dstmp)
      write(line,'(4a)') 'ESP-r ',cVnum(1:lnblnk(cVnum)),' ',dstmp
      call tssay(line)
      return
      end

C ************** TSCLOSE ***************
      subroutine tsclose
      integer lnblnk  ! function definition
      common/tstrun/work,vld,tbin,trep
      character work*72,vld*96,tbin*72,trep*72
      common/tstrep/itrep,nsum
      common/tstsum/sums(10)
      character sums*100,line*400
      integer i,ios

      call tssay(' ')
      call tssay('Summary')
      do 10 i=1,nsum
        call tssay(sums(i))
  10  continue
      write(line,'(2a)') 'Report: ',trep(1:lnblnk(trep))
      call tssay(line)
      close(itrep)
      write(line,'(3a)') 'rm -rf ''',work(1:lnblnk(work)),''''
      if(work(1:17).eq.'/tmp/esp-r_tests_')
     &  call execute_command_line(line,cmdstat=ios)
      call usrmsg(' ',' ','-')
      return
      end

C ************** TSSAY ***************
C A line of the report, also in the text feedback.
      subroutine tssay(msg)
      integer lnblnk  ! function definition
      character*(*) msg
      common/OUTIN/IUOUT,IUIN,IEOUT
      common/tstrep/itrep,nsum
      integer ln

      ln=max(1,lnblnk(msg))
      write(itrep,'(a)',iostat=ios) msg(1:ln)
      call edisp(iuout,msg(1:min(ln,124)))
      return
      end

C ************** TSSUM ***************
C Result of a suite: a line in the report and in the summary.
      subroutine tssum(msg)
      character*(*) msg
      common/tstrep/itrep,nsum
      common/tstsum/sums(10)
      character sums*100

      call tssay(msg)
      if(nsum.lt.10)then
        nsum=nsum+1
        sums(nsum)=msg
      endif
      return
      end

C ************** TSCMD ***************
C Run a command in a folder of the work folder. keys: what is typed in
C it, one line up to each |, or blank; out: file with its output (in the
C same folder); isec: time limit; istat: exit status.
      subroutine tscmd(dir,cmd,keys,out,isec,istat)
      integer lnblnk  ! function definition
      character*(*) dir,cmd,keys,out
      integer isec,istat
      common/tstrun/work,vld,tbin,trep
      character work*72,vld*96,tbin*72,trep*72
      common/FILEP/IFIL
      character line*1200,input*12
      integer i,j,iu,ic

      input='/dev/null'
      if(keys.ne.' ')then
        input='keys.in'
        iu=IFIL+2
        open(iu,file=work(1:lnblnk(work))//dir//'/keys.in',
     &    status='REPLACE',iostat=ic)
        i=1
   5    j=index(keys(i:),'|')
        if(j.gt.0)then
          write(iu,'(a)',iostat=ic) keys(i:i+j-2)
          i=i+j
          if(i.le.len(keys))goto 5
        endif
        close(iu,iostat=ic)
      endif
      write(line,'(6a,i5,7a)') 'cd ''',work(1:lnblnk(work)),dir,
     &  ''' && unset DISPLAY; PATH=''',tbin(1:lnblnk(tbin)),
     &  ''':"$PATH"; export PATH; command -v timeout >/dev/null ||'//
     &  ' timeout() { shift; "$@"; }; timeout ',isec,' ',cmd,' < ',
     &  input(1:lnblnk(input)),' > ',out,' 2>&1'
      call execute_command_line(line,exitstat=istat,cmdstat=ic)
      if(ic.ne.0)istat=127
      return
      end

C ************** TSJOB ***************
C Write job number njob, a shell script started in folder dir. A script
C adds what went wrong to the file "bad" and what is done to "done".
      subroutine tsjob(njob,dir,iu)
      integer lnblnk  ! function definition
      character*(*) dir
      integer njob,iu,ic
      common/tstrun/work,vld,tbin,trep
      character work*72,vld*96,tbin*72,trep*72
      common/FILEP/IFIL
      character fil*144

      njob=njob+1
      iu=IFIL+2
      if(njob.eq.1)call tscmd('.','mkdir -p jobs',' ','/dev/null',60,
     &  ic)
      write(fil,'(2a,i4.4,a)') work(1:lnblnk(work)),'jobs/',njob,'.sh'
      open(iu,file=fil,status='REPLACE',iostat=ic)
      write(iu,'(3a)',iostat=ic) 'W=''',work(1:lnblnk(work)),''''
      write(iu,'(3a)',iostat=ic) 'cd "$W"''',dir,''' || exit 1'
      write(iu,'(2a)',iostat=ic) 'command -v timeout >/dev/null ||',
     &  ' timeout() { shift; "$@"; }'
      return
      end

C ************** TSJOBS ***************
C Run the jobs, as many at a time as there are processors (up to 8), and
C count the tests done (ntot in all). nbad is the number of problems: the
C end of the logs of what failed goes to the report (file "badlog").
      subroutine tsjobs(njob,ntot,nbad)
      integer lnblnk  ! function definition
      integer njob,ntot,nbad
      common/tstrun/work,vld,tbin,trep
      character work*72,vld*96,tbin*72,trep*72
      common/FILEP/IFIL
      common/SPAD/MMOD,LIMIT,LIMTTY
      character line*400,msg*72
      logical ended
      integer iu,ios,ndone,nd

      iu=IFIL+2
      nbad=0
      ndone=0
      if(njob.eq.0)return
      open(iu,file=work(1:lnblnk(work))//'jobs/run',status='REPLACE',
     &  iostat=ios)
      write(iu,'(a)') 'rm -f done bad badlog ended; : > done; : > bad'
      write(iu,'(a)') 'n=$(nproc 2>/dev/null ||'//
     &  ' sysctl -n hw.ncpu 2>/dev/null || echo 2)'
      write(iu,'(a)') '[ "$n" -gt 8 ] && n=8'
      write(iu,'(a)') '(ls jobs/*.sh | xargs -n 1 -P "$n" sh; : >'//
     &  ' ended) </dev/null >/dev/null 2>&1 &'
      close(iu)
      call tscmd('.','sh jobs/run',' ','/dev/null',60,ios)

  10  call sleep(1)
      INQUIRE(FILE=work(1:lnblnk(work))//'ended',EXIST=ended)
      nd=0
      open(iu,file=work(1:lnblnk(work))//'done',status='OLD',
     &  iostat=ios)
  20  if(ios.eq.0)then
        read(iu,'(a)',iostat=ios) line
        if(ios.eq.0)then
          nd=nd+1
          if(nd.gt.ndone)then
            ndone=nd
            write(msg,'(i4,a,i4,2a)') nd,' of',ntot,' done: ',
     &        line(1:min(48,max(1,lnblnk(line))))
            if(MMOD.eq.8)then
              call usrmsg('Running the tests, please wait.',msg,'-')
            else
              write(6,'(a)') msg(1:lnblnk(msg))
            endif
          endif
        endif
        goto 20
      endif
      close(iu,iostat=ios)
      if(.not.ended)goto 10

      open(iu,file=work(1:lnblnk(work))//'bad',status='OLD',iostat=ios)
  30  if(ios.eq.0)then
        read(iu,'(a)',iostat=ios) line
        if(ios.eq.0)then
          nbad=nbad+1
          call tssay('FAIL '//line(1:max(1,lnblnk(line))))
        endif
        goto 30
      endif
      close(iu,iostat=ios)
      open(iu,file=work(1:lnblnk(work))//'badlog',status='OLD',
     &  iostat=ios)
  40  if(ios.eq.0)then
        read(iu,'(a)',iostat=ios) line
        if(ios.eq.0)call tssay('  | '//line(1:max(1,lnblnk(line))))
        goto 40
      endif
      close(iu,iostat=ios)
      njob=0
      call tscmd('.','rm -rf jobs done bad badlog ended',' ',
     &  '/dev/null',60,ios)
      return
      end

C ************** TSVAL ***************
C Table of results. act: C clear, P put (name,v), G get.
      subroutine tsval(act,name,v,found)
      character act*1
      character*(*) name
      double precision v
      logical found
      integer MV,nv,i
      parameter (MV=1000)
      character names(MV)*44
      double precision vals(MV)
      save nv,names,vals

      found=.false.
      if(act.eq.'C')then
        nv=0
      elseif(act.eq.'P')then
        if(nv.lt.MV)then
          nv=nv+1
          names(nv)=name
          vals(nv)=v
          found=.true.
        endif
      else
        do 10 i=1,nv
          if(names(i).eq.name)then
            v=vals(i)
            found=.true.
            return
          endif
  10    continue
      endif
      return
      end

C Store the result name:what.
      subroutine tsput(name,what,v)
      integer lnblnk  ! function definition
      character*(*) name,what
      double precision v
      logical found
      call tsval('P',name(1:lnblnk(name))//':'//what,v,found)
      return
      end

C ************** TSNUM ***************
C Numbers in a line (up to mx). Digits after a letter do not count: the
C numbers of "T1 09h30 -2.5" are 9 and -2.5.
      subroutine tsnum(line,v,mx,n)
      character*(*) line
      integer mx,n,i,j,ios
      double precision v(mx)
      character c*1,p*1
      logical num
      num(c)=c.ge.'0'.and.c.le.'9'

      n=0
      i=1
  10  if(i.gt.len(line).or.n.ge.mx)return
      p=' '
      if(i.gt.1)p=line(i-1:i-1)
      j=i
      if(line(j:j).eq.'-'.or.line(j:j).eq.'+')j=min(j+1,len(line))
      if(line(j:j).eq.'.')j=min(j+1,len(line))
      if(.not.num(line(j:j)).or.num(p).or.p.eq.'_'.or.
     &   (p.ge.'a'.and.p.le.'z').or.(p.ge.'A'.and.p.le.'Z'))then
        i=i+1
        goto 10
      endif
  20  if(j.lt.len(line))then
        c=line(j+1:j+1)
        if(num(c).or.c.eq.'.')then
          j=j+1
          goto 20
        elseif((c.eq.'E'.or.c.eq.'e').and.j+2.lt.len(line))then
          if((line(j+2:j+2).eq.'-'.or.line(j+2:j+2).eq.'+').and.
     &       num(line(j+3:j+3)))then
            j=j+3
            goto 20
          endif
        endif
      endif
      n=n+1
      read(line(i:j),*,iostat=ios) v(n)
      if(ios.ne.0)n=n-1
      i=j+1
      goto 10
      end

C ************** TSWORD ***************
C Word number iw of a line (blank if there are fewer).
      subroutine tsword(line,iw,word)
      character*(*) line,word
      integer iw,n,i
      word=' '
      n=0
      i=1
  10  if(i.gt.len(line))return
      if(line(i:i).eq.' ')then
        i=i+1
        goto 10
      endif
      j=index(line(i:),' ')
      if(j.eq.0)j=len(line)-i+2
      n=n+1
      if(n.eq.iw)then
        word=line(i:i+j-2)
        return
      endif
      i=i+j
      goto 10
      end

C ************** TSROW ***************
C Is this a line of results: hour as in 09h30?
      logical function tsrow(line)
      character*(*) line
      character t*12
      call tsword(line,1,t)
      tsrow=t(3:3).eq.'h'.and.t(1:1).ge.'0'.and.t(1:1).le.'9'.and.
     &  t(4:4).ge.'0'.and.t(4:4).le.'9'.and.t(6:6).eq.' '
      return
      end

C ************** TSCSV ***************
C Columns of a results file of plant and flow components (out.csv): mean
C of the last nlast rows (all if 0) of each column. A column is found by
C its name, or by a part of it if part is true. ier: 1 = not found.
      subroutine tscsv(fil,nk,keys,part,nlast,v,nrow,ier)
      character*(*) fil
      integer nk,nlast,nrow,ier
      character keys(nk)*64
      double precision v(nk),x
      logical part
      common/FILEP/IFIL
      integer MK
      parameter (MK=24)
      integer icol(MK),iu,ios,i,k,ic,ncol,nr
      character line*30000,name*200

      iu=IFIL+2
      ier=1
      nrow=0
      do 5 k=1,nk
        icol(k)=0
        v(k)=0.0d0
  5   continue
      open(iu,file=fil,status='OLD',iostat=ios)
      if(ios.ne.0)return
      read(iu,'(a)',iostat=ios) line
      i=1
      ncol=0
  10  j=index(line(i:),',')
      if(j.eq.0)j=len_trim(line(i:))+1
      name=adjustl(line(i:i+j-2))
      if(name.ne.' ')then
        ncol=ncol+1
        do 20 k=1,nk
          if(icol(k).ne.0)goto 20
          if(part)then
            if(index(name,keys(k)(1:len_trim(keys(k)))).gt.0)
     &        icol(k)=ncol
          else
            if(name.eq.keys(k))icol(k)=ncol
          endif
  20    continue
      endif
      i=i+j
      if(i.le.len_trim(line))goto 10
      do 25 k=1,nk
        if(icol(k).eq.0)goto 90
  25  continue

C Count the rows, then read those needed.
  30  read(iu,'(a)',iostat=ios) line
      if(ios.eq.0)then
        if(index(line,',').gt.1.and.line(1:index(line,',')-1).ne.' ')
     &    nrow=nrow+1
        goto 30
      endif
      if(nrow.eq.0)goto 90
      rewind(iu)
      read(iu,'(a)',iostat=ios) line
      nr=0
  40  read(iu,'(a)',iostat=ios) line
      if(ios.eq.0)then
        if(index(line,',').le.1)goto 40
        if(line(1:index(line,',')-1).eq.' ')goto 40
        nr=nr+1
        if(nlast.gt.0.and.nr.le.nrow-nlast)goto 40
        i=1
        ic=0
  50    j=index(line(i:),',')
        if(j.eq.0)j=len_trim(line(i:))+1
        ic=ic+1
        do 60 k=1,nk
          if(icol(k).eq.ic)then
            read(line(i:i+j-2),*,iostat=ios) x
            if(ios.ne.0)goto 90
            v(k)=v(k)+x
          endif
  60    continue
        i=i+j
        if(ic.lt.ncol)goto 50
        goto 40
      endif
      n=nrow
      if(nlast.gt.0)n=min(nlast,nrow)
      do 70 k=1,nk
        v(k)=v(k)/n
  70  continue
      ier=0
  90  close(iu,iostat=ios)
      return
      end

C ************** TSCHK ***************
C Compare the results of the groups in sel (first word of the group name)
C with a limits file (the format is explained in the files). title: name
C of the suite, nbad: problems when running it.
      subroutine tschk(fil,sel,title,nbad)
      integer lnblnk  ! function definition
      character*(*) fil,sel,title
      integer nbad
      common/FILEP/IFIL
      character line*200,a*44,b*44,w*24,group*60,msg*124,res*4,note*24
      character num(3)*12
      double precision va,vb,x1,x2,v,vlo,vhi,slack
      logical found,ref,this,ok
      integer iu,ios,nd,nin,nall,nknown,nfail,ngin,ngall,need,ngood,l

      iu=IFIL+2
      nin=0
      nall=0
      nknown=0
      nfail=nbad
      need=0
      ngood=0
      ngin=0
      ngall=0
      slack=0.0d0
      ref=.false.
      this=.false.
      group=' '
      open(iu,file=fil,status='OLD',iostat=ios)
      if(ios.ne.0)then
        call tssum('FAIL '//title//': no limits file '//fil)
        return
      endif

  10  read(iu,'(a)',iostat=ios) line
      if(ios.ne.0)line='*group'
      if(line(1:1).eq.'#'.or.line.eq.' ')goto 10
      call tsword(line,1,a)
      call tsword(line,2,b)
      if(a.eq.'*need')then
        read(b,*,iostat=ios) need
      elseif(a.eq.'*kind')then
        ref=b.eq.'ref'
        slack=0.0d0
      elseif(a.eq.'*slack')then
        read(b,*,iostat=ios) slack
      elseif(a.eq.'*group')then

C Result of the group that ends here.
        if(this.and.ngall.gt.0)then
          res='PASS'
          if(need.gt.0)then
            ngood=int(0.01d0*need*ngall+1.0d-9)
            if(ngin.lt.ngood)then
              res='FAIL'
              nfail=nfail+1
            endif
            write(msg,'(2a,i4,a,i4,a,i4,a)') res,' == ',ngin,' of',
     &        ngall,' in range (needed:',ngood,')'
          else
            write(msg,'(a,i4,a,i4,a)') '     == ',ngin,' of',ngall,
     &        ' in range'
          endif
          call tssay(msg)
        endif
        if(ios.ne.0)goto 90
        ngin=0
        ngall=0
        group=line(8:)
        this=index(sel,' '//b(1:lnblnk(b))//' ').gt.0
        if(this)then
          call tssay(' ')
          call tssay(title//': '//group(1:lnblnk(group)))
        endif
      elseif(this)then

C A result and its limits.
        call tsword(line,3,num(1))
        call tsword(line,4,num(2))
        call tsword(line,5,w)
        call tsword(line,6,note)
        read(num(1),*,iostat=ios) x1
        l=index(num(2),'%')
        if(l.gt.0)then
          read(num(2)(1:l-1),*,iostat=ios) x2
          x2=0.01d0*x2*abs(x1)
        else
          read(num(2),*,iostat=ios) x2
        endif
        nd=2
        read(w,*,iostat=ios) nd
        call tsval('G',a,va,found)
        ok=found
        if(b.ne.'-')then
          call tsval('G',b,vb,found)
          ok=ok.and.found
          l=index(a,':')
          a(l+1:)=' - '//b(1:index(b,':')-1)//a(l:)
          a(l:l)=' '
        else
          vb=0.0d0
        endif
        v=va-vb
        if(ref)then
          vlo=x1-x2
          vhi=x1+x2
        else
          v=anint(v*10.0d0**nd)/10.0d0**nd  ! as the ranges are given
          vlo=x1-slack
          vhi=x2+slack
        endif
        if(ok)then
          call tsfix(v,nd,num(3))
        else
          num(3)='no result'
          v=0.0d0
        endif
        ok=ok.and.v.ge.vlo-1.0d-9.and.v.le.vhi+1.0d-9
        nall=nall+1
        ngall=ngall+1
        res='FAIL'
        if(ok)then
          res='PASS'
          nin=nin+1
          ngin=ngin+1
        elseif(note.eq.'known')then
          nknown=nknown+1
        else
          nfail=nfail+1
        endif
        if(ref)then
          write(msg,'(2a,1x,2a,5a)') res,' ',a(1:36),num(3),'  ref ',
     &      num(1),' +- ',num(2)(1:lnblnk(num(2))),' '
        else
          write(msg,'(2a,1x,2a,5a)') res,' ',a(1:36),num(3),'  range ',
     &      num(1),' ',num(2)(1:lnblnk(num(2))),' '
        endif
        if(.not.ok.and.note.eq.'known')
     &    msg(lnblnk(msg)+2:)='(known)'
        call tssay(msg)
      endif
      ios=0
      goto 10

  90  close(iu,iostat=ios)
      res='PASS'
      if(nfail.gt.0.or.nall.eq.0)res='FAIL'
      call tssay(' ')
      write(msg,'(3a,i4,a,i4,a,i3,a)') res,' ',title//': ',nin,' of',
     &  nall,' results in range,',nknown,' known outside'
      if(nbad.gt.0)write(msg(lnblnk(msg)+1:),'(a,i3,a)') ',',nbad,
     &  ' problems'
      call tssum(msg)
      return
      end

C Number with nd decimals.
      subroutine tsfix(v,nd,t)
      double precision v
      integer nd
      character t*12,f*8
      write(f,'(a,i1,a)') '(f12.',max(0,min(nd,4)),')'
      write(t,f) v
      t=adjustl(t)
      return
      end

C ************** TSASHR ***************
C ASHRAE 140-2023 cases (Sections 7 and 9 to 11); sel: fabric, equipment,
C airside.
      subroutine tsashr(sel)
      integer lnblnk  ! function definition
      character*(*) sel
      common/tstrun/work,vld,tbin,trep
      character work*72,vld*96,tbin*72,trep*72
      common/FILEP/IFIL
      integer MC
      parameter (MC=120)
      character cases(MC)*12,part(3)*9,ps*9,c*12,line*400,word*24
      character fil*144,dir*40,ver(3)*72,q*1
      integer icase(MC),nc,njob,nbad,i,j,k,iu,ios,is
      logical found
      double precision x
      data part/'equipment','airside','fabric'/   ! longest cases first

      q=char(39)
      call tsval('C',' ',x,found)
      call tssay(' ')
      call tssay('ASHRAE 140-2023')
      call usrmsg('Running the tests, please wait.',' ','-')
      iu=IFIL+2
      nc=0
      njob=0
      do 100 is=1,3
        ps=part(is)
        if(index(sel,' '//ps(1:lnblnk(ps))//' ').eq.0)goto 100
        dir='ASHRAE140_'//ps
        write(line,'(6a)') 'cp -r ''',vld(1:lnblnk(vld)),
     &    dir(1:lnblnk(dir)),''' .'
        call tscmd('.',line(1:lnblnk(line)),' ','cp.log',300,ios)

C Weather files, then the list of cases.
        open(iu,file=work(1:lnblnk(work))//'prep.sh',status='REPLACE',
     &    iostat=ios)
        write(iu,'(a)') 'cd dbs && for f in *.climate.a; do'
        write(iu,'(a)') ' clm -mode text -file "${f%.a}" -act'//
     &    ' asci2bin silent "$f"; done; cd ..'
        write(iu,'(a)') 'for d in */; do d=${d%/};'//
     &    ' if [ -f $d/$d.cfg ]; then echo $d; fi; done > cases'
        close(iu)
        call tscmd(dir(1:lnblnk(dir)),'sh ../prep.sh',' ','prep.log',
     &    600,ios)
        open(iu,file=work(1:lnblnk(work))//dir(1:lnblnk(dir))//
     &    '/cases',status='OLD',iostat=ios)
  10    if(ios.eq.0.and.nc.lt.MC)then
          read(iu,'(a)',iostat=ios) c
          if(ios.eq.0)then
            nc=nc+1
            cases(nc)=c
            icase(nc)=is
          endif
          goto 10
        endif
        close(iu,iostat=ios)
 100  continue

C One job for each case: the simulation and, for the fabric cases, the
C hourly temperature, heating and cooling (mean of 4 values an hour, or
C the hourly values when they are saved so); their results are large.
      do 200 i=1,nc
        c=cases(i)
        lc=lnblnk(c)
        ps=part(icase(i))
        dir='ASHRAE140_'//ps
        fil=work(1:lnblnk(work))//dir(1:lnblnk(dir))//'/'//c(1:lc)//
     &    '/'//c(1:lc)//'.cfg'
        word='default'
        open(iu,file=fil,status='OLD',iostat=ios)
  20    if(ios.eq.0)then
          read(iu,'(a)',iostat=ios) line
          if(line(1:5).ne.'*set '.or.ios.ne.0)goto 20
          do 25 k=2,20
            call tsword(line,k,ver(1))
            if(ver(1).ne.' ')word=ver(1)
  25      continue
        endif
        close(iu,iostat=ios)
        call tsjob(njob,dir(1:lnblnk(dir))//'/'//c(1:lc),ju)
        write(ju,'(6a)') 'timeout 3600 bps -file ',c(1:lc),
     &    '.cfg -mode text -p ',word(1:lnblnk(word)),
     &    ' silent </dev/null >bps.log 2>&1'
        write(ju,'(5a)') 'rc=$?; [ $rc -eq 0 ] || { echo "',c(1:lc),
     &    ': bps exit $rc" >> "$W"bad;',
     &    ' tail -15 bps.log >> "$W"badlog; }'
        if(ps.eq.'fabric')then
          do 30 k=1,2
            write(ju,'(a,i1,3a)') 'cat > z',k,'.pif <<',q//'EOF',q
            ver(1)='    4    1'
            if(k.eq.2)ver(1)='    1    0'
            write(ju,'(a)') '*Performance information file',
     &        '1 z.dat #','ts d','  4 # style','*period',
     &        '    1    1    0','   31   12   24',ver(1)(1:10),
     &        '*filters','   0  -1   0 X','*metlist',
     &        '*data     1    1    0    0    1   -3    6    2',
     &        '*data     8    1    0    0    1   -3    6    2',
     &        '*data     9    1    0    0    1   -3    6    2',
     &        '*slab x','*glab z1','*end','# ---','EOF'
  30      continue
          write(ju,'(a)') 'for k in 1 2; do rm -f z.dat'
          write(ju,'(3a)') 'timeout 600 res -file ',c(1:lc),
     &      '.res -mode text -act recover silent -actf z$k.pif'//
     &      ' </dev/null >res.log 2>&1'
          write(ju,'(a)') 'n=$(grep -c "^ *[0-9][0-9]*\.[0-9]*,"'//
     &      ' z.dat); [ "$n" -eq 8759 ] && break;'//
     &      ' [ "$n" -eq 8760 ] && break; done'
          write(ju,'(3a)') 'rm -f ',c(1:lc),'.res'
        endif
        write(ju,'(3a)') 'echo ',c(1:lc),' >> "$W"done'
        close(ju)
 200  continue
      call tsjobs(njob,nc,nbad)

C Results of each case.
      do 300 i=1,nc
        c=cases(i)
        lc=lnblnk(c)
        ps=part(icase(i))
        fil=work(1:lnblnk(work))//'ASHRAE140_'//ps(1:lnblnk(ps))//
     &    '/'//c(1:lc)//'/'
        lf=lnblnk(fil)
        ier=0
        if(ps.eq.'fabric')then
          call tsfab(c,fil(1:lf)//'z.dat',ier)
        elseif(c(1:2).eq.'CE'.or.c(1:2).eq.'HE')then
          call tsequ(c,fil(1:lf)//'out.csv',ier)
        else
          call tsair(c,fil(1:lf)//'out.csv',ier)
        endif
        if(ier.ne.0)then
          nbad=nbad+1
          call tssay('FAIL '//c(1:lc)//': no results')
        endif
 300  continue
      fil=vld(1:lnblnk(vld))//'ASHRAE140_report/limits.txt'
      call tschk(fil(1:lnblnk(fil)),sel,'ASHRAE 140-2023',nbad)
      return
      end

C Annual heating and cooling (MWh) of a fabric case from hourly values. A
C missing hour takes the value of the hour before.
      subroutine tsfab(c,fil,ier)
      character*(*) c,fil
      common/FILEP/IFIL
      double precision x,t,h,k,vh(0:8759),vk(0:8759),sh,sk
      logical got(0:8759)
      integer iu,ios,i,n,ier
      character line*200

      ier=1
      n=0
      do 5 i=0,8759
        got(i)=.false.
  5   continue
      iu=IFIL+2
      open(iu,file=fil,status='OLD',iostat=ios)
      if(ios.ne.0)return
  10  read(iu,'(a)',iostat=ios) line
      if(ios.eq.0)then
        read(line,*,iostat=ios) x,t,h,k
        if(ios.eq.0)then
          i=int((x-1.0d0)*24.0d0-0.25d0)  ! middle or end of the hour
          if(i.ge.0.and.i.le.8759)then
            if(.not.got(i))n=n+1
            got(i)=.true.
            vh(i)=h
            vk(i)=-k
          endif
        endif
        goto 10
      endif
      close(iu)
      if(n.lt.8759)return
      sh=0.0d0
      sk=0.0d0
      do 20 i=0,8759
        if(.not.got(i))then
          j=i-1
          if(j.lt.0)j=8759
          vh(i)=vh(j)
          vk(i)=vk(j)
        endif
        sh=sh+vh(i)
        sk=sk+vk(i)
  20  continue
      call tsput(c,'heat',sh/1000.0d0)
      call tsput(c,'cool',sk/1000.0d0)
      ier=0
      return
      end

C Energy of an equipment case: CE annual electricity (kWh), HE January to
C March gas (GJ) and fans (kWh).
      subroutine tsequ(c,fil,ier)
      character*(*) c,fil
      character keys(3)*64
      double precision v(3)
      integer nrow,ier

      if(c(1:1).eq.'C')then
        keys(1)='energy input:cooling'
        keys(2)='circulation fans:fuel use:energy input'
        call tscsv(fil,2,keys,.true.,0,v,nrow,ier)
        if(ier.eq.0)call tsput(c,'total',(v(1)+v(2))*8.76d0)
      else
        keys(1)='energy input:heating'
        keys(2)='circulation fans:fuel use:energy input'
        keys(3)='furnace:fuel use:electricity:amount'
        call tscsv(fil,3,keys,.true.,0,v,nrow,ier)
        if(ier.eq.0)then
          call tsput(c,'input',v(1)*7776000.0d0/1.0d9)
          call tsput(c,'fans',(v(2)/3.6d6+v(3))*7776000.0d0)
        endif
      endif
      return
      end

C Coil loads (kW) of an air-side case, from the state of the air after
C each component in the last hour (60 steps).
      subroutine tsair(c,fil,ier)
      character*(*) c,fil
      integer MP
      parameter (MP=6)
      character keys(18)*64,n2(MP)*10,n3(MP)*10,p*10
      double precision v(18),t(MP),w(MP),m(MP),tsh,tot,sen
      integer nrow,ier,np,n

C Component after: mixing, heating coil, cooling coil, fan, reheat 1, 2.
      data n2/'mix box','heat coil','cool coil','sup fan',2*' '/
      data n3/'mix box','preheat','cool coil','sup fan','reheat1',
     &  'reheat2'/
      np=4
      if(c(3:3).ne.'2')np=6
      do 10 n=1,np
        p=n3(n)
        if(np.eq.4)p=n2(n)
        keys(3*n-2)='plant:'//p(1:lnblnk(p))//
     &    ':node 1:temperature (oC)'
        keys(3*n-1)='plant:'//p(1:lnblnk(p))//
     &    ':node 1:moisture flow (kg/s)'
        keys(3*n)='plant:'//p(1:lnblnk(p))//':node 1:air flow (kg/s)'
  10  continue
      call tscsv(fil,3*np,keys,.false.,60,v,nrow,ier)
      if(ier.ne.0)return
      do 20 n=1,np
        t(n)=v(3*n-2)
        m(n)=v(3*n)
        w(n)=v(3*n-1)/max(m(n),1.0d-9)
  20  continue
      call tsput(c,'heat',m(1)*(tsh(t(2),w(2))-tsh(t(1),w(2))))
      tot=m(3)*(tsh(t(2),w(2))-tsh(t(3),w(3)))
      sen=m(3)*(tsh(t(2),w(2))-tsh(t(3),w(2)))
      call tsput(c,'total',tot)
      call tsput(c,'sensible',sen)
      if(np.eq.6)then
        call tsput(c,'reheat1',m(5)*(tsh(t(5),w(5))-tsh(t(4),w(5))))
        call tsput(c,'reheat2',m(6)*(tsh(t(6),w(6))-tsh(t(4),w(6))))
      endif
      return
      end

C Enthalpy of moist air, kJ/kg of dry air (t in C, w in kg/kg).
      double precision function tsh(t,w)
      double precision t,w
      tsh=1.006d0*t+w*(2501.0d0+1.86d0*t)
      return
      end

C ************** TSTM33 ***************
C CIBSE TM33 tests; sel: names of the tests. Reference values: limits.txt.
      subroutine tstm33(sel)
      integer lnblnk  ! function definition
      character*(*) sel
      common/tstrun/work,vld,tbin,trep
      character work*72,vld*96,tbin*72,trep*72
      integer MT
      parameter (MT=12)
      character t(MT)*4,line*400,fil*144
      logical found
      double precision x
      integer i,ios,nbad,l
      data t/'G1A','G1B','G2','G3.1','G3.2','G4','G5','G6','G7','G8',
     &  'G9','G10'/

      call tsval('C',' ',x,found)
      call tssay(' ')
      call tssay('CIBSE TM33')
      nbad=0
      do 10 i=1,MT
        l=lnblnk(t(i))
        if(index(sel,' '//t(i)(1:l)//' ').eq.0)goto 10
        call usrmsg('Running the tests, please wait.',
     &    'CIBSE TM33 '//t(i),'-')
        write(line,'(5a)') 'cp -r ''',vld(1:lnblnk(vld)),
     &    'CIBSE_TM33/',t(i)(1:l),''' .'
        call tscmd('.',line(1:lnblnk(line)),' ','cp.log',300,ios)
        ier=0
        if(i.eq.1)call tsg1a(ier)
        if(i.eq.2)call tsg1b(ier)
        if(i.eq.3)call tsg2(ier)
        if(i.eq.4)call tsg31(ier)
        if(i.eq.5)call tsg32(ier)
        if(i.eq.6)call tsg4(ier)
        if(i.eq.7)call tsg5(ier)
        if(i.eq.8)call tsg6(ier)
        if(i.eq.9)call tsg7(ier)
        if(i.eq.10)call tsg8(ier)
        if(i.eq.11)call tsg9(ier)
        if(i.eq.12)call tsg10(ier)
        if(ier.ne.0)then
          nbad=nbad+1
          write(line,'(3a,i4)') 'FAIL ',t(i),': exit status',ier
          call tssay(line)
        endif
  10  continue
      fil=vld(1:lnblnk(vld))//'CIBSE_TM33/limits.txt'
      call tschk(fil(1:lnblnk(fil)),sel,'CIBSE TM33',nbad)
      return
      end

C Open a file of the work folder on unit iu (iu=0: not found).
      subroutine tsfile(fil,iu)
      integer lnblnk  ! function definition
      character*(*) fil
      integer iu,ios
      common/tstrun/work,vld,tbin,trep
      character work*72,vld*96,tbin*72,trep*72
      common/FILEP/IFIL
      iu=IFIL+2
      open(iu,file=work(1:lnblnk(work))//fil,status='OLD',iostat=ios)
      if(ios.ne.0)iu=0
      return
      end

C Simulation, or results analysis with the keys given (output: out.txt).
      subroutine tsbps(dir,cfg,preset,ier)
      character*(*) dir,cfg,preset
      integer ier,i
      call tscmd(dir,'bps -file '//cfg//' -mode text -p '//preset//
     &  ' silent',' ','bps.log',3600,i)
      if(i.ne.0)ier=i
      return
      end
      subroutine tsres(dir,args,keys)
      character*(*) dir,args,keys
      integer i
      call tscmd(dir,'res -mode text'//args,keys,'out.txt',900,i)
      return
      end

C G1A: properties of the materials in the model contents report.
      subroutine tsg1a(ier)
      integer MM
      parameter (MM=14)
      character name(MM)*32,line*400,w*24
      double precision v(3)
      integer ier,iu,ios,i,k
      data name/'Outer_brick_CIBSE_GuideA',
     &  'cast_concrete_CIBSE_GuideA','Medium_weight_concrete_BS_EN1745',
     &  'Medium_no2_weight_concrete_BS_EN','Mineral_fibre_CIBSE_GuideA',
     &  'Expanded_polysterene_CIBSE_Guide',
     &  'Plywood_sheathing_CIBSE_GuideA','Timber_board_BS_EN1745',
     &  'Timber_no2_board_BS_EN1745','Asbestos_cement_iSBEM',
     &  'Brick_inner_leaf_iSBEM','Carpet_iSBEM','EPS_insul_50mm_iSBEM',
     &  'Sandstone_iSBEM'/

      call tscmd('G1A','mkdir -p doc',' ','/dev/null',60,ios)
      call tscmd('G1A/cfg','prj -file test_G1A.cfg -mode text -act QA',
     &  ' ','qa.log',900,ios)
      call tsfile('G1A/doc/test_G1A.contents',iu)
      if(iu.eq.0)then
        ier=ios
        return
      endif
  10  read(iu,'(a)',iostat=ios) line
      if(ios.eq.0)then
        do 20 i=1,MM
          if(index(line,' '//name(i)(1:lnblnk(name(i)))).eq.0)goto 20
          do 30 k=1,3
            call tsword(line,k+2,w)
            read(w,*,iostat=ios) v(k)
            if(ios.ne.0)goto 10
  30      continue
          call tsput(name(i),'k',v(1))
          call tsput(name(i),'rho',v(2))
          call tsput(name(i),'cp',v(3))
  20    continue
        goto 10
      endif
      close(iu)
      return
      end

C G1B: values and monthly means of the weather files.
      subroutine tsg1b(ier)
      character city(3)*12,line*200,name*24
      double precision v(6),s(3)
      integer ier,iu,ios,i,n,id,im,ih,ns(3)
      data city/'London','Manchester','Edinburgh'/

      do 100 i=1,3
        call tsfile('G1B/TM-33_'//city(i)(1:lnblnk(city(i)))//
     &    '_deprecated.a',iu)
        if(iu.eq.0)then
          ier=1
          return
        endif
        do 5 k=1,3
          s(k)=0.0d0
          ns(k)=0
  5     continue
        im=0
  10    read(iu,'(a)',iostat=ios) line
        if(ios.eq.0)then
          call tsnum(line,v,6,n)
          if(line(1:5).eq.'* day'.and.n.ge.2)then
            id=nint(v(1))
            im=nint(v(2))
            ih=0
          elseif(im.gt.0.and.n.eq.6)then
            ih=ih+1
            if(im.eq.2)call tsadd(v(1)/10.0d0,s(1),ns(1))
            if(im.eq.11)call tsadd(v(4)/10.0d0,s(2),ns(2))
            if(im.eq.7)call tsadd(v(3),s(3),ns(3))
            if((id.eq.6.and.im.eq.1.and.ih.eq.10).or.
     &         (id.eq.15.and.im.eq.7.and.ih.eq.14))then
              write(name,'(3(a,i2.2),a)') '_',id,'/',im,'_',ih,'h'
              call tsput(city(i),'T'//name,v(1)/10.0d0)
              call tsput(city(i),'G'//name,v(3))
              call tsput(city(i),'W'//name,v(4)/10.0d0)
            endif
          endif
          goto 10
        endif
        close(iu)
        call tsput(city(i),'T_month02',s(1)/max(ns(1),1))
        call tsput(city(i),'W_month11',s(2)/max(ns(2),1))
        call tsput(city(i),'G_month07',s(3)/max(ns(3),1))
 100  continue
      return
      end
      subroutine tsadd(x,s,n)
      double precision x,s
      integer n
      s=s+x
      n=n+1
      return
      end

C G2: solar position in the solar trace of bps.
      subroutine tsg2(ier)
      integer lnblnk  ! function definition
      character city(3)*6,date(4)*5,name*12,dm*6,line*200
      integer ier,iu,ios,i,j,n,iday(4),ihr(4)
      double precision v(5)
      character dms(4)*6
      data city/'london','man','edin'/
      data date/'dec22','feb27','jun21','oct20'/
      data dms/'22 12','27 2','21 6','20 10'/
      data iday/356,58,172,293/,ihr/12,15,12,10/

      do 100 j=1,4
        do 100 i=1,3
          name=city(i)(1:lnblnk(city(i)))//'_'//date(j)
          ln=lnblnk(name)
          dm=dms(j)
          ld=lnblnk(dm)
          call tscmd('G2/cfg','bps -file bld_simple_'//name(1:ln)//
     &      '.cfg -mode text','|t|a|-|y|l|-|1|48|b|tr_'//name(1:ln)//
     &      '.txt|c|g2t.res|'//dm(1:ld)//'|'//dm(1:ld)//
     &      '|1|1|s|y|y|||||-|-|-|-|','bps.log',300,ios)
          call tsfile('G2/cfg/tr_'//name(1:ln)//'.txt',iu)
          if(iu.eq.0)then
            ier=1
            goto 100
          endif
  10      read(iu,'(a)',iostat=ios) line
          if(ios.eq.0)then
            if(index(line,'Mean time').eq.0)goto 10
            call tsnum(line,v,5,n)
            if(n.lt.5.or.nint(v(1)).ne.iday(j).or.
     &         abs(v(2)-ihr(j)).gt.0.001d0)goto 10
            call tsput(name,'altitude',v(4))
            call tsput(name,'azimuth',v(5))
          endif
          close(iu)
 100  continue
      return
      end

C G3.1: U-values in the model contents report.
      subroutine tsg31(ier)
      character name(8)*24,line*400
      double precision v(6)
      logical ok
      integer ier,iu,ios,i,n,icol(8)
      data name/'external_wall','internal_wall_1','internal_wall_2',
     &  'floor_heat_flow_up','ceiling_heat_flow_down',
     &  'roof_heat_flow_up','window_1','window_2'/
      data icol/1,4,4,2,3,2,1,1/

      call tscmd('G3.1','mkdir -p doc',' ','/dev/null',60,ios)
      call tscmd('G3.1/cfg','prj -file testG3_1.cfg -mode text -act QA',
     &  ' ','qa.log',900,ios)
      call tsfile('G3.1/doc/testG3_1.contents',iu)
      if(iu.eq.0)then
        ier=ios
        return
      endif
      i=0
  10  read(iu,'(a)',iostat=ios) line
      if(ios.eq.0.and.i.lt.8)then
        if(index(line,'ISO 6946 U values').gt.0)then
          i=i+1
          call tsnum(line(index(line,'=')+1:),v,6,n)
          if(n.ge.icol(i))call tsval('P',name(i),v(icol(i)),ok)
        endif
        goto 10
      endif
      close(iu)
      return
      end

C G3.2: temperatures of 4 zones after 2 to 120 hours (4 values an hour).
      subroutine tsg32(ier)
      character line*200,name*12
      double precision v(5),last(4)
      logical tsrow,found
      integer ier,iu,ios,i,k,n,nr,ih(5)
      data ih/2,6,12,24,120/

      call tsbps('G3.2/cfg','test_G3_2.cfg','default',ier)
      call tsres('G3.2/cfg',' -file test_G3_2.res',
     &  '|c|g|b|a|-|!||-|-|-|-|')
      call tsfile('G3.2/cfg/out.txt',iu)
      if(iu.eq.0)return
      nr=-1
  10  read(iu,'(a)',iostat=ios) line
      if(ios.eq.0)then
        if(.not.tsrow(line))goto 10
        call tsnum(line,v,5,n)
        if(n.lt.5)goto 10
        nr=nr+1
        do 20 i=1,4
          last(i)=v(i+1)
          do 20 k=1,4
            if(nr.eq.4*ih(k))then
              write(name,'(a,i1,a,i3.3,a)') 'test_',i,':',ih(k),'h'
              call tsval('P',name,last(i),found)
            endif
  20    continue
        goto 10
      endif
      close(iu)
      if(nr.lt.0)return
      do 30 i=1,4
        write(name,'(a,i1,a)') 'test_',i,':120h'
        call tsval('P',name,last(i),found)
  30  continue
      return
      end

C G4: shaded fraction (direct) of the window in July, at full hours.
      subroutine tsg4(ier)
      character line*200,z*6,name*12
      double precision v(3),x
      logical in,found
      integer ier,iu,ios,i,n,ih

      do 100 i=1,6
        write(z,'(a,i1)') 'test_',i
        call tscmd('G4/cfg','ish -mode text -file TM33_g4.cfg -zone '//
     &    z//' -act update_silent',' ','ish.log',900,ios)
        if(ios.ne.0)ier=ios
        call tscmd('G4/cfg','ish -mode text -file TM33_g4.cfg -zone '//
     &    z,'|h|7|y|y|y|y|y|y|y|y|y|y|y|y|-|-|-|','out.txt',300,ios)
        call tsfile('G4/cfg/out.txt',iu)
        if(iu.eq.0)goto 100
        in=.false.
  10    read(iu,'(a)',iostat=ios) line
        if(ios.eq.0)then
          if(index(line,'Surface ').gt.0.and.
     &       (index(line,'(test)').gt.0.or.index(line,'(window)').gt.0)
     &      )then
            in=.true.
          elseif(in.and.index(line,'Averages').gt.0)then
            goto 90
          elseif(in.and.index(line,':00 ').gt.0)then
            call tsnum(line,v,3,n)
            ih=nint(v(1))
            x=-1.0d0
            if(index(line,'shaded').gt.0.and.
     &         (index(line,'fully').gt.0.or.index(line,'Fully').gt.0)
     &        )then
              x=1.0d0
            elseif(index(line,'%').gt.0.and.n.ge.3)then
              x=v(3)/100.0d0
            endif
            if(x.ge.0.0d0)then
              write(name,'(2a,i2.2,a)') z,':',ih,'h'
              call tsval('P',name,x,found)
            endif
          endif
          goto 10
        endif
  90    close(iu)
 100  continue
      return
      end

C G5: g-values from the constructions database menu. Keys: construction
C and its panes, outside first. The menu takes the key only once a run.
      subroutine tsg5(ier)
      integer lnblnk  ! function definition
      character panes(5)*3,keys*120,line*200,name*24
      double precision v(2)
      logical found
      integer ier,iu,ios,i,k,n,l
      data panes/'bb','bc','dc','eb','bbb'/

      do 100 i=1,10
        keys='b|e|a|#|'//char(ichar('a')+i)//'|-|'
        do 10 k=1,3
          if(panes(mod(i-1,5)+1)(k:k).ne.' ')
     &      keys(lnblnk(keys)+1:)=panes(mod(i-1,5)+1)(k:k)//'|-|'
  10    continue
        keys(lnblnk(keys)+1:)='-|-|-|-|-|'
        l=lnblnk(keys)
        call tscmd('G5/cfg','prj -file G5.cfg -mode text',keys(1:l),
     &    'out.txt',300,ios)
        call tsfile('G5/cfg/out.txt',iu)
        if(iu.eq.0)goto 100
  20    read(iu,'(a)',iostat=ios) line
        if(ios.eq.0)then
          l=index(line,'G-value is')
          if(l.eq.0)goto 20
          call tsnum(line(l+10:),v,2,n)
          write(name,'(a,i2.2)') 'glazing_system_',i
          if(n.gt.0)call tsval('P',name,v(1),found)
        endif
        close(iu)
 100  continue
      return
      end

C G6: steady state at 09h30 of a room. Fabric loss = heating less loss by
C infiltration.
      subroutine tsg6(ier)
      character c(4)*2,line*200,name*12
      double precision v(10)
      logical tsrow
      integer ier,iu,ios,i,k,n,ip
      data c/'A1','A2','B1','B2'/

      do 100 i=1,4
        call tsbps('G6/cfg','G6_'//c(i)//'.cfg','default',ier)
        do 50 ip=1,2
          if(ip.eq.1)call tsres('G6/cfg',' ',
     &      'libb|c|g|"|b|b|i|a|-|*|-|h|a|f|a|!||-|-|-|-|')
          if(ip.eq.2)call tsres('G6/cfg',' ',
     &      'libb|c|g|b|a|-|!||-|-|-|-|')
          call tsfile('G6/cfg/out.txt',iu)
          if(iu.eq.0)goto 50
  10      read(iu,'(a)',iostat=ios) line
          if(ios.eq.0)then
            if(.not.tsrow(line).or.index(line,'09h30').eq.0)goto 10
            call tsnum(line,v,10,n)
            if(ip.eq.2.and.n.ge.2)then
              call tsput(c(i),'air',v(2))
            elseif(n.ge.10)then
              do 20 k=1,7
                write(name,'(a,i1)') 'surface_',k
                call tsput(c(i),name,v(k+1))
  20          continue
              call tsput(c(i),'total',v(9))
              call tsput(c(i),'infiltration',-v(10))
              call tsput(c(i),'fabric',v(9)+v(10))
            endif
          endif
          close(iu)
  50    continue
 100  continue
      return
      end

C G7: annual heating and cooling, zones a and b of each of 4 cases.
      subroutine tsg7(ier)
      character c(4)*8,line*200,w*24
      double precision h(4),q(4),x,y
      integer ier,iu,ios,i
      data c/'conH_glA','conH_glB','conL_glA','conL_glB'/

      do 5 i=1,4
        h(i)=0.0d0
        q(i)=0.0d0
  5   continue
      call tsbps('G7/cfg','test_G7ptnhc_lay.cfg','annual',ier)
      call tsres('G7/cfg',' -file test_G7ptnhc_lay.res','|d|f||-|-|')
      call tsfile('G7/cfg/out.txt',iu)
      if(iu.eq.0)return
  10  read(iu,'(a)',iostat=ios) line
      if(ios.eq.0)then
        call tsword(line,2,w)
        if(w(1:2).ne.'T7'.or.w(4:4).ne.'_')goto 10
        do 20 i=1,4
          if(w(5:).ne.c(i))goto 20
          call tsword(line,3,w)
          read(w,*,iostat=ios) x
          if(ios.ne.0)goto 10
          call tsword(line,6,w)
          read(w,*,iostat=ios) y
          if(ios.ne.0)goto 10
          h(i)=h(i)+x
          q(i)=q(i)-y
          goto 10
  20    continue
        goto 10
      endif
      close(iu)
      do 30 i=1,4
        call tsput(c(i),'heating',h(i))
        call tsput(c(i),'cooling',q(i))
  30  continue
      return
      end

C G8: hours above 27 to 35 C, mean of zones a and b of each of 4 cases.
      subroutine tsg8(ier)
      character c(4)*8,line*200,w*24,t*2
      double precision h(4),x
      integer ier,iu,ios,i,it,n(4)
      data c/'conH_glA','conH_glB','conL_glA','conL_glB'/

      call tsbps('G8/cfg','test_G8ptnhc_lay.cfg','annual',ier)
      do 100 it=27,35
        do 5 i=1,4
          h(i)=0.0d0
          n(i)=0
  5     continue
        write(t,'(i2)') it
        call tsres('G8/cfg',' -file test_G7ptnhc_lay.res',
     &    '|d|c|b|e|-|'//t//'|-|-|-|-|-|')
        call tsfile('G8/cfg/out.txt',iu)
        if(iu.eq.0)goto 100
  10    read(iu,'(a)',iostat=ios) line
        if(ios.eq.0)then
          call tsword(line,1,w)
          if(w(1:1).ne.'T'.or.w(4:4).ne.'_')goto 10
          do 20 i=1,4
            if(w(5:).ne.c(i).or.n(i).ge.2)goto 20
            call tsword(line,7,w)
            read(w,*,iostat=ios) x
            if(ios.ne.0)goto 10
            h(i)=h(i)+x
            n(i)=n(i)+1
            goto 10
  20      continue
          goto 10
        endif
        close(iu)
        do 30 i=1,4
          if(n(i).eq.2)call tsput(c(i),'above_'//t//'C',h(i)/2.0d0)
  30    continue
 100  continue
      return
      end

C G9: air flows (l/s), 4 tests of 6 hours each.
      subroutine tsg9(ier)
      character c(10)*2,line*200,name*8
      double precision v(11),s(10,4)
      logical tsrow
      integer ier,iu,ios,i,k,n,nr
      data c/'B1','B2','D1','B6','R1','B3','B4','D2','R2','B5'/

      do 5 i=1,10
        do 5 k=1,4
          s(i,k)=0.0d0
  5   continue
      call tsbps('G9/cfg','CIBSE_flow.cfg','default',ier)
      call tsres('G9/cfg',' -file CIBSE_flow.res',
     &  '|c|i||j|b|a|*|-|!||-|-|-|-|')
      call tsfile('G9/cfg/out.txt',iu)
      if(iu.eq.0)return
      nr=0
  10  read(iu,'(a)',iostat=ios) line
      if(ios.eq.0)then
        if(.not.tsrow(line))goto 10
        call tsnum(line,v,11,n)
        if(n.lt.11)goto 10
        k=nr/6+1
        nr=nr+1
        if(k.gt.4)goto 10
        do 20 i=1,10
          s(i,k)=s(i,k)+v(i+1)/6.0d0
  20    continue
        goto 10
      endif
      close(iu)
      if(nr.ne.24)return
      do 30 i=1,10
        do 30 k=1,4
          write(name,'(a,i1)') 'test_',k
          call tsput(c(i),name,s(i,k))
  30  continue
      return
      end

C G10: energy (kWh) of three air handling units, from the plant results
C listed by res (power in W at each step, nsph steps an hour).
      subroutine tsg10(ier)
      double precision s(8)
      integer ier

      call tsbps('G10/cfg','G10-1.cfg','default',ier)
      call tsres('G10/cfg',' -file libb-G1',
     &  '|e|libp-G1|a|a|-|a|d|-|a|f|-|a|e|-|h|a|-|a|-|h|b|-|a|-|h|c|'//
     &  '-|c|-|*|>|test-G1.dat|none|^|b|!|>|-|-|')
      call tscol('G10/cfg/test-G1.dat',1800,s,ios)
      if(ios.eq.0)then
        call tsput('AHU1','heating',s(7))
        call tsput('AHU1','cooling',-s(6))
        call tsput('AHU1','fans',s(8))
      endif
      call tsbps('G10/cfg','G10-2.cfg','test',ier)
      call tsres('G10/cfg',' -file libb-G2',
     &  '|e|libp-G2|h|g|-|a|-|h|d|-|a|-|h|e|-|a|-|h|c|-|a|-|a|j|-|a|'//
     &  'k|-|*|>|test-G2.dat||!|>|-|-|')
      call tscol('G10/cfg/test-G2.dat',1800,s,ios)
      if(ios.eq.0)then
        call tsput('AHU2','heating',s(3))
        call tsput('AHU2','cooling',-s(5))
        call tsput('AHU2','fans',-s(4)-s(2))
      endif
      call tsbps('G10/cfg','G10-3.cfg','win',ier)
      call tsres('G10/cfg',' -file G10-3.res',
     &  '|e|G10-3.plr|h|a|-|a|-|h|c|-|b|-|h|b|-|a|-|h|d|-|a|-|a|b|-|'//
     &  'c|e|-|*|>|test-G3.dat|none|^|c|!|>|-|-|')
      call tscol('G10/cfg/test-G3.dat',450,s,ios)
      if(ios.eq.0)then
        call tsput('AHU3','heating',s(2))
        call tsput('AHU3','fans',-s(4)-s(5))
        call tsput('AHU3','humidifier',s(3))
      endif
      return
      end

C kWh of columns 2 to 8 of a listing with a heading of 4 lines.
      subroutine tscol(fil,nsph,s,ier)
      character*(*) fil
      integer nsph,ier,iu,ios,i,k,nl
      double precision s(8),x
      character line*400,w*24
      do 5 k=1,8
        s(k)=0.0d0
  5   continue
      ier=1
      call tsfile(fil,iu)
      if(iu.eq.0)return
      nl=0
  10  read(iu,'(a)',iostat=ios) line
      if(ios.eq.0)then
        nl=nl+1
        if(nl.le.4)goto 10
  15    i=index(line,char(9))  ! tabs separate the columns of AHU3
        if(i.gt.0)then
          line(i:i)=' '
          goto 15
        endif
        do 20 k=2,8
          call tsword(line,k,w)
          if(w.eq.' ')goto 10
          read(w,*,iostat=ios) x
          if(ios.eq.0)s(k)=s(k)+x/nsph/1000.0d0
  20    continue
        goto 10
      endif
      close(iu)
      if(nl.gt.4)ier=0
      return
      end

C ************** TSCEN ***************
C CEN tests of the list of standards (its groups with CEN or EN in the
C name). The word "known" after the values of a metric marks a result
C that is outside its range for a known reason.
      subroutine tscen
      integer lnblnk  ! function definition
      common/tstrun/work,vld,tbin,trep
      character work*72,vld*96,tbin*72,trep*72
      common/vldlst/vldlbl,vldfl
      character vldlbl*20,vldfl*96
      common/FILEP/IFIL
      common/exporttgi/ixopen,ixloc,ixunit
      character group(15)*42,line*200,msg*100,res*4,fil*80,lst*72
      integer iu,ios,i,ng,nin,nout,nknown,iflg,irpt

      call tssay(' ')
      call tssay('CEN standards')
      call usrmsg('Running the tests, please wait.',' ','-')
      iu=IFIL+2

C The installed models cannot be changed by most users: test a copy, with
C a list of the models that has its folders and short names of the cfg.
      call tscmd('.','cp -r '''//vld(1:lnblnk(vld))//'CEN'' .',' ',
     &  'cp.log',300,ios)
      call tscmd('.','sed -e ''/^.cfg/s|/.*/||'' -e ''/^.root/s|/.*'//
     &  '/validation/|'//work(1:lnblnk(work))//'|'' '''//
     &  vld(1:lnblnk(vld))//'stds_list''',' ','stds_list',60,ios)
      lst=work(1:lnblnk(work))//'stds_list'
      ng=0
      open(iu,file=lst,status='OLD',iostat=ios)
  10  if(ios.eq.0)then
        read(iu,'(a)',iostat=ios) line
        if(line(1:6).eq.'*group'.and.index(line,'EN').gt.0.and.
     &     ios.eq.0.and.ng.lt.15)then
          ng=ng+1
          group(ng)=adjustl(line(8:))
        endif
        goto 10
      endif
      close(iu,iostat=ios)

      fil=work(1:lnblnk(work))//'cen.txt'
      open(ixunit,file=fil,status='REPLACE',iostat=ios)
      irpt=-1
      do 20 i=1,ng
        iflg=1
        if(i.eq.ng)iflg=-1
        call RUNSTD(lst,group(i),iflg,irpt)
  20  continue

C Copy the report and count the results.
      nin=0
      nout=0
      nknown=0
      open(iu,file=fil,status='OLD',iostat=ios)
  30  if(ios.eq.0)then
        read(iu,'(a)',iostat=ios) line
        if(ios.eq.0)then
          call tssay(line)
          if(index(line,' inside ').gt.0)nin=nin+1
          if(index(line,' outside ').gt.0)then
            nout=nout+1
            if(index(line,' known').gt.0)nknown=nknown+1
          endif
        endif
        goto 30
      endif
      close(iu,iostat=ios)
      res='PASS'
      if(nin.eq.0.or.nout.gt.nknown)res='FAIL'
      write(msg,'(2a,i4,a,i4,a,i3,a)') res,' CEN standards: ',nin,
     &  ' of',nin+nout,' results in range,',nknown,' known outside'
      call tssum(msg)
      return
      end

C ************** TSEXEM ***************
C Simulate one day of each exemplar (its first preset). Models without a
C preset are skipped. quick: only 4 models.
      subroutine tsexem(quick)
      integer lnblnk  ! function definition
      logical quick
      common/tstrun/work,vld,tbin,trep
      character work*72,vld*96,tbin*72,trep*72
      common/deflt4/dinstpath
      character dinstpath*60
      common/FILEP/IFIL
      integer MX
      parameter (MX=200)
      character cfg(MX)*96,qcfg(4)*48,line*200,msg*100,res*4
      logical done(MX)
      integer nx,i,j,l,iu,ju,ios,njob,nbad,nok,nskip
      data qcfg/'basic/cfg/bld_basic.cfg',
     &  'cellular_various/cfg/cellular_natv.cfg',
     &  'cellular_various/cfg/cellular_pv.cfg',
     &  'simple/cfg/bld_simple.cfg'/

      call tssay(' ')
      call tssay('Exemplars, one day each')
      call usrmsg('Running the tests, please wait.',' ','-')
      iu=IFIL+2
      nx=0
      if(quick)then
        nx=4
        do 5 i=1,4
          cfg(i)=qcfg(i)
  5     continue
      else
        open(iu,file=dinstpath(1:lnblnk(dinstpath))//
     &    '/training/exemplars',status='OLD',iostat=ios)
  10    if(ios.eq.0.and.nx.lt.MX)then
          read(iu,'(a)',iostat=ios) line
          l=index(line,'/training/')
          if(ios.eq.0.and.line(1:4).eq.'*cfg'.and.l.gt.0)then
            do 15 i=1,nx
              if(cfg(i).eq.line(l+10:))goto 10
  15        continue
            nx=nx+1
            cfg(nx)=line(l+10:)
          endif
          goto 10
        endif
        close(iu,iostat=ios)
      endif

C Copy of the models and the script that runs one of them.
      call tscmd('.','cp -r '''//dinstpath(1:lnblnk(dinstpath))//
     &  '/training'' .',' ','cp.log',900,ios)
      open(iu,file=work(1:lnblnk(work))//'exem.sh',status='REPLACE',
     &  iostat=ios)
      write(iu,'(a)') 'command -v timeout >/dev/null ||'//
     &  ' timeout() { shift; "$@"; }','W=$1; f=$2; d=$(dirname "$f")',
     &  'b=$(basename "$f"); cd "$W"training/"$d" || exit 1',
     &  'n=$(awk ''$1=="*set"{print $11; exit}'' "$b")',
     &  'if [ -z "$n" ]; then echo "$f" >> "$W"skipped',
     &  ' echo "$f" >> "$W"done; exit; fi'
      write(iu,'(a)')
     &  'awk ''$1=="*set" && !d {$9=$7; $10=$8; d=1} {print}'''//
     &  ' "$b" > "$b.tmp" && mv "$b.tmp" "$b"',
     &  'timeout 600 bps -mode text -file "$b" -p "$n" silent'//
     &  ' </dev/null > "$b.log" 2>&1',
     &  'rc=$?; if [ $rc -eq 0 ]; then echo "$f" >> "$W"okay; else',
     &  ' [ $rc -eq 124 ] && w="time limit" || w="exit $rc"',
     &  ' echo "$f ($w)" >> "$W"bad',
     &  ' { echo "$f"; tail -15 "$b.log"; } >> "$W"badlog; fi',
     &  'echo "$f" >> "$W"done'
      close(iu,iostat=ios)

C One job for each model folder: its models may share files.
      njob=0
      do 20 i=1,nx
        done(i)=.false.
  20  continue
      do 40 i=1,nx
        if(done(i))goto 40
        l=index(cfg(i),'/')
        call tsjob(njob,'.',ju)
        do 30 j=i,nx
          if(done(j).or.cfg(j)(1:l).ne.cfg(i)(1:l))goto 30
          done(j)=.true.
          write(ju,'(3a)') 'sh exem.sh "$W" ''',
     &      cfg(j)(1:lnblnk(cfg(j))),''''
  30    continue
        close(ju)
  40  continue
      call tsjobs(njob,nx,nbad)

      call tsline('okay',.false.,nok)
      call tsline('skipped',.true.,nskip)
      res='PASS'
      if(nbad.gt.0.or.nok+nskip.ne.nx.or.nok.eq.0)res='FAIL'
      write(msg,'(2a,i4,a,i4,a,i3,a)') res,' Exemplars: ',nok,' of',
     &  nx-nskip,' ran one day,',nskip,' skipped (no preset)'
      call tssum(msg)
      return
      end

C Count the lines of a file of the work folder and list them if asked.
      subroutine tsline(fil,list,n)
      character*(*) fil
      logical list
      integer n,iu,ios
      character line*200
      n=0
      call tsfile(fil,iu)
      if(iu.eq.0)return
  10  read(iu,'(a)',iostat=ios) line
      if(ios.eq.0)then
        n=n+1
        if(list)call tssay('Skipped, no preset: '//line)
        goto 10
      endif
      close(iu)
      return
      end

/* Adapted from input/Adult/adult.sas (MrOoijer/Replicatie).
   Original reads the full NHANES III Household Adult Data File via a
   hardcoded local FILENAME (D:\Questionnaire\DAT\ADULT.DAT, LRECL=3348)
   and defines LENGTH/FORMAT/INPUT/LABEL for the entire ~1200-variable
   record. This bundle keeps the LENGTH/FORMAT/INPUT/LABEL statements for
   the first block of variables (SEQN through DMPPIR - the demographic
   fields the repo's own convert/004_select_data.R pulls out as
   id/race/sex/age/weight) byte-for-byte as authored, replaces the
   FILENAME/INFILE-from-disk with a small inline DATALINES extract of
   the same fixed-width column layout (so the bundle is self-contained
   and needs no uploaded data file), and adds a PROC FREQ / PROC MEANS
   pass mirroring what 004_select_data.R does with HSSEX, HSAGEIR and
   DMPPIR downstream. */

DATA WORK;
  INFILE DATALINES MISSOVER;

  LENGTH
    SEQN      7
    DMPFSEQ   5
    DMPSTAT   3
    DMARETHN  3
    DMARACER  3
    DMAETHNR  3
    HSSEX     3
    HSDOIMO   3
    HSAGEIR   3
    HSAGEU    3
    HSAITMOR  4
    HSFSIZER  3
    HSHSIZER  3
    DMPCNTYR  3
    DMPFIPSR  3
    DMPMETRO  3
    DMPCREGN  3
    DMPPIR    8
  ;

  FORMAT
    DMPPIR   Z6.3
  ;

  INPUT
    SEQN     1-5
    DMPFSEQ  6-10
    DMPSTAT  11
    DMARETHN 12
    DMARACER 13
    DMAETHNR 14
    HSSEX    15
    HSDOIMO  16-17
    HSAGEIR  18-19
    HSAGEU   20
    HSAITMOR 21-24
    HSFSIZER 25-26
    HSHSIZER 27-28
    DMPCNTYR 29-31
    DMPFIPSR 32-33
    DMPMETRO 34
    DMPCREGN 35
    DMPPIR   36-41
  ;

  LABEL
    SEQN     = "Sequence number"
    DMPFSEQ  = "Family sequence number"
    DMPSTAT  = "Examination/interview status"
    DMARETHN = "Race-ethnicity"
    DMARACER = "Race"
    DMAETHNR = "Ethnicity"
    HSSEX    = "Sex"
    HSDOIMO  = "Date of screener: month"
    HSAGEIR  = "Age at interview (screener) - qty"
    HSAGEU   = "Age at interview (screener) - unit"
    HSAITMOR = "Age in months at interview (screener)"
    HSFSIZER = "Family size (persons in family)"
    HSHSIZER = "Household size (persons in dwelling)"
    DMPCNTYR = "County code"
    DMPFIPSR = "FIPS code for State"
    DMPMETRO = "Rural/urban code based on USDA code"
    DMPCREGN = "Census region, weighting(Texas in south)"
    DMPPIR   = "Poverty Income Ratio (unimputed income)"
  ;
DATALINES;
00001000011111101351042003030010111001500
00002000021221202421050402020010111002300
00003000031111103281033604050020222000800
00004000041332201511061201010020212003100
00005000051111204191022805060030323001200
;
RUN;

/* Mirrors the repo's own convert/004_select_data.R, which pulls SEQN,
   DMARETHN/DMARACER/DMAETHNR (race), HSSEX (sex) and HSAGEIR (age) out
   of this same file to build its analysis frame. */
PROC FREQ DATA=WORK;
  TABLES HSSEX DMARETHN;
RUN;

PROC MEANS DATA=WORK N MEAN MIN MAX;
  VAR HSAGEIR DMPPIR;
RUN;

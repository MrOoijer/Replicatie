/* Adapted from input/Youth/youth.sas (MrOoijer/Replicatie).
   Original reads the full NHANES III Household Youth Data File via a
   hardcoded local FILENAME (D:\Questionnaire\DAT\YOUTH.DAT, LRECL=2103)
   and defines LENGTH/FORMAT/INPUT/LABEL for the entire record. This
   bundle keeps the LENGTH/INPUT/LABEL statements for the demographic
   block (SEQN..DMPPIR, columns 1-41) plus HFA8R/HFA12 (columns
   1177-1180) byte-for-byte as authored - those two are exactly the
   fields run_all.R's own comment calls out ("education
   table(youth_df$HFA8R)" / "maritial status table(adult_df$HFA12)").
   The columns are wide apart because that's the real NHANES III record
   layout (household-roster fields trail the interview weight columns);
   the FILENAME/INFILE-from-disk is replaced with a small inline
   DATALINES extract at the same widths so the bundle is self-contained,
   and a PROC FREQ pass is added on the education/marital-status fields
   the repo's convert step actually uses. */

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
    HFA8R     3
    HFA12     3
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
    HFA8R    1177-1178
    HFA12    1179-1180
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
    HFA8R    = "Highest grade or yr of school completed"
    HFA12    = "Marital status"
  ;
DATALINES;
00101001011111101121014404050010111001100                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               0801
00102001021221202151018003030010111002000                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               1001
00103001031111103091010805060020222000600                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               0502
00104001041332201171020402020020212002800                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               1103
00105001051111204141016806070030323001500                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               0901
;
RUN;

/* Mirrors run_all.R's own note: "education table(youth_df$HFA8R)" /
   "maritial status table(adult_df$HFA12)" - the exact two fields the
   repo's convert step cross-references between the Adult and Youth
   files (see convert/004_select_data.R, `needed <- c("SEQN", "HFA8R",
   "HFA12", "DMPMETRO")`). */
PROC FREQ DATA=WORK;
  TABLES HFA8R HFA12;
RUN;

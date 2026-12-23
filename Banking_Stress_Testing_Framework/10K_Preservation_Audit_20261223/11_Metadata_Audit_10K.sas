/* ============================================================ */
/* 11_Metadata_Audit_10K_20261223.sas                           */
/* Read-only metadata audit for original 10K SAS work           */
/* Audit date: 23 Dec 2026                                      */
/* Does not recreate, modify, or overwrite any original         */
/* dataset or script. Original Oct 2026 dates are read only.    */
/* ============================================================ */

%let base_path   = /home/umeshzure/Banking_Stress_Testing;
%let output_path = &base_path/Output;
%let script_path = &base_path/Scripts;

libname stress "&output_path";

ods html file="&base_path/Metadata_Audit_20261223.html";
ods pdf  file="&base_path/Metadata_Audit_20261223.pdf";

/* ------------------------------------------------------------ */
/* 1. Dataset metadata summary                                  */
/* ------------------------------------------------------------ */
proc sql;
    title "1. 10K SAS Dataset Metadata Audit - Original Creation Dates";

    select
        memname as Dataset,
        crdate as Created,
        modate as Last_Modified,
        nobs as Observations,
        nvar as Variables
    from dictionary.tables
    where libname = 'STRESS'
      and memtype = 'DATA'
    order by crdate, memname;
quit;
title;

/* ------------------------------------------------------------ */
/* 2. Detailed PROC CONTENTS for each dataset                   */
/* ------------------------------------------------------------ */
%macro metadata_audit(lib=STRESS);
    %local dslist i ds;
    proc sql noprint;
        select memname into :dslist separated by ' '
        from dictionary.tables
        where libname = "&lib" and memtype = 'DATA'
        order by crdate, memname;
    quit;

    %let i = 1;
    %do %while(%scan(&dslist, &i) ne );
        %let ds = %scan(&dslist, &i);
        title "2. Dataset Metadata: &lib..&ds";
        proc contents data=&lib..&ds;
        run;
        %let i = %eval(&i + 1);
    %end;
    title;
%mend metadata_audit;

%metadata_audit(lib=STRESS);

/* ------------------------------------------------------------ */
/* 3. Script file metadata audit                                */
/* Note: 02 includes 03 logic in SAS version, hence no 03 file  */
/* ------------------------------------------------------------ */
data work.script_audit;
    length filename $100 modified $30 size_bytes 8;
    rc = filename('scrdir', "&script_path");
    did = dopen('scrdir');
    if did > 0 then do;
        do i = 1 to dnum(did);
            filename = dread(did, i);
            rc2 = filename('scrfile', cats("&script_path/", filename));
            fid = fopen('scrfile');
            if fid > 0 then do;
                modified = finfo(fid, 'Last Modified');
                size_bytes = input(finfo(fid, 'File Size (bytes)'), best.);
                output;
                rc3 = fclose(fid);
            end;
        end;
        rc4 = dclose(did);
    end;
    keep filename modified size_bytes;
run;

proc sort data=work.script_audit;
    by filename;
run;

proc print data=work.script_audit noobs;
    title "3. 10K SAS Script Metadata Audit - Original File Dates";
    var filename modified size_bytes;
run;
title;

ods html close;
ods pdf close;

/* End of read-only audit */
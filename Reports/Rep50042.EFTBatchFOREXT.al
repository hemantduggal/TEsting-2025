report 50042 "EFT batch For EXT"
{
    ApplicationArea = All;
    Caption = 'EFT batch for EXT';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;

    dataset
    {
        dataitem(EFTExcelGeneration; "EFT Excel Generation")
        {
            DataItemTableView = where("Eft Generated" = const(false), "BOU Transaction Type" = filter(EXT), Reversal = const(false));
            trigger OnAfterGetRecord()
            var
                log: Record "EFT Logs";
                ent1: Integer;
                eftexcelgen: record "EFT Excel Generation";
                batchno: integer;
            begin
                flag := true;
                MakeExceldata();
                EFTExcelGeneration."Eft Generated" := true;
                EFTExcelGeneration.Modify();

                EftexcelGen.Reset();
                if EftexcelGen.FindLast() then begin


                end;

                if (Date2DMY(Today, 2)) < 10 then
                    zeroDate := '0'
                else
                    zeroDate := '';

                if (Date2DMY(Today, 1)) < 10 then
                    zeroMonth := '0'
                else
                    zeroMonth := '';

                Clear(data);

                data := format(EFTExcelGeneration."Batch number") + ',' +
                format(Date2DMY(Today, 3)) + zeroDate + format(Date2DMY(Today, 2)) + zeroMonth + format(Date2DMY(Today, 1))
        + ',' +
         EFTExcelGeneration."Cr ccy code" + ',' +
          EFTExcelGeneration."Debit account Currency" + ',' +
           EFTExcelGeneration."Debit account" + ',' +
            //    format(EFTExcelGeneration."Foreign Amount") + ',' +
            EFTExcelGeneration."Brn code origin acc" + ',' +
             EFTExcelGeneration."Originator Reference" + ',' +
              EFTExcelGeneration."Txn code" + ',' +
               format(Format(Round(eftexcelgen."Credit Amount", 1, '='), 0, '<Integer,0><Filler Character,0>')) + ',' +
                EFTExcelGeneration."Ultimate ben1" + ',' +
                 EFTExcelGeneration."Ultimate ben2" + ',' +
                  EFTExcelGeneration."Payment Description 1" + ',' +
                   EFTExcelGeneration."Payment Description 2" + ',' +
                           EFTExcelGeneration."Payment Description 3" + ',' +
                            EFTExcelGeneration."Payment details4" + ',' +
                             EFTExcelGeneration."Intermediary detail1" + ',' +
                              EFTExcelGeneration."Intermediary detail2" + ',' +
                               EFTExcelGeneration."Intermediary detail3" + ',' +
                                EFTExcelGeneration."Intermediary detail4" + ',' +
                                 EFTExcelGeneration.Charges + ',' +
                                  EFTExcelGeneration."Addl info" + ',' +
                                   EFTExcelGeneration."Acc with inst1" + ',' +
                                    EFTExcelGeneration."Ultimate ben3" + ',' +
                                     EFTExcelGeneration."Ultimate ben4" + ',';

                TxtBuilder.AppendLine(data);

            end;


        }
    }
    trigger OnPreReport()
    var
    begin
        ExcelBuffer.DELETEALL;
        makeexcelinfo();

        flag := false;
    end;

    trigger OnPostReport()
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        FilePath3: Text;
        eftsetup: Record "EFT Setup";
        noser: Code[20];
        zeroDate: text;
        zeroMonth: text;
        ToFileName: Text;
        FileMangemen: Codeunit "File Management";
        FileClienName: Text;
        genjnl1: Record "Gen. Journal Line";
    begin
        if flag = true then begin
            Clear(noser);
            if (Date2DMY(Today, 2)) < 10 then
                zeroDate := '0'
            else
                zeroDate := '';

            if (Date2DMY(Today, 1)) < 10 then
                zeroMonth := '0'
            else
                zeroMonth := '';
            if eftsetup.Get('EFT') then;
            noser := NoSeriesMgt.GetNextNo(eftsetup."EXT No Series", Today, true);

            FilePath3 := '8856' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                                      Format(Date2DMY(Today, 1)) + zeroDate +
                                                                      Format(Date2DMY(Today, 2)) + '.EXT.pgp';
            ToFileName := '8856' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                    Format(Date2DMY(Today, 1)) + zeroDate +
                                                    Format(Date2DMY(Today, 2)) + '.txt';


            ExcelBuffer.CreateNewBook('8856' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                    Format(Date2DMY(Today, 1)) + zeroDate +
                                                    Format(Date2DMY(Today, 2)) + '.txt');
            ExcelBuffer.WriteSheet('8856' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                    Format(Date2DMY(Today, 1)) + zeroDate +
                                                    Format(Date2DMY(Today, 2)) + '.txt', CompanyName, UserId);
            ExcelBuffer.CloseBook();
            ExcelBuffer.SetFriendlyFilename(StrSubstNo('8856' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                    Format(Date2DMY(Today, 1)) + zeroDate +
                                                    Format(Date2DMY(Today, 2)) + '.txt', CurrentDateTime, UserId));

            // ExcelBuffer.OpenExcel();
            //
            attchmnt.CreateOutStream(outstr);
            ExcelBuffer.SaveToStream(outstr, true);
            attchmnt.CreateInStream(instr);

            usersetup.Reset();
            usersetup.SetRange("EFT E-Mail Notification", true);
            if usersetup.FindFirst() then
                repeat
                    // Message('Hel');
                    mailsend.EFTMail(usersetup."E-Mail", instr, ToFileName + '.xlsx');
                until UserSetup.Next() = 0;

            //log code if required
            Clear(ent1);
            log.Reset();
            if log.FindLast() then
                ent1 := log."Entry No.";

            log.Reset();
            log.Init();
            log."Entry No." := ent1 + 1;
            log."File Name" := ToFileName;
            log.Destination := 'D:/EFT';
            // log.content := data;
            log."Created At" := CurrentDateTime;
            log.Insert();
            log.Modify();

            //    FileClienName := FileMangemen.MoveAndRenameClientFile

            if TempFile.Create('C:\PGP\PGP_FILE_OUTPUT\Input FIle\' + ToFileName) then begin
                TempFile.CreateOutStream(outStream);
                //maindata.Write(outStream);
                outStream.WriteText(TxtBuilder.ToText());
                TempFile.Close();

                // EDMSLin1.EDML_PGPEncryptDecrypt.EXTEncryptFile('C:\PGP\PGP_FILE_OUTPUT\Input FIle\', ToFileName, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\', 'C:\PGP\PGP_FILE_OUTPUT\PublicKey\publicKey.asc', false, true);
                // Message('EFT File Generated');


                // end;
            end;
            //  else
            //     Error('Something wrong');
            //    Message('C:\PGP\PGP_FILE_OUTPUT\OutputFile\' + FilePath3);
            // cod.PostEFT2(genjnl1, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\' + FilePath3, FilePath3, '');
        END
        else begin
            //log code if required
            Clear(ent1);
            log.Reset();
            if log.FindLast() then
                ent1 := log."Entry No.";

            log.Reset();
            log.Init();
            log."Entry No." := ent1 + 1;
            log."File Name" := 'There is no entry related to payments.';
            log.Destination := 'D:/EFT';
            // log.content := data;
            log."Created At" := CurrentDateTime;
            log.Insert();
            log.Modify();
        end;
        //     Error('There is no entry in EFT Log');
    end;
    // local procedure MakeExceldata(isheader: Boolean; isfooter: Boolean);
    local procedure MakeExceldata()
    var
        j: Integer;
        zeroDate: text;
        zeroMonth: text;

    begin

        // if isheader then begin
        //     ExcelBuffer.NewRow();
        //     // ExcelBuffer.AddColumn(, false, '', true, false, true, '', ExcelBuffer."Cell Type"::Text);
        //     for j := 1 to 4 do
        //         ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        //     // ExcelBuffer.NewRow();
        // end;
        // ExcelBuffer.NewRow;
        ExcelBuffer.NewRow();
        if (Date2DMY(Today, 2)) < 10 then
            zeroDate := '0'
        else
            zeroDate := '';

        if (Date2DMY(Today, 1)) < 10 then
            zeroMonth := '0'
        else
            zeroMonth := '';
        ExcelBuffer.AddColumn(EFTExcelGeneration."Batch number", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(format(Date2DMY(Today, 3)) + zeroDate + format(Date2DMY(Today, 2)) + zeroMonth + format(Date2DMY(Today, 1)), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Cr ccy code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Debit account Currency", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Debit Account", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.AddColumn(EFTExcelGeneration."Foreign Amount", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

        ExcelBuffer.AddColumn(EFTExcelGeneration."Brn code origin acc", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Originator Reference", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Txn code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Credit Amt" + ',', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Ultimate ben1", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Ultimate ben2", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Payment Description 1", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

        ExcelBuffer.AddColumn(EFTExcelGeneration."Payment Description 2", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);


        ExcelBuffer.AddColumn(EFTExcelGeneration."Payment Description 3", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Payment details4", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

        ExcelBuffer.AddColumn(EFTExcelGeneration."Intermediary detail1", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Intermediary detail2", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

        ExcelBuffer.AddColumn(EFTExcelGeneration."Intermediary detail3", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

        ExcelBuffer.AddColumn(EFTExcelGeneration."Intermediary detail4", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);



        ExcelBuffer.AddColumn(EFTExcelGeneration.Charges, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Addl info", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);


        ExcelBuffer.AddColumn(EFTExcelGeneration."Acc with inst1", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

        ExcelBuffer.AddColumn(EFTExcelGeneration."Ultimate ben3", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

        ExcelBuffer.AddColumn(EFTExcelGeneration."Ultimate ben4", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);


    end;

    local procedure makeexcelinfo()
    begin
        //   ExcelBuffer.Reset();
        ExcelBuffer.SetUseInfoSheet();
        // ExcelBuffer.NewRow;
        // ExcelBuffer.NewRow;
        // ExcelBuffer.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.AddColumn('Generated EFT File ', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.NewRow;
        // ExcelBuffer.NewRow();

        ExcelBuffer.AddColumn('Batch number', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Value date', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Cr ccy code', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('dr ccy code', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Origin Account ', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.AddColumn('DR Account ', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

        ExcelBuffer.AddColumn('Brn code origin acc', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Origin ref', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Txn code', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Credit Amount', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Ultimate ben1', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Ultimate ben2', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment details1', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment details2', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment details3', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment details4', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Intermediary detail1', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

        ExcelBuffer.AddColumn('Intermediary detail2', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Intermediary detail3', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Intermediary detail4', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Charges', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Addl info', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Acc with inst1', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Ultimate ben3', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Ultimate ben4', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

        // ExcelBuffer.NewRow;
    end;

    var
        ExcelBuffer: Record "Excel Buffer";
        // EDMSLin1: DotNet PGP_EncryptionCode;
        // wht: Record "WHT Entry";
        genbatch: Record "Gen. Journal Batch";
        // vend: Record Vendor;
        data: Text[2000];
        maindata: BigText;
        TempFile: File;
        NewStream: InsTream;
        ToFileName: text[2000];
        encr: Codeunit "Base64 Convert";
        range: Integer;
        log: Record "EFT Logs";
        ent1: Integer;
        eftsetup: Record "EFT Setup";
        outStream: OutStream;
        bnk1: Record "Bank Account";
        zero: Text;
        i: Integer;
        coun: Integer;
        vendbank: Record "Vendor Bank Account";
        pymcode: Text;
        excelbuff: Record "Excel Buffer" temporary;
        name: Text;
        noser: Code[20];
        zeroDate: text;
        zeroMonth: text;

        FileMangemen: Codeunit "File Management";
        FileClienName: Text;
        TxtBuilder: TextBuilder;
        cod: Codeunit 50045;
        flag: Boolean;
        instr: InStream;
        mailsend: Codeunit smtpmail;
        attchmnt: Codeunit "Temp Blob";
        outstr: OutStream;
        usersetup: Record "User Setup";

}

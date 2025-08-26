report 50060 "EFT batch"
{
    ApplicationArea = All;
    Caption = 'EFT batch';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;


    dataset
    {
        dataitem(EFTExcelGeneration; "EFT Excel Generation")
        {
            DataItemTableView = where("Eft Generated" = const(false), "BOU Transaction Type" = filter(Pay), Reversal = const(false));
            trigger OnAfterGetRecord()
            var
                log: Record "EFT Logs";
                ent1: Integer;
            begin
                flag := true;
                MakeExceldata();
                EFTExcelGeneration."Eft Generated" := true;
                EFTExcelGeneration.Modify();



                if (Date2DMY(Today, 2)) < 10 then
                    zeroDate := '0'
                else
                    zeroDate := '';

                if (Date2DMY(Today, 1)) < 10 then
                    zeroMonth := '0'
                else
                    zeroMonth := '';

                Clear(data);
                data := format(Date2DMY(Today, 3)) + zeroDate + format(Date2DMY(Today, 2)) + zeroMonth + format(Date2DMY(Today, 1))
        + ',' +
              copystr((EFTExcelGeneration."Debit Account"), 1, 20) + ',' +
               copystr((EFTExcelGeneration."Debit Account Branch"), 1, 20) + ',' +
                     (EFTExcelGeneration."Debit Account Currency") + ',' +
        EFTExcelGeneration."Debit Amount" + ',' +
                    EFTExcelGeneration."Debit Amount Currency" + ',' +
                    EFTExcelGeneration."Beneficiary Account" + ',' +//h.d pravriti
                    EFTExcelGeneration."Beneficiary Account Currency" + ',' +
                   copystr((EFTExcelGeneration."Beneficiary Name"), 1, 30) + ',' +
                    EFTExcelGeneration."Beneficiary Address" + ',' +
                     EFTExcelGeneration."Beneficiary city" + ',' +
                      EFTExcelGeneration."Beneficiary country" + ',' +
                       EFTExcelGeneration."Beneficiary bank id code" + ',' +
                        EFTExcelGeneration."Beneficiary Country code" + ',' +
                         EFTExcelGeneration."Originator Reference" + ',' +
                          EFTExcelGeneration."Payment Description 2" + ',' +
                           copystr((EFTExcelGeneration."Payment Description 3"), 1, 30) + ',' +
                            EFTExcelGeneration."Payment code";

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
            noser := NoSeriesMgt.GetNextNo(eftsetup."EFT No. Series", Today, true);

            FilePath3 := '8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                                      Format(Date2DMY(Today, 1)) + zeroDate +
                                                                      Format(Date2DMY(Today, 2)) + '.PAY.pgp';
            ToFileName := '8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                    Format(Date2DMY(Today, 1)) + zeroDate +
                                                    Format(Date2DMY(Today, 2)) + '.txt';


            ExcelBuffer.CreateNewBook('8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                    Format(Date2DMY(Today, 1)) + zeroDate +
                                                    Format(Date2DMY(Today, 2)) + '.txt');
            ExcelBuffer.WriteSheet('8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                    Format(Date2DMY(Today, 1)) + zeroDate +
                                                    Format(Date2DMY(Today, 2)) + '.txt', CompanyName, UserId);
            ExcelBuffer.CloseBook();
            ExcelBuffer.SetFriendlyFilename(StrSubstNo('8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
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
                // EDMSLin1.EDML_PGPEncryptDecrypt.EncryptFile('C:\PGP\PGP_FILE_OUTPUT\Input FIle\', ToFileName, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\', 'C:\PGP\PGP_FILE_OUTPUT\PublicKey\publicKey.asc', false, true);
                // Message('EFT File Generated');


                // end;
            end;
            //  else
            //     Error('Something wrong');
            // Message('C:\PGP\PGP_FILE_OUTPUT\OutputFile\' + FilePath3);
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
        ExcelBuffer.AddColumn(format(Date2DMY(Today, 3)) + zeroDate + format(Date2DMY(Today, 2)) + zeroMonth + format(Date2DMY(Today, 1)), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Debit Account", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Debit Account Branch", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Debit Account Currency", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Debit Amount", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Debit Amount Currency", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Beneficiary Account", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Beneficiary Account Currency", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Beneficiary Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Beneficiary Address", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Beneficiary city", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Beneficiary Country", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Beneficiary bank id code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Beneficiary Country code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Originator Reference", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Payment Description 2", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Payment Description 3", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(EFTExcelGeneration."Payment code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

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
        ExcelBuffer.AddColumn('Effective Date', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Debit Account', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Debit Account Branch', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Debit Account Currency', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Debit Amount', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Debit Amount Currency', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Beneficiary Account', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Beneficiary Account currency', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Beneficiary Name', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Beneficiary Address', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Beneficiary City', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Beneficiary Country', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Beneficiary Bank ID Code', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Beneficiary Country code', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Originator’s reference', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Description 2', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Description 3', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Code', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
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
    // EDMSLin1: DotNet PGP_EncryptionCode;

}

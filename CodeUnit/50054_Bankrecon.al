codeunit 50054 Bankaccreconsillation
{

    local procedure ReadExcelSheet()
    var
        FileMgt: Codeunit "File Management";
        IStream: InStream;
        FromFile: Text[100];
        FolderPath: Text;
        FileList: List of [Text];
        LatestFile: Text;
        LatestDate: DateTime;
        CurrentDate: DateTime;
    begin
        // Define folder path where Excel files are located
        // FolderPath := 'C:\ExcelFiles\'; // Change this to your desired folder path

        UploadIntoStream(UploadExcelMsg, '', '', FromFile, IStream);
        if FromFile <> '' then begin
            FileName := FileMgt.GetFileName(FromFile);
            SheetName := TempExcelBuffer.SelectSheetsNameStream(IStream);
        end else
            Error(NoFileFoundMsg);
        TempExcelBuffer.Reset();
        TempExcelBuffer.DeleteAll();
        TempExcelBuffer.OpenBookStream(IStream, SheetName);
        TempExcelBuffer.ReadSheet();
    end;

    procedure GetFileContent(FileName: Text)
    var
        InFile: File;
        InStr: InStream;
        FileContent: Text;
        cod: codeunit Bankaccreconsillation;
    begin
        Message('%1 file name', FileName);
        //    // FileName := 'C:\Users\mistest1\Desktop\Excelfiles\SampleBankReco.xlsx';
        if File.Exists(FileName) then begin
            Message('%1 file name 2nd ', FileName);
            InFile.Open(FileName);
            InFile.CreateInStream(InStr);
            InStr.ReadText(FileContent);
            SheetName := TempExcelBuffer.SelectSheetsNameStream(InStr);
            TempExcelBuffer.Reset();
            TempExcelBuffer.DeleteAll();

            TempExcelBuffer.OpenBookStream(InStr, SheetName);
            TempExcelBuffer.ReadSheet();

            InFile.Close();
            //exit(FileContent);
            // ReadExcelSheet();
            ImportExcelData();


            message('DONE');
        end else
            Error('File not found: %1', FileName);
    end;

    procedure path()
    var
        recfile: record File;
        gene: Codeunit 50054;
        genli: Record 81;
        eftset: record "EFT Setup";

    begin
        // eftset.Reset();
        // eftset.SetRange(pk,);
        // eftset.Get();

        if eftset.Get('EFT') then;
        WITH recFile DO BEGIN
            RESET;
            SETRANGE(Path, eftset."Staging Server Path");
            SETRANGE("Is a file", TRUE);
            IF FIND('-') THEN
                REPEAT
                    // MESSAGE(Name);
                    // gene.PostEFT2(genli, recfile.Path + recfile.Name, recfile.Name, '');
                    gene.GetFileContent(eftset."Staging Server Path" + '\' + recfile.Name);
                    Message('%1..%2..%3..%4 2nd mess', recfile.Path, recfile.name, eftset."Staging Server Path", eftset."STAGing Server OUTPUT");
                    if File.Copy(eftset."Staging Server Path" + recFile.Name, eftset."Staging Server output" + recFile.Name) then;
                    if File.Exists(eftset."Staging Server Path" + recFile.Name) then
                        Erase(eftset."Staging Server Path" + recFile.Name);
                UNTIL NEXT = 0;
        END;
    end;

    procedure DLLBANKRECO()
    var
        // PGP_DecryptionCode: DotNet DownloadAndDecryptBulkFilesFromSFTP;
        eftset: record "EFT Setup";
    begin
        if eftset.Get('EFT') then;
        // Message(PGP_DecryptionCode.DownloadAndDecryptBulkFilesFromSFTP('10.0.0.16', 22, 'oag_test', 'Oag#@321', 'C:\PGP\PGP_FILE_OUTPUT\privatekey\privateKey.asc', '123', '/home/oag_test/BankStatements/', eftset."Staging Server Path", eftset."Archive Server Path"));
    end;

    local procedure ImportExcelData()
    var
        Bankaccrecon: Record "Bank Acc. Reconciliation Line";
        bank: record "Bank Acc. Reconciliation";
        bank1: record "Bank Acc. Reconciliation";
        bank2: record "Bank Acc. Reconciliation";
        bankacccard: record "Bank Account";
        RowNo: Integer;
        ColNo: Integer;
        LineNo: Integer;
        LineNo2: Integer;
        MaxRowNo: Integer;
        flag: Boolean;
        bankcard: record "Bank Account";
        bankno: code[20];
        debit: Decimal;
        credit: Decimal;
        DebAmt: Decimal;
        CrAmt: decimal;
        STta: Integer;

    begin

        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        LineNo := 0;
        LineNo2 := 0;
        Bankaccrecon.Reset();
        bank.Reset();
        bankacccard.Reset();

        if bank.FindLast() then
            LineNo2 := bank."Statement Line No.";
        if Bankaccrecon.FindLast() then
            LineNo := Bankaccrecon."Statement Line No.";
        TempExcelBuffer.Reset();
        if TempExcelBuffer.FindLast() then begin
            MaxRowNo := TempExcelBuffer."Row No.";
        end;
        // Message('%1', MaxRowNo);
        for RowNo := 2 to MaxRowNo do begin

            LineNo := LineNo + 10000;
            // Message('flag ..%1', flag);
            if flag = false then begin
                // LineNo2 := LineNo2 + 10000;

                Clear(bankno);
                bankcard.Reset();
                bankcard.SetRange(bankcard."Bank Account No.", GetValueAtCell(RowNo, 2));
                if bankcard.FindFirst() then
                    bankno := bankcard."No."
                else begin
                    Error('Bank does not exist in %1 bank account', GetValueAtCell(RowNo, 2));
                end;


                bank2.Reset();
                bank2.SetCurrentKey("Statement Type", "Bank Account No.", "Statement No.");
                bank2.Ascending;
                bank2.SetRange("Bank Account No.", bankno);
                if bank2.FindLast() then;
                Message('%1', bank2."Statement No.");
                if bank2."Statement No." <> '' then
                    Evaluate(STta, bank2."Statement No.")
                else
                    STta := 0;


                GLSETUP.get;

                // bank1.Reset();
                // bank1.SetRange("Statement No.", bank1."Statement No.");
                // bank1.SetRange(bank1."Bank Account No.", bank1."Bank Account No.");
                // if bank1.FindFirst() then
                //     bank1.Delete();

                bank.Init();
                bank."Statement Type" := bank."Statement Type"::"Bank Reconciliation";
                bank."Bank Account No." := bankno;
                bank."Statement No." := Format(STta + 1);
                // Message(bank."Statement No.");
                bank.Insert;
                bank."Statement Line No." := bank2."Statement Line No." + 1;
                Evaluate(bank."Statement Date", GetValueAtCell(RowNo, 9));
                bank.Modify();

                // END;
                flag := true;
            END;
            Bankaccrecon.Init();
            // end;

            // Evaluate(Bankaccrecon."Bank Account No.", GetValueAtCell(RowNo, 1));
            Bankaccrecon."Bank Account No." := bank."Bank Account No.";
            // Message('%1', Bankaccrecon."Bank Account No.");
            Bankaccrecon."Statement No." := bank."Statement No.";
            Bankaccrecon."Statement Type" := Bankaccrecon."Statement Type"::"Bank Reconciliation";
            Bankaccrecon."Statement Line No." := LineNo;
            Evaluate(Bankaccrecon."Document No.", GetValueAtCell(RowNo, 1));
            Evaluate(Bankaccrecon."Transaction Date", GetValueAtCell(RowNo, 9));
            // Evaluate(Bankaccrecon."Statement Amount", GetValueAtCell(RowNo, 5));
            // Evaluate(Bankaccrecon."Statement Amount", GetValueAtCell(RowNo, 6));
            Evaluate(Bankaccrecon.Description, GetValueAtCell(RowNo, 4));
            Evaluate(Bankaccrecon."EFT/Document No.", GetValueAtCell(RowNo, 10));
            Clear(debit);
            Clear(credit);
            if GetValueAtCell(RowNo, 7) <> '' then begin
                Evaluate(debit, GetValueAtCell(RowNo, 7));
                if debit <> 0 then
                    Bankaccrecon."Statement Amount" := -debit;
                // Message('%1..%2 De..debtamt', debit, GetValueAtCell(RowNo, 5));
            end;
            if GetValueAtCell(RowNo, 8) <> '' then begin
                Evaluate(credit, GetValueAtCell(RowNo, 8));
                if credit <> 0 then
                    Bankaccrecon."Statement Amount" := credit;
                // Message('%1..%2 Cr..cramt', credit, GetValueAtCell(RowNo, 6));
            end;
            // if debit <> 0 then
            //     Bankaccrecon."Statement Amount" := -debit;
            // if credit <> 0 then
            //     Bankaccrecon."Statement Amount" := credit;
            // Evaluate(pdate, PostingDate);
            // Bankaccrecon.Validate("Transaction Date", pDate);
            // Bankaccrecon."EFT/Document No." := EFTdoc;
            Bankaccrecon.Insert();
            // Bankaccrecon.Modify();
        end;
        Message(ExcelImportSucess);
    end;

    local procedure GetValueAtCell(RowNo: Integer; ColNo: Integer): Text
    begin

        TempExcelBuffer.Reset();
        If TempExcelBuffer.Get(RowNo, ColNo) then
            exit(TempExcelBuffer."Cell Value as Text")
        else
            exit('');
    end;

    var
        BatchName: Code[10];
        FileName: Text[100];
        SheetName: Text[100];
        TempExcelBuffer: Record "Excel Buffer" temporary;
        UploadExcelMsg: Label 'Please Choose the Excel file.';
        NoFileFoundMsg: Label 'No Excel file found!';
        BatchISBlankMsg: Label 'Batch name is blank';
        ExcelImportSucess: Label 'Excel is successfully imported.';
        mgmt: Codeunit NoSeriesManagement;
        GLSETUP: record "General Ledger Setup";

    procedure GetFirstFileContentFromFolder(FolderPath: Text): Text
    var
        FileName: Text;
        InFile: File;
        InStr: InStream;
        FileContent: Text;
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
    begin
        FileName := FileManagement.GetFileName(FolderPath);
        if FileName = '' then
            Error('No files found in the folder: %1', FolderPath);

        FileName := FolderPath + '\' + FileName;
        InFile.Open(FileName);
        InFile.CreateInStream(InStr);
        InStr.ReadText(FileContent);
        InFile.Close();
        exit(FileContent);
    end;

    trigger OnRun()
    var
        RowNo: Integer;
        ColNo: Integer;
    begin
        // ReadExcelSheet();
        DLLBANKRECO();

        // GetFileContent('C:\Users\mistest1\Desktop\Excelfiles\SampleBankReco.xlsx');
        // GetFirstFileContentFromFolder('C:\Users\mistest1\Desktop\Excelfiles\Sample Bank Reco');
        path();


    end;
}

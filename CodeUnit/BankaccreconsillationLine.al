codeunit 50015 BankaccreconsillationLine
{
    local procedure ReadExcelSheet()
    var
        FileMgt: Codeunit "File Management";
        IStream: InStream;
        FromFile: Text[100];
    begin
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


    local procedure ImportExcelData()
    var
        Bankaccrecon: Record "Bank Acc. Reconciliation Line";
        bank: record "Bank Acc. Reconciliation";
        bankacccard: record "Bank Account";
        RowNo: Integer;
        ColNo: Integer;
        LineNo: Integer;
        LineNo2: Integer;
        MaxRowNo: Integer;
    begin
        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        LineNo := 0;
        LineNo2 := 0;
        Bankaccrecon.Reset();
        bank.Reset();
        bankacccard.Reset();

        // if bank.FindLast() then
        //     LineNo2 := bank."Statement Line No.";
        if Bankaccrecon.FindLast() then
            LineNo := Bankaccrecon."Statement Line No.";
        TempExcelBuffer.Reset();
        if TempExcelBuffer.FindLast() then begin
            MaxRowNo := TempExcelBuffer."Row No.";
        end;
        for RowNo := 2 to MaxRowNo do begin
            LineNo := LineNo + 10000;
            // LineNo2 := LineNo2 + 10000;
            // bank.Init();
            // bank."Statement Line No." := LineNo2;
            // Evaluate(bank."Bank Account no.", GetValueAtCell(RowNo, 1));
            // Evaluate(bank."Statement Date", GetValueAtCell(RowNo, 3));
            // bank.Insert();
            Bankaccrecon.Init();
            Bankaccrecon."Bank Account No." := bank."Bank Account No.";
            Bankaccrecon."Statement No." := bank."Statement No.";
            Bankaccrecon."Statement Type" := Bankaccrecon."Statement Type"::"Bank Reconciliation";
            Bankaccrecon."Statement Line No." := LineNo;
            Evaluate(Bankaccrecon."Document No.", GetValueAtCell(RowNo, 2));
            Evaluate(Bankaccrecon."Statement Amount", GetValueAtCell(RowNo, 5));
            Evaluate(Bankaccrecon."Statement Amount", GetValueAtCell(RowNo, 6));
            Evaluate(Bankaccrecon.Description, GetValueAtCell(RowNo, 7));
            Evaluate(Bankaccrecon."EFT/Document No.", GetValueAtCell(RowNo, 8));
            Bankaccrecon.Insert();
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

    trigger OnRun()
    var
        RowNo: Integer;
        ColNo: Integer;
    begin
        ReadExcelSheet();
        ImportExcelData();
        GetValueAtCell(RowNo, ColNo);
    end;
}

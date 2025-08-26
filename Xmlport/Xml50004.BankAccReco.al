xmlport 50004 BankAccReconcillations
{
    Caption = 'BankAccReconcillations';
    Format = VariableText;
    Direction = Import;
    TextEncoding = WINDOWS;
    schema
    {
        textelement(RootNodeName)
        {
            tableelement(BankAccReconciliationLine; "Bank Acc. Reconciliation Line")
            {
                RequestFilterFields = "Bank Account No.", "Statement No.";
                AutoReplace = false;
                AutoSave = false;
                AutoUpdate = false;

                textattribute(BankCode)
                {

                }
                textattribute(DocNo)
                {
                }
                textattribute(PostingDate)
                { }
                textattribute(CurrCode)
                {

                }
                textattribute(DebAmt)
                { }
                textattribute(CrAmt)
                { }
                textattribute(Descrption)
                { }
                textattribute(transactionID)
                { }
                // textattribute(EFTdoc) { }
                trigger OnAfterInitRecord()
                begin

                    IF (SkipFirstLine = FALSE) THEN BEGIN
                        SkipFirstLine := TRUE;
                        currXMLport.SKIP;
                    END;

                end;

                trigger OnAfterInsertRecord()
                begin
                    IF (SkipFirstLine = FALSE) THEN
                        SkipFirstLine := TRUE;
                end;

                trigger OnBeforeInsertRecord()
                var
                    RecoLine: Record "Bank Acc. Reconciliation Line";
                    i: Integer;
                    debit: Decimal;
                    credit: Decimal;
                    bankcard: record "Bank Account";
                    bankacccard: record "Bank Account";
                    RowNo: Integer;
                    ColNo: Integer;
                    LineNo: Integer;
                    LineNo2: Integer;
                    MaxRowNo: Integer;
                    flag: Boolean;
                    bank: record "Bank Acc. Reconciliation";
                // bankcard: record "Bank Account";
                begin
                    RowNo := 0;
                    ColNo := 0;
                    MaxRowNo := 0;
                    LineNo := 0;
                    LineNo2 := 0;

                    IF (SkipFirstLine = FALSE) THEN BEGIN
                        SkipFirstLine := TRUE;
                        currXMLport.SKIP;
                    END;

                    // for RowNo := 2 to MaxRowNo do begin
                    //     LineNo := LineNo + 10000;
                    //     if flag = false then begin
                    //         LineNo2 := LineNo2 + 10000;
                    //         bankcard.Reset();
                    //         bankcard.SetRange(bankcard."Bank Account No.", bankno);
                    //         if bankcard.FindFirst() then
                    //             bankno := bankcard."No.";
                    //         bank.Init();
                    //         bank."Statement Line No." := LineNo2;
                    //         // Evaluate(bank."Bank Account no.", GetValueAtCell(RowNo, 1));
                    //         bank."Bank Account No." := bankno;
                    //         Evaluate(bank."Statement Date", PostingDate);
                    //         bank.Insert();
                    //         flag := true;
                    //     END;


                    if BankAccReconciliationLine.GetFilter("Bank Account No.") <> '' then
                        bankno := BankAccReconciliationLine.GetFilter("Bank Account No.");
                    if BankAccReconciliationLine.GetFilter("Statement No.") <> '' then
                        stateno := BankAccReconciliationLine.GetFilter("Statement No.");


                    bankcard.Reset();
                    bankcard.SetRange(bankcard."Bank Account No.", BankCode);
                    if bankcard.FindFirst() then
                        bankno := bankcard."No.";
                    Message('%1..%2', bankno, BankCode);

                    if bANKAcc2 <> bankno then
                        Error('Bank account no is not same in file');


                    RecoLine.Reset();
                    RecoLine.SetRange("Bank Account No.", bankno);
                    RecoLine.SetRange("Statement No.", stateno);
                    if RecoLine.FindLast() then
                        i := RecoLine."Statement Line No.";
                    i += 10000;
                    RecoLine.Init();
                    RecoLine."Bank Account No." := bankno;
                    RecoLine."Statement Type" := RecoLine."Statement Type"::"Bank Reconciliation";
                    RecoLine."Statement No." := stateno;
                    RecoLine."Statement Line No." := i;
                    RecoLine.Insert(true);
                    RecoLine."Document No." := DocNo;
                    Clear(debit);
                    Clear(credit);
                    if DebAmt <> '' then
                        Evaluate(debit, DebAmt);
                    if CrAmt <> '' then
                        Evaluate(credit, CrAmt);
                    if debit <> 0 then
                        RecoLine."Statement Amount" := -debit;
                    if credit <> 0 then
                        RecoLine."Statement Amount" := credit;
                    RecoLine.Description := Descrption;
                    RecoLine."EFT/Document No." := transactionID;
                    Evaluate(pdate, PostingDate);
                    recoline.Validate("Transaction Date", pDate);
                    // RecoLine."EFT/Document No." := EFTdoc;
                    RecoLine.Modify();
                end;
                // end;
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
        SkipFirstLine: Boolean;
        rechead: Record "Bank Acc. Reconciliation";
        bankno: code[20];
        stateno: code[20];
        pDate: date;
        bANKAcc2: Code[20];

    procedure BankAcc(BankAcc1: Code[20])
    begin
        bANKAcc2 := BankAcc1;
    end;

}

xmlport 50001 "Import Quater Budget"
{
    Caption = 'Import Budget';
    Format = VariableText;
    Direction = Import;
    TextEncoding = WINDOWS;
    UseRequestPage = false;
    schema
    {
        textelement(Root)
        {
            tableelement(BudgetQuater; BudgetQuater)
            {
                AutoReplace = false;
                AutoSave = false;
                AutoUpdate = false;
                XmlName = 'Integer';
                SourceTableView = sorting("Entry No.");
                textattribute(budgetname)
                {

                }
                textattribute(GLAccNo)
                {
                }
                textattribute(quater)
                {

                }
                textattribute(is_supplement)
                {

                }
                textattribute(Amount)
                { }
                textattribute(sd1)
                {
                }
                textattribute(sd2)
                { }
                textattribute(sd3)
                { }
                textattribute(sd4)
                { }
                textattribute(sd5)
                { }
                textattribute(sd6)
                { }
                textattribute(sd7)
                { }
                textattribute(sd8)
                {

                }
                textattribute(sd9)
                {

                }
                textattribute(sd10)
                {

                }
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
                    glbudget: Record BudgetQuater;
                    bud_header: Record "OAG Budget Header";
                    glbudgetenrty: Record "G/L Budget Entry";
                    amt: Decimal;
                    gl: Record "G/L Account";
                    budlines: Record AnnualBudget;
                    quate: Record BudgetQuater;
                    quate1: Record BudgetQuater;
                    budamount: Decimal;
                    quarteramount: Decimal;
                    annualamount: Decimal;
                    bl: record BudgetLines;
                begin
                    IF (SkipFirstLine = FALSE) THEN BEGIN
                        SkipFirstLine := TRUE;
                        currXMLport.SKIP;
                    END;
                    Clear(budamount);
                    Clear(quarteramount);
                    Clear(annualamount);

                    budlines.Reset();
                    budlines.SetRange(budgetname, budgetname);
                    budlines.SetRange(glacc, GLAccNo);
                    if budlines.FindFirst() then begin
                        repeat
                            annualamount += budlines.amount;

                        until budlines.Next() = 0;
                    end;

                    quate.Reset();
                    quate.SetRange(BudgetName, budgetname);
                    quate.SetRange(glacc, GLAccNo);
                    quate.SetRange(Is_Supplementry, quate.Is_Supplementry::Y);
                    if quate.FindFirst() then
                        repeat
                            quarteramount += quate.amount;
                        // Message(format(quarteramount));
                        until quate.Next() = 0;
                    // Message(format(quarteramount));

                    quate1.Reset();
                    quate1.SetRange(BudgetName, budgetname);
                    quate1.SetRange(glacc, GLAccNo);
                    quate1.SetRange(Is_Supplementry, quate1.Is_Supplementry::N);
                    if quate1.FindFirst() then
                        repeat
                            budamount += quate1.amount;
                        // quate1.CalcSums(amount);

                        until quate1.Next() = 0;
                    Evaluate(amt, Amount);
                    if (is_supplement = 'N') or (is_supplement = 'n') then begin
                        // Message('%1 1', quarteramount);
                        // Message('%1 2', annualamount);
                        // Message('%1 3', amt);
                        // Message('%1 4', budamount);

                        if (quarteramount + annualamount) < amt + budamount then
                            Error('Warrent Can not be greater than revised budget amount in..%1', GLAccNo);//h.d validation 
                    end;


                    glbudget.Reset();
                    glbudget.Validate(BudgetName, budgetname);
                    bud_header.Reset();
                    bud_header.SetRange("Budget Name", budgetname);
                    if bud_header.FindFirst() then begin
                        glbudget.BudgetStatus := bud_header.BudgetStatus;
                        if bud_header.selected = false then
                            Error('Budget Name must be : %1', bud_header."Budget Name");
                    end;

                    glbudget.Validate(glacc, GLAccNo);
                    if gl.get(GLAccNo) then begin
                        if gl."G/L Budget" = false then
                            Error('%1 Must be a Account allocated for Budget', gl."No.");
                        glbudget.Description := gl.Name;
                    end
                    else
                        Error('Gl Account Not Found, Current Value :' + GLAccNo);

                    Evaluate(glbudget.Quater, quater);
                    Evaluate(glbudget.Is_Supplementry, is_supplement);
                    Evaluate(glbudget.amount, Amount);
                    glbudget.Validate(sd1, sd1);
                    glbudget.Validate(sd2, sd2);
                    glbudget.Validate(sd3, sd3);
                    glbudget.Validate(sd4, sd4);
                    glbudget.Validate(sd5, sd5);
                    glbudget.Validate(sd6, sd6);
                    glbudget.Validate(sd7, sd7);
                    glbudget.Validate(sd8, sd8);
                    glbudget.Validate(sd9, sd9);
                    glbudget.Validate(sd10, sd10);
                    glbudget.isreallocated := false;
                    glbudget.Insert();
                end;


            }
        }
    }

    trigger OnPostXmlPort()
    var
        bud: Record "OAG Budget Header";
        budget: page "Oag approved test";
    begin
        bud.Reset();
        bud.SetRange(selected, true);
        budget.SetTableView(bud);
        budget.Activate();
        budget.refrsh();
        budget.SaveRecord();
        budget.Update();
    end;

    local procedure GetNextLineNo(): Integer;
    var
        NextWorkorderLine: Record "G/L Budget Entry";
    begin
        NextWorkorderLine.Reset();
        // NextWorkorderLine.SetRange("Document No.", DocumNo);
        if NextWorkorderLine.FindLast() then
            exit(NextWorkorderLine."Entry No." + 10000)
        else
            exit(1);
    end;

    procedure SetSalesHeader(DocNo: Code[20])
    begin
        //SalesHeader := SHeader;
        DocumNo := DocNo;
    end;

    var
        SHno: Code[20];
        DocumNo: Code[20];
        SalesHeader: Record "Sales Header";
        SalesLine: Record "G/L Budget Entry";
        NoOfLoops, NextLineNo : Integer;
        SkipFirstLine: Boolean;
}



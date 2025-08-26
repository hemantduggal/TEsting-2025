xmlport 50002 "Import Annual Budget"
{
    Format = VariableText;
    Direction = Import;
    TextEncoding = WINDOWS;
    schema
    {
        textelement(Root)
        {
            tableelement(AnnualBudget; AnnualBudget)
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
                    glbudget: Record AnnualBudget;
                    bud_header: Record "OAG Budget Header";
                    glbudgetenrty: Record "G/L Budget Entry";
                    amt: Decimal;
                    gl: Record "G/L Account";
                    budhead: Record "OAG Budget Header";
                begin
                    IF (SkipFirstLine = FALSE) THEN BEGIN
                        SkipFirstLine := TRUE;
                        currXMLport.SKIP;
                    END;
                    budhead.Reset();
                    budhead.SetRange("Budget Name", budgetname);
                    budhead.SetRange(selected, true);
                    if not budhead.FindFirst() then
                        Error('Budget Name must be %1', budhead."Budget Name");

                    glbudget.Reset();
                    glbudget.Validate(BudgetName, budgetname);
                    bud_header.Reset();
                    bud_header.SetRange("Budget Name", budgetname);
                    if bud_header.FindFirst() then
                        glbudget.BudgetStatus := bud_header.BudgetStatus;
                    glbudget.Validate(glacc, GLAccNo);
                    if gl.get(GLAccNo) then begin
                        if gl."G/L Budget" = false then
                            Error('Account No. %1 is not Budgeted', gl."No.");
                        glbudget.Description := gl.Name;
                    end
                    else
                        Error('Gl Account Not Found, Current Value :' + GLAccNo);
                    // Evaluate(glbudget.Quater, quater);
                    // Evaluate(glbudget.Is_Supplementry, is_supplement);
                    Evaluate(amt, Amount);
                    if amt <= 0 then
                        Error('Amount must be greater than 0');
                    glbudget.amount := amt;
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
                    glbudget.Insert();
                end;
            }
        }
    }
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



page 50049 oagbudgetsubform
{
    PageType = ListPart;
    //UsageCategory = Administration;
    PopulateAllFields = true;
    //ApplicationArea = all;
    SourceTable = BudgetLines;
    Caption = 'Budget SubForm';
    AutoSplitKey = true;
    Editable = true;
    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(BudgetStatus; Rec.BudgetStatus)
                {
                    // ApplicationArea = all;
                    Visible = false;
                    Editable = false;
                }
                field("Budget name"; Rec."Budget name")
                {
                    Editable = false;
                }
                field(code; Rec.code)
                {
                    Caption = 'G/L Code';
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(annualbudget; Rec.annualbudget)
                {
                    Caption = 'Annual Budget';
                    ApplicationArea = all;
                    DecimalPlaces = 0;
                }
                field(supplementry; Rec.supplementry)
                {
                    Caption = 'Supplementry Budget';
                    ApplicationArea = all;
                    DecimalPlaces = 0;
                    trigger OnDrillDown()
                    var
                        warqurter: Page "Budget Quater";
                        qurter: Record BudgetQuater;
                        budgethead: Page "Oag approved test";
                    begin
                        qurter.Reset();
                        qurter.SetRange(BudgetName, rec."Budget name");
                        qurter.SetRange(glacc, rec.code);
                        qurter.SetRange(Is_Supplementry, qurter.Is_Supplementry::Y);
                        if filtr <> '' then
                            qurter.SetFilter("DimSetId", filtr);
                        // if qurter.FindFirst() then begin
                        warqurter.SetTableView(qurter);
                        if warqurter.RunModal() = Action::None then begin
                            budgethead.linesupdate();
                            budgethead.annualBudet();
                        end;
                        // end;
                    end;
                }
                field(revisedbudget; Rec.revisedbudget)
                {
                    Caption = 'Revised Budget';
                    ApplicationArea = all;
                    DecimalPlaces = 0;
                }
                field("Reallocated Amount"; Rec."Reallocated Amount")
                {
                    ApplicationArea = all;
                    DecimalPlaces = 0;
                    trigger OnDrillDown()
                    var
                        warqurter: Page "Annual Budget Quater";
                        qurter: Record AnnualBudgetQuater;
                        budgethead: Page "Oag approved test";
                    begin
                        qurter.Reset();
                        qurter.SetRange(BudgetName, rec."Budget name");
                        qurter.SetRange(glacc, rec.code);
                        // qurter.SetRange(Is_Supplementry, qurter.Is_Supplementry::Y);
                        if filtr <> '' then
                            qurter.SetFilter("DimSetId", filtr);
                        // if qurter.FindFirst() then begin
                        warqurter.SetTableView(qurter);
                        if warqurter.RunModal() = Action::None then begin
                            budgethead.linesupdate();
                            budgethead.annualBudet();
                        end;
                        // end;
                    end;
                }
                field(Warrants; Rec.warrents)
                {
                    Caption = 'Warrants';
                    ApplicationArea = all;
                    DecimalPlaces = 0;
                    trigger OnDrillDown()
                    var
                        warqurter: Page "Budget Quater";
                        qurter: Record BudgetQuater;
                        budgethead: Page "Oag approved test";
                    begin
                        qurter.Reset();
                        qurter.SetRange(BudgetName, rec."Budget name");
                        qurter.SetRange(glacc, rec.code);
                        qurter.SetRange(Is_Supplementry, qurter.Is_Supplementry::N);
                        if filtr <> '' then
                            qurter.SetFilter("DimSetId", filtr);
                        // if qurter.FindFirst() then begin
                        warqurter.SetTableView(qurter);
                        if warqurter.RunModal() = Action::None then begin
                            budgethead.linesupdate();
                            budgethead.annualBudet();
                        end;
                        // end;
                    end;
                }
                field(encumb; Rec.encumb)
                {
                    Caption = 'Encumberance';
                    ApplicationArea = all;
                    DecimalPlaces = 0;
                    trigger OnDrillDown()
                    var
                        puchaseline: Record "Purchase Line";
                        emcum: page "Encumberance Buffer List";
                        purchead: Record "Purchase Header";
                        budhead: Record "OAG Budget Header";
                        year: Integer;
                        fromdate: date;
                        todate: date;
                        encbuff: Record "Encumerance Buffer Table";
                    begin
                        budhead.Reset();
                        budhead.SetRange("Budget Name", rec."Budget name");
                        if budhead.FindFirst() then begin
                            if budhead.FinancialYear <> '' then
                                evaluate(year, budhead.FinancialYear);
                            evaluate(fromdate, format(year - 1) + '-07-01');
                            evaluate(todate, format(year) + '-06-30');
                        end;

                        // puchaseline.Reset();
                        // puchaseline.SetFilter(Status, '%1|%2|%3', 'Pending Approval', 'Pending Prepayment', 'Released');
                        // puchaseline.SetRange("Order Date", fromdate, todate);
                        // puchaseline.SetRange(postingaccountno, rec.code);
                        // puchaseline.SetRange(paid, false);
                        encbuff.Calc();
                        Commit();
                        encbuff.Reset();
                        encbuff.SetRange("Posting Date", fromdate, todate);
                        if filtr <> '' then
                            encbuff.SetFilter("Dimension Set ID", filtr);
                        encbuff.SetRange("Posting Gl", Rec.code);
                        // puchaseline.SetRange("Qty. Rcd. Not Invoiced", 0); //added by shreya 
                        emcum.SetTableView(encbuff);
                        emcum.RunModal();
                    end;
                }
                field(payments; Rec.payments)
                {
                    Caption = 'Payment';
                    ApplicationArea = all;
                    DecimalPlaces = 0;
                    trigger OnDrillDown()
                    var
                        puchaseline: Record "Budget Payment List";
                        emcum: page "Budget Payment List";
                        year: Integer;
                        budhead: Record "OAG Budget Header";
                        fromdate: date;
                        todate: date;
                    begin
                        budhead.Reset();
                        budhead.SetRange("Budget Name", rec."Budget name");
                        if budhead.FindFirst() then begin
                            if budhead.FinancialYear <> '' then
                                evaluate(year, budhead.FinancialYear);
                            evaluate(fromdate, format(year - 1) + '-07-01');
                            evaluate(todate, format(year) + '-06-30');
                        end;

                        // puchaseline.CalcFields("Rem. amt");
                        puchaseline.SetRange("Posting Date", fromdate, todate);
                        puchaseline.SetRange("Posting G/L", rec.code);
                        // puchaseline.SetFilter("Rem. amt.", '%1', 0);
                        if filtr <> '' then
                            puchaseline.SetFilter("Dimension Set ID", filtr);

                        emcum.SetTableView(puchaseline);
                        emcum.RunModal();
                    end;
                }
                field(fundavailable; Rec.fundavailable)
                {
                    Caption = 'Funds Available';
                    ApplicationArea = all;
                    DecimalPlaces = 0;
                }
            }
        }
    }
    procedure filter(fl: text)
    begin
        filtr := fl;
    end;

    var
        filtr: Text[2000];
}
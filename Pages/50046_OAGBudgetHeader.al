page 50046 "Oag approved test"
{
    Caption = 'OAG Budget Card';
    PageType = Card;
    UsageCategory = Administration;
    // ApplicationArea = all;
    PopulateAllFields = true;
    SourceTable = "OAG Budget Header";
    Editable = true;
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            group("General")
            {
                Caption = 'General';
                field("Budget Name"; Rec."Budget Name")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        if xRec."Budget Name" <> '' then
                            if xRec."Budget Name" <> Rec."Budget Name" then
                                Error('Can not be modified now');
                        // linesupdate();
                    end;
                }
                field(BudgetType; Rec.BudgetType)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Annual Budget Status';
                    trigger OnDrillDown()
                    var
                        annual: Record AnnualBudget;
                        port: XmlPort 50002;
                    begin
                        annualBudet();
                        if rec.BudgetType <> 'Submitted' then begin
                            port.Run();
                            linesupdate();
                        end
                        else begin
                            annual.Reset();
                            annual.SetRange(BudgetName, Rec."Budget Name");
                            if rec.programcode <> '' then
                                annual.SetRange(sd1, rec.programcode);
                            if rec.auditentities <> '' then
                                annual.SetRange(sd2, rec.auditentities);
                            if rec.directorate <> '' then
                                annual.SetRange(sd3, rec.directorate);
                            if rec.funding <> '' then
                                annual.SetRange(sd4, rec.funding);
                            if rec.projectfilter <> '' then
                                annual.SetRange(sd5, rec.projectfilter);
                            if rec.fundcode <> '' then
                                annual.SetRange(sd6, rec.fundcode);
                            if rec.budgetoutput <> '' then
                                annual.SetRange(sd7, rec.budgetoutput);
                            if annual.FindSet() then
                                page.Run(page::"Annual Budget Entry", annual);
                        end;
                    end;
                }
                field(BudgetStatus; Rec.BudgetStatus)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Budget Status';
                }
                field(FinancialYear; Rec.FinancialYear)
                {
                    ApplicationArea = all;
                    Caption = 'Financial Year';
                    trigger OnValidate()
                    var
                        year: Integer;
                        lines: Record BudgetLines;
                    begin
                        if xRec.FinancialYear <> '' then
                            if xRec.FinancialYear <> Rec.FinancialYear then
                                Error('Can not be modified now');
                    end;
                }
            }
            group(Lines)
            {
                part(budgetline; oagbudgetsubform)
                {
                    Editable = false;
                    SubPageLink = BudgetStatus = FIELD(BudgetStatus), "Budget Name" = field("Budget Name");
                    ApplicationArea = All;
                }
            }
            group(Filters)
            {
                // Visible = false;
                field(datefilter; Rec.datefilter)
                {
                    // ExtendedDatatype = Masked;
                    Visible = false;
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        refrsh();
                    end;
                }
                field(glaccountfilter; Rec.glaccountfilter)
                {
                    Caption = 'G/L Account Filter';
                    ApplicationArea = all;
                    // LookupPageId = "G/L Account List";
                    trigger OnValidate()
                    begin
                        refrsh();
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        gl: Record "G/L Account";
                    begin
                        gl.Reset();
                        gl.SetRange("G/L Budget", true);
                        if page.RunModal(page::"G/L Account List", gl) = Action::LookupOK then begin
                            Rec.Validate(glaccountfilter, gl."No.");
                            refrsh();
                        end;
                    end;
                }
                // field(glaccountcategory; Rec.glaccountcategory)
                // {
                //     // ApplicationArea = all;
                // }
                // field(incomebalance; Rec.incomebalance)
                // {
                //     // ApplicationArea = all;
                // }
                // field(programcode; Rec.programcode)
                // {
                //     ApplicationArea = all;
                //     Caption = 'Programme Code';
                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         DimensionValue: Record "Dimension Value";
                //     begin
                //         exit(DimensionValue.LookUpDimFilter(GLSetup."Global Dimension 1 Code", Text));
                //     end;

                //     trigger OnValidate()
                //     begin
                //         linesupdate();
                //     end;
                // }
                // field(directorate; Rec.directorate)
                // {
                //     Caption = 'Directorate Code';
                //     ApplicationArea = all;
                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         DimensionValue: Record "Dimension Value";
                //     begin
                //         exit(DimensionValue.LookUpDimFilter(GLSetup."Global Dimension 2 Code", Text));
                //     end;

                //     trigger OnValidate()
                //     begin
                //         linesupdate();
                //     end;
                // }
                // field(projectfilter; Rec.projectfilter)
                // {
                //     ApplicationArea = all;
                //     Caption = 'Project Code';
                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         DimensionValue: Record "Dimension Value";
                //     begin
                //         exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 6 Code", Text));
                //     end;

                //     trigger OnValidate()
                //     begin
                //         linesupdate();
                //     end;
                // }
                // field(budgetoutput; Rec.budgetoutput)
                // {
                //     ApplicationArea = all;
                //     Caption = 'Budget Output';
                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         DimensionValue: Record "Dimension Value";
                //     begin
                //         exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 7 Code", Text));
                //     end;

                //     trigger OnValidate()
                //     begin
                //         linesupdate();
                //     end;
                // }
                // field(auditentities; Rec.auditentities)
                // {
                //     Caption = 'Audit Entities';
                //     ApplicationArea = all;
                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         DimensionValue: Record "Dimension Value";
                //     begin
                //         exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 9", Text));
                //     end;

                //     trigger OnValidate()
                //     begin
                //         linesupdate();
                //     end;
                // }
                // field(funding; Rec.funding)
                // {
                //     Caption = 'Funding Source';
                //     ApplicationArea = all;
                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         DimensionValue: Record "Dimension Value";
                //     begin
                //         exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 4 Code", Text));
                //     end;

                //     trigger OnValidate()
                //     begin
                //         linesupdate();
                //     end;
                // }
                // field(fundcode; Rec.fundcode)
                // {
                //     Caption = 'Fund Code';
                //     ApplicationArea = all;
                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         DimensionValue: Record "Dimension Value";
                //     begin
                //         exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 3 Code", Text));
                //     end;

                //     trigger OnValidate()
                //     begin
                //         linesupdate();
                //     end;
                // }
                // ////pru neha 3-9-23
                // field(AuditAssign; Rec.AuditAssign)
                // {
                //     Caption = 'Vote/Cost Center';
                //     ApplicationArea = all;
                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         DimensionValue: Record "Dimension Value";
                //     begin
                //         exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 5 Code", Text));
                //     end;

                //     trigger OnValidate()
                //     begin
                //         linesupdate();
                //     end;
                // }
                // field(BudgetCategory; Rec.BudgetCategory)
                // {
                //     Caption = 'Budget Category';
                //     ApplicationArea = all;
                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         DimensionValue: Record "Dimension Value";
                //     begin
                //         exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 8 code", Text));
                //     end;

                //     trigger OnValidate()
                //     begin
                //         linesupdate();
                //     end;
                // }
                // field("Audit Type"; Rec."Audit Type")
                // {
                //     ApplicationArea = all;
                //     trigger OnLookup(var Text: Text): Boolean
                //     var
                //         DimensionValue: Record "Dimension Value";
                //     begin
                //         exit(DimensionValue.LookUpDimFilter(GLSetup."Shortcut Dimension 10", Text));
                //     end;
                // }
                /////////
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Dimension)
            {
                ApplicationArea = all;
                Promoted = true;
                trigger OnAction()
                var
                    dim: Integer;
                    Values: List of [Text];
                    val: text;
                begin
                    dimfilter := DimensionSetIDFilter.LookupFilter;
                    CurrPage.budgetline.Page.filter(dimfilter);
                    // Message(dimfilter);
                    refrsh();
                end;
            }
            action("Fund available r")
            {

            }
            action(Refresh)
            {
                Image = Refresh;
                ApplicationArea = all;
                Promoted = true;
                trigger OnAction()

                begin
                    refrsh();
                end;
            }
            action(Refresh2)
            {
                Image = Refresh;
                ApplicationArea = all;
                Promoted = true;
                trigger OnAction()
                var
                    vle: Record "Vendor Ledger Entry";
                    purinvline: Record "Purch. Inv. Line";
                    purrec: Record "Purch. Rcpt. Header";
                    puline: Record "Purchase Line";
                begin
                    vle.Reset();
                    vle.SetRange("Document Type", vle."Document Type"::Invoice);
                    vle.setFilter("Closed by Entry No.", '<>%1', 0);
                    if vle.FindFirst() then begin
                        repeat
                            purinvline.Reset();
                            purinvline.SetRange("Document No.", vle."Document No.");
                            if purinvline.FindFirst() then begin
                                repeat
                                    if purinvline."Receipt No." <> '' then begin
                                        purrec.Reset();
                                        purrec.SetRange("No.", purinvline."Receipt No.");
                                        if purrec.FindFirst() then begin
                                            puline.Reset();
                                            puline.SetRange("Document No.", purrec."Order No.");
                                            if puline.FindFirst() then
                                                repeat
                                                    puline.paid := true;
                                                    puline.Modify();
                                                until puline.Next() = 0;
                                        end;
                                    end;
                                until purinvline.Next() = 0;
                            end;
                        until vle.Next() = 0;
                    end;
                end;
            }
            action(ReAllocatedLines)
            {
                Image = AllLines;
                ApplicationArea = all;
                Promoted = true;
                Caption = 'Posted Reallocated Lines';
                trigger OnAction()
                var
                    lines: Record BudgetQuater;
                begin
                    lines.Reset();
                    lines.SetRange(BudgetName, rec."Budget Name");
                    lines.SetRange(isreallocated, true);
                    if lines.FindFirst() then
                        page.RunModal(page::"Budget Quater", lines);
                end;
            }
            // action("Export")
            // {
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     ApplicationArea = All;
            //     trigger OnAction()
            //     begin
            //         addHeader();
            //         addline();
            //         exportdata();
            //     end;
            // }
        }
    }
    local procedure addheader()
    var
        BH: Record "OAG Budget Header";
    begin
        excelbuff.Reset();
        excelbuff.DeleteAll();
        excelbuff.NewRow();
        excelbuff.AddColumn('Header 1', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.CreateNewBook('Header');
        excelbuff.WriteSheet('Budget', '', UserId);
    end;

    local procedure addline()
    var
        BH: Record "Oag budget header";
        line: Record BudgetLines;
    begin
        excelbuff.DeleteAll();
        excelbuff.SetCurrent(0, 0);
        excelbuff.SelectOrAddSheet('Lines');
        excelbuff.NewRow();
        excelbuff.AddColumn('Document No.', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Document No.', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Document No.', false, '', false, false, false, '', excelbuff."Cell Type"::Text);

        line.Reset();
        line.SetRange("Budget name", rec."Budget Name");
        line.SetRange(code, line.code);
        if line.FindFirst() then
            repeat

                excelbuff.NewRow();
                excelbuff.AddColumn(line.code, false, '', false, false, false, '', excelbuff."Cell Type"::Text);
            until line.Next() = 0;
        excelbuff.WriteSheet('line', '', UserId);
    end;

    local procedure exportdata()
    var
        myInt: Integer;
    begin
        excelbuff.CloseBook();
        excelbuff.SetFriendlyFilename(StrSubstNo('Budget', CurrentDateTime, UserId));
        excelbuff.OpenExcel();
    end;

    var
        excelbuff: Record "Excel Buffer" temporary;

    procedure refrsh()
    var
        purline: Record "Purch. Inv. Line";
        itemrec: Record item;
        invepostset: Record "General Posting Setup";
        farec: Record "Fixed Asset";
        fapostset: Record "FA Posting Group";
        PIH: Record "Purch. Inv. Header";
    begin
        //Prepay
        PIH.Reset();
        PIH.SetRange("Prepayment Order No.", '');
        if PIH.FindFirst() then
            repeat
                purline.Reset();
                purline.SetRange("Document No.", PIH."No.");
                if purline.FindFirst() then
                    repeat
                        if purline.Type = purline.Type::Item then
                            if itemrec.get(purline."No.") then
                                if invepostset.get(purline."Location Code", itemrec."Inventory Posting Group") then
                                    purline.postingaccountno := invepostset."Purch. Account";
                        if purline.type = purline.type::"G/L Account" then
                            purline.postingaccountno := purline."No.";
                        if purline.Type = purline.Type::"Fixed Asset" then
                            if farec.get(purline."No.") then begin
                                fapostset.SetRange(Code, FARec."FA Posting Group");
                                if fapostset.FindFirst() then
                                    purline.postingaccountno := fapostset."Acquisition Cost Account";
                            end;
                        purline.Modify();
                    until purline.Next() = 0;
            until PIH.Next() = 0;
        if Rec."Budget Name" <> '' then begin
            linesupdate();
            annualBudet();
        end;
    end;

    trigger OnOpenPage()
    var
        budhead: Record "OAG Budget Header";
    begin
        Clear(Rec.datefilter);
        GLSetup.get();
        if Rec."Budget Name" <> '' then begin
            linesupdate();
            annualBudet();
            budhead.Reset();
            rec.selected := true;
            rec.Modify(true);
            budhead.Reset();
            budhead.SetRange("Budget Name", rec."Budget Name");
            if not budhead.FindFirst() then begin
                repeat
                    budhead.selected := false;
                    budhead.Modify();
                until budhead.Next() = 0;
            end
            else begin
                budhead.selected := true;
                budhead.Modify();
            end;
        end;
    end;

    procedure annualBudet()
    var
        annual: Record AnnualBudget;
    begin
        annual.Reset();
        annual.SetRange(BudgetName, rec."Budget Name");
        if annual.FindFirst() then
            rec.BudgetType := 'Submitted'
        else
            Rec.BudgetType := 'Click here to Upload';
    end;

    procedure Setdatefilter(fromDate: Date; Todate: Date)
    begin
        fDate := fromDate;
        tdate := todate;
    end;

    procedure setdim(Dim: text)
    begin
        dimfilter := Dim;
    end;

    procedure addlines()
    var
        lines: Record BudgetLines;
        vendledger: Record "Vendor Ledger Entry";
        gl: Record "G/L Account";
        quaterbudget: Record BudgetQuater;
        quaterbudget2: Record AnnualBudgetQuater;
        annualbud: Record AnnualBudget;
        genjnl: Record "Gen. Journal Line";
        purchead: Record "Purchase Header";
        Pline: Record "Purchase Line";
        purinvhead: Record "Purch. Inv. Header";
        purinvline: Record "Purch. Inv. Line";
        itemrec: Record Item;
        invsetup: Record "Inventory Posting Setup";
        fromdate: date;
        todate: date;
        year: Integer;
        vendled: Record "Vendor Ledger Entry";
        glentry: Record "G/L Entry";
        annbal: Decimal;
        supplimbal: Decimal;
        warrentbal: Decimal;
        allocbal: Decimal;
        encumbbal: Decimal;
        paymbal: Decimal;
        fapostingsetup: Record 5606;
        FARec: Record "Fixed Asset";
        puchaseline: Record "Purchase Line";
        genled: page "General Ledger Entries";
        budpaylist: Record "Budget Payment List";
        purrecpt: Record "Purch. Rcpt. Header";
        encum: Record "Encumerance Buffer Table";
    begin
        if Rec.FinancialYear <> '' then
            evaluate(year, rec.FinancialYear);
        if fDate = 0D then
            evaluate(fromdate, format(year - 1) + '-07-01') else
            fromdate := fDate;
        if tdate = 0D then
            evaluate(todate, format(year) + '-06-30') else
            todate := tdate;

        purchead.Reset();
        // purchead.SetFilter(Status, '<>%1', purchead.Status::Open);
        purchead.SetRange("Posting Date", fromdate, todate);
        if purchead.FindFirst() then
            repeat
                puchaseline.Reset();
                puchaseline.SetRange("Document No.", purchead."No.");
                if puchaseline.FindFirst() then
                    repeat
                        puchaseline."Order Date" := purchead."Posting Date";
                        puchaseline.status := Format(purchead.Status);
                        puchaseline.Modify();
                    until puchaseline.Next() = 0;
            until purchead.Next() = 0;
        purchead.Reset();

        gl.Reset();
        if Rec.glaccountfilter <> '' then
            gl.SetFilter("No.", Rec.glaccountfilter);
        gl.SetRange("G/L Budget", true);
        if gl.FindSet() then
            repeat
                Clear(annbal);

                Clear(supplimbal);
                Clear(warrentbal);
                Clear(encumbbal);
                Clear(paymbal);
                Clear(allocbal);

                lines.Reset();
                lines.BudgetStatus := rec.BudgetStatus;
                lines."Budget name" := Rec."Budget Name";
                lines.code := gl."No.";
                lines.Name := gl.Name;
                annualbud.Reset();
                annualbud.SetRange(BudgetName, rec."Budget Name");
                annualbud.SetRange(glacc, gl."No.");
                if dimfilter <> '' then
                    annualbud.SetFilter(DimSetId, dimfilter);
                if annualbud.FindSet() then begin
                    repeat
                        annbal += annualbud.amount;
                    until annualbud.Next() = 0;
                end;
                quaterbudget.Reset();
                quaterbudget.SetRange(BudgetName, rec."Budget Name");
                quaterbudget.SetRange(glacc, gl."No.");
                if dimfilter <> '' then
                    quaterbudget.SetFilter(DimSetId, dimfilter);
                if quaterbudget.FindSet() then begin
                    repeat
                        if quaterbudget.Is_Supplementry = quaterbudget.Is_Supplementry::Y then
                            supplimbal += quaterbudget.amount;
                        if quaterbudget.Is_Supplementry = quaterbudget.Is_Supplementry::N then
                            warrentbal += quaterbudget.amount;
                    until quaterbudget.Next() = 0;


                end;

                //h.d 
                quaterbudget2.Reset();
                quaterbudget2.SetRange(BudgetName, rec."Budget Name");
                quaterbudget2.SetRange(glacc, gl."No.");
                if dimfilter <> '' then
                    quaterbudget2.SetFilter(DimSetId, dimfilter);
                if quaterbudget2.FindSet() then begin
                    repeat
                        allocbal += quaterbudget2.amount;
                    until quaterbudget2.Next() = 0;
                end;



                // purchead.Reset();
                // purchead.SetFilter(Status, '%1|%2|%3', purchead.Status::Released, purchead.Status::"Pending Approval", purchead.Status::"Pending Prepayment");
                // if Rec.datefilter <> '' then
                //     purchead.SetFilter("Posting Date", Rec.datefilter)
                // else
                //     purchead.SetRange("Posting Date", fromdate, todate);

                // if purchead.FindSet() then
                //     repeat
                //         Pline.Reset();
                //         Pline.SetRange("Document No.", purchead."No.");
                //         if dimfilter <> '' then
                //             Pline.SetFilter("Dimension Set ID", dimfilter);
                //         if purchead."Document Type" = purchead."Document Type"::Invoice then
                //             Pline.SetRange("Receipt No.", '');
                //         Pline.SetRange(paid, false);
                //         if Pline.FindSet() then
                //             repeat
                // purrecpt.Reset();
                // purrecpt.SetRange("Order No.", Pline."Document No.");
                // if purrecpt.FindFirst() then begin
                //     purinvline.Reset();
                //     purinvline.SetRange("Receipt No.", purrecpt."No.");
                // if rec.fundcode <> '' then begin
                //     if rec.fundcode = ShortcutDimensionCode[3] then begin
                //         if gl."No." = Pline.postingaccountno then
                //             encumbbal += pline."Amount Including VAT";
                //     end
                //     else
                //         encumbbal += 0;
                // end;
                // end else
                //     if gl."No." = Pline.postingaccountno then
                //         encumbbal += pline."Amount Including VAT";
                // if rec.funding <> '' then begin
                //     if rec.fundcode = ShortcutDimensionCode[4] then
                //         if gl."No." = Pline.postingaccountno then
                //             encumbbal += pline."Amount Including VAT";
                // end else
                //     purinvline.SetRange("Rem. Amt.", 0);
                //     if not purinvline.FindFirst() then
                //         if gl."No." = Pline.postingaccountno then
                //             encumbbal += pline."Amount Including VAT";
                // end else begin
                encum.Calc();
                encum.Reset();
                encum.SetRange("Posting Date", fromdate, todate);
                if dimfilter <> '' then
                    encum.SetFilter("Dimension Set ID", dimfilter);
                if encum.FindFirst() then
                    repeat
                        if gl."No." = encum."Posting Gl" then
                            encumbbal += (encum.Amount);
                    until encum.Next() = 0;
                // end;
                // Message(Pline."Document No.");
                // if Pline.Type = pline.Type::"G/L Account" then
                //     if gl."No." = Pline."No." then begin
                //         encumbbal += pline."Amount Including VAT";
                //     end;
                // if Pline.Type = pline.type::Item then
                //     if itemrec.get(pline."No.") then begin
                //         invsetup.Reset();
                //         invsetup.SetRange("Location Code", Pline."Location Code");
                //         invsetup.SetRange("Invt. Posting Group Code", itemrec."Inventory Posting Group");
                //         if invsetup.FindFirst() then begin
                //             if gl."No." = invsetup."Inventory Account" then
                //                 encumbbal += pline."Amount Including VAT";
                //         end;
                //     end;
                // if Pline.Type = pline.type::"Fixed Asset" then begin
                //     if FARec.get(Pline."No.") then begin
                //         fapostingsetup.SetRange(Code, FARec."FA Posting Group");
                //         if gl."No." = fapostingsetup."Acquisition Cost Account" then
                //             encumbbal += Pline."Amount Including VAT";
                //     end;
                // end;
                //         until Pline.Next() = 0;
                // until purchead.Next() = 0;

                // vendled.reset;
                // if Rec.datefilter <> '' then
                //     vendled.SetFilter("Posting Date", Rec.datefilter)
                // else
                //     vendled.SetRange("Posting Date", fromdate, todate);
                // vendled.SetRange("Document Type", vendled."Document Type"::Payment);
                // if vendled.FindSet() then
                //     repeat
                //         purinvhead.Reset();
                //         purinvhead.SetRange("Vendor Invoice No.", vendled."Applies-to Ext. Doc. No.");
                //         if purinvhead.FindSet() then
                //             repeat
                //                 purinvline.Reset();
                //                 if Rec.datefilter <> '' then
                //                     purinvline.SetFilter("Posting Date", Rec.datefilter)
                //                 else
                //                     purinvline.SetRange("Posting Date", fromdate, todate);
                //                 purinvline.SetRange("Document No.", purinvhead."No.");
                //                 purinvline.SetFilter("Rem. Amt.", '%1', 0);
                //                 if dimfilter <> '' then
                //                     purinvline.SetFilter("Dimension Set ID", dimfilter);
                //                 if purinvline.FindSet() then
                //                     repeat
                //                         if gl."No." = purinvline.postingaccountno then
                //                             if purinvline."WHT Paid" = true then
                //                                 paymbal += purinvline."Amount Including VAT"
                //                             else
                //                                 paymbal += purinvline."Amount Including VAT" - purinvline."WHT Amount" - ((purinvline."Amount Including VAT" - purinvline.Amount) / 3);
                //                     // if purinvline.type = purinvline.Type::Item then begin
                //                     //     invsetup.Reset();
                //                     //     if invsetup.get(purinvline."Location Code", purinvline."Posting Group") then;
                //                     //     if gl."No." = invsetup."Inventory Account" then
                //                     //         paymbal += purinvline."Amount Including VAT";
                //                     // end;
                //                     // if purinvline.type = purinvline.Type::"G/L Account" then begin
                //                     //     if gl."No." = purinvline."No." then
                //                     //         paymbal += purinvline."Amount Including VAT";
                //                     // end;
                //                     // if purinvline.type = purinvline.Type::"Fixed Asset" then begin
                //                     //     if fapostingsetup.get(purinvline."Posting Group") then
                //                     //         if gl."No." = fapostingsetup."Acquisition Cost Account" then
                //                     //             paymbal += purinvline."Amount Including VAT";
                //                     // end;
                //                     until purinvline.Next() = 0;
                //             until purinvhead.Next() = 0;
                //     until vendled.Next() = 0;

                budpaylist.Reset();
                budpaylist.SetRange("Posting Date", fromdate, todate);
                if dimfilter <> '' then
                    budpaylist.SetFilter("Dimension Set ID", dimfilter);
                if budpaylist.FindFirst() then
                    repeat
                        if budpaylist."Posting G/L" = gl."No." then
                            paymbal += budpaylist.Amount;
                    until budpaylist.Next() = 0;

                lines.annualbudget := annbal;
                lines."Reallocated Amount" := allocbal;
                lines.warrents := warrentbal;
                lines.supplementry := supplimbal;
                lines.encumb := encumbbal;
                lines.payments := paymbal;
                lines.revisedbudget := allocbal + annbal + supplimbal;//h.d 
                lines.fundavailable := warrentbal - encumbbal - paymbal;
                lines.Insert();
            until gl.Next() = 0;
    end;

    procedure linesupdate()
    var
        lines: Record BudgetLines;
        vendledger: Record "Vendor Ledger Entry";
        gl: Record "G/L Account";
        budetentry: Record BudgetQuater;
        annualbud: Record AnnualBudget;
        genjnl: Record "Gen. Journal Line";
        purchead: Record "Purchase Header";
        Pline: Record "Purchase Line";
        itemrec: Record Item;
        invsetup: Record "Inventory Posting Setup";
        fromdate: date;
        todate: date;
        year: Integer;
        glentry: Record "G/L Entry";
        puchaseline: Record "Purchase Line";
    begin


        lines.Reset();
        // lines.SetRange(BudgetStatus, Rec.BudgetStatus);
        lines.SetRange("Budget name", rec."Budget Name");
        if lines.FindSet() then begin
            lines.DeleteAll();
            addlines();
        end
        else begin
            addlines();
        end;
    end;

    var
        GLSetup: Record "General Ledger Setup";
        Label1: Text[100];
        DimensionSetIDFilter: Page "Dimension Set ID Filter";
        dimfilter: Text;
        fDate: Date;
        TDate: Date;
        DimMgt: Codeunit DimensionManagement;
        ShortcutDimensionCode: array[8] of Code[20];
}
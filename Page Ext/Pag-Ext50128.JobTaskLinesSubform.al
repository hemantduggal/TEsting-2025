pageextension 50128 "Job Task Lines Subform" extends "Job Task Lines Subform"
{
    layout
    {
        modify("Schedule (Total Cost)")//vishal 05082025
        {
            Visible = false;
        }
        modify("Usage (Total Cost)")
        {
            Visible = false;
        }
        modify("contract (Total price)")
        {
            Visible = false;
        }
        modify("Contract (Invoiced Price)")
        {
            Visible = false;
        }
        addafter(Description)
        {
            field("Send to PO"; Rec."Send to PO")
            {
                ApplicationArea = all;
            }
            field("Cmpleted PO"; Rec."Cmpleted PO")
            {
                ApplicationArea = all;
                caption = 'Completed PO';
            }
            field("Project Evaluation"; Rec."Project Evaluation")
            {
                ApplicationArea = all;
            }
            field("Task extended closure Date"; Rec."Task extended closure Date")
            {
                ApplicationArea = all;
            }
            field("Task completed"; Rec."Task completed")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        addafter("Create &Sales Invoice")
        {

            //     action("Create Purchase Order")
            //     {
            //         ApplicationArea = all;
            //         Promoted = true;
            //         PromotedCategory = Process;
            //         PromotedIsBig = true;
            //         trigger OnAction()
            //         var
            //             pm: record "Purchase Header";
            //             pm1: record "Purchase Header";
            //             pm2: record "Purchase Header";
            //             line: record "Project Budget";
            //             J: record Job;
            //             P: page "Purchase Order";
            //             lineno: integer;
            //             purchpay: record "Purchases & Payables Setup";
            //             Noseriemgmt: Codeunit NoSeriesManagement;
            //             Pl: record "Purchase Line";
            //             Pl1: record "Purchase Line";
            //             jt: record "Job Task";
            //             PLLineNo: integer;
            //             Jobtaskline: record "Job Planning Line";
            //             qty: decimal;
            //             amt: Decimal;
            //             item: code[20];
            //             typ: Enum "Purchase Line Type";



            //         begin
            //             purchpay.Get();

            //             Clear(qty);
            //             Clear(item);
            //             Clear(amt);
            //             Pm1.Reset();

            //             pm1.SetRange("Job Task No.", Rec."Job No.");
            //             if pm1.FindFirst() then begin
            //                 Pl1.Reset();
            //                 pl1.SetRange("Document Type", pm1."Document Type");
            //                 pl1.SetRange("Document No.", pm1."No.");
            //                 if pl1.FindLast() then
            //                     lineno := pl1."Line No."
            //                 else
            //                     lineno := 0;

            //                 j.Reset();
            //                 j.SetRange("No.", rec."Job No.");
            //                 if j.FindFirst() then;

            //                 //if order already exists add lines
            //                 jt.Reset();
            //                 jt.SetRange("Job No.", Rec."Job No.");
            //                 jt.SetRange("Send to PO", True);
            //                 jt.SetRange("Cmpleted PO", false);
            //                 if jt.FindFirst() then
            //                     repeat
            //                         // Jobtaskline.Reset();
            //                         // Jobtaskline.SetRange("Job No.", jt."Job No.");
            //                         // Jobtaskline.SetRange("Job Task No.", jt."Job Task No.");
            //                         // Jobtaskline.SetRange("No.", Jobtaskline."No.");
            //                         // if Jobtaskline.FindFirst() then
            //                         //     repeat
            //                         //         qty += Jobtaskline.Quantity;
            //                         //         item := Jobtaskline."No.";
            //                         //         amt += Jobtaskline."Line Amount";
            //                         //         typ := Jobtaskline.Type;
            //                         //         Message('%1..%2', qty, item);
            //                         //     until Jobtaskline.Next() = 0;
            //                         lineno += 10000;
            //                         pl.Init();
            //                         pl."Document Type" := pm1."Document Type";
            //                         pl."Document No." := pm1."No.";
            //                         pl."Line No." := lineno;
            //                         pl.Insert();
            //                         pl."Project No" := j."No.";
            //                         pl.Quantity := qty;
            //                         pl."No." := item;
            //                         pl.Amount := amt;
            //                         // Evaluate(typ, ty);
            //                         pl.Type := typ;
            //                         pl."Task No" := jt."Job Task No.";
            //                         // pl.Amount := jt.b
            //                         jt."Cmpleted PO" := true;
            //                         pl.Modify();
            //                         jt.Modify();
            //                     // pl.Modify();
            //                     until jt.Next() = 0;
            //                 Message('Purchase order Modified ..%1', pm1."No.");
            //                 CurrPage.Editable(false);
            //                 if Dialog.Confirm('Do you want to open the page') then
            //                     Page.Run(Page::"Purchase Order", pm1);
            //             end else begin
            //                 j.Reset();
            //                 j.SetRange("No.", rec."Job No.");
            //                 if j.FindFirst() then;
            //                 pm2.Init();
            //                 pm2."Document Type" := pm2."Document Type"::Order;
            //                 pm2."No." := Noseriemgmt.GetNextNo(purchpay."Order Nos.", Today, true);
            //                 pm2.Insert();
            //                 pm2.Validate("Buy-from Vendor No.", j."Vendor Code");
            //                 pm2."Job Task No." := rec."Job No.";
            //                 pm2."No. Series" := purchpay."Order Nos.";
            //                 pm2.Modify();
            //                 pl.Reset();
            //                 pl.SetRange("Document No.", pm2."No.");
            //                 pl.SetRange("Document Type", pm2."Document Type"::Order);
            //                 if pl.findfirst() then begin
            //                     repeat
            //                         // Jobtaskline.Reset();
            //                         // Jobtaskline.SetRange("Job No.", jt."Job No.");
            //                         // Jobtaskline.SetRange("Job Task No.", jt."Job Task No.");
            //                         // Jobtaskline.SetRange("No.", Jobtaskline."No.");
            //                         // if Jobtaskline.FindFirst() then
            //                         //     repeat
            //                         //         qty += Jobtaskline.Quantity;
            //                         //         item := Jobtaskline."No.";
            //                         //         amt += Jobtaskline."Line Amount";
            //                         //         Message('%1..%2', qty, item);
            //                         //         typ := Jobtaskline.Type;
            //                         //     until Jobtaskline.Next() = 0;
            //                         lineno += 10000;
            //                         pl."Document Type" := pm2."Document Type";
            //                         pl."Document No." := pm2."No.";
            //                         pl."Line No." := lineno;
            //                         pl."Project No" := j."No.";
            //                         pl."Task No" := jt."Job Task No.";
            //                         pl.Quantity := qty;
            //                         pl."No." := item;
            //                         pl.Amount := amt;
            //                         // Evaluate(typ, ty);
            //                         pl.Type := typ;
            //                         jt."Cmpleted PO" := true;
            //                         pl.Modify();
            //                         jt.Modify();
            //                     until pl.Next() = 0;

            //                     Message('Purchase order Created..%1', pm2."No.");
            //                     CurrPage.Editable(false);
            //                     if Dialog.Confirm('Do you want to open the page') then
            //                         Page.Run(Page::"Purchase Order", pm2);

            //                 end
            //                 else begin
            //                     j.Reset();
            //                     j.SetRange("No.", rec."Job No.");
            //                     if j.FindFirst() then;
            //                     // pm2.validate("Buy-from Vendor Name");
            //                     jt.Reset();
            //                     jt.SetRange("Job No.", j."No.");
            //                     jt.SetRange("Send to PO", True);
            //                     jt.SetRange("Cmpleted PO", false);
            //                     if jt.FindFirst() then
            //                         repeat
            //                             // Jobtaskline.Reset();
            //                             // Jobtaskline.SetRange("Job No.", jt."Job No.");
            //                             // Jobtaskline.SetRange("Job Task No.", jt."Job Task No.");
            //                             // Jobtaskline.SetRange("No.", Jobtaskline."No.");
            //                             // if Jobtaskline.FindFirst() then
            //                             //     repeat
            //                             //         qty += Jobtaskline.Quantity;
            //                             //         item := Jobtaskline."No.";
            //                             //         Message('%1..%2', qty, item);
            //                             //         amt += Jobtaskline."Line Amount";
            //                             //         typ := Jobtaskline.Type;
            //                             //     until Jobtaskline.Next() = 0;
            //                             lineno += 10000;
            //                             pl.Init();
            //                             pl."Document Type" := pm2."Document Type";
            //                             pl."Document No." := pm2."No.";
            //                             pl."Line No." := lineno;
            //                             pl.Insert();
            //                             pl."Project No" := j."No.";
            //                             pl."Task No" := jt."Job Task No.";
            //                             pl.Quantity := qty;
            //                             pl."No." := item;
            //                             pl.Amount := amt;
            //                             // Evaluate(typ, ty);
            //                             pl.Type := typ;
            //                             // pl.Amount := jt.b
            //                             jt."Cmpleted PO" := true;
            //                             pl.Modify();
            //                             jt.Modify();
            //                         // pl.Modify();
            //                         until jt.Next() = 0;
            //                     // pm2.Modify();
            //                     Message('Purchase order Created..%1', pm2."No.");
            //                     CurrPage.Editable(false);
            //                     if Dialog.Confirm('Do you want to open the page') then
            //                         Page.Run(Page::"Purchase Order", pm2);

            //                 end;
            //             end;


            //         end;

            //     }
        }//uncomment 02062025
    }
}

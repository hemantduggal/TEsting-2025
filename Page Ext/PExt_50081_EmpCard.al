pageextension 50081 EmpCardExt extends "Employee Card"
{
    layout
    {
        modify(Personal)
        {
            Editable = false;
        }
        modify("Address & Contact")
        {
            Editable = false;
        }
        modify(Administration)
        {
            Editable = false;
        }
        modify(General)
        {
            Editable = false;
        }
        modify("Application Method")
        {
            Editable = false;
        }
        modify("Bank Branch No.")
        {
            Editable = false;
        }
        modify("Bank Account No.")
        {
            Editable = false;
        }
        modify(IBAN)
        {
            Editable = false;
        }
        modify("SWIFT Code")
        {
            Editable = false;
        }
        modify("Employee Posting Group")
        {
            Editable = true;
        }
        moveafter("Last Name"; "no.")
        addafter("SWIFT Code")
        {
            field("Bank Code"; Rec."Bank Code")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Bank Name"; Rec."Bank Name")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Branch Code"; Rec."Branch Code")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Branch Name"; Rec."Branch Name")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("TIN No."; Rec."TIN No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(NSSF; Rec.NSSF)
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
        // Add changes to page layout here
    }

    actions
    {
        addafter(Contact)
        {
            action("Create Vendor")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    vend: Record Vendor;
                    vend2: Record Vendor;
                    vendcard: Page "Vendor Card";
                    bank: Record "Vendor Bank Account";
                begin
                    Rec.TestField("Bank Account No.");
                    // Rec.TestField("Bank Branch No.");
                    Rec.TestField("Branch Code");
                    Rec.TestField("Bank Code");
                    Rec.TestField("Bank Name");
                    Rec.TestField("TIN No.");
                    vend.Reset();
                    vend.SetRange("Emp. No.", Rec."No.");
                    if not vend.FindFirst() then begin
                        vend2.Init();
                        vend2."No." := Rec."No.";
                        if vend2.Insert(true) then begin
                            vend2.Name := rec.FullName();
                            vend2.Address := Rec.Address;
                            vend2.city := Rec.City;
                            vend2."Emp. No." := Rec."No.";
                            vend2."Vendor Type" := vend2."Vendor Type"::Staff;
                            vend2."Currency Code" := 'UGX';
                            vend2."VAT Registration No." := Rec."TIN No.";
                            vend2."Gen. Bus. Posting Group" := 'DOMESTIC';
                            vend2."Vendor Posting Group" := 'OTHER EMP PAYABLE';
                            vend2.status := vend2.status::Approved;

                            bank.Init();
                            bank."Vendor No." := Rec."No.";
                            bank.Code := Rec."Bank Code";
                            bank.Name := Rec."Bank Name";
                            bank."Bank Account No." := Rec."Bank Account No.";
                            bank."Bank Branch No." := Rec."Bank Branch No.";
                            bank.Status := bank.Status::Released;
                            bank.Insert(true);
                            vend2."Preferred Bank Account Code" := bank.Code;
                            vend2.Modify();

                            vend2.Reset();
                            vend2.SetRange("No.", Rec."No.");
                            vendcard.SetTableView(vend2);
                            vendcard.Run();
                        end;
                    end
                    else begin
                        Error('Already Created!');
                    end;
                end;
            }
        }
        // Add changes to page actions here
    }
    trigger OnDeleteRecord(): Boolean
    begin
        // UserSetup.RESET;
        // UserSetup.SETRANGE("User ID", USERID);
        // UserSetup.SETFILTER(UserSetup."Employee Master", '%1', UserSetup."Employee Master"::View);
        // IF UserSetup.FINDFIRST THEN
        ERROR('You can not delete the Employee Master');
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        // UserSetup.RESET;
        // UserSetup.SETRANGE("User ID", USERID);
        // UserSetup.SETFILTER(UserSetup."Employee Master", '%1', UserSetup."Employee Master"::View);
        // IF UserSetup.FINDFIRST THEN
        //     CurrPage.EDITABLE(FALSE);
        ERROR('You do not have Permission to insert employee Details');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        // UserSetup.RESET;
        // UserSetup.SETRANGE("User ID", USERID);
        // UserSetup.SETFILTER(UserSetup."Employee Master", '%1', UserSetup."Employee Master"::View);
        // IF UserSetup.FINDFIRST THEN
        //     CurrPage.EDITABLE(FALSE);
        // ERROR('You do not have Permission to Change Details');
        //PRU_DD 1.10
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // UserSetup.RESET;
        // UserSetup.SETRANGE("User ID", USERID);
        // UserSetup.SETFILTER(UserSetup."Employee Master", '%1', UserSetup."Employee Master"::View);
        // IF UserSetup.FINDFIRST THEN
        //     CurrPage.EDITABLE(FALSE);


        ERROR('You do not have Permission to add new Details');
        //PRU_DD 1.10
    end;

    trigger OnAfterGetRecord()
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Employee Master", '%1', UserSetup."Employee Master"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
    end;

    trigger OnOpenPage()
    begin

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Employee Master", '%1', UserSetup."Employee Master"::" ");
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open Employee Master');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Employee Master", '%1', UserSetup."Employee Master"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        // CurrPage.Editable(false);
    end;




    var
        UserSetup: Record 91;
}
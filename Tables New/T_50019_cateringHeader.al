table 50019 "Catering Header"
{
    Caption = 'Catering header';
    DataClassification = ToBeClassified;
    LookupPageId = "Catering Card";

    fields
    {
        field(1; "No."; Code[30])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                IF Rec."No." <> xRec."No." THEN BEGIN
                    PurchSetup.GET;
                    NoSeriesMgt.TestManual(PurchSetup."Catering Requisition");
                    "No. Series" := '';
                END;

            end;
        }
        field(2; Description; text[300])
        {
            TableRelation = cateringdropdown;
            DataClassification = ToBeClassified;
        }
        field(3; "No. Series"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4; meetingdate; date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; meetingTime; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Venue; text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(8; expectedParticipent; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(9; user; Code[20])
        {
            DataClassification = ToBeClassified;
            caption = 'Requestor User ID';
        }
        field(10; createddate; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(11; Status; Option)
        {
            Editable = false;
            OptionCaption = 'Open,Pending for Approval,Approved,Rejected';
            OptionMembers = Open,"Pending for Approval",Approved,Rejected,"Short Close";//,"Short Close";
            DataClassification = ToBeClassified;
        }
        field(12; "1st Approved/Rejected User ID"; Code[50])
        {
            Caption = '1st Approver';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID" where("1st aprover (catering)" = filter(true));//"Application ID";//neha11-11-22
        }
        field(13; "1st Approved/Rejected Date"; Date)
        {
            DataClassification = ToBeClassified;
            caption = 'Approval/Decline Date';
        }
        field(14; "1st Reject Comment"; Text[250])
        {
            Caption = 'Department/Directorate Approver comment';
            DataClassification = ToBeClassified;
        }
        field(15; "2nd Approved/Rejected User ID"; Code[50])
        {
            Caption = '2nd Approver';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID" where("2nd approver (catering)" = filter(true));
            ;//User."User Name";//"Application ID";//neha11-11-22
        }
        field(16; "2nd Approved/Rejected Date"; Date)
        {
            DataClassification = ToBeClassified;
            caption = 'Approval/Decline Date';
        }
        field(17; "2nd Reject Comment"; Text[250])
        {
            Caption = 'Administration  Approver comment';
            DataClassification = ToBeClassified;
        }
        field(18; "Short Close"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Short Close Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "3rd Approved/Rejected User ID"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID" where("3rd aprover (catering)" = filter(true));
            //User."User Name";//"Application ID";//neha11-11-22
        }
        field(21; "3rd Approved/Rejected Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "3rd Reject Comment"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Total Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Catering Lines".Amount where(DocNo = field("No.")));
        }
    }
    var
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        UserSetup: Record 91;
        DimMgt: Codeunit 408;

    trigger OnInsert()
    begin
        rec.createddate := CurrentDateTime;
        rec.user := UserId;
        PurchSetup.GET;
        PurchSetup.TESTFIELD(PurchSetup."Catering Requisition");
        IF "No." = '' THEN BEGIN
            NoSeriesMgt.InitSeries(PurchSetup."Catering Requisition", xRec."No. Series", 0D, "No.", "No. Series");
        END;
    end;

}
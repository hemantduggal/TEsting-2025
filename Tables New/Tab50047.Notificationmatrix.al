table 50047 "Notification Matrix"
{
    Caption = 'Notification Matrix';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Code[20])
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;

        }
        field(2; "Payment Journal To1"; Text[100])
        {
            Caption = 'Payment Journal To1';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Payment Journal To1" <> '' then
                    rec."Payment Journal To1B" := true;
            end;
        }
        field(34; "Payment Journal To2"; Text[100])
        {
            Caption = 'Payment Journal To2';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Payment Journal To2" <> '' then
                    rec."Payment Journal To2B" := true;
            end;
        }
        field(35; "Payment Journal To1B"; boolean)
        {

            DataClassification = ToBeClassified;
        }
        field(36; "payment Journal to2B"; boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Payment Journal CC1"; Text[100])
        {
            Caption = 'Payment Journal CC1';
            DataClassification = ToBeClassified;
        }
        field(4; "Payment Journal CC2"; Text[100])
        {
            Caption = 'Payment Journal CC2';
            DataClassification = ToBeClassified;
        }
        field(5; "Payment Journal CC3"; text[100])
        {
            Caption = 'Payment Journal CC3';
            DataClassification = ToBeClassified;
        }
        field(6; "Purchase invoice To1"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Purchase invoice To1" <> '' then
                    rec."Purchase invoiceTo1B" := true;
            end;
        }
        field(37; "Purchase invoice To2"; text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Purchase invoice To2" <> '' then
                    rec."Purchase invoiceTo2B" := true;
            end;
        }
        field(38; "Purchase InvoiceTo1B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(39; "Purchase InvoiceTo2B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Purchase invoice CC1"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(8; "Purchase invoice CC2"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(9; "Purchase invoiceCC3"; text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(10; "Staff invoice To1"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Staff invoice To1" <> '' then
                    rec."Staff invoice To1B" := true;
            end;
        }
        field(40; "Staff invoice To2"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Staff invoice To2" <> '' then
                    rec."Staff invoice To2B" := true;
            end;

        }
        field(41; "Staff invoice To1B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(42; "Staff invoice To2B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(11; "Staff invoice CC1"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(12; "Staff invoice CC2"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(13; "Staff invoiceCC3"; text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(14; "Direct invoice To1"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Direct invoice To1" <> '' then
                    rec."Direct invoice To1B" := true;
            end;
        }
        field(43; "Direct invoice To2"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Direct invoice To2" <> '' then
                    rec."Direct invoice To2B" := true;
            end;
        }
        field(44; "Direct invoice To2B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(45; "Direct invoice To1B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Direct invoice CC1"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(16; "Direct invoice CC2"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(17; "Direct invoiceCC3"; text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(18; "Payment To1"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Payment To1" <> '' then
                    rec."Payment To1B" := true;
            end;
        }
        field(46; "Payment To1B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(47; "Payment To2"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Payment To2" <> '' then
                    rec."Payment To2B" := true;
            end;

        }
        field(48; "Payment To2B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Payment CC1"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(20; "Payment CC2"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(21; "Payment CC3"; text[100])
        {

            DataClassification = ToBeClassified;
        }

        field(22; "Credit Memo To1"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Credit Memo To1" <> '' then
                    rec."Credit Memo To1B" := true;
            end;

        }
        field(49; "Credit Memo To1B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50; "Credit Memo To2"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Credit Memo To2" <> '' then
                    rec."Credit Memo To2B" := true;
            end;
        }
        field(51; "Credit Memo To2B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(23; "Credit Memo CC1"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(24; "Credit Memo CC2"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(25; "Credit Memo CC3"; text[100])
        {

            DataClassification = ToBeClassified;
        }

        field(26; "General journal To1"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."General journal To1" <> '' then
                    rec."General journal To1B" := true;
            end;
        }
        field(52; "General journal To1B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(53; "General journal To2"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."General journal To2" <> '' then
                    rec."General journal To2B" := true;
            end;

        }
        field(54; "General journal To2B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(27; "General journal CC1"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(28; "General journal CC2"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(29; "General CC3"; text[100])
        {

            DataClassification = ToBeClassified;
        }

        field(30; "FA Reclass To1"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."FA Reclass To1" <> '' then
                    rec."FA Reclass To1B" := true;
            end;
        }
        field(57; "FA Reclass To1B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(55; "FA Reclass To2"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."FA Reclass To2" <> '' then
                    rec."FA Reclass To2B" := true;
            end;
        }
        field(56; "FA Reclass To2B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(31; "FA Reclass CC1"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(32; "FA Reclass CC2"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(33; "FA Reclass CC3"; text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(58; "Budget Reallocation To1"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Budget Reallocation To1" <> '' then
                    rec."Budget Reallocation To1B" := true;
            end;
        }
        field(59; "Budget Reallocation To1B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60; "Budget Reallocation To2"; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
            begin
                if rec."Budget Reallocation To2" <> '' then
                    rec."Budget ReallocationTo2B" := true;
            end;
        }
        field(61; "Budget ReallocationTo2B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(62; "Budget Reallocation CC1"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(63; "Budget Reallocation CC2"; Text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(64; "Budget Reallocation CC3"; text[100])
        {

            DataClassification = ToBeClassified;
        }






    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}

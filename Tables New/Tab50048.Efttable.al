table 50060 "EFT Excel Generation"
{
    DataClassification = ToBeClassified;



    fields
    {
        field(1; "Entry No."; Integer)
        {

            DataClassification = ToBeClassified;
        }
        field(2; "Effective Date"; Text[20])
        {

            DataClassification = ToBeClassified;
        }
        field(3; "Debit Account"; text[20])
        {

            DataClassification = ToBeClassified;
        }
        field(4; "Debit Account Branch"; text[20])
        {

            DataClassification = ToBeClassified;
        }
        field(5; "Debit Account Currency"; text[100])
        {

            DataClassification = ToBeClassified;
        }
        field(6; "Debit Amount"; text[20])
        {

            DataClassification = ToBeClassified;
        }
        field(7; "Debit Amount Currency"; code[3])
        {

            DataClassification = ToBeClassified;
        }
        field(8; "Beneficiary Account"; Code[30])
        {

            DataClassification = ToBeClassified;
        }
        field(9; "Beneficiary Account Currency"; code[3])
        {

            DataClassification = ToBeClassified;
        }
        field(10; "Beneficiary Name"; code[200])
        {

            DataClassification = ToBeClassified;
        }
        field(11; "Beneficiary Address"; code[200])
        {

            DataClassification = ToBeClassified;
        }
        field(12; "Beneficiary city"; code[200])
        {

            DataClassification = ToBeClassified;
        }
        field(14; "Beneficiary Country"; code[200])
        {

            DataClassification = ToBeClassified;
        }
        field(15; "Beneficiary bank id code"; text[20])
        {

            DataClassification = ToBeClassified;
        }
        field(16; "Beneficiary Country code"; code[2])
        {

            DataClassification = ToBeClassified;
        }
        field(17; "Originator Reference"; code[200])
        {

            DataClassification = ToBeClassified;
        }
        field(18; "Payment Description 2"; code[200])
        {

            DataClassification = ToBeClassified;
        }
        field(19; "Payment Description 3"; code[200])
        {

            DataClassification = ToBeClassified;
        }
        field(20; "Payment code"; code[35])
        {

            DataClassification = ToBeClassified;
        }
        field(21; "Eft Generated"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Approved invoice Date"; Date)
        {
            DataClassification = ToBeClassified;//h.d batch1
        }
        field(23; "Payment Description 1"; code[200])
        {
            DataClassification = ToBeClassified;
        }
        field(24; "BOU Transaction Type"; option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","INT","EXT","Pay",Cash;
        }

        field(25; "Batch number"; text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Batch number';
        }
        field(26; "Cr ccy code"; Code[3])
        {
            Caption = 'Cr ccy code';
            DataClassification = ToBeClassified;
        }
        field(27; "Brn code origin acc"; Code[20])
        {
            Caption = 'Brn code origin acc';
            DataClassification = ToBeClassified;
        }
        field(28; "Txn code"; Code[3])
        {
            Caption = 'Txn code';
            DataClassification = ToBeClassified;
        }
        field(29; "Credit Amount"; Decimal)
        {
            Caption = 'Credit Amount';
            DataClassification = ToBeClassified;
        }
        field(30; "Ultimate ben1"; Code[200])
        {
            Caption = 'Ultimate ben1';
            DataClassification = ToBeClassified;
        }
        field(31; "Ultimate ben2"; Code[200])
        {
            Caption = 'Ultimate ben2';
            DataClassification = ToBeClassified;
        }
        field(32; "Payment details4"; Code[200])
        {
            Caption = 'Payment details4';
            DataClassification = ToBeClassified;
        }
        field(33; "Intermediary detail1"; Code[11])
        {
            Caption = 'Intermediary detail1';
            DataClassification = ToBeClassified;
        }
        field(34; "Intermediary detail2"; Code[35])
        {
            Caption = 'Intermediary detail2';
            DataClassification = ToBeClassified;
        }
        field(35; "Intermediary detail3"; Code[35])
        {
            Caption = 'Intermediary detail3';
            DataClassification = ToBeClassified;
        }
        field(36; "Intermediary detail4"; Code[35])
        {
            Caption = 'Intermediary detail4';
            DataClassification = ToBeClassified;
        }
        field(37; Charges; Code[3])
        {
            Caption = 'Charges';
            DataClassification = ToBeClassified;
        }
        field(38; "Addl info"; Code[200])
        {
            Caption = 'Addl info';
            DataClassification = ToBeClassified;
        }
        field(39; "Acc with inst1"; Code[11])
        {
            Caption = 'Acc with inst1';
            DataClassification = ToBeClassified;
        }
        field(40; "Ultimate ben3"; Code[200])
        {
            Caption = 'Ultimate ben3';
            DataClassification = ToBeClassified;
        }
        field(41; "Ultimate ben4"; Code[200])
        {
            // eftex
            Caption = 'Ultimate ben4';
            DataClassification = ToBeClassified;
        }
        field(42; "Foreign Amount"; decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Credit Amt"; Text[100])

        {
            DataClassification = ToBeClassified;

        }
        field(44; "Reversal"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(45; "PA Description"; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(46; "PA Debit account"; code[200])
        {
            DataClassification = ToBeClassified;
        }
        field(47; "PA Debit Account branch"; text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(48; "PO Beneficiary Name"; text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(50; "PA Ref Entry No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(49; "PO Bank ID Code"; code[200])
        {
            DataClassification = ToBeClassified;
        }
        field(51; "PA AMount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        // field(50;"Payment ")
        field(52; "Acc no"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(53; "INV no"; code[20])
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
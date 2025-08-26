tableextension 50037 PurRecptLineExt extends "Purch. Rcpt. Line"
{
    fields
    {
        field(50012; "WHT Business Posting Group"; Code[20])
        {
            Caption = 'WHT Business Posting Group';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
            TableRelation = "WHT Business Posting Group";
        }
        field(50013; "WHT Product Posting Group"; Code[20])
        {
            Caption = 'WHT Product Posting Group';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
            TableRelation = "WHT Product Posting Group";
        }
        field(50014; "WHT Absorb Base"; Decimal)
        {
            Caption = 'WHT Absorb Base';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }
        field(50016; "Shortcut dimension 9"; code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Dimension Value".code where("Dimension Code" = field(SD9));
        }
        field(50017; "Shortcut dimension 10"; code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Dimension Value".code where("Dimension Code" = field(SD10));
        }
        field(50024; "WHT Amount"; Decimal)
        {
        }
        field(50025; "Amount Incl. WHT"; Decimal)
        {

        }
        field(50030; "Subject of Procurement"; text[500])
        {
            DataClassification = ToBeClassified;
            // Caption = 'Subject of Procurement';
            caption = 'Document Narration';
            //h.d batch1
        }
    }
}
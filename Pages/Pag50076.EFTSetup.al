page 50076 "EFT Setup"
{
    // ApplicationArea = All;
    Caption = 'EFT Setup';
    PageType = Card;
    SourceTable = "EFT Setup";
    // UsageCategory = Lists;
    // DataCaptionExpression = '';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Start Date"; Rec."Start Date")
                {
                    Editable = Rec.Submit = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Start Date field.', Comment = '%';
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = Rec.Submit = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the End Date field.', Comment = '%';
                }
                field("BOU Public Key"; Rec."BOU Public Key")
                {
                    Editable = Rec.Submit = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BOU Public Key field.', Comment = '%';
                }
                field("BOU Private Key"; Rec."BOU Private Key")
                {
                    Visible = false;
                    Editable = Rec.Submit = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BOU Private Key field.', Comment = '%';
                }
                field("OAG Public Key"; Rec."OAG Public Key")
                {
                    Visible = false;
                    Editable = Rec.Submit = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BOU Public Key field.', Comment = '%';
                }
                field("OAG Private Key"; Rec."OAG Private Key")
                {
                    Editable = Rec.Submit = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BOU Private Key field.', Comment = '%';
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = all;
                }
                // field(Submit; Rec.Submit)
                // {
                //     Editable = Rec.Submit = false;
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the Submit field.', Comment = '%';
                // }
            }
            group("INT")
            {
                field("Int No series "; Rec."Int No series")
                {
                    ApplicationArea = all;
                }
            }
            group("Ext")
            {

                field("EXT No series"; Rec."EXT No series")
                {
                    ApplicationArea = all;
                }
            }
            group("PAY")
            {

                field("EFT No. Series"; Rec."EFT No. Series")
                {
                    ApplicationArea = all;
                }

            }
            group("Staging ")
            {
                field("Staging Server Path"; Rec."Staging Server Path")
                {
                    ApplicationArea = all;
                }
                field("STAGing Server OUTPUT"; Rec."STAGing Server OUTPUT")
                {
                    ApplicationArea = all;
                }
                field("Archive Server Path"; Rec."Archive Server Path")
                {
                    ApplicationArea = all;
                }
            }
        }
        area(FactBoxes)
        {
            part("Attached Documents (Public)"; "Document Attachment Factbox")
            {
                ApplicationArea = all;
                Caption = 'Public Key Attachment';
                SubPageLink = "Table ID" = CONST(50038), "No." = const('PUBLIC');
            }
            part("Attached Documents (Private)"; "Document Attachment Factbox")
            {
                ApplicationArea = all;
                Caption = 'Private Key Attachment';
                SubPageLink = "Table ID" = const(50038), "No." = const('PRIVATE');
            }
        }
    }
    trigger OnOpenPage()
    begin
        if Rec.PK <> 'EFT' then begin
            Rec.DeleteAll();
            Rec.PK := 'EFT';
            Rec.tableID := 50038;
            Rec.Insert();
        end;
        usersetup.Reset();
        usersetup.get(UserId);
        if usersetup."EFT Setup Access" = usersetup."EFT Setup Access"::" " then
            Error('You do not have Permission')
        else if usersetup."EFT Setup Access" = usersetup."EFT Setup Access"::View then
            CurrPage.Editable := false;
    end;

    trigger OnAfterGetRecord()
    var
        att: Record "Document Attachment";
    begin
        att.Reset();
        att.SetRange("Table ID", Rec.tableID);
        att.SetRange("No.", 'PUBLIC');
        if att.FindFirst() then
            Rec."BOU Public Key" := 'Attachment Attached'
        else
            Rec."BOU Public Key" := 'No attachment';

        att.Reset();
        att.SetRange("Table ID", Rec.tableID);
        att.SetRange("No.", 'PRIVATE');
        if att.FindFirst() then
            Rec."OAG Private Key" := 'Attachment Attached'
        else
            Rec."OAG Private Key" := 'No Attachment';

        Rec.Modify();
    end;

    var
        usersetup: Record "User Setup";
}

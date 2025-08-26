page 50075 "User Image Upload"
{
    Caption = 'User Image Upload';
    PageType = Card;
    SourceTable = "User Setup";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Signature Upload"; Rec."Signature Upload")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Signature Upload field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Remove Image")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    CurrPage.SaveRecord();
                    Clear(Rec."Signature Upload");
                    Rec.Modify();
                    CurrPage.Update(false);
                end;
            }
        }
    }
}

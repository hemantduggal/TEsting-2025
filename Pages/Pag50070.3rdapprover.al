page 50070 "3rd approver"
{
    Caption = '3rd approver';
    PageType = Card;
    SourceTable = "User Setup";
    SourceTableView = where("3rd aprover (catering)" = filter(true));
    Editable = false;
    InsertAllowed = false;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = all;
                }
                field(UserName; UserName)
                {
                    Caption = 'Full Name';
                    ApplicationArea = all;
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        users: Record User;
    begin
        users.SetRange("User Name", rec."User ID");
        if users.FindFirst() then
            UserName := users."Full Name";
    end;

    var
        UserName: Text;
}

page 50045 "Second approver"
{
    Caption = 'Second approver';
    PageType = List;
    SourceTable = "User Setup";
    SourceTableView = where("2nd approver (catering)" = filter(true));
    Editable = false;
    InsertAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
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

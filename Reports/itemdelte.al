report 50017 "Item dlt"
{
    UsageCategory = Administration;
    ApplicationArea = All;
    Caption = 'delete user';
    Permissions = tabledata user = rmd;
    ProcessingOnly = true;

    dataset
    {
        dataitem(User; User)
        {
            trigger OnAfterGetRecord()
            var
                // userset: Record "User Setup";
                "User Group Member": Record "User Group Member";

            // UserEnvironmentLogin: Record "User Environment Login";
            begin

                if user.FindFirst() then
                    repeat
                        "User Group Member".validate("User Group Code", 'PURCHASE GROUP');
                        "User Group Member".validate("User Security ID", user."User Security ID");
                        "User Group Member".validate("Company Name", 'OAG Live');
                        "User Group Member".Insert();
                    until user.Next() = 0;
            end;

            trigger OnPreDataItem()
            begin

            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                    field(use; use)
                    {
                        ApplicationArea = all;
                        TableRelation = User;
                        LookupPageId = Users;
                    }
                }
            }
        }
    }
    var
        usercard: Page "User Card";
        use: Code[20];
}
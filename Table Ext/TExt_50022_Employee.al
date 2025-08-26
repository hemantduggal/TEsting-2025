tableextension 50022 empExt extends Employee
{
    fields
    {
        field(50000; type; Code[20])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin

            end;
        }
        field(50001; "Bank Name"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Bank Code"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Branch Code"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Branch Name"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "TIN No."; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "NSSF"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        // Add changes to table fields here
    }
    trigger OnBeforeInsert()
    var
        UserSetup: Record "User Setup";
    begin
        // UserSetup.RESET;
        // UserSetup.SETRANGE("User ID", USERID);
        // UserSetup.SETFILTER(UserSetup."Employee Master", '%1', UserSetup."Employee Master"::View);
        // IF UserSetup.FINDFIRST THEN
        //     ERROR('You can not create new Employee');
        // //PRU_DD 1.10
    end;

    var
        myInt: Integer;
}
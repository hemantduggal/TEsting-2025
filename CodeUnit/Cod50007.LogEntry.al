codeunit 50007 "Log Entry"
{
    Permissions = tabledata "Log entry" = RIM;
    /*
        [EventSubscriber(ObjectType::Codeunit, Codeunit::"LogInManagement", 'OnBeforeCompanyOpen', '', true, true)]
        local procedure OnBeforeCompanyOpen()
        var
            tgUserSetup: Record "User Setup";
            trole: page 50036;
            otplogin2: record "Log entry";
            count1: integer;
            user1: record User;
            OTLogin: Record "OTP LOGIN";
            OTLogin1: record "OTP LOGIN";
            EntryNo: Integer;
            OTPLogEntry: record "Log entry";
            OTP1: Text;
            SalesrecibleSetup: record "Sales & Receivables Setup";
            usersetup: record "User Setup";
            OTLogin2: record "Log entry";
            OTPLoginPage: page "OTP LOGIN";
        begin
            OTPLogEntry.RESET;
            IF OTPLogEntry.FINDLAST THEN;

            OTPLogEntry.INIT;
            OTPLogEntry."Entry No." := OTPLogEntry."Entry No." + 1;
            OTPLogEntry.INSERT;
            OTPLogEntry."User Id" := USERID;
            OTPLogEntry."Login In" := CURRENTDATETIME;
            OTPLogEntry."Log Out" := CURRENTDATETIME;
            OTPLogEntry.Status := OTPLogEntry.Status::"Log In";
            OTPLogEntry.MODIFY;
            COMMIT;
        end;

        [EventSubscriber(ObjectType::Codeunit, Codeunit::"LogInManagement", 'OnAfterLogInEnd', '', true, true)]
        local procedure "OnAfterLogInEnd"()
        var
            ActiveSession: Record "Active Session";
            tgUserSetup: Record "User Setup";
            trole: page 50036;
            otplogin2: record "Log entry";
            count1: integer;
            user1: record User;
            OTLogin: Record "OTP LOGIN";
            OTLogin1: record "OTP LOGIN";
            EntryNo: Integer;
            OTPLogEntry: record "Log entry";
            OTP1: Text;
            SalesrecibleSetup: record "Sales & Receivables Setup";
            usersetup: record "User Setup";
            OTLogin2: record "Log entry";
            OTPLoginPage: page "OTP LOGIN";
            OTLogin3: record "Log entry";
        begin

            //        if UserId = '';
            CLEAR(Count1);
            //IF OTLogin2.OTP <> OTP1 THEN BEGIN
            OTPLogin2.RESET;
            OTPLogin2.SETRANGE("User Id", USERID);
            OTPLogin2.SETRANGE(Status, OTPLogin2.Status::"Log In");
            OTLogin2.SetRange(Disable, false);
            IF OTPLogin2.FINDFIRST THEN BEGIN
                Count1 := OTPLogin2.COUNT;
                IF Count1 = 4 THEN BEGIN
                    User1.RESET;
                    User1.SETRANGE("User Security ID", USERSECURITYID);
                    IF User1.FINDFIRST THEN BEGIN
                        User1.State := User1.State::Disabled;
                        User1.MODIFY;
                    END;
                    OTLogin3.RESET;
                    OTLogin3.SETRANGE("User Id", USERID);
                    OTLogin3.SETRANGE(Status, OTLogin3.Status::"Log In");
                    IF OTLogin3.FINDFIRST THEN BEGIN
                        repeat
                            OTLogin3.Disable := true;
                            OTLogin3.Modify();
                        until OTLogin3.Next() = 0;
                    END;
                    COMMIT;

                END;
                // ERROR('You have entered incorrect OTP, Pls login again');
            END;

            OTPLogin2.RESET;
            OTPLogin2.SETRANGE("User Id", USERID);
            // OTPLogin2.SETRANGE(OTP, OTP1);
            IF OTPLogin2.FINDFIRST THEN BEGIN
                OTPLogin2.Status := OTPLogin2.Status::"Successfuly Log In";
                OTPLogin2.MODIFY;
            END;
        end;
    */
}

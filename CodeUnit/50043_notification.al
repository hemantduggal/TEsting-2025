codeunit 50043 notificationhandler
{
    trigger OnRun()
    var
        smtp: Codeunit smtpmail;
        user: Record "User Setup";
        noti: Record Notifications;
        firstdate: Date;
        fa: Record "Fixed Asset";
        body: text;
        RecipientType: Enum "Email Recipient Type";
        link: text;
        emailmessage: codeunit "Email Message";
        email: codeunit Email;
    begin

        link := 'https://bclive.oag.go.ug/BCLIVE/?page=5&company=OAG%20Live&dc=0&bookmark=17%3bBAAAAAJ7%2f0EARQBE';
        // link := 'http://10.0.0.3:8080/BCDEV/Default?page=5&company=OAG%20Dev&dc=0&bookmark=19%3bBAAAAAJ7%2f1UARwBBAFg%3d';
        FirstDate := CALCDATE('-CM', WorkDate());
        // message('%1....%2', firstdate, workdate());
        if firstdate = WorkDate() then begin
            user.Reset();
            user.SetRange(ChangeCurrency, true);
            if user.FindSet() then
                repeat
                    Clear(body);
                    body += 'Hello ';
                    body += '<BR><BR>';
                    // body += '<BR>';
                    // body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
                    // body += '<h4 style="color:Blue; font-weight: bold;">Approval Entry :' + documenttype + ' ' + docno + ' has been Approved by : ' + sender + '</h4>';
                    //body += '<BR>';
                    // body += 'This is a message to notify you that:';
                    body += 'This is to notify you that the monthly currency exchange rate for foreign currency codes needs to be updated within IMIS- Business Central ( Finance Module) Kindly prioritize this activity on an immediate basis.';
                    body += '<BR>';
                    body += '<BR>';
                    body += 'Kindly provide your response by loging into Business Central.';
                    body += '<BR>';
                    body += '<BR>';
                    body += '<BR>';
                    body += '<a href="' + link + '"> Click here to go to Business Central</a>';
                    // body += '<BR>';
                    // body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
                    // body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
                    body += '<BR>';
                    body += '<BR>';
                    body += 'Thank You ';

                    body += '<BR>';
                    //body += 'Notification messages are sent automatically and cannot be replied to. ';

                    emailmessage.Create(user."E-Mail", 'Update Currency Value ', body, true);
                    //emailmessage.AddRecipient(Enum::"Email Recipient Type"::Cc, 'mayank.bisaria@prudencesoftech.in');
                    email.Send(emailmessage);

                // smtp.sendmail('Update Currency', ' Value', UserId, '', '', user."E-Mail", 'You need to update the currency today!');
                until user.Next() = 0;
        end;
        fa.SetRange(Acquired, true);
        if fa.FindFirst() then
            repeat
                if CALCDATE('+1M', WorkDate()) = fa."Expiry Date" then
                    smtp.sendmail('Your Fixed asset about to expire', '', UserId, '', '', user."E-Mail", 'Ony month is left : your fixed asset is about to expire');
            until fa.Next() = 0;
    end;

    procedure OpenRecord(Noti: Notification)
    var
        UserID: code[40];
        User: code[40];
        DocNo: Text[200];
        requi: Text[200];
        recUser: Record User;
        requRec: Record "Requisition Header";
        reqpage: Page RequisitionCard;
    begin
        //Get the customer number data from the SetData() call.
        User := Noti.GetData('UserID');
        requi := Noti.GetData('DocNo');
        // Open the Customer Card page for the customer.
        if requRec.Get(requi) then begin
            reqpage.SetRecord(requRec);
            reqpage.Run();
        end else begin
            Error('Could not find: ' + requi);
        end;
    end;
}
codeunit 50049 smtpmail
{
    procedure SendPOApprovalNotification(var PurchaseHeader: Record "Purchase Header"; recever: code[20]; documenttype: code[20]; docno: code[20]; sender: code[20]; recevermail: text[100]; link: text)
    var
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        body: text;
        RecipientType: Enum "Email Recipient Type";
        notif: Record "Notification Matrix";
        usersetup: record "User Setup";
        ApprovalEntry: record "Approval Entry";
        smtp: Codeunit smtpmail;
    begin
        if notif.Get then;
        Clear(body);
        body += 'Hello Sir/Mam ' + ',';
        body += '<BR><BR>';
        body += 'You are registered to receive notifications related to ' + documenttype + ' for OFFICE OF THE AUDITOR GENERAL.';
        body += 'This is a message to notify you that:';
        body += '<BR>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<h4 style="color:Blue; font-weight: bold;">Approval Entry :' + documenttype + ' ' + docno + ' has been Approved by : ' + sender + '</h4>';
        body += '<BR>';
        body += 'Kindly provide your response by loging into Business Central.';
        body += '<BR>';
        body += '<a href="' + link + '"> Click here to go to Business Central</a>';
        // body += '<BR>';
        // body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<BR>';
        body += 'Notification messages are sent automatically and cannot be replied to. ';

        emailmessage.Create(recevermail, 'Notification Overviews : Approval Request', body, true);

        email.Send(emailmessage);


    end;

    procedure EFTMail(send: Text; attchmnt: InStream; name: Text)
    var
        // SMTPMailSetup: Record 
        //  SMTPMail: Codeunit 400;]
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        Filename: Text[100];
        FilePath: Label 'D:\PTPL\tax Invoice Path\';
        T18: Record 18;
        DrTxt: Label 'Dear Sir,';
        WeareTxt: Label 'Please find enclosed herewith your invoices as per above mentioned subject for your kind perusal. If you found any discrepancy kindly let us know within 7 days after receiving the mail.';
        ForanyTxt: Label 'For any further information, please feel free to contact our dedicated executive.';
        WithRegardTxt: Label 'With best regards!';
        SupplyTxt: Label 'OAG Alerts';
        CompInFoRec: Record 79;
        SIHRec: Record 112;
        GLSetupRec: Record 98;
        SpuMail: Text;
        SpuMail1: Text;
        SPUProjectMaster: Record 50002;
        ProjectMail: Text;
        ProjectMail1: Text;
        coln: Text;
        FinalEmail: Text;
        StringLength: Integer;
        NewFinalEmail: Text;
        CustEmail: Text;
        SalesInvoiceHeader: Record 112;
        SalespersonPurchaser: Record 13;
        ExecutiveMaster: Record 50001;
        SubjCap: Label 'Cust id %1, Invoices copies for the period of from %2 to %3';
        TextBudy: Text;
        SalespEmail: Text;
        Subname: Text;
        // body: text[200];
        Customermail: Boolean;
        Salespersonmal: Boolean;
        SalesInvoiceHeader_T: Record 112;
        NoteCap: Label 'Note : This is computer generated mail, please do-not reply on this.';
    begin
        emailmessage.AppendToBody('Dear User,');
        emailmessage.AppendToBody('<BR><BR>');
        emailmessage.AppendToBody('Kindly find attached the EFT Payment Details.');
        emailmessage.AppendToBody('<BR><BR>');
        emailmessage.AppendToBody('Regards,');
        emailmessage.AppendToBody('<BR>');
        emailmessage.AppendToBody('FICO');
        emailmessage.Create(send, 'EFT Payment Details', '', true);
        // emailmessage.AppendToBody(body);
        emailmessage.AddAttachment(name, 'PGP', attchmnt);
        email.Send(emailmessage);
        // Message('sent');
    end;

    procedure MailEInvoicing(rec: Record "Catering Header")
    var
        VendorRec: Record Customer;
        salespersonrec: Record "Salesperson/Purchaser";
        SIH: Record "Catering Header";
        EmailBody: Text;
        SMTPMailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Outstr: OutStream;
        Instr: InStream;
        TempBlob: Codeunit "Temp Blob";
        RecRef: RecordRef;
        Date1: Date;
    begin

        Clear(SMTPMailMessage);
        EmailBody := ('Dear Sir/Mam' + ',');
        EmailBody += ('<br><br>');
        EmailBody += ('This is to inform you that a catering requistion has been approved from OAG. Attachment with details are attached below.');
        EmailBody += ('<br><br><br>');
        EmailBody += ('Regards,');
        EmailBody += ('<br>');
        EmailBody += ('OAG Alerts');
        SIH.RESET;
        SIH.SETRANGE(SIH."No.", rec."No.");
        IF SIH.FINDFIRST THEN BEGIN
            RecRef.GetTable(SIH);
            TempBlob.CreateOutStream(Outstr);
            // Report.SaveAs(Report::"Standard Sales - Invoice", '', ReportFormat::Pdf, Outstr, RecRef);
            // Report.SaveAs(Report::catering, '', ReportFormat::Pdf, Outstr, RecRef);
            TempBlob.CreateInStream(Instr);
            SMTPMailMessage.Create('eserinakitto@gmail.com', 'Dispatch intimation', EmailBody, TRUE);
            // SMTPMailMessage.AddRecipient(Enum::"Email Recipient Type"::Cc, 'mayank.bisaria@prudencesoftech.in');
            SMTPMailMessage.AddAttachment('catering.Pdf', 'Pdf', Instr);
        end;

        Email.Send(SMTPMailMessage, Enum::"Email Scenario"::Default);

    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnApproveApprovalRequest', '', false, false)]
    local procedure "Approvals Mgmt._OnApproveApprovalRequest"(var ApprovalEntry: Record "Approval Entry")
    var
        usersetup: record "User Setup";
        smtp: codeunit smtpmail;
        notif: record "Notification Matrix";
        PurchaseHeader: record "Purchase Header";
        recref: RecordRef;
        purh: record "purchase header";
        purh2: record "purchase header";
        purh3: record "purchase header";
        user: record "User Setup";
        genbtach: record "Gen. Journal Batch";
        recr: RecordRef;
        genbtach1: record "Gen. Journal Batch";
        purchpost: Codeunit "Purch.-Post";
        bud: record "Reallocation Batch";
        bud1: record "Reallocation Batch";
        genjnlbatch: record "Gen. Journal Batch";
        genjnlline: record "Gen. Journal Line";

        emp: record Employee;

        BankAccLedgEntry: Record "Bank Account Ledger Entry";
        VendLedgEntry: Record "Vendor Ledger Entry";
        WHTEntry: Record "WHT Entry";
        cod: codeunit "Purchase Invoice Handler";
    begin
        // recr.SetTable(genjnlbatch);
        // genjnlline.Reset();
        // genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
        // genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
        // genjnlline.SetRange("Account Type", genjnlline."Account Type"::Employee);
        // if genjnlline.FindFirst() then begin

        // end;

        // case ApprovalEntry."Table ID" of
        //     DATABASE::"Bank Account Ledger Entry":
        //         begin
        //             if BankAccLedgEntry.Get(ApprovalEntry."Record ID to Approve") then
        //                 cod.SetApprovalDateB(BankAccLedgEntry);
        //         end;
        //     DATABASE::"Vendor Ledger Entry":
        //         begin
        //             if VendLedgEntry.Get(ApprovalEntry."Record ID to Approve") then
        //                 cod.SetApprovalDateV(VendLedgEntry);
        //         end;
        //     DATABASE::"WHT Entry":
        //         begin
        //             if WHTEntry.Get(ApprovalEntry."Record ID to Approve") then
        //                 cod.SetApprovalDateW(WHTEntry);
        //         end;
        //     DATABASE::"Gen. Journal Line":
        //         begin
        //             if GenJnlLine.Get(ApprovalEntry."Record ID to Approve") then
        //                 cod.SetApprovalDateForPayment(GenJnlLine);
        //         end;
        // end;









        if recr.Number = Database::"Purchase Header" then begin
            recr.SetTable(PurchaseHeader);
            if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Order then begin

                user.Reset();
                if user.get(purh.ContractorApprover) then;
                smtp.SendPOApprovalNotification(purh, ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                Message('Ok mail sent ');
                if notif.get then;
                if ApprovalEntry."Sequence No." = 1 then begin
                    if notif."Purchase invoice To1" <> '' then
                        if notif."Purchase invoice To1" <> '' then
                            smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 Mail gyi Purchase inv to 1 ', notif."Purchase invoice To1");
                    if notif."Purchase invoice To2" <> '' then
                        smtp.sendforapprover(ApprovalEntry."Sender ID", 'Invoice', purh."No.", 'Sir/Mam', notif."Purchase invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 Mail gyi Purchase inv to 2 ko krne k lie ', notif."Purchase invoice To2");
                    user.Reset();
                    if user.get(ApprovalEntry."Sender ID") then
                        smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('chl gyi mail  %1', user."E-Mail");
                end
            end;
        end;
        if recr.Number = Database::"Reallocation Batch" then begin
            Message('kk');
            // recr := recr."Record ID to Approve".GetRecord();

            recr.SetTable(bud);
            bud1.Reset();
            // bud1.SetRange("line No.", bud."line No.");
            bud1.SetRange(batchname, bud.batchname);
            if bud1.findfirst then;
            // message('After enter %1', item1."No.");;;;

            if notif.get then;
            if ApprovalEntry."Sequence No." = 1 then begin
                Message('Approval etry');
                if notif."Budget Reallocation To1" <> '' then
                    smtp.sendforapprovedBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", notif."Budget Reallocation To1", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
                Message('%1 To1', notif."Budget Reallocation To1");
            end

            else if ApprovalEntry."Sequence No." = 2 then begin
                if notif."Budget Reallocation To2" <> '' then
                    smtp.sendforapprovedBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", notif."Budget Reallocation To2", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
                Message('%1 To1', notif."Budget Reallocation To1");
            end;
            user.Reset();
            if user.get(ApprovalEntry."Sender ID") then
                smtp.sendforapprovedBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", user."E-Mail"
                , 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
            Message('sender ko gyi..%1', user."E-Mail");

            if notif."Budget Reallocation cc1" <> '' then
                smtp.sendforapprovedBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", notif."Budget Reallocation cc1", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
            Message('%1 cc1', notif."Budget Reallocation cc1");
            if notif."Budget Reallocation cc2" <> '' then
                smtp.sendforapprovedBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", notif."Budget Reallocation cc2", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
            Message('%1 cc2', notif."Budget Reallocation cc2");
            if notif."Budget Reallocation cc3" <> '' then
                smtp.sendforapprovedBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", notif."Budget Reallocation cc3", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
            Message('%1 cc31', notif."Budget Reallocation CC3");
        end;



        //h.d Notification Mails
        if ApprovalEntry."Table ID" = Database::"Gen. Journal Batch" then begin
            recref := ApprovalEntry."Record ID to Approve".GetRecord();
            recref.SetTable(genbtach);
            //h.d batch1 uncomment
            // emp.Reset();
            // if emp.get(genjnlline."Account No.") then;
            // smtp.sendforapprovedEmployee(emp.FullName(), emp."E-Mail", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', genjnlline.Amount, genjnlline.Description, ApprovalEntry."Document No.", ApprovalEntry."Approver ID");

            // Message('%1', genbtach);
            // Message('%1 1st ', genbtach."Template Type");
            // if genbtach."Template Type" = genbtach."Template Type"::Payments then begin
            if (genbtach."Journal Template Name" = 'BANK PAY') or (genbtach."Journal Template Name" = 'BANK REC') or (genbtach."Journal Template Name" = 'CASHPAYMEN') then begin
                // Message('%1 2nd ', genbtach."Journal Template name");
                // // if ApprovalEntry."Document Type" = ApprovalEntry."Document Type"::Payment then begin
                // Message('%1', ApprovalEntry."Document Type");
                // // if notif.get then;

                if notif.get then;
                if ApprovalEntry."Sequence No." = 1 then begin
                    user.Reset();
                    if user.get(ApprovalEntry."Sender ID") then
                        smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    // //Message('user setup ko gyi payment j ke, , seq 1 pr %1', user."E-Mail");
                    if notif."Payment Journal To2" <> '' then
                        smtp.sendforapprover(ApprovalEntry."Sender ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", 'Sir/Mam', notif."Payment Journal To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    // //Message('%1 purchJournal to2, seq 1 pr', notif."Payment Journal To2");
                    if notif."Payment Journal To1" <> '' then
                        smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Payment Journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    // //Message('%1 purchJournal to1 seq 2 tha to gyi isko b', notif."Payment Journal To1");

                end
                else if ApprovalEntry."Sequence No." = 2 then begin
                    user.Reset();
                    if user.get(ApprovalEntry."sender ID") then
                        smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('user setup ko gyi payment j ke, seq 2 pr %1', user."E-Mail");
                    if notif."Payment Journal To2" <> '' then
                        smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Payment Journal To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 purchJournal to2, seq 1 pr', notif."Payment Journal To2");
                    if notif."Payment Journal To1" <> '' then
                        smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Payment Journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 purchJournal to1 seq 2 tha to gyi isko b', notif."Payment Journal To1");
                    ////Message('%1..%2', ApprovalEntry."Entry No.", ApprovalEntry."Sequence No.");

                end;
                if notif."Payment Journal cc1" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Payment Journal cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('gyi mail cc1 ko %1', notif."Payment Journal cc1");
                if notif."payment journal cc2" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Payment Journal cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('gyi mail cc2 ko %1', notif."payment journal cc2");
                if notif."Payment Journal CC3" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Payment Journal cc3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('gyi mail cc3 ko %1', notif."Payment Journal CC3");
            end

        end;
        if ApprovalEntry."Table ID" = Database::"Gen. Journal Batch" then begin
            recref := ApprovalEntry."Record ID to Approve".GetRecord();
            recref.SetTable(genbtach);
            //Message('%1', genbtach);
            //Message('%1 1st ', genbtach."Template Type");
            if (genbtach."Journal Template Name" = 'EXPENSE') or (genbtach."Journal Template Name" = 'GENERAL') then begin
                //Message('%1 2nd ', genbtach."Journal Template name");
                // if notif.get then;

                if notif.get then;
                if ApprovalEntry."Sequence No." = 1 then begin
                    user.Reset();
                    if user.get(ApprovalEntry."Sender ID") then
                        smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    // smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 document type payment h islie usersetup', user."E-Mail");
                    if notif."General journal To2" <> '' then
                        smtp.sendforapprover(ApprovalEntry."Sender ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", 'Sir/Mam', notif."General journal To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 document type payment h islie GenJournal to2', notif."General journal To2");
                    if notif."General journal To1" <> '' then
                        smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."General journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1  document type payment h islie GenJournal to1', notif."General journal To1");


                end
                else if ApprovalEntry."Sequence No." = 2 then begin
                    // if notif."General journal To2" <> '' then
                    //     smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."General journal To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    user.Reset();
                    if user.get(ApprovalEntry."Sender ID") then
                        smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1  seq 2 ho gya document type payment h islie usersetup', user."E-Mail");
                    if notif.get then;
                    if notif."General journal To2" <> '' then
                        smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."General journal To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 seq 2 document type payment h islie GenJournal to2', notif."General journal To2");

                    // if notif."General journal To1" <> '' then
                    //     smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."General journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    // //Message('%1  seq 2 hogya document type payment h islie GenJournal to1', notif."General journal To1");
                end;
                if notif."General journal cc1" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."General journal cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('ok theek h gyi mail cc1 ko %1', notif."General journal CC1");
                if notif."General journal cc2" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."General journal cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('ok theek h gyi mail cc2 ko %1', notif."General journal CC2");
                if notif."General CC3" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."General CC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('ok theek h gyi mail cc3 ko %1', notif."General CC3");
            end;
        end;
        if ApprovalEntry."Document Type" = ApprovalEntry."Document Type"::"Credit Memo" then begin
            if notif.get then;
            if ApprovalEntry."Sequence No." = 1 then begin
                user.Reset();
                if user.get(ApprovalEntry."sender ID") then
                    smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('user setup seq 1 %1', user."E-Mail");
                if notif."Credit memo To1" <> '' then
                    smtp.sendforapprover(ApprovalEntry."Sender ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", 'Sir/Mam', notif."Credit memo To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('notif."Credit memo To1" seq 1 %1', notif."Credit memo To1");
                if notif."Credit memo To2" <> '' then
                    smtp.sendforapprover(ApprovalEntry."Sender ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", 'Sir/Mam', notif."Credit memo To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('notif."Credit memo To2" seq 1 %1', notif."Credit memo To2");
            end
            else if ApprovalEntry."Sequence No." = 2 then begin
                // if notif."Credit memo To2" <> '' then
                //     smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Credit memo To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                user.Reset();
                if user.get(ApprovalEntry."Sender ID") then
                    smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('user setup seq 2 %1', user."E-Mail");
                if notif."Credit memo To1" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Credit memo To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('notif."Credit memo To2" seq 2 %1', notif."Credit memo To1");
            end;
            if notif."Credit memo cc1" <> '' then
                smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Credit memo cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            //Message('%1 cc1', notif."Credit Memo CC1");
            if notif."Credit memo cc2" <> '' then
                smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Credit memo cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            //Message('%1 cc2', notif."Credit Memo CC2");
            if notif."Credit memo CC3" <> '' then
                smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."Credit memo cc3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            //Message('%1 cc3', notif."Credit Memo CC3");
        end;
        if ApprovalEntry."Document Type" = ApprovalEntry."Document Type"::FAReclass then begin
            if notif.get then;
            if ApprovalEntry."Sequence No." = 1 then begin
                user.Reset();
                if user.get(ApprovalEntry."sender ID") then
                    smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                if notif."FA Reclass To2" <> '' then
                    smtp.sendforapprover(ApprovalEntry."Sender ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", 'Sir/Mam', notif."FA Reclass To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            end
            else if ApprovalEntry."Sequence No." = 2 then begin
                user.Reset();
                if user.get(ApprovalEntry."sender ID") then
                    smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                if notif."FA Reclass To1" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."FA Reclass To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');

            end;
            if notif."FA Reclass cc1" <> '' then
                smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."FA Reclass cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            if notif."FA Reclass cc2" <> '' then
                smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."FA Reclass cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            if notif."FA Reclass CC3" <> '' then
                smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", notif."FA Reclass cc3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
        end;
        if ApprovalEntry."Document Type" = ApprovalEntry."Document Type"::Invoice then begin
            if ApprovalEntry."Table ID" = Database::"Purchase Header" then begin
                recref := ApprovalEntry."Record ID to Approve".GetRecord();
                recref.SetTable(purh);
                if purh2.get(purh2."Document Type"::Invoice, purh."No.") then;//Pravriti 15042025
                                                                              //Message('%1..%2.', purh2."Vendor Type", purh2.Direct);
                                                                              // purh.Reset();
                                                                              // purh.SetRange("No.", ApprovalEntry."Document No.");
                                                                              // if purh.FindFirst() then;
                if purh2."Document Type" = purh2."Document Type"::Invoice then begin
                    if (purh2."Vendor Type" <> purh2."Vendor Type"::Staff) and (purh2.Direct = false) then begin

                        //pi
                        //Message('%1..%2 ab kya hai vendor type, direct  ...', purh2."Vendor Type", purh2.Direct);
                        // if  then
                        if notif.get then;
                        if ApprovalEntry."Sequence No." = 1 then begin
                            if notif."Purchase invoice To1" <> '' then
                                if notif."Purchase invoice To1" <> '' then
                                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 Mail gyi Purchase inv to 1 ', notif."Purchase invoice To1");
                            if notif."Purchase invoice To2" <> '' then
                                smtp.sendforapprover(ApprovalEntry."Sender ID", 'Invoice', purh."No.", 'Sir/Mam', notif."Purchase invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 Mail gyi Purchase inv to 2 ko krne k lie ', notif."Purchase invoice To2");
                            user.Reset();
                            if user.get(ApprovalEntry."Sender ID") then
                                smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('chl gyi mail  %1', user."E-Mail");
                        end
                        else if ApprovalEntry."Sequence No." = 2 then begin
                            if notif."Purchase invoice To2" <> '' then
                                smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 Mail gyi Purchase inv to 2 seq 2 pr ', notif."Purchase invoice To2");
                            // if notif."Purchase invoice To1" <> '' then
                            //     smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            // //Message('%1 Mail gyi Purchase inv to 1 seq 2 ', notif."Purchase invoice To1");
                            user.Reset();
                            if user.get(ApprovalEntry."sender ID") then
                                smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('seq 2 hai gyi mail chlo');
                            //Message('chl gyi mail  seq 2 %1', user."E-Mail");
                        end;
                        if notif."Purchase invoice cc1" <> '' then
                            smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1  cc1 Purchase', notif."Purchase invoice CC1");
                        if notif."Purchase invoice cc2" <> '' then
                            smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 cc2 Purchase', notif."Purchase invoice CC2");
                        if notif."Purchase invoiceCC3" <> '' then
                            smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoiceCC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 cc3 Purchase', notif."Purchase invoice CC2");
                        //Message('gyi sbko smtp c mei ');

                    end;

                end;
                if (purh2."Vendor Type" = purh2."Vendor Type"::Staff) and (purh2.Direct = false) then begin

                    //staff
                    if notif.get then;
                    if ApprovalEntry."Sequence No." = 1 then begin
                        if notif."staff invoice To1" <> '' then
                            smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 Mail gyi staff inv to 1 ', notif."staff invoice To1");
                        if notif."staff invoice To2" <> '' then
                            smtp.sendforapprover(ApprovalEntry."Sender ID", 'Invoice', purh."No.", 'Sir/Mam', notif."staff invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 Mail gyi staff inv to 2 ko krne k lie ', notif."staff invoice To2");
                        user.Reset();
                        if user.get(ApprovalEntry."Sender ID") then
                            smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('chl gyi mailuser setup ko  %1', user."E-Mail");
                    end
                    else if ApprovalEntry."Sequence No." = 2 then begin
                        if notif."staff invoice To2" <> '' then
                            smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 Mail gyi staff inv to 2 seq 2 pr ', notif."staff invoice To2");
                        // if notif."staff invoice To1" <> '' then
                        //     smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        // //Message('%1 Mail gyi staff inv to 1 seq 2 ', notif."staff invoice To1");
                        user.Reset();
                        if user.get(ApprovalEntry."sender ID") then
                            smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('seq 2 hai gyi mail chlo');
                        //Message('chl gyi mail  seq 2 %1', user."E-Mail");
                    end;
                    if notif."staff invoice cc1" <> '' then
                        smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1  cc1 staff', notif."staff invoice CC1");
                    if notif."staff invoice cc2" <> '' then
                        smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoice cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc2 staff', notif."staff invoice CC2");
                    if notif."staff invoiceCC3" <> '' then
                        smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoiceCC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc3 staff', notif."staff invoice CC2");
                    //Message('gyi sbko smtp c mei ');
                    //
                end;

            end;
            if (purh2.Direct = true) then begin

                //direct
                if notif.get then;
                if ApprovalEntry."Sequence No." = 1 then begin
                    if notif."direct invoice To1" <> '' then
                        if notif."direct invoice To1" <> '' then
                            smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 Mail gyi direct inv to 1 ', notif."Direct invoice To1");
                    if notif."direct invoice To2" <> '' then
                        smtp.sendforapprover(ApprovalEntry."Sender ID", 'Invoice', purh."No.", 'Sir/Mam', notif."direct invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 Mail gyi direct inv to 2 ko krne k lie ', notif."Direct invoice To2");
                    user.Reset();
                    if user.get(ApprovalEntry."Sender ID") then
                        smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('chl gyi mail  %1', user."E-Mail");
                end
                else if ApprovalEntry."Sequence No." = 2 then begin
                    if notif."direct invoice To2" <> '' then
                        smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 Mail gyi direct inv to 2 seq 2 pr ', notif."Direct invoice To2");
                    // if notif."direct invoice To1" <> '' then
                    //     smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    // //Message('%1 Mail gyi direct inv to 1 seq 2 ', notif."Direct invoice To1");
                    user.Reset();
                    if user.get(ApprovalEntry."sender ID") then
                        smtp.sendapprovednotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('seq 2 hai gyi mail chlo');
                    //Message('chl gyi mail  seq 2 %1', user."E-Mail");
                end;
                if notif."direct invoice cc1" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('%1  cc1 direct', notif."Direct invoice CC1");
                if notif."direct invoice cc2" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoice cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('%1 cc2 direct', notif."Direct invoice CC2");
                if notif."direct invoiceCC3" <> '' then
                    smtp.sendapprovednotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoiceCC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('%1 cc3 direct', notif."Direct invoiceCC3");
                //Message('gyi sbko smtp c mei ');

            end;
        end;

        //Prepay

        Commit();
        if purh2.get(purh2."Document Type"::Invoice, purh."No.") then begin
            if purh2.Status = purh2.Status::Released then
                purchpost.Run(purh2);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnAfterRejectSelectedApprovalRequest', '', false, false)]
    local procedure "Approvals Mgmt._OnAfterRejectSelectedApprovalRequest"(var ApprovalEntry: Record "Approval Entry")
    var
        usersetup: record "User Setup";
        smtp: codeunit smtpmail;
        notif: Record "Notification Matrix";
        purh: record "Purchase Header";
        recref: RecordRef;
        user: record "User Setup";
        genbtach: record "Gen. Journal Batch";
        recr: RecordRef;
        genbtach1: record "Gen. Journal Batch";
        bud: record "Reallocation Batch";
        bud1: record "Reallocation Batch";

    begin
        if recr.Number = Database::"Reallocation Batch" then begin
            Message('kk');
            // recr := recr."Record ID to Approve".GetRecord();
            recr.SetTable(bud);
            bud1.Reset();
            // bud1.SetRange("line No.", bud."line No.");
            bud1.SetRange(batchname, bud.batchname);
            if bud1.findfirst then;
            // message('After enter %1', item1."No.");;;;

            if notif.get then;
            if ApprovalEntry."Sequence No." = 1 then begin
                Message('Approval etry');
                if notif."Budget Reallocation To1" <> '' then
                    smtp.sendforrejectBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", notif."Budget Reallocation To1", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
                Message('%1 To1', notif."Budget Reallocation To1");
            end

            else if ApprovalEntry."Sequence No." = 2 then begin
                if notif."Budget Reallocation To2" <> '' then
                    smtp.sendforrejectBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", notif."Budget Reallocation To2", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
                Message('%1 To1', notif."Budget Reallocation To1");
            end;
            user.Reset();
            if user.get(ApprovalEntry."Sender ID") then
                smtp.sendforrejectBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", user."E-Mail"
                , 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
            Message('sender ko gyi..%1', user."E-Mail");

            if notif."Budget Reallocation cc1" <> '' then
                smtp.sendforrejectBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", notif."Budget Reallocation cc1", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
            Message('%1 cc1', notif."Budget Reallocation cc1");
            if notif."Budget Reallocation cc2" <> '' then
                smtp.sendforrejectBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", notif."Budget Reallocation cc2", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
            Message('%1 cc2', notif."Budget Reallocation cc2");
            if notif."Budget Reallocation cc3" <> '' then
                smtp.sendforrejectBudget(userid, ApprovalEntry."Document No.", bud1.batchname, ApprovalEntry."Approver ID", notif."Budget Reallocation cc3", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', ApprovalEntry.Amount);
            Message('%1 cc31', notif."Budget Reallocation CC3");
        end;
        if ApprovalEntry."Table ID" = Database::"Gen. Journal Batch" then begin
            recref := ApprovalEntry."Record ID to Approve".GetRecord();
            recref.SetTable(genbtach);
            //Message('%1', genbtach);
            //Message('%1 1st ', genbtach."Template Type");
            if (genbtach."Journal Template Name" = 'EXPENSE') or (genbtach."Journal Template Name" = 'GENERAL') then begin
                //Message('%1 2nd ', genbtach."Journal Template name");
                if notif.get then;
                if ApprovalEntry."Sequence No." = 1 then begin
                    if notif."General journal To1" <> '' then
                        smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."General journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 genj j to to1', notif."General journal To1");
                    // if notif."General journal To2" <> '' then
                    //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."General journal To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    // //Message('%1 genj j to to12', notif."General journal To2");
                    user.Reset();
                    if user.get(ApprovalEntry."sender ID") then
                        smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 genj j usersetup  seq 1to to1', user."E-Mail");
                end
                else if ApprovalEntry."Sequence No." = 2 then begin
                    if notif."General journal To2" <> '' then
                        smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."General journal To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 genj j to to2 seq 2', notif."General journal To2");
                    // if notif."General journal To1" <> '' then
                    //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."General journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    // //Message('%1 genj j to to1 seq 2', notif."General journal To1");
                    user.Reset();
                    if user.get(ApprovalEntry."sender ID") then
                        smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 genj j user set  seq 2', user."E-Mail");
                end;
                if notif."General CC3" <> '' then
                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."General CC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('%1 genj j cc3 ', notif."General cc3");
                if notif."General journal cc1" <> '' then
                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."General journal cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('%1 genj j cc1 ', notif."General journal To2");
                if notif."General journal cc2" <> '' then
                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."General journal cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('%1 genj j cc2 ', notif."General journal cc2");

            end;
        end;
        if ApprovalEntry."Table ID" = Database::"Gen. Journal Batch" then begin
            recref := ApprovalEntry."Record ID to Approve".GetRecord();
            recref.SetTable(genbtach);
            //Message('%1', genbtach);
            //Message('%1 1st ', genbtach."Template Type");
            // if genbtach."Template Type" = genbtach."Template Type"::Payments then begin
            if (genbtach."Journal Template Name" = 'BANK PAY') or (genbtach."Journal Template Name" = 'BANK REC') or (genbtach."Journal Template Name" = 'CASHPAYMEN') then begin
                //Message('%1 2nd ', genbtach."Journal Template name");
                // if ApprovalEntry."Document Type" = ApprovalEntry."Document Type"::Payment then begin
                //Message('%1', ApprovalEntry."Document Type");
                if notif.get then;
                if ApprovalEntry."Sequence No." = 1 then begin
                    if notif."Payment Journal To1" <> '' then
                        smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Payment Journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 Payment j to 1', notif."Payment Journal To1");
                    // if notif."Payment Journal To2" <> '' then
                    //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), Format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Payment Journal To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    // //Message('%1 Payment j to 2', notif."Payment Journal To2");
                    user.Reset();
                    if user.get(ApprovalEntry."sender ID") then
                        smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 userset paym j', user."E-Mail");
                end
                else if ApprovalEntry."Sequence No." = 2 then begin
                    if notif."Payment Journal To2" <> '' then
                        smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), Format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Payment Journal To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 Payment seq2 j to 2', notif."Payment Journal To2");
                    // if notif."Payment Journal To1" <> '' then
                    //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Payment Journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    // //Message('%1 Payment j seq2 to 1', notif."Payment Journal To1");
                    user.Reset();
                    if user.get(ApprovalEntry."sender ID") then
                        smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 usersetu j to 1', user."E-Mail");
                end;
                if notif."Payment Journal cc1" <> '' then
                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Payment Journal cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('%1 Payment j to cc1', notif."Payment Journal CC1");
                if notif."payment journal cc2" <> '' then
                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Payment Journal cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('%1 Payment j to cc2', notif."Payment Journal CC2");
                if notif."Payment Journal CC3" <> '' then
                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Payment Journal cc3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                //Message('%1 Payment j to cc3', notif."Payment Journal CC3");

            end;
        end;
        if ApprovalEntry."Document Type" = ApprovalEntry."Document Type"::Invoice then begin
            if ApprovalEntry."Table ID" = Database::"Purchase Header" then begin
                recref := ApprovalEntry."Record ID to Approve".GetRecord();
                recref.SetTable(purh);
                // purh.Reset();
                purh.SetRange("No.", ApprovalEntry."Document No.");
                if purh.FindFirst() then;
                if purh."Document Type" = purh."Document Type"::Invoice then begin
                    //hd
                    //Message('%1..%2', purh."Vendor Type", purh.Direct);
                    // if purh."Vendor Type" = purh."Vendor Type"::"Normal Vendors" then begin
                    if (purh."Vendor Type" <> purh."Vendor Type"::Staff) and (purh.Direct = false) then begin
                        // if  then
                        if notif.get then;
                        if ApprovalEntry."Sequence No." = 1 then begin
                            if notif."Purchase invoice To1" <> '' then
                                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1   Purchinv to 1', notif."Purchase invoice To1");
                            // if notif."Purchase invoice To2" <> '' then
                            //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            // //Message('%1   Purchinv to 2', notif."Purchase invoice To2");
                            user.Reset();
                            if user.get(ApprovalEntry."sender ID") then
                                smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 user set', user."E-Mail");
                        end
                        else if ApprovalEntry."Sequence No." = 2 then begin
                            if notif."Purchase invoice To2" <> '' then
                                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 purch in 2 seq 2', notif."Purchase invoice To2");
                            // if notif."Purchase invoice To1" <> '' then
                            //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');

                            user.Reset();
                            if user.get(ApprovalEntry."sender ID") then
                                smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 user set', user."E-Mail");
                        end;
                        if notif."Purchase invoice cc1" <> '' then
                            smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 purch cc1', notif."Purchase invoice CC1");
                        if notif."Purchase invoice cc2" <> '' then
                            smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 purch cc2', notif."Purchase invoice CC2");
                        if notif."Purchase invoiceCC3" <> '' then
                            smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoiceCC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 purch cc3', notif."Purchase invoiceCC3");
                        // end;
                        //        
                    end;
                end;
                if purh."Document Type" = purh."Document Type"::Invoice then begin
                    if purh.Direct = true then begin
                        if notif.get then;
                        if ApprovalEntry."Sequence No." = 1 then begin
                            if notif."direct invoice To1" <> '' then
                                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            // if notif."direct invoice To2" <> '' then
                            //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 direct inv 1', notif."Direct invoice To1");
                            user.Reset();
                            if user.get(ApprovalEntry."Approver ID") then
                                smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 userset', user."E-Mail");
                        end
                        else if ApprovalEntry."Sequence No." = 2 then begin
                            if notif."direct invoice To2" <> '' then
                                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            // if notif."direct invoice To1" <> '' then
                            //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 direct inv 2', notif."Direct invoice To2");
                            user.Reset();
                            if user.get(ApprovalEntry."sender ID") then
                                smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1  user set ', user."E-Mail");
                        end;
                        if notif."direct invoice cc1" <> '' then
                            smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."Purchase invoice cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 direct inv cc1', notif."Direct invoice cc1");
                        if notif."direct invoice cc2" <> '' then
                            smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoice cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 direct inv cc2', notif."Direct invoice cc2");
                        if notif."direct invoiceCC3" <> '' then
                            smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."direct invoiceCC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 direct inv cc3', notif."Direct invoicecc3");
                        //Message('gyi mail reject ki sbko smtp');
                        //        
                    end;
                end;
                if purh."Document Type" = purh."Document Type"::Invoice then begin

                    if purh."Vendor Type" = purh."Vendor Type"::Staff then
                        if purh.Direct = false then begin
                            if notif.get then;
                            if ApprovalEntry."Sequence No." = 1 then begin
                                if notif."staff invoice To1" <> '' then
                                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                                // if notif."staff invoice To2" <> '' then
                                //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                                //Message('%1 staff inv cc1', notif."Staff invoice To1");
                                user.Reset();
                                if user.get(ApprovalEntry."sender ID") then
                                    smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                                //Message('%1 userset', user."E-Mail");
                            end else if ApprovalEntry."Sequence No." = 2 then begin
                                if notif."staff invoice To2" <> '' then
                                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                                //Message('%1 staff inv to2', notif."Staff invoice To1");
                                // if notif."staff invoice To1" <> '' then
                                //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                                user.Reset();
                                if user.get(ApprovalEntry."Approver ID") then
                                    smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            end;
                            if notif."staff invoice cc1" <> '' then
                                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoice cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            if notif."staff invoice cc2" <> '' then
                                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoice cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            if notif."staff invoiceCC3" <> '' then
                                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", 'Invoice', purh."No.", ApprovalEntry."Sender ID", notif."staff invoiceCC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //        
                        end;
                end;
            end;
        end;
        if ApprovalEntry."Document Type" = ApprovalEntry."Document Type"::"Credit Memo" then begin
            if notif.get then;
            if ApprovalEntry."Sequence No." = 1 then begin
                if notif."Credit memo To1" <> '' then
                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Credit memo To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                // if notif."Credit memo To2" <> '' then
                //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Credit memo To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                user.Reset();
                if user.get(ApprovalEntry."sender ID") then
                    smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            end
            else if ApprovalEntry."Sequence No." = 2 then begin
                if notif."Credit memo To2" <> '' then
                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Credit memo To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                // if notif."Credit memo To1" <> '' then
                //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Credit memo To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');

                user.Reset();
                if user.get(ApprovalEntry."sender ID") then
                    smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');

            end;
            if notif."Credit memo cc3" <> '' then
                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Credit memo cc3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');


            if notif."Credit memo cc1" <> '' then
                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Credit memo cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            if notif."Credit memo cc2" <> '' then
                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Credit memo cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            // if notif."Credit memo CC3" <> '' then
            //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."Credit memo cc3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            // //Message('%1 cc3', notif."Credit Memo CC3");
        end;
        if ApprovalEntry."Document Type" = ApprovalEntry."Document Type"::FAReclass then begin
            if notif.get then;
            if ApprovalEntry."Sequence No." = 1 then begin
                if notif."FA Reclass To1" <> '' then
                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."FA Reclass To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                // if notif."FA Reclass To2" <> '' then
                //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."FA Reclass To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');

                user.Reset();
                if user.get(ApprovalEntry."sender ID") then
                    smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');

            end
            else if ApprovalEntry."Sequence No." = 2 then begin
                if notif."FA Reclass To2" <> '' then
                    smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."FA Reclass To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                // if notif."FA Reclass To1" <> '' then
                //     smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."FA Reclass To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');

                user.Reset();
                if user.get(ApprovalEntry."sender ID") then
                    smtp.sendrejectnotifiation(userid, Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');

            end;
            if notif."FA Reclass cc1" <> '' then
                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."FA Reclass cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            if notif."FA Reclass cc2" <> '' then
                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."FA Reclass cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
            if notif."FA Reclass CC3" <> '' then
                smtp.sendrejectnotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), format(ApprovalEntry."Document No."), ApprovalEntry."Sender ID", notif."FA Reclass cc3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
        end;
    end;

    procedure sendapprovednotifiation(sender: Code[20]; documenttype: Code[20]; docno: code[20]; recever: code[20]; recevermail: text[100]; link: text)
    var
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        body: text;
        RecipientType: Enum "Email Recipient Type";
        notif: Record "Notification Matrix";
        usersetup: record "User Setup";
        ApprovalEntry: record "Approval Entry";
        smtp: Codeunit smtpmail;
    begin
        if notif.Get then;
        Clear(body);
        body += 'Hello ' + recever + ',';
        body += '<BR><BR>';
        body += 'You are registered to receive notifications related to ' + documenttype + ' for OFFICE OF THE AUDITOR GENERAL.';
        body += 'This is a message to notify you that:';
        body += '<BR>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<h4 style="color:Blue; font-weight: bold;">Approval Entry :' + documenttype + ' ' + docno + ' has been Approved by : ' + sender + '</h4>';
        body += '<BR>';
        body += 'Kindly provide your response by loging into Business Central.';
        body += '<BR>';
        body += '<a href="' + link + '"> Click here to go to Business Central</a>';
        // body += '<BR>';
        // body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<BR>';
        body += 'Notification messages are sent automatically and cannot be replied to. ';

        emailmessage.Create(recevermail, 'Notification Overview : Approval Request', body, true);

        email.Send(emailmessage);

        //smtp.sendapprovednotifiation(ApprovalEntry."approver ID", Format(ApprovalEntry."Document Type"), ApprovalEntry."Document No.", ApprovalEntry."Sender ID", usersetup."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');

    end;


    procedure sendforapprover(sender: Code[20]; documenttype: Code[20]; docno: code[20]; recever: code[20]; recevermail: text[100]; link: text)
    var
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        body: text;
        RecipientType: Enum "Email Recipient Type";
    begin
        Clear(body);
        body += 'Hello ' + recever + ',';
        body += '<BR><BR>';
        body += 'You are registered to receive notifications related to ' + documenttype + ' for OFFICE OF THE AUDITOR GENERAL.';
        body += 'This is a message to notify you that:';
        body += '<BR>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<h4 style="color:Blue; font-weight: bold;">Approval Entry :' + documenttype + ' ' + docno + ' has been created and pending for Approval</h4>';
        body += '<BR>';
        body += 'Kindly provide your response by loging into Business Central.';
        body += '<BR>';
        body += '<a href="' + link + '"> Click here to go to see all pending approvals</a>';
        body += '<BR>';
        body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<BR>';
        body += 'Notification messages are sent automatically and cannot be replied to. ';

        emailmessage.Create(recevermail, 'Notification Overview : Approval Request', body, true);
        // emailmessage.AddRecipient(Enum::"Email Recipient Type"::Cc, 'mayank.bisaria@prudencesoftech.in');
        email.Send(emailmessage);
    end;

    procedure sendforapproverBudget(sender: Code[20]; budcode: Code[20]; docno: code[20]; recever: code[20]; recevermail: text[100]; link: text; FRomGl: code[20]; Amount: Decimal; ToGl: code[20]; dim: code[20])
    var
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        body: text;
        RecipientType: Enum "Email Recipient Type";
    begin
        Clear(body);
        body += 'Hello Sir/Mam' + ',';
        body += '<BR><BR>';
        body += 'You are registered to receive notifications related to ' + 'Budget Reallocation' + ' for OFFICE OF THE AUDITOR GENERAL.';
        body += 'This is a message to notify you that:';
        body += '<BR>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<h4 style="color:Blue; font-weight: bold;">Approval Entry :  Batch Name- ' + budcode + ' ' + docno + ' has been created and pending for Approval</h4>';
        body += '<BR>';
        body += 'Kindly provide your response by loging into Business Central.';
        body += '<BR>';
        body += '<a href="' + link + '"> Click here to go to see all pending approvals</a>';
        body += '<BR>';
        // body +=
        body += fromGl + ' ' + dim + ' ' + format(Amount);
        body += '<BR>';
        body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<BR>';
        body += 'Notification messages are sent automatically and cannot be replied to. ';

        emailmessage.Create(recevermail, 'Notification Overview : Approval Request', body, true);
        // emailmessage.AddRecipient(Enum::"Email Recipient Type"::Cc, 'mayank.bisaria@prudencesoftech.in');
        email.Send(emailmessage);
    end;

    procedure sendforapprovedBudget(sender: Code[20]; budcode: Code[20]; docno: code[20]; recever: code[20]; recevermail: text[100]; link: text; Amount: Decimal)
    var
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        body: text;
        RecipientType: Enum "Email Recipient Type";
    begin
        Clear(body);
        body += 'Hello Sir/Mam';
        body += '<BR><BR>';
        body += 'You are registered to receive notifications related to ' + 'Budget Reallocation' + ' for OFFICE OF THE AUDITOR GENERAL.';
        body += 'This is a message to notify you that:';
        body += '<BR>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<h4 style="color:Blue; font-weight: bold;">Approval Entry :' + 'Batch Name- ' + budcode + ' has been Approved by  </h4>' + sender;
        body += '<BR>';
        body += 'Kindly provide your response by loging into Business Central.';
        body += '<BR>';
        body += '<a href="' + link + '"> Click here to go to see all pending approvals</a>';
        body += '<BR>';
        // body +=
        body += 'For Amount ' + format(Amount);
        body += '<BR>';
        body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<BR>';
        body += 'Notification messages are sent automatically and cannot be replied to. ';

        emailmessage.Create(recevermail, 'Notification Overview : Approval Request', body, true);
        // emailmessage.AddRecipient(Enum::"Email Recipient Type"::Cc, 'mayank.bisaria@prudencesoftech.in');
        email.Send(emailmessage);
    end;

    procedure sendforrejectBudget(sender: Code[20]; budcode: Code[20]; docno: code[20]; recever: code[20]; recevermail: text[100]; link: text; Amount: Decimal)
    var
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        body: text;
        RecipientType: Enum "Email Recipient Type";
    begin
        Clear(body);
        body += 'Hello Sir/Mam';
        body += '<BR><BR>';
        body += 'You are registered to receive notifications related to ' + 'Budget Reallocation' + ' for OFFICE OF THE AUDITOR GENERAL.';
        body += 'This is a message to notify you that:';
        body += '<BR>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<h4 style="color:Blue; font-weight: bold;">Approval Entry :  Batch Name- ' + ' ' + budcode + ' has been rejected by  </h4>' + sender;
        body += '<BR>';
        body += 'Kindly provide your response by loging into Business Central.';
        body += '<BR>';
        body += '<a href="' + link + '"> Click here to go to see all pending approvals</a>';
        body += '<BR>';
        // body +=
        body += 'For Amount ' + format(Amount);
        body += '<BR>';
        body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<BR>';
        body += 'Notification messages are sent automatically and cannot be replied to. ';

        emailmessage.Create(recevermail, 'Notification Overview : Approval Request', body, true);
        // emailmessage.AddRecipient(Enum::"Email Recipient Type"::Cc, 'mayank.bisaria@prudencesoftech.in');
        email.Send(emailmessage);
    end;


    procedure sendforapprovedEmployee(recever: code[20]; recevermail: text[100]; link: text; Amt: decimal; desc: text[100]; docno: code[20]; sender: code[20])
    var
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        body: text;
        RecipientType: Enum "Email Recipient Type";
    begin
        Clear(body);
        body += 'Dear ' + recever + ',';
        body += '<BR><BR>';
        // body += '';
        body += 'This is a message to notify you that:';
        body += '<BR>';
        body += 'Please be informed that the payment for the activity' + desc + 'is currently being processed. The payment is associated with Process Flow Number:' + docno + 'and the total amount to be disbursed is UGX' + format(amt);
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += 'Kindly provide your response by loging into Business Central.';
        body += '<BR>';
        body += '<a href="' + link + '"> Click here to go to see all pending approvals</a>';
        body += '<BR>';
        // body +=
        body += '<BR>';
        body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<BR>';
        body += 'Notification messages are sent automatically and cannot be replied to. ';

        emailmessage.Create(recevermail, 'Notification Overview : Approval Request', body, true);
        // emailmessage.AddRecipient(Enum::"Email Recipient Type"::Cc, 'mayank.bisaria@prudencesoftech.in');
        email.Send(emailmessage);
    end;

    // procedure sendapprovednotifiation(sender: Code[20]; documenttype: Code[20]; docno: code[20]; recever: code[20]; recevermail: text[100]; link: text)
    // var
    //     email: Codeunit email;
    //     emailmessage: Codeunit "Email Message";
    //     body: text;
    //     RecipientType: Enum "Email Recipient Type";
    // begin
    //     Clear(body);
    //     body += 'Hello ' + recever + ',';
    //     body += '<BR><BR>';
    //     body += 'You are registered to receive notifications related to ' + documenttype + ' for OFFICE OF THE AUDITOR GENERAL.';
    //     body += 'This is a message to notify you that:';
    //     body += '<BR>';
    //     body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
    //     body += '<h4 style="color:Blue; font-weight: bold;">Approval Entry :' + documenttype + ' ' + docno + ' has been Approved by : ' + sender + '</h4>';
    //     body += '<BR>';
    //     body += 'Kindly provide your response by loging into Business Central.';
    //     body += '<BR>';
    //     body += '<a href="' + link + '"> Click here to go to Business Central</a>';
    //     // body += '<BR>';
    //     // body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
    //     body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
    //     body += '<BR>';
    //     body += 'Notification messages are sent automatically and cannot be replied to. ';

    //     emailmessage.Create(recevermail, 'Notification Overview : Approval Request', body, true);
    //     emailmessage.AddRecipient(Enum::"Email Recipient Type"::Cc, 'mayank.bisaria@prudencesoftech.in');
    //     email.Send(emailmessage);
    // end;

    procedure sendRejectnotifiation(sender: Code[20]; documenttype: Code[20]; docno: code[20]; recever: code[20]; recevermail: text[100]; link: text)
    var
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        body: text;
        RecipientType: Enum "Email Recipient Type";
    begin
        Clear(body);
        body += 'Hello ' + recever + ',';
        body += '<BR><BR>';
        body += 'You are registered to receive notifications related to ' + documenttype + ' for OFFICE OF THE AUDITOR GENERAL.';
        body += 'This is a message to notify you that:';
        body += '<BR>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<h4 style="color:Blue; font-weight: bold;">Approval Entry :' + documenttype + ' ' + docno + ' has been Rejected by : ' + sender + '</h4>';
        body += '<BR>';
        body += 'Kindly provide your response by loging into Business Central.';
        body += '<BR>';
        body += '<a href="' + link + '"> Click here to go to Business Central</a>';
        // body += '<BR>';
        // body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<BR>';
        body += 'Notification messages are sent automatically and cannot be replied to. ';

        emailmessage.Create(recevermail, 'Notification Overview : Approval Request', body, true);
        // emailmessage.AddRecipient(Enum::"Email Recipient Type"::Cc, 'mayank.bisaria@prudencesoftech.in');
        email.Send(emailmessage);
    end;


    procedure sendCancelnotifiation(sender: Code[20]; documenttype: Code[20]; docno: code[20]; recever: code[20]; recevermail: text[100]; link: text)
    var
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        body: text;
        RecipientType: Enum "Email Recipient Type";
    begin
        Clear(body);
        body += 'Hello ' + recever + ',';
        body += '<BR><BR>';
        body += 'You are registered to receive notifications related to ' + documenttype + ' for OFFICE OF THE AUDITOR GENERAL.';
        body += 'This is a message to notify you that:';
        body += '<BR>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<h4 style="color:Blue; font-weight: bold;">Approval Entry :' + documenttype + ' ' + docno + ' has been Cancelled by : ' + sender + '</h4>';
        body += '<BR>';
        // body += '<BR>';
        // body += '<p>Details Created By : <span style="color:Red; font-weight: bold;">' + sender + '</span></p>';
        body += '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        body += '<BR>';
        body += 'Notification messages are sent automatically and cannot be replied to. ';

        emailmessage.Create(recevermail, 'Notification Overview : Approval Request', body, true);
        // emailmessage.AddRecipient(Enum::"Email Recipient Type"::Cc, 'mayank.bisaria@prudencesoftech.in');
        email.Send(emailmessage);
    end;

    procedure sendmail(documenttype: Code[20]; docno: code[20]; sender: Code[20]; receiver: code[20]; sendemail: text[100]; recvemail: Text[100]; body: Text[200])
    var
        // SMTPMailSetup: Record 
        //  SMTPMail: Codeunit 400;]
        email: Codeunit email;
        emailmessage: Codeunit "Email Message";
        Filename: Text[100];
        FilePath: Label 'D:\PTPL\tax Invoice Path\';
        T18: Record 18;
        DrTxt: Label 'Dear Sir,';
        WeareTxt: Label 'Please find enclosed herewith your invoices as per above mentioned subject for your kind perusal. If you found any discrepancy kindly let us know within 7 days after receiving the mail.';
        ForanyTxt: Label 'For any further information, please feel free to contact our dedicated executive.';
        WithRegardTxt: Label 'With best regards!';
        SupplyTxt: Label 'OAG Alerts';
        CompInFoRec: Record 79;
        SIHRec: Record 112;
        GLSetupRec: Record 98;
        SpuMail: Text;
        SpuMail1: Text;
        SPUProjectMaster: Record 50002;
        ProjectMail: Text;
        ProjectMail1: Text;
        coln: Text;
        FinalEmail: Text;
        StringLength: Integer;
        NewFinalEmail: Text;
        CustEmail: Text;
        SalesInvoiceHeader: Record 112;
        SalespersonPurchaser: Record 13;
        ExecutiveMaster: Record 50001;
        SubjCap: Label 'Cust id %1, Invoices copies for the period of from %2 to %3';
        TextBudy: Text;
        SalespEmail: Text;
        Subname: Text;
        // body: text[200];
        Customermail: Boolean;
        Salespersonmal: Boolean;
        SalesInvoiceHeader_T: Record 112;
        NoteCap: Label 'Note : This is computer generated mail, please do-not reply on this.';
    begin
        emailmessage.AppendToBody('Hello ' + receiver);
        emailmessage.AppendToBody('<BR><BR>');

        emailmessage.Create(recvemail, documenttype + docno + 'Approval request', body, true);
        // emailmessage.AppendToBody(body);
        // emailmessage.AddAttachment();
        email.Send(emailmessage);
        // Message('sent');
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePurchRcptHeaderInsert', '', false, false)]
    // local procedure OnBeforePurchRcptHeaderInsert(var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchaseHeader: Record "Purchase Header"; CommitIsSupressed: Boolean; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WhseReceive: Boolean; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; WhseShip: Boolean);
    // var
    //     smtp: Codeunit smtpmail;
    //     user: Record "User Setup";
    //     noti: Record Notifications;
    // begin
    //     user.Reset();
    //     if user.get(PurchaseHeader.StoreApprover) then
    //         smtp.sendmail('Recipt : ', PurchaseHeader."No.", UserId, '', '', user."E-Mail", 'Purchase Received :' + PurchaseHeader."No.");
    //     user.Reset();
    //     if user.get(PurchaseHeader.ContractorApprover) then
    //         smtp.sendmail('Recipt : ', PurchaseHeader."No.", UserId, '', '', user."E-Mail", 'Purchase Received :' + PurchaseHeader."No.");
    //     user.Reset();
    //     if user.get(PurchaseHeader.InternalApprover) then
    //         smtp.sendmail('Recipt : ', PurchaseHeader."No.", UserId, '', '', user."E-Mail", 'Purchase Received :' + PurchaseHeader."No.");
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterPurchRcptHeaderInsert', '', false, false)]
    local procedure OnAfterPurchRcptHeaderInsert(var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchaseHeader: Record "Purchase Header"; CommitIsSupressed: Boolean; PreviewMode: Boolean);
    var
        smtp: Codeunit smtpmail;
        user: Record "User Setup";
        noti: Record Notifications;
    begin
        // user.Reset();
        // if user.get(PurchaseHeader.StoreApprover) then
        //     smtp.sendmail('Recipt : ', PurchaseHeader."No.", UserId, '', '', user."E-Mail", 'Purchase Received :' + PurchaseHeader."No.");
        // user.Reset();
        // if user.get(PurchaseHeader.ContractorApprover) then
        //     smtp.sendmail('Recipt : ', PurchaseHeader."No.", UserId, '', '', user."E-Mail", 'Purchase Received :' + PurchaseHeader."No.");
        // user.Reset();
        // if user.get(PurchaseHeader.InternalApprover) then
        //     smtp.sendmail('Recipt : ', PurchaseHeader."No.", UserId, '', '', user."E-Mail", 'Purchase Received :' + PurchaseHeader."No.");
    end;



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnCreateApprovalRequestsOnAfterCreateRequests', '', false, false)]
    local procedure OnCreateApprovalRequestsOnAfterCreateRequests(RecRef: RecordRef; WorkflowStepArgument: Record "Workflow Step Argument"; var ApprovalEntryArgument: Record "Approval Entry");
    var
        smtp: Codeunit smtpmail;
        user: Record "User Setup";
        workflowusergroup: Record "Workflow User Group Member";
        vend: Record Vendor;
    begin
        // Message(WorkflowStepArgument."Workflow User Group Code");
        case RecRef.Number of
            database::Vendor:
                begin
                    RecRef.SetTable(vend);
                    workflowusergroup.SetRange("Workflow User Group Code", WorkflowStepArgument."Workflow User Group Code");
                    if workflowusergroup.FindFirst() then
                        repeat
                            if user.get(workflowusergroup."User Name") then
                                smtp.sendforapprover(UserId, 'Vendor: ', vend."No.", user."User ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&company=OAG%20Live&dc=0');
                        until workflowusergroup.Next() = 0;
                end;
        end;
    end;

    procedure sendnotification(var user_id: code[48]; var recordre: RecordId; var message: text)
    var
        smtp: Codeunit smtpmail;
        user: Record "User Setup";
        noti: Record Notifications;
    begin
        noti.Reset();
        noti."User ID" := user_id;
        noti.recordID := recordre;
        noti."Notification details" := message;
        noti.Insert();
    end;

}
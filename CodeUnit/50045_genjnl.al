codeunit 50045 genjnlline
{
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnValidateBalAccountNoOnBeforeAssignValue', '', true, true)]


    local procedure OnValidateBalAccountNoOnBeforeAssignValue(var GenJournalLine: Record "Gen. Journal Line"; var xGenJournalLine: Record "Gen. Journal Line")
    var
        genbatch: record "Gen. Journal Batch";
        vend: record Vendor;
        balacc: code[20];
        vendbank: record "Vendor Bank Account";
        bank: record "Bank Account";
        gnl: record "Gen. Journal Line";
    begin
        genbatch.Reset();
        genbatch.SetRange("Journal Template Name", GenJournalLine."Journal Template Name");
        genbatch.SetRange(Name, GenJournalLine."Journal Batch Name");
        genbatch.SetRange("BOU Transaction Type", genbatch."BOU Transaction Type"::INT);
        if genbatch.FindFirst() then begin
            gnl.Reset();
            gnl.SetRange("Journal Template Name", GenJournalLine."Journal Template Name");
            gnl.SetRange("Journal Batch Name", GenJournalLine."Journal Batch Name");
            if gnl.findfirst then
                repeat
                    vend.Reset();
                    if vend.get(GenJournalLine."Account No.") then;
                    Message('%1..%2', GenJournalLine."Account No.", vend."No.");
                    vendbank.Reset();
                    vendbank.SetRange("Vendor No.", GenJournalLine."Account No.");
                    vendbank.SetRange(BLOCK, false);
                    if vendbank.findfirst then;
                    Message('%1', vendbank."Bank Account No.");
                    bank.Reset();
                    if bank.get(GenJournalLine."Bal. Account No.") then;
                    // if vendbank.FindFirst() then;
                    // Message('%1..%2', bank."Bank Account No.", vendbank."Bank Account No.");
                    if bank."Bank branch No." <> vendbank.code then
                        Error('Bank branch no and vendor bank code are not same');//h.d
                until gnl.Next() = 0;                                                      // Message('%1..%2', GenJournalLine."Bal. Account No.", vendbank."Bank Account No.");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterLookUpAppliesToDocVend', '', true, true)]

    local procedure OnAfterLookUpAppliesToDocVend(var GenJournalLine: Record "Gen. Journal Line"; VendLedgEntry: Record "Vendor Ledger Entry"; CustLedgerEntry: Record "Cust. Ledger Entry"; ApplyVendorEntries: Page "Apply Vendor Entries")

    var
        pih: record "Purch. Inv. Header";
    begin
        pih.Reset();
        pih.SetRange("No.", VendLedgEntry."Document No.");
        if pih.findfirst then
            GenJournalLine.Description := copystr((pih."Subject of Procurement"), 1, 100);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post", 'OnBeforeGenJnlPostBatchRun', '', true, true)]
    local procedure OnBeforeGenJnlPostBatchRun(var GenJnlLine: Record "Gen. Journal Line"; var IsHandled: Boolean)
    var
        whtpostingsetup: Record "WHT Posting Setup";
        wht: Record "WHT Entry";
        whtrec: Record "WHT Entry";
        pageL: Page "General Ledger Entries";
        lastentry: Integer;
        vend: Record "Vendor Ledger Entry";
        amt: Decimal;
        glentry: Record "G/L Entry";
        gl: Record "G/L Entry";
        entry: Integer;
        venpos: Record "Vendor Posting Group";
    begin
        // if whtpostingsetup.get(GenJnlLine."WHT Business Posting Group", GenJnlLine."WHT Product Posting Group") then;
        // // if GenJnlLine."Applies-to Doc. No." <> '' then begin
        // vend.Reset();
        // vend.SetRange("Vendor No.", GenJnlLine."Account No.");
        // vend.SetRange("Document Type", vend."Document Type"::Payment);
        // if vend.FindSet() then begin
        //     amt += vend."Amount (LCY)";
        // end;
        // if amt > 1000000 then begin
        //     whtrec.Reset();
        //     Clear(lastentry);
        //     if whtrec.FindLast() then
        //         lastentry := whtrec."Entry No.";
        //     wht.Init();
        //     wht."Entry No." := lastentry + 1;
        //     evaluate(wht."Gen. Bus. Posting Group", GenJnlLine."Gen. Bus. Posting Group");
        //     Evaluate(wht."Gen. Prod. Posting Group", GenJnlLine."Gen. Prod. Posting Group");
        //     wht."WHT Bus. Posting Group" := GenJnlLine."WHT Business Posting Group";
        //     wht."WHT Prod. Posting Group" := GenJnlLine."WHT Product Posting Group";
        //     wht."Posting Date" := GenJnlLine."Posting Date";
        //     wht."Document Date" := GenJnlLine."Posting Date";
        //     wht."Document Type" := GenJnlLine."Document Type";
        //     wht."Document No." := GenJnlLine."Document No.";
        //     wht."Currency Code" := GenJnlLine."Currency Code";
        //     if GenJnlLine."Account Type" = GenJnlLine."Account Type"::Vendor then
        //         wht."Bill-to/Pay-to No." := GenJnlLine."Account No.";
        //     wht."User ID" := UserId;
        //     wht."Source Code" := GenJnlLine."Source Code";
        //     wht."External Document No." := GenJnlLine."External Document No.";
        //     wht."Original Document No." := GenJnlLine."Applies-to Doc. No.";
        //     wht."WHT %" := whtpostingsetup."WHT %";
        //     wht.Base := GenJnlLine.Amount;
        //     Wht.Amount := GenJnlLine."Amount" * whtpostingsetup."WHT %" / 100;
        //     wht."Base (LCY)" := GenJnlLine."Amount (LCY)";
        //     wht."Amount (LCY)" := GenJnlLine."Amount" * whtpostingsetup."WHT %" / 100;
        //     wht."WHT Revenue Type" := 'WHT';
        //     if wht.Insert() then begin
        //         Clear(entry);
        //         gl.Reset();
        //         if gl.FindLast() then
        //             entry := gl."Entry No.";
        //         venpos.get();
        //         glentry.Init();
        //         glentry."Entry No." := entry + 1;
        //         glentry."G/L Account No." := venpos."WHT VAT";
        //         evaluate(glentry."Gen. Bus. Posting Group", GenJnlLine."Gen. Bus. Posting Group");
        //         Evaluate(glentry."Gen. Prod. Posting Group", GenJnlLine."Gen. Prod. Posting Group");
        //         glentry."Posting Date" := GenJnlLine."Posting Date";
        //         glentry."Document Date" := GenJnlLine."Posting Date";
        //         glentry."Document Type" := GenJnlLine."Document Type";
        //         glentry."Document No." := GenJnlLine."Document No.";
        //         // glentry."Currency Code" := GenJnlLine."Currency Code";
        //         if GenJnlLine."Account Type" = GenJnlLine."Account Type"::Vendor then
        //             // glentry."Bill-to/Pay-to No." := GenJnlLine."Account No.";
        //         glentry."User ID" := UserId;
        //         glentry."Source Code" := GenJnlLine."Source Code";
        //         glentry."External Document No." := GenJnlLine."External Document No.";
        //         // glentry."Original Document No." := GenJnlLine."Applies-to Doc. No.";
        //         // glentry."WHT %" := whtpostingsetup."WHT %";
        //         // glentry.Base := GenJnlLine.Amount;
        //         glentry.Amount := GenJnlLine."Amount" * whtpostingsetup."WHT %" / 100;
        //         // glentry."Base (LCY)" := GenJnlLine."Amount (LCY)";
        //         if GenJnlLine."Amount" * whtpostingsetup."WHT %" / 100 > 0 then
        //             glentry."Debit Amount" := GenJnlLine."Amount" * whtpostingsetup."WHT %" / 100
        //         else
        //             glentry."Credit Amount" := GenJnlLine."Amount" * whtpostingsetup."WHT %" / 100;
        //         // glentry."WHT Revenue Type" := 'WHT';
        //     end;
        // end;
        // end;
    end;
    /*
        [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterDeleteEvent', '', false, false)]
        procedure RemoveGenJournalLineRestrictionsAfterDelete(var Rec: Record "Gen. Journal Line"; RunTrigger: Boolean)
        var
            RestrictedRecord: Record "Restricted Record";
            RecRef: RecordRef;
            post: Codeunit "Gen. Jnl.-Post Batch";
        begin
            RecRef.GetTable(Rec);
            post.Run(rec);
        end;
        */

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterGLFinishPosting', '', false, false)]
    local procedure OnAfterGLFinishPosting(GLEntry: Record "G/L Entry"; var GenJnlLine: Record "Gen. Journal Line"; IsTransactionConsistent: Boolean; FirstTransactionNo: Integer; var GLRegister: Record "G/L Register"; var TempGLEntryBuf: Record "G/L Entry" temporary; var NextEntryNo: Integer; var NextTransactionNo: Integer)
    begin

        //PostEFT1(GenJnlLine);
    end;


    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforePostGenJnlLine', '', false, false)]
    // local procedure "Gen. Jnl.-Post Line_OnBeforePostGenJnlLine"(var Sender: Codeunit "Gen. Jnl.-Post Line"; var GenJournalLine: Record "Gen. Journal Line"; Balancing: Boolean)
    // begin
    //     PostEFT1(GenJournalLine);
    // end;




    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Batch", 'OnAfterPostGenJournalLine', '', false, false)]
    local procedure OnAfterPostGenJournalLine(var GenJournalLine: Record "Gen. Journal Line"; var Result: Boolean);
    var
        // // EDMSLin1: DotNet PGP_Encrypt
        wht: Record "WHT Entry";
        genbatch: Record "Gen. Journal Batch";
        vend: Record Vendor;
        data: Text[2000];
        TempFile: File;
        NewStream: InsTream;
        ToFileName: text[2000];
        encr: Codeunit "Base64 Convert";
        range: Integer;
        log: Record "EFT Logs";
        entry: Integer;
        eftsetup: Record "EFT Setup";
        outStream: OutStream;
    begin
        if genbatch.get(GenJournalLine."Journal Template Name", GenJournalLine."Journal Batch Name") then begin
            if genbatch.Status <> genbatch.Status::Open then begin
                genbatch.Status := genbatch.Status::Open;
                genbatch.Modify();
            end;
        end;
        /*
        if GenJournalLine."Applies-to Doc. Type" = GenJournalLine."Applies-to Doc. Type"::"WHT entry" then begin
            wht.get(GenJournalLine.entryno);
            wht.Closed := true;
            wht.Modify();
        end;
*/

    end;

    // procedure PostEFT2(var GenJournalLine: Record "Gen. Journal Line"; logsheet: text; FileName: Text; returnval: Text)
    // var
    //     WinSCP_Protocol: DotNet WinSCP_Protocol1;
    //     WinSCP_Session: DotNet WinSCP_Session1;
    //     WinSCP_SessionOptions: dotnet WinSCP_SessionOptions1;
    //     WinSCP_TransferOptions: DotNet WinSCP_TransferOptions1;
    //     WinSCP_TransferResult: DotNet WinSCP_TransferResult1;
    //     WinSCP_Transfers: DotNet WinSCP_Transfers1;
    //     SendFileOverSFTP1: DotNet SendFileOverSFTP;
    // begin
    //     returnval := (SendFileOverSFTP1.SendFileOverSFTP('10.0.0.16', 22, 'oag_test', 'Oag#@321', logsheet, '/home/oag_test/EFTFiles/' + FileName));
    //     Message('%1..returnval ', returnval);
    //     // SFTP_GetFilesList(0, '10.0.0.16', 'oag_test', 'Oag#@321', '/home/oag_test/EFTFiles/', 'C:\PGP\PGP_FILE_OUTPUT\Input FIle\', '*.pgp', logsheet)
    // end;


    procedure SFTP_GetFilesList(PortNumber: Integer; FTPAddress: Text; Login: Text; Password: Text; remotePath: Text; localPath: Text; fileMask: Text; logFile: Text): Integer
    var
    //     // WinSCP_Protocol: DotNet WinSCP_Protocol1;
    //     // WinSCP_Session: DotNet WinSCP_Session1;
    //     // WinSCP_SessionOptions: dotnet WinSCP_SessionOptions1;
    //     // WinSCP_TransferOptions: DotNet WinSCP_TransferOptions1;
    //     // WinSCP_TransferResult: DotNet WinSCP_TransferResult1;
    //     // WinSCP_Transfers: DotNet WinSCP_Transfers1;
    //     // WinSCP_TransferResumeSupport: DotNet WinSCP_TransferResumeSupport1;
    //     // WinSCP_TransferResumeSupportState: DotNet WinSCP_TransferResumeSupportState1; begin
    begin
        //     WinSCP_Session.ExecutablePath('C:\Program Files\Microsoft Dynamics 365 Business Central\200\Service\Add-ins\');
        //     WinSCP_SessionOptions := WinSCP_SessionOptions.SessionOptions;
        //     WinSCP_SessionOptions.Protocol := WinSCP_Protocol.Sftp;
        //     WinSCP_SessionOptions.PortNumber := 22;
        //     WinSCP_SessionOptions.HostName := FTPAddress;
        //     WinSCP_SessionOptions.Password := Password;
        //     WinSCP_SessionOptions.UserName := Login;
        //     WinSCP_SessionOptions.GiveUpSecurityAndAcceptAnySshHostKey := TRUE;
        //     WinSCP_Session := WinSCP_Session.Session;
        //     WinSCP_Session.ExecutablePath('D:\WinSCP.exe');
        //     WinSCP_Session.SessionLogPath(logFile);
        //     WinSCP_Session.Open(WinSCP_SessionOptions);

        //     if WinSCP_Session.Opened then begin
        //         WinSCP_TransferOptions := WinSCP_TransferOptions.TransferOptions;
        //         WinSCP_TransferOptions.TransferMode := 0;
        //         WinSCP_TransferResumeSupport := WinSCP_TransferOptions.ResumeSupport;
        //         WinSCP_TransferResumeSupport.State(WinSCP_TransferResumeSupportState.Off);

        //         WinSCP_TransferResult := WinSCP_Session.PutFiles(logFile, remotePath, FALSE, WinSCP_TransferOptions);
        //         // WinSCP_Session.MoveFile(remotePath, logFile);
        //         Message('File has been transfered');
        //         if WinSCP_Session.Opened() then
        //             WinSCP_Session.Dispose();
        //         EXIT(1);
        //    END;
    END;

    procedure PostEFT(var GenJournalLine: Record "Gen. Journal Line")
    var
        // EDMSLin1: DotNet PGP_Encrypt
        wht: Record "WHT Entry";
        genbatch: Record "Gen. Journal Batch";
        vend: Record Vendor;
        data: Text[2000];
        TempFile: File;
        NewStream: InsTream;
        ToFileName: text[2000];
        encr: Codeunit "Base64 Convert";
        range: Integer;
        log: Record "EFT Logs";
        entry: Integer;
        eftsetup: Record "EFT Setup";
        outStream: OutStream;
        bnk: Record "Bank Account";
        URL: Text;
        ReturnTag: Text;
        Result: Boolean;
        NameSpace: Text;
        Customer: Record 18;
        PostedSalesLine: Record 113;
        i: Integer;
        BodyText: array[200] of Text;
        TotalQty: Decimal;
        TotalAmount: Decimal;
        // FtpWebRequest: DotNet FtpWebRequest;
        // FtpWebResponse: DotNet FtpWebResponse;
        // NetworkCredential: DotNet NetworkCredential;
        Stream: DotNet Stream;
        SIOFile: DotNet File1;
        FileName: Text;
        SalesInvHeader: Record 112;
        FilePath: Text;
        FileName2: Text;
        FilePath3: Text;
        Body1: Text;
        //   APIMange: Codeunit 50055;
        Respos: Text;
        UTF1: DotNet UTF;
        FileContent: DotNet ArrayByte;
        sourceStream: InStream;
        FIleInt: Integer;
        GenGenLine: Record 81;
        GenGenLine1: Record 81;
    begin

        eftsetup.Reset();
        eftsetup.SetFilter("Start Date", '<%1', Today);
        eftsetup.SetFilter("End Date", '>%1', Today);
        if eftsetup.FindFirst() then;
        GenGenLine.Reset();
        GenGenLine.SetRange("Journal Template Name", GenJournalLine."Journal Template Name");
        GenGenLine.SetRange("Journal Batch Name", GenJournalLine."Journal Batch Name");
        if GenGenLine.FindFirst() then;

        GenGenLine.Reset();
        GenGenLine.SetRange("Journal Template Name", GenJournalLine."Journal Template Name");
        GenGenLine.SetRange("Journal Batch Name", GenJournalLine."Journal Batch Name");
        if GenGenLine.FindFirst() then
            repeat
                GenGenLine1.Reset();
                GenGenLine1.SetRange("Document No.", GenGenLine."Document No.");
                GenGenLine1.SetRange("Line No.", GenGenLine."Line No.");
                if GenGenLine1.FindFirst() then
                    if GenGenLine1."Bal. Account Type" = GenGenLine1."Bal. Account Type"::"Bank Account" then
                        bnk.get(GenGenLine1."Bal. Account No.");

                vend.Reset();
                if vend.Get(GenGenLine."Account No.") then;

                data += '{' +
                  '"Effective Date": "' + format(Today) + '", ' +
                  '"Debit Account": "' + bnk."Bank Account No." + '", ' +
                  '"Debit Account Branch": "Main Branch", ' +
                  '"Debit Account Currency": "' + GenGenLine."Currency Code" + '", ' +
                  '"Debit Amount(2)": ' + Format(GenGenLine."Amount") + ', ' +
                  '"Debit Amount Currency": "' + GenGenLine."Currency Code" + '", ' +
                  '"Beneficiary Account": "' + GenGenLine."Account No." + '", ' +
                  '"Beneficiary Account currency": "' + Vend."Currency Code" + '", ' +
                  '"Beneficiary Name": "' + vend."Name" + '", ' +
                  '"Beneficiary Bank branch No":, "' + vend."Preferred Bank Account Code" +
                  //   '"Beneficiary Country code": "UG", ' +
                  '"Originator’s reference": "", ' + GenGenLine."Document No." +
                  '"Payment Description 2": "Invoice payment", ' +
                  '"Payment Description 3": "", ' + GenGenLine.Description +
                //   '"Payment Code": "PMT001" ' +
                '}';
            until GenGenLine.Next() = 0;
        // data := encr.ToBase64(data);

        // TempFile.CreateTempFile();
        // TempFile.Write(data);
        // TempFile.CreateInStream(NewStream);
        FilePath3 := '8866' + Format(Random(100)) + Format(Date2DMY(Today, 3)) + Format(Date2DMY(Today, 1)) + Format(Date2DMY(Today, 2)) + '.pgp';
        ToFileName := '8866' + Format(Random(100)) + Format(Date2DMY(Today, 3)) + Format(Date2DMY(Today, 1)) + Format(Date2DMY(Today, 2)) + '.txt';


        GenGenLine.Reset();
        GenGenLine.SetRange("Journal Template Name", GenJournalLine."Journal Template Name");
        GenGenLine.SetRange("Journal Batch Name", GenJournalLine."Journal Batch Name");
        if GenGenLine.FindFirst() then;



        GenGenLine.Reset();
        GenGenLine.SetRange("Journal Template Name", GenJournalLine."Journal Template Name");
        GenGenLine.SetRange("Journal Batch Name", GenJournalLine."Journal Batch Name");
        if GenGenLine.FindFirst() then
            repeat

                GenGenLine1.Reset();
                GenGenLine1.SetRange("Document No.", GenGenLine."Document No.");
                GenGenLine1.SetRange("Line No.", GenGenLine."Line No.");
                if GenGenLine1.FindFirst() then
                    if GenGenLine1."Bal. Account Type" = GenGenLine1."Bal. Account Type"::"Bank Account" then
                        bnk.get(GenGenLine1."Bal. Account No.");

                vend.Reset();
                if vend.Get(GenGenLine."Account No.") then;

                data += '{' +
                  '"Effective Date": "' + format(Today) + '", ' +
                  '"Debit Account": "' + bnk."Bank Account No." + '", ' +
                  '"Debit Account Branch": "Main Branch", ' +
                  '"Debit Account Currency": "' + GenGenLine."Currency Code" + '", ' +
                  '"Debit Amount(2)": ' + Format(GenGenLine."Amount") + ', ' +
                  '"Debit Amount Currency": "' + GenGenLine."Currency Code" + '", ' +
                  '"Beneficiary Account": "' + GenGenLine."Account No." + '", ' +
                  '"Beneficiary Account currency": "' + Vend."Currency Code" + '", ' +
                  '"Beneficiary Name": "' + vend."Name" + '", ' +
                  '"Beneficiary Address": "' + vend.Address + '", ' +
                  '"Beneficiary City": "' + vend."Address 2" + '", ' +
                  '"Beneficiary Country": "' + vend."Country/Region Code" + '", ' +
                  '"Beneficiary Bank ID Code": "BIC123456789", ' +
                  '"Beneficiary Country code": "UG", ' +
                  '"Originator’s reference": "REF123456", ' +
                  '"Payment Description 2": "Invoice payment", ' +
                  '"Payment Description 3": "For services rendered", ' +
                  '"Payment Code": "PMT001" ' +
                '}';
            until GenGenLine.Next() = 0;
        // data := encr.ToBase64(data);

        // TempFile.CreateTempFile();
        // TempFile.Write(data);
        // TempFile.CreateInStream(NewStream);
        FilePath3 := '8876' + Format(Random(100)) + Format(Date2DMY(Today, 3)) + Format(Date2DMY(Today, 1)) + Format(Date2DMY(Today, 2)) + '.pgp';
        ToFileName := '8876' + Format(Random(100)) + Format(Date2DMY(Today, 3)) + Format(Date2DMY(Today, 1)) + Format(Date2DMY(Today, 2)) + '.txt';


        if TempFile.Create('C:\PGP\PGP_FILE_OUTPUT\Input FIle\' + ToFileName) then begin
            TempFile.CreateOutStream(outStream);
            outStream.WriteText(data);
            TempFile.Close();
            // EDMSLin1.EDML_PGPEncryptDecrypt.EncryptFile('C:\PGP\PGP_FILE_OUTPUT\Input FIle\', ToFileName, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\', 'C:\PGP\PGP_FILE_OUTPUT\PublicKey\publicKey.asc', false, true);
            Message('EFT File Generated');
        end else
            Error('Something wrong');

        Clear(FileName2);
        FileName2 := 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\' + 'CateringReport.pdf';
        Message(FileName2);
        // FtpWebRequest := FtpWebRequest.Create('ftp://10.0.0.16/home/oag_test' + '/' + 'CateringReport.pdf');
        // FtpWebRequest := FtpWebRequest.Create('10.0.0.16/home/oag_test' + '/' + 'CateringReport.pdf');
        // Message('cje1');
        // FtpWebRequest.Credentials := NetworkCredential.NetworkCredential('oag_test', 'Oag#@321');
        // Message('cje2');
        // FtpWebRequest.Method := 'POST';
        // FtpWebRequest.Method := 'STOR';
        // FtpWebRequest.KeepAlive := TRUE;
        // FtpWebRequest.UseBinary := TRUE;
        FileName := FilePath;

        // FtpWebRequest.ContentLength := SIOFile.ReadAllBytes(FileName2).Length;
        Message('cje3');

        // Stream := FtpWebRequest.GetRequestStream;
        FileContent := SIOFile.ReadAllBytes(FileName2);
        FIleInt := SIOFile.ReadAllBytes(FileName2).Length;
        Stream.Write(FileContent, 0, FIleInt);
        Stream.Close;
        Message('che4');
        // FtpWebResponse := FtpWebRequest.GetResponse;

        IF GUIALLOWED THEN BEGIN
            // MESSAGE('%1 %2', FtpWebResponse.StatusCode, FtpWebResponse.StatusDescription);
        END;
        //message('message........%1',FtpWebResponse.StatusDescription);

        // IF STRPOS(FORMAT(FtpWebResponse.StatusDescription), 'File successfully transferred') <> 0 THEN BEGIN
        // Rec."Invoice Created on WMS" := TRUE;
        // Rec."Sent to WMS" := TRUE;
        // Rec.MODIFY;
        COMMIT;
        // END
        //  ELSE BEGIN
        // IF STRPOS(FORMAT(FtpWebResponse.StatusDescription), '226 Transfer complete') <> 0 THEN BEGIN
        //  Rec."Invoice Created on WMS" := TRUE;
        //Rec."Sent to WMS" := TRUE;
        //Rec.MODIFY;
        COMMIT;
        // END;


        // TempFile.Close();
        DownloadFromStream(NewStream, 'Export', 'D:\EFT', 'All Files (*.*)|*.*', ToFileName);

        Clear(entry);
        log.Reset();
        if log.FindLast() then
            entry := log."Entry No.";

        log.Reset();
        log.Init();
        log."Entry No." := entry + 1;
        log."File Name" := ToFileName;
        log.Destination := 'D:/EFT';
        log.content := data;
        log."Created At" := CurrentDateTime;
        log.Insert();

        TempFile.CreateTempFile();
        TempFile.Write(data);
        TempFile.CreateInStream(NewStream);
        DownloadFromStream(NewStream, 'Export', '', 'All Files (*.*)|*.*', ToFileName);

    end;
    // END;

    procedure createMultiplelineEFt(var
                                        GenJournalLine: Record "Gen. Journal Line")
    var
        // EDMSLin1: DotNet PGP_Encrypt
        wht: Record "WHT Entry";
        genbatch: Record "Gen. Journal Batch";
        vend: Record Vendor;
        data: Text[2000];
        maindata: BigText;
        TempFile: File;
        NewStream: InsTream;
        ToFileName: text[2000];
        encr: Codeunit "Base64 Convert";
        range: Integer;
        log: Record "EFT Logs";
        entry: Integer;
        eftsetup: Record "EFT Setup";
        outStream: OutStream;
        bnk: Record "Bank Account";
        zero: Text;
        i: Integer;
        coun: Integer;
        vendbank: Record "Vendor Bank Account";
        pymcode: Text;
        excelbuff: Record "Excel Buffer" temporary;
        name: Text;
        emp: Record Employee;
        zeroDate: text;
        zeroMonth: text;
        NoSeriesMgt: Codeunit NoSeriesManagement;
        FilePath3: Text;
        genledsetp: Record "General Ledger Setup";
        noser: Code[20];
        instr: InStream;
        mailsend: Codeunit smtpmail;
        attchmnt: Codeunit "Temp Blob";
        outstr: OutStream;
    begin
        // Message('in');
        genledsetp.Get();
        eftsetup.Get();


        excelbuff.Reset();
        excelbuff.DeleteAll();
        excelbuff.NewRow();
        excelbuff.AddColumn('Effective Date', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Debit Account', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Debit Account Branch', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Debit Account Currency', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Debit Amount(2)', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Debit Amount Currency', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Account', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Account currency', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Name', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Address', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary City', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Country', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Bank ID Code', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Country code', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Originator’s reference', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Payment Description 2', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Payment Description 3', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Payment Code', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        Clear(data);
        Clear(i);
        coun := GenJournalLine.Count;
        if GenJournalLine.FindFirst() then
            repeat
                Clear(pymcode);

                // Error(Format(coun));
                i += 1;

                if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::"Bank Account" then
                    bnk.get(GenJournalLine."Bal. Account No.");

                Clear(name);
                vend.Reset();
                if vend.Get(GenJournalLine."Account No.") then
                    name := vend.Name;
                vend.Reset();
                if vend.Get(GenJournalLine."Account No.") then;
                if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Employee then begin
                    pymcode := '60';
                    if emp.get(GenJournalLine."Account No.") then;
                end else
                    pymcode := '59';
                vendbank.Reset();
                vendbank.SetRange("Vendor No.", vend."No.");
                if vendbank.FindFirst() then;
                // if i = 1 then
                //     data := '[';
                Clear(data);
                excelbuff.NewRow();
                excelbuff.AddColumn(format(Today), false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn(bnk."Bank Account No.", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn('"Main Branch"', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn(GenJournalLine."Currency Code", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn(Format(GenJournalLine."Amount"), false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn(GenJournalLine."Currency Code", false, '', false, false, false, '', excelbuff."Cell Type"::Text);

                if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Employee then begin
                    excelbuff.AddColumn(emp."Bank Account No.", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn('UGX', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(emp.FullName(), false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(emp.Address, false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(emp."Address 2", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(emp."Country/Region Code", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(emp."Bank Code", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                end;

                if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Vendor then begin
                    excelbuff.AddColumn(vendbank."Bank Account No.", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(Vend."Currency Code", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(name, false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(vend.Address, false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(vend."Address 2", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(vend."Country/Region Code", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(vendbank.Code, false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                end;

                excelbuff.AddColumn('UG', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn(GenJournalLine."Document No.", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn('Invoice payment', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn('' + GenJournalLine.Description, false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn(pymcode, false, '', false, false, false, '', excelbuff."Cell Type"::Text);

                Clear(data);
                data += '{' +
              '"Effective Date": "' + format(Today) + '", ' +
              '"Debit Account": "' + bnk."Bank Account No." + '", ' +
              '"Debit Account Branch": "Main Branch", ' +
              '"Debit Account Currency": "' + GenJournalLine."Currency Code" + '", ' +
              '"Debit Amount(2)": ' + Format(GenJournalLine."Amount") + ', ';

                if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Employee then
                    data +=
                    '"Debit Amount Currency": "UGX", ' +
                    '"Beneficiary Account": "' + emp."Bank Account No." + '", ' +
                    '"Beneficiary Account currency": "UGX", ' +
                    '"Beneficiary Name": "' + emp.FullName() + '", ' +
                    '"Beneficiary Address": "' + emp.Address + '", ' +
                    '"Beneficiary City": "' + emp."Address 2" + '", ' +
                    '"Beneficiary Country": "' + emp."Country/Region Code" + '", ' +
                    '"Beneficiary Bank ID Code": "' + emp."Bank Code" + '", ' +
                    '"Beneficiary Country code": "UG", ' +
                    '"Originator’s reference": "' + GenJournalLine."Document No." + '", ' +
                    '"Payment Description 2": "Invoice payment", ' +
                    '"Payment Description 3": "' + GenJournalLine.Description + '", ' +
                    '"Payment Code": "' + pymcode + '" ' +
                  '}';
                if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Vendor then
                    data +=
                    '"Debit Amount Currency": "' + GenJournalLine."Currency Code" + '", ' +
                    '"Beneficiary Account": "' + vendbank."Bank Account No." + '", ' +
                    '"Beneficiary Account currency": "UGX", ' +
                    '"Beneficiary Name": "' + vend.Name + '", ' +
                    '"Beneficiary Address": "' + vend.Address + '", ' +
                    '"Beneficiary City": "' + vend."Address 2" + '", ' +
                    '"Beneficiary Country": "' + vend."Country/Region Code" + '", ' +
                    '"Beneficiary Bank ID Code": "' + vendbank.Code + '", ' +
                    '"Beneficiary Country code": "UG", ' +
                    '"Originator’s reference": "' + GenJournalLine."Document No." + '", ' +
                    '"Payment Description 2": "Invoice payment", ' +
                    '"Payment Description 3": "' + GenJournalLine.Description + '", ' +
                    '"Payment Code": "' + pymcode + '" ' +
                  '},';

                maindata.AddText(data, 100000000);
            // if coun <> i then
            //     data += ',';
            // if coun = i then
            //     data += ']';
            // excelbuff.AddColumn(data, false, '', false, false, false, '', excelbuff."Cell Type"::Text);
            until GenJournalLine.Next() = 0;

        if (Date2DMY(Today, 2)) < 10 then
            zeroDate := '0'
        else
            zeroDate := '';

        if (Date2DMY(Today, 1)) < 10 then
            zeroMonth := '0'
        else
            zeroMonth := '';

        Clear(noser);
        noser := NoSeriesMgt.GetNextNo(genledsetp."EFT No. Series", Today, true);

        FilePath3 := '8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                Format(Date2DMY(Today, 1)) + zeroDate +
                                                Format(Date2DMY(Today, 2)) + '.pay.pgp';
        ToFileName := '8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                Format(Date2DMY(Today, 1)) + zeroDate +
                                                Format(Date2DMY(Today, 2)) + '.txt';
        ;


        if TempFile.Create('C:\PGP\PGP_FILE_OUTPUT\Input FIle\' + ToFileName) then begin
            TempFile.CreateOutStream(outStream);
            maindata.Write(outStream);
            TempFile.Close();
            // EDMSLin1.EDML_PGPEncryptDecrypt.EncryptFile('C:\PGP\PGP_FILE_OUTPUT\Input FIle\', ToFileName, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\', 'C:\PGP\PGP_FILE_OUTPUT\PublicKey\publicKey.asc', false, true);
            Message('EFT File Generated');
        end else
            Error('Something wrong');


        // PostEFT2(GenJournalLine, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\' + FilePath3, FilePath3, '');


        // // TempFile.Close();
        // DownloadFromStream(NewStream, 'Export', 'D:\EFT', 'All Files (*.*)|*.*', ToFileName);

        Clear(entry);
        log.Reset();
        if log.FindLast() then
            entry := log."Entry No.";

        log.Reset();
        log.Init();
        log."Entry No." := entry + 1;
        log."File Name" := ToFileName;
        log.Destination := 'D:/EFT';
        log.content := data;
        log."Created At" := CurrentDateTime;
        log.Insert();
        // // TempFile.Close();
        // DownloadFromStream(NewStream, 'Export', 'D:\EFT', 'All Files (*.*)|*.*', ToFileName);

        // Clear(entry);
        // log.Reset();
        // if log.FindLast() then
        //     entry := log."Entry No.";



        // TempFile.CreateTempFile();
        // TempFile.Write(data);
        // TempFile.CreateInStream(NewStream);
        // DownloadFromStream(NewStream, 'Export', '', 'All Files (*.*)|*.*', ToFileName);
        excelbuff.CreateNewBook(ToFileName);
        excelbuff.WriteSheet(ToFileName, '', UserId);
        excelbuff.CloseBook();
        excelbuff.SetFriendlyFilename(ToFileName);
        excelbuff.OpenExcel();
        attchmnt.CreateOutStream(outstr);
        excelbuff.SaveToStream(outstr, true);
        attchmnt.CreateInStream(instr);
        mailsend.EFTMail('pravriti01@prudencesoftech.com', instr, ToFileName + '.xlsx');
    end;


    procedure PostEFT1(var
                           GenJournalLine: Record "Gen. Journal Line")
    var
        // EDMSLin1: DotNet PGP_Encrypt
        wht: Record "WHT Entry";
        genbatch: Record "Gen. Journal Batch";
        vend: Record Vendor;
        data: Text[2999];
        TempFile: File;
        NewStream: InsTream;
        ToFileName: text[2999];
        encr: Codeunit "Base64 Convert";
        range: Integer;
        log: Record "EFT Logs";
        entry: Integer;
        eftsetup: Record "EFT Setup";
        outStream: OutStream;
        bnk: Record "Bank Account";
        URL: Text;
        ReturnTag: Text;
        Result: Boolean;
        NameSpace: Text;
        Customer: Record 18;
        PostedSalesLine: Record 113;
        i: Integer;
        BodyText: array[200] of Text;
        TotalQty: Decimal;
        TotalAmount: Decimal;
        // FtpWebRequest: DotNet FtpWebRequest;
        // FtpWebResponse: DotNet FtpWebResponse;
        // NetworkCredential: DotNet NetworkCredential;
        Stream: DotNet Stream;
        SIOFile: DotNet File1;
        FileName: Text;
        SalesInvHeader: Record 112;
        FilePath: Text;
        FileName2: Text;
        FilePath3: Text;
        Body1: Text;
        //   APIMange: Codeunit 50055;
        Respos: Text;
        UTF1: DotNet UTF;
        FileContent: DotNet ArrayByte;
        sourceStream: InStream;
        FIleInt: Integer;
        zeroDate: text;
        zeroMonth: text;
        // i: Integer;
        coun: Integer;
        vendbank: Record "Vendor Bank Account";
        pymcode: Text;
        excelbuff: Record "Excel Buffer" temporary;
        name: Text;
        emp: Record Employee;
    begin
        Message('Hello Pravati');
        eftsetup.Reset();
        eftsetup.SetFilter("Start Date", '<%1', Today);
        eftsetup.SetFilter("End Date", '>%1', Today);
        if eftsetup.FindFirst() then;
        if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::"Bank Account" then
            bnk.get(GenJournalLine."Bal. Account No.");

        Clear(pymcode);

        // Error(Format(coun));
        i += 1;
        if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::"Bank Account" then
            bnk.get(GenJournalLine."Bal. Account No.");

        Clear(name);
        vend.Reset();
        if vend.Get(GenJournalLine."Account No.") then
            name := vend.Name;
        vend.Reset();
        if vend.Get(GenJournalLine."Account No.") then;
        if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Employee then begin
            pymcode := '60';
            if emp.get(GenJournalLine."Account No.") then;
        end else
            pymcode := '59';
        vendbank.Reset();
        vendbank.SetRange("Vendor No.", vend."No.");
        if vendbank.FindFirst() then;

        vend.Reset();
        if vend.Get(GenJournalLine."Account No.") then;

        data += '{' +
          '"Effective Date": "' + format(Today) + '", ' +
          '"Debit Account": "' + bnk."Bank Account No." + '", ' +
          '"Debit Account Branch": "Main Branch", ' +
          '"Debit Account Currency": "' + GenJournalLine."Currency Code" + '", ' +
          '"Debit Amount(2)": ' + Format(GenJournalLine."Amount") + ', ' +
          '"Debit Amount Currency": "' + GenJournalLine."Currency Code" + '", '
          ;
        if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Employee then
            data +=
            '"Beneficiary Account": "' + emp."Bank Account No." + '", ' +
            '"Beneficiary Account currency": "UGX", ' +
            '"Beneficiary Name": "' + emp.FullName() + '", ' +
            '"Beneficiary Address": "' + emp.Address + '", ' +
            '"Beneficiary City": "' + emp."Address 2" + '", ' +
            '"Beneficiary Country": "' + emp."Country/Region Code" + '", ' +
            '"Beneficiary Bank ID Code": "' + emp."Bank Code" + '", ' +
            '"Beneficiary Country code": "UG", ' +
            '"Originator’s reference": "' + GenJournalLine."Document No." + '", ' +
            '"Payment Description 2": "Invoice payment", ' +
            '"Payment Description 3": "' + GenJournalLine.Description + '", ' +
            '"Payment Code": "' + pymcode + '" ' +
             '"Approved Invoice Date": "' + format(today) + '" ' +

          '}';
        if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Vendor then
            data +=
            '"Beneficiary Account": "' + vendbank."Bank Account No." + '", ' +
            '"Beneficiary Account currency": "UGX", ' +
            '"Beneficiary Name": "' + vend.Name + '", ' +
            '"Beneficiary Address": "' + vend.Address + '", ' +
            '"Beneficiary City": "' + vend."Address 2" + '", ' +
            '"Beneficiary Country": "' + vend."Country/Region Code" + '", ' +
            '"Beneficiary Bank ID Code": "' + vendbank.Code + '", ' +
            '"Beneficiary Country code": "UG", ' +
            '"Originator’s reference": "REF123456", ' +
            '"Payment Description 2": "Invoice payment", ' +
            '"Payment Description 3": "' + GenJournalLine.Description + '", ' +
            '"Payment Code": "' + pymcode + '" ' +
            '"Approved Invoice Date": "' + format(today) + '" ' +
          '}';
        // data := encr.ToBase64(data);

        // TempFile.CreateTempFile();
        // TempFile.Write(data);
        // TempFile.CreateInStream(NewStream);
        if (Date2DMY(Today, 2)) < 10 then
            zeroDate := '0'
        else
            zeroDate := '';

        if (Date2DMY(Today, 1)) < 10 then
            zeroMonth := '0'
        else
            zeroMonth := '';
        FilePath3 := '8876' + Format(Random(100)) + Format(Date2DMY(Today, 3)) + zeroMonth + Format(Date2DMY(Today, 1)) + zeroDate + Format(Date2DMY(Today, 2)) + '.pgp';
        ToFileName := '8876' + Format(Random(100)) + Format(Date2DMY(Today, 3)) + zeroMonth + Format(Date2DMY(Today, 1)) + zeroDate + Format(Date2DMY(Today, 2)) + '.txt';
        if TempFile.Create('C:\PGP\PGP_FILE_OUTPUT\Input FIle\' + ToFileName) then begin
            TempFile.CreateOutStream(outStream);
            outStream.WriteText(data);
            TempFile.Close();
            // EDMSLin1.EDML_PGPEncryptDecrypt.EncryptFile('C:\PGP\PGP_FILE_OUTPUT\Input FIle\', ToFileName, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\', 'C:\PGP\PGP_FILE_OUTPUT\PublicKey\publicKey.asc', false, true);
            Message('EFT File Generated');
        end else
            Error('Something wrong');


        // PostEFT2(GenJournalLine, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\' + FilePath3, FilePath3, '');
        // // TempFile.Close();
        // DownloadFromStream(NewStream, 'Export', 'D:\EFT', 'All Files (*.*)|*.*', ToFileName);

        Clear(entry);
        log.Reset();
        if log.FindLast() then
            entry := log."Entry No.";

        log.Reset();
        log.Init();
        log."Entry No." := entry + 1;
        log."File Name" := ToFileName;
        log.Destination := 'D:/EFT';
        log.content := data;
        log."Created At" := CurrentDateTime;
        log.Insert();

        // TempFile.CreateTempFile();
        // TempFile.Write(data);
        // TempFile.CreateInStream(NewStream);
        // DownloadFromStream(NewStream, 'Export', '', 'All Files (*.*)|*.*', ToFileName);

    end;


    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnBeforeLookupAppliesToDocNo', '', false, false)]
    local procedure OnBeforeLookupAppliesToDocNo(var Sender: Record "Gen. Journal Line"; var GenJournalLine: Record "Gen. Journal Line"; var IsHandled: Boolean);
    var
        PaymentToleranceMgt: Codeunit "Payment Tolerance Management";
        AccType: Enum "Gen. Journal Account Type";
        AccNo: Code[20];
        // IsHandled: Boolean;
        wht: Record "WHT Entry";
        vat: Record "WHT Entry";
        ppi: Record "Purch. Inv. Line";
        VendorRec: Record Vendor;
        PIH: Record "Purch. Inv. Header";
    begin
        if GenJournalLine."Applies-to Doc. Type" IN [GenJournalLine."Applies-to Doc. Type"::"WHT entry", GenJournalLine."Applies-to Doc. Type"::"Vat WHT entry"] then begin
            if VendorRec.get(GenJournalLine."Account No.") then
                if VendorRec."Tax Authority" = false then
                    Error('You can not select Wht entry type because in vendor card, Tax Authority must be enable');
        END;
        wht.SetRange(Closed, false);
        if wht.FindFirst() then
            if GenJournalLine."Applies-to Doc. Type" = GenJournalLine."Applies-to Doc. Type"::"WHT entry" then begin
                IsHandled := true;
                wht.Reset();
                wht.SetRange("Transaction Type", vat."Transaction Type"::"WHT entry");
                if Page.RunModal(Page::"WHT Entry", wht) = Action::LookupOK then begin
                    GenJournalLine."Applies-to Doc. No." := wht."Document No.";

                    GenJournalLine.Validate(Amount, wht.Amount);
                    GenJournalLine.entryno := wht."Entry No.";
                    ppi.Reset();
                    ppi.SetRange("Document No.", wht."Document No.");
                    ppi.SetFilter(Quantity, '<>%1', 0);
                    if ppi.FindFirst() then begin
                        if PIH.Get(ppi."Document No.") then;
                        GenJournalLine.Validate("Amount (LCY)", wht.Amount / PIH."Currency Factor");
                        GenJournalLine.Description := copystr((PIH."Subject of Procurement"), 1, 100);
                        GenJournalLine.Validate("Dimension Set ID", ppi."Dimension Set ID");
                        GenJournalLine."Shortcut dimension 9" := ppi."Shortcut dimension 9";
                        GenJournalLine."Shortcut dimension 10" := ppi."Shortcut dimension 10";
                    end;
                end;
            end;
        if GenJournalLine."Applies-to Doc. Type" = GenJournalLine."Applies-to Doc. Type"::"Vat WHT entry" then begin //S.M
            IsHandled := true;
            vat.Reset();
            vat.SetRange("Transaction Type", vat."Transaction Type"::"Vat-WHT");
            if Page.RunModal(Page::"WHT Entry", vat) = Action::LookupOK then begin  //S.M
                GenJournalLine."Applies-to Doc. No." := vat."Document No.";
                GenJournalLine.Validate(Amount, vat.Amount);
                GenJournalLine.entryno := vat."Entry No.";
                ppi.Reset();
                ppi.SetRange("Document No.", vat."Document No.");
                ppi.SetFilter(Quantity, '<>%1', 0);
                if ppi.FindFirst() then begin
                    if PIH.Get(ppi."Document No.") then;
                    GenJournalLine.Validate(Amount, vat.Amount / PIH."Currency Factor");
                    GenJournalLine.Description := copystr((PIH."Subject of Procurement"), 1, 100);
                    GenJournalLine.Validate("Dimension Set ID", ppi."Dimension Set ID");
                    GenJournalLine."Shortcut dimension 9" := ppi."Shortcut dimension 9";
                    GenJournalLine."Shortcut dimension 10" := ppi."Shortcut dimension 10";
                end;
            end;

        end;
    end;



    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterLookUpAppliesToDocVend', '', false, false)]
    local procedure "Gen. Journal Line_OnAfterLookUpAppliesToDocVend"(var GenJournalLine: Record "Gen. Journal Line"; VendLedgEntry: Record "Vendor Ledger Entry"; CustLedgerEntry: Record "Cust. Ledger Entry"; ApplyVendorEntries: Page "Apply Vendor Entries")
    var
        purline: Record "Purch. Inv. Line";
    begin
        purline.Reset();
        purline.SetRange("Document No.", GenJournalLine."Applies-to Doc. No.");
        purline.SetFilter(Quantity, '<>%1', 0);
        if purline.FindFirst() then begin
            VendLedgEntry.CalcFields("Remaining Amount");
            GenJournalLine.Validate(Amount, Abs(VendLedgEntry."Remaining Amount"));
            purline.CalcSums("Amount Including VAT");
            GenJournalLine.Validate("Dimension Set ID", purline."Dimension Set ID");
            // GenJournalLine."Shortcut Dimension 1 Code" := purline."Shortcut Dimension 1 Code";
            // GenJournalLine."Shortcut Dimension 2 Code" := purline."Shortcut Dimension 2 Code";
            GenJournalLine."Shortcut dimension 9" := purline."Shortcut dimension 9";
            GenJournalLine."Shortcut dimension 10" := purline."Shortcut dimension 10";
            // GenJournalLine.validate(Amount, purline."Rem. Amt.");
            // if GenJournalLine.Modify() then;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", 'OnAfterInsertInvoiceLineFromReceiptLine', '', false, false)]
    local procedure "Purch.-Get Receipt_OnAfterInsertInvoiceLineFromReceiptLine"(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; PurchRcptLine2: Record "Purch. Rcpt. Line"; TransferLine: Boolean)
    var
        head: Record "Purchase Header";
    begin
        PurchLine.Validate("Dimension Set ID", PurchRcptLine."Dimension Set ID");
        PurchLine."Shortcut dimension 9" := PurchRcptLine."Shortcut dimension 9";
        PurchLine."Shortcut dimension 10" := PurchRcptLine."Shortcut dimension 10";
        head.Reset();
        head.SetRange("No.", PurchLine."Document No.");
        If head.FindFirst() then begin
            head."Dimension Set ID" := PurchRcptLine."Dimension Set ID";
            head.Modify();
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforeVendLedgEntryInsert', '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnBeforeVendLedgEntryInsert"(var VendorLedgerEntry: Record "Vendor Ledger Entry"; GenJournalLine: Record "Gen. Journal Line"; GLRegister: Record "G/L Register")
    var
        fleet: Record "Fleet Log";
        entry: Integer;
    begin
        VendorLedgerEntry."Timestamp (Datetime)" := CurrentDateTime;
        VendorLedgerEntry."Fleet Payment" := GenJournalLine."Fleet Payment";
        if GenJournalLine."Fleet Payment" = true then begin
            Clear(entry);
            fleet.Reset();
            if fleet.FindLast() then
                entry := fleet."Entry No.";
            fleet.Reset();
            fleet."Document No." := GenJournalLine."Document No.";
            fleet."Created At" := CurrentDateTime;
            fleet."Created By" := UserId;
            fleet."Recieved Status" := fleet."Recieved Status"::Open;
            fleet."Sent Status" := fleet."Sent Status"::Completed;
            fleet."Entry No." := entry + 1;
            fleet."Posting Date" := GenJournalLine."Posting Date";
            fleet."User ID" := UserId;
            fleet.Insert();
            VendorLedgerEntry."Fleet Entry No." := entry + 1;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforeInsertGlEntry', '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnBeforeInsertGlEntry"(var GenJnlLine: Record "Gen. Journal Line"; var GLEntry: Record "G/L Entry"; var IsHandled: Boolean)
    var
        fleet: Record "Fleet Log";
        entry: Integer;
    begin
        GLEntry."Fleet Payment" := GenJnlLine."Fleet Payment";
        if GenJnlLine."Fleet Payment" = true then begin
            Clear(entry);
            fleet.Reset();
            if fleet.FindLast() then
                entry := fleet."Entry No.";
            GLEntry."Fleet Entry No." := entry;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterVendLedgEntryInsert', '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterVendLedgEntryInsert"(var Sender: Codeunit "Gen. Jnl.-Post Line"; var VendorLedgerEntry: Record "Vendor Ledger Entry"; GenJournalLine: Record "Gen. Journal Line"; var DtldLedgEntryInserted: Boolean)
    var
        amtinwht: Decimal;
        EftexcelGen: record "EFT Excel Generation";
        ent2: Integer;

        WhtAmt1: Decimal;
        VatWhtAmt1: Decimal;
        PHRec: Record "Purchase Header";
        PRH: Record "Purch. Rcpt. Header";
        budpay: Record "Budget Payment List";
        entry: Integer;
        purinvline: Record "Purch. Inv. Line";
        purrec: Record "Purch. Rcpt. Header";
        puline: Record "Purchase Line";
        GlEntry: Record 17;
        vatwht: Decimal;
        VendPos: Record "Vendor Posting Group";
        PIH: Record "Purch. Inv. Header";
        GLENTRY1: Record 17;
        WHTPostingSetup: Record "WHT Posting Setup";
        VatWhtAMt: Decimal;
        WHTAmt: Decimal;
        vend: record Vendor;
        PIL1: record "Purch. Inv. Line";
        PIL2: Record "Purch. Inv. Line";
        PIL4: Record "Purch. Inv. Line";
        lineno1: integer;
        PIL5: Record "Purch. Inv. Line";
    begin
        if GenJournalLine."Document Type" = GenJournalLine."Document Type"::Payment then begin
            if GenJournalLine."Applies-to Doc. Type" = GenJournalLine."Applies-to Doc. Type"::Invoice then begin
                Clear(ent2);
                EftexcelGen.Reset();
                if EftexcelGen.FindLast() then begin
                    ent2 := EftexcelGen."Entry No.";
                    message('ok 10');
                    // EftexcelGen.Reset();
                    EftexcelGen.Init();
                    EftexcelGen."Entry No." := ent2 + 1;
                    EftexcelGen.Insert();
                    EftexcelGen."PA Debit account" := VendorLedgerEntry."Vendor No.";
                    EftexcelGen."Originator Reference" := VendorLedgerEntry."Document No.";
                    EftexcelGen."Debit Account" := VendorLedgerEntry."Bal. Account No.";//for account name
                    EftexcelGen."Acc no" := VendorLedgerEntry."Bal. Account No.";
                    EftexcelGen."INV no" := GenJournalLine."Applies-to Doc. No.";
                    EftexcelGen."PA Ref Entry No" := VendorLedgerEntry."Entry No.";
                    EftexcelGen."PA Description" := GenJournalLine.Description;
                    EftexcelGen."Approved invoice Date" := Today;
                    EftexcelGen.Reversal := true;
                    EftexcelGen."PA AMount" := GenJournalLine."Amount (LCY)";
                    EftexcelGen."Approved invoice Date" := Today;
                    EftexcelGen.Modify();
                end;
            end;
            Clear(lineno1);
            PIL1.Reset();
            PIL1.SetRange("Document No.", GenJournalLine."Applies-to Doc. No.");
            PIL1.SetRange(PIL1."Prepayment Line", true);
            if PIL1.FindFirst() then begin
                purinvline.Reset();
                purinvline.SetRange("Document No.", GenJournalLine."Applies-to Doc. No.");
                purinvline.SetRange(purinvline."Prepayment Line", false);
                purinvline.SetFilter(purinvline."No.", '<>%1', '');
                if purinvline.FindFirst() then begin
                    repeat
                        if purinvline."Receipt No." <> '' then begin
                            purrec.Reset();
                            purrec.SetRange("No.", purinvline."Receipt No.");
                            if purrec.FindFirst() then begin
                                puline.Reset();
                                puline.SetRange("Document No.", purrec."Order No.");
                                if puline.FindFirst() then
                                    repeat
                                        puline.paid := true;
                                        puline.Modify();
                                    until puline.Next() = 0;
                            end;
                        end;
                        PIH.Reset();
                        if PIH.Get(GenJournalLine."Applies-to Doc. No.") then;





                        VendPos.Reset();
                        VendPos.SetRange(Code, PIH."Vendor Posting Group");
                        if VendPos.FindFirst() then;
                        GLENTRY1.Reset();
                        GLENTRY1.SetRange("Document No.", GenJournalLine."Applies-to Doc. No.");
                        GLENTRY1.SetRange("G/L Account No.", VendPos."Payables Account");
                        if GLENTRY1.FindFirst() then;


                        Clear(entry);
                        budpay.Reset();
                        if budpay.FindLast() then
                            entry := budpay."Entry No.";

                        budpay.Reset();
                        budpay.Init();
                        budpay."Entry No." := entry + 1;
                        budpay."Payment Type" := budpay."Payment Type"::Vendor;
                        budpay."Account No." := purinvline."Buy-from Vendor No.";
                        budpay."Invoice number" := GenJournalLine."Applies-to Doc. No.";
                        budpay."Document Narration" := GenJournalLine.Description;
                        vend.Get(VendorLedgerEntry."Vendor No.");
                        budpay."Account Name" := vend.Name;
                        if (PIH."Vendor Type" = PIH."Vendor Type"::Staff) OR (PIH.Direct = true) OR (PIH.Cash = true) then begin//h.d cash
                            IF PIH."Currency Code" = 'UGX' then
                                budpay.Amount := purinvline."Amount Including VAT"
                            else
                                budpay.Amount := (purinvline."Amount Including VAT") / PIH."Currency Factor";
                            Message('%1 1st', budpay.Amount);
                        END else
                            // budpay.Amount := ABS(GLENTRY1.Amount); //S.M
 Message('%1 2nd', budpay.Amount);
                        begin
                            Clear(VatWhtAMt);
                            Clear(vatwht);

                            WHTPostingSetup.Reset();
                            WHTPostingSetup.SetRange("WHT Business Posting Group", purinvline."WHT Business Posting Group");
                            WHTPostingSetup.SetRange("WHT Product Posting Group", purinvline."WHT Product Posting Group");
                            if WHTPostingSetup.FindFirst() then begin
                                VatWhtAMt := purinvline."Amount Including VAT" - purinvline."VAT Base Amount";
                                Clear(VatWhtAmt1);
                                PRH.Reset();
                                PRH.SetRange("No.", purinvline."Receipt No.");
                                if PRH.FindFirst() then begin
                                    PHRec.Reset();
                                    PHRec.SetRange("No.", PRH."Order No.");
                                    if PHRec.FindFirst() then
                                        VatWhtAmt1 := (VatWhtAMt * PHRec."Prepayment %") / 100;
                                END;
                                if (VatWhtAMt <> 0) then begin
                                    VatWhtAMt := Round(((VatWhtAMt - VatWhtAmt1) * 1) / 3, 0.01, '>');
                                end;
                                // Message('%1..%2..%3', purinvline."Amount Including VAT", VatWhtAMt, vatwht);
                                PRH.Reset();
                                PRH.SetRange("No.", purinvline."Receipt No.");
                                if PRH.FindFirst() then begin
                                    PHRec.Reset();
                                    PHRec.SetRange("No.", PRH."Order No.");
                                    if PHRec.FindFirst() then
                                        WhtAmt1 := (purinvline."Line Amount" * PHRec."Prepayment %") / 100;

                                END;
                                vatwht := Round(((purinvline."Line Amount" - ABS(WhtAmt1)) * WHTPostingSetup."WHT %") / 100, 0.01, '>');
                                //     Error('%1..%2..%3..%4', purinvline."Receipt No.", (ABS(purinvline."Amount Including VAT") - ABS(VatWhtAMt) - ABS(vatwht)), VatWhtAMt, vatwht);

                                Clear(amtinwht);
                                IF PIH."Currency Code" = 'UGX' then begin
                                    PRH.Reset();
                                    PRH.SetRange("No.", purinvline."Receipt No.");
                                    if PRH.FindFirst() then begin
                                        PHRec.Reset();
                                        PHRec.SetRange("No.", PRH."Order No.");
                                        if PHRec.FindFirst() then
                                            amtinwht := (purinvline."Amount Including VAT" * PHRec."Prepayment %") / 100;

                                    END;
                                    budpay.Amount := ABS(purinvline."Amount Including VAT" - ABS(amtinwht)) - ABS(VatWhtAMt) - ABS(vatwht); //S.M
                                    Message('%1 s3rd', budpay.Amount);                                                                                                    //    Error('%1..%2..%3', budpay.Amount, VatWhtAMt, vatwht);
                                end else begin
                                    PRH.Reset();
                                    PRH.SetRange("No.", purinvline."Receipt No.");
                                    if PRH.FindFirst() then begin
                                        PHRec.Reset();
                                        PHRec.SetRange("No.", PRH."Order No.");
                                        if PHRec.FindFirst() then
                                            amtinwht := ((ABS(purinvline."Amount Including VAT") / PIH."Currency Factor") * PHRec."Prepayment %") / 100;
                                    END;
                                    budpay.Amount := ((ABS(purinvline."Amount Including VAT") / PIH."Currency Factor" - ABS(amtinwht)) - ABS(VatWhtAMt) - ABS(vatwht));
                                    Message('%1 4th', budpay.Amount);
                                END;
                            END;
                        END;

                        budpay."Dimension Set ID" := purinvline."Dimension Set ID";
                        budpay."Document No." := VendorLedgerEntry."Document No.";
                        budpay."Posting Date" := VendorLedgerEntry."Posting Date";

                        budpay."Posting G/L" := purinvline.postingaccountno;
                        budpay.SD9 := purinvline."Shortcut dimension 9";
                        budpay.SD10 := purinvline."Shortcut dimension 10";
                        budpay."Refrence Entry No." := VendorLedgerEntry."Entry No.";
                        budpay.Insert();
                    //yha
                    until purinvline.Next() = 0;
                END;
            END ELSE Begin
                purinvline.Reset();
                purinvline.SetRange("Document No.", GenJournalLine."Applies-to Doc. No.");
                purinvline.SetRange(purinvline."Prepayment Line", false);
                purinvline.SetFilter(purinvline."No.", '<>%1', '');
                if purinvline.FindFirst() then begin
                    repeat
                        PIH.Reset();
                        if PIH.Get(GenJournalLine."Applies-to Doc. No.") then;
                        VendPos.Reset();
                        VendPos.SetRange(Code, PIH."Vendor Posting Group");
                        if VendPos.FindFirst() then;
                        GLENTRY1.Reset();
                        GLENTRY1.SetRange("Document No.", GenJournalLine."Applies-to Doc. No.");
                        GLENTRY1.SetRange("G/L Account No.", VendPos."Payables Account");
                        if GLENTRY1.FindFirst() then;


                        Clear(entry);
                        budpay.Reset();
                        if budpay.FindLast() then
                            entry := budpay."Entry No.";

                        budpay.Reset();
                        budpay.Init();
                        budpay."Entry No." := entry + 1;
                        budpay."Payment Type" := budpay."Payment Type"::Vendor;
                        budpay."Account No." := purinvline."Buy-from Vendor No.";
                        budpay."Invoice number" := GenJournalLine."Applies-to Doc. No.";
                        budpay."Document Narration" := GenJournalLine.Description;
                        vend.Get(VendorLedgerEntry."Vendor No.");
                        budpay."Account Name" := vend.Name;
                        if (PIH."Vendor Type" = PIH."Vendor Type"::Staff) OR (PIH.Direct = true) then begin
                            IF PIH."Currency Code" = 'UGX' then
                                budpay.Amount := purinvline."Amount Including VAT"
                            else
                                budpay.Amount := (purinvline."Amount Including VAT") / PIH."Currency Factor";
                            Message('%1 5th', budpay.Amount);
                        END else

                            IF PIH."Currency Code" = 'UGX' then
                                budpay.Amount := purinvline."Amount Including VAT"
                            else
                                budpay.Amount := (purinvline."Amount Including VAT") / PIH."Currency Factor";
                        // budpay.Amount := ABS(GLENTRY1.Amount); //S.M
                        Message('%1 6th', budpay.Amount);
                        begin
                            Clear(VatWhtAMt);
                            Clear(vatwht);
                            WHTPostingSetup.Reset();
                            WHTPostingSetup.SetRange("WHT Business Posting Group", purinvline."WHT Business Posting Group");
                            WHTPostingSetup.SetRange("WHT Product Posting Group", purinvline."WHT Product Posting Group");
                            if WHTPostingSetup.FindFirst() then begin
                                VatWhtAMt := purinvline."Amount Including VAT" - purinvline."Line Amount";
                                if (VatWhtAMt <> 0) then begin
                                    VatWhtAMt := ABS(Round((VatWhtAMt * 1) / (3), 0.01, '>'));
                                end;
                                //   Message('%1..%2..%3', purinvline."Amount Includ   Message('%1..%2..%3', purinvline."Amount Including VAT", VatWhtAMt, vatwht);ing VAT", VatWhtAMt, vatwht);
                                vatwht := ABS(Round((purinvline."Line Amount" * WHTPostingSetup."WHT %") / 100, 0.01, '>'));
                                Message('%1..%2..%3..%4', purinvline."Line Amount", purinvline."Amount Including VAT", VatWhtAMt, vatwht);
                                IF PIH."Currency Code" = 'UGX' then begin
                                    budpay.Amount := ABS(purinvline."Amount Including VAT") - VatWhtAMt - vatwht; //S.M
                                end else
                                    budpay.Amount := (ABS(purinvline."Amount Including VAT") / PIH."Currency Factor" - VatWhtAMt - vatwht);

                                Message('%1 7th', budpay.Amount);
                            END;
                            Message('%1..%2', purinvline.postingaccountno, budpay.Amount);
                        END;

                        budpay."Dimension Set ID" := purinvline."Dimension Set ID";
                        budpay."Document No." := VendorLedgerEntry."Document No.";
                        budpay."Posting Date" := VendorLedgerEntry."Posting Date";
                        budpay."Posting G/L" := purinvline.postingaccountno;
                        budpay.SD9 := purinvline."Shortcut dimension 9";
                        budpay.SD10 := purinvline."Shortcut dimension 10";
                        budpay."Refrence Entry No." := VendorLedgerEntry."Entry No.";
                        budpay.Insert();
                    until purinvline.Next() = 0;
                end;
            END;
            // Error('Hell');
        end;

        // budpay.Insert();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnPostEmployeeOnBeforeEmployeeLedgerEntryInsert', '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnPostEmployeeOnBeforeEmployeeLedgerEntryInsert"(var GenJnlLine: Record "Gen. Journal Line"; var EmployeeLedgerEntry: Record "Employee Ledger Entry")
    begin
        EmployeeLedgerEntry."Shortcut Dimension 9" := GenJnlLine."Shortcut dimension 9";
        EmployeeLedgerEntry."Shortcut Dimension 10" := GenJnlLine."Shortcut dimension 10";
        EmployeeLedgerEntry."HCM Document No." := GenJnlLine."HCM Document No.";
        EmployeeLedgerEntry."Document Narration" := GenJnlLine."Document Narration";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnPostEmployeeOnAfterPostDtldEmplLedgEntries', '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnPostEmployeeOnAfterPostDtldEmplLedgEntries"(GenJournalLine: Record "Gen. Journal Line"; var EmployeeLedgerEntry: Record "Employee Ledger Entry"; var DtldLedgEntryInserted: Boolean)
    var
        budpay: Record "Budget Payment List";
        entry: Integer;
        emp: Record Employee;
        empgrop: Record "Employee Posting Group";
        EftexcelGen: record "EFT Excel Generation";
        ent2: Integer;

    begin

        Clear(entry);
        budpay.Reset();
        if budpay.FindLast() then
            entry := budpay."Entry No.";

        emp.Get(EmployeeLedgerEntry."Employee No.");
        emp.TestField("Employee Posting Group");
        empgrop.get(emp."Employee Posting Group");

        budpay.Reset();
        budpay.Init();
        budpay."Entry No." := entry + 1;
        budpay."Payment Type" := budpay."Payment Type"::Employee;
        budpay."Account No." := EmployeeLedgerEntry."Employee No.";
        budpay."Account Name" := emp.FullName();
        budpay."Document Narration" := GenJournalLine.Description;
        budpay.Amount := EmployeeLedgerEntry."Amount (LCY)";
        budpay."Dimension Set ID" := EmployeeLedgerEntry."Dimension Set ID";
        budpay."Document No." := EmployeeLedgerEntry."Document No.";
        budpay."Posting Date" := EmployeeLedgerEntry."Posting Date";
        budpay."Posting G/L" := empgrop."Payables Account";
        budpay.SD9 := GenJournalLine."Shortcut dimension 9";
        budpay.SD10 := GenJournalLine."Shortcut dimension 10";
        budpay."Refrence Entry No." := EmployeeLedgerEntry."Entry No.";
        // //h.d eft 

        Clear(ent2);
        EftexcelGen.Reset();
        if EftexcelGen.FindLast() then begin
            ent2 := EftexcelGen."Entry No.";
            message('ok 1');

            EftexcelGen.Init();
            EftexcelGen."Entry No." := ent2 + 1;
            EftexcelGen.Insert();
            EftexcelGen."PA Debit account" := EmployeeLedgerEntry."Employee No.";
            EftexcelGen."Originator Reference" := EmployeeLedgerEntry."Document No.";
            EftexcelGen."Debit Account" := EmployeeLedgerEntry."Bal. Account No.";//for account name
            EftexcelGen."Acc no" := EmployeeLedgerEntry."Bal. Account No.";
            EftexcelGen."INV no" := GenJournalLine."Applies-to Doc. No.";
            EftexcelGen."PA Ref Entry No" := EmployeeLedgerEntry."Entry No.";
            EftexcelGen."Approved invoice Date" := Today;
            EftexcelGen."PA Description" := GenJournalLine.Description;
            EftexcelGen.Reversal := true;
            EftexcelGen."PA AMount" := GenJournalLine."Amount (LCY)";
            EftexcelGen."Approved invoice Date" := Today;
            EftexcelGen.Modify();


            budpay.Insert();
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Reverse", 'OnReverseOnBeforeFinishPosting', '', false, false)]
    local procedure OnReverseOnBeforeFinishPosting(var ReversalEntry: Record "Reversal Entry"; var ReversalEntry2: Record "Reversal Entry"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; var GLRegister: Record "G/L Register")
    var
        budpay: Record "Budget Payment List";
        budpay2: Record "Budget Payment List";
        budpay3: Record "Budget Payment List";
        entry: Integer;
        purinvline: Record "Purch. Inv. Line";
        purrec: Record "Purch. Rcpt. Header";
        puline: Record "Purchase Line";
        postingl: code[20];
        WHTENtr: Record "WHT Entry";
        budpay1: Record "Budget Payment List";
        budpay8: Record "Budget Payment List";
        budpay9: Record "Budget Payment List" temporary;
        ENtr: Text;
        EftexcelGen: record "EFT Excel Generation";
        budpay12: Record "Budget Payment List";
        // EftexcelGen: record "EFT Excel Generation";
        ent2: Integer;
        amt: Decimal;
    // ent2: Integer;
    begin
        //Prepay
        if ReversalEntry."Document Type" = ReversalEntry."Document Type"::Payment then begin
            if ReversalEntry."Source Type" <> ReversalEntry."Source Type"::Vendor then begin
                Clear(entry);
                budpay.Reset();
                if budpay.FindLast() then
                    entry := budpay."Entry No.";
                Clear(ENtr);
                budpay2.Reset();
                budpay2.SetRange(budpay2."Document No.", ReversalEntry."Document No.");
                budpay2.SetFilter("Posting G/L", '<>%1', '');
                if budpay2.FindFirst() then
                    repeat
                        if ENtr = '' then
                            ENtr := Format(budpay2."Refrence Entry No.")
                        else if ENtr <> '' then
                            ENtr := ENtr + '|' + Format(budpay2."Refrence Entry No.");
                    until budpay2.Next() = 0;


                // error('%1', b);
                WHTENtr.Reset();
                WHTENtr.SetFilter("Entry No.", ENtr);
                WHTENtr.SetRange(Closed, true);
                if WHTENtr.FindFirst() then begin
                    WHTENtr.Closed := false;
                    WHTENtr.Modify();
                    // end;

                    // budpay.Reset();
                    // budpay.Init();
                    // budpay."Entry No." := entry + 1;
                    // budpay."Payment Type" := budpay."Payment Type"::Vendor;
                    // budpay."Account No." := ReversalEntry."Source No.";
                    // budpay."Account Name" := budpay2."Account Name";
                    // budpay.Amount := -(ABS(ReversalEntry."Amount (LCY)"));
                    // budpay."Dimension Set ID" := budpay2."Dimension Set ID";
                    // budpay."Document No." := ReversalEntry."Document No.";
                    // budpay."Posting Date" := ReversalEntry."Posting Date";
                    // budpay."Posting G/L" := budpay2."Posting G/L";
                    // budpay.SD9 := budpay2."SD9";
                    // budpay.SD10 := budpay2."SD10";
                    // budpay."Refrence Entry No." := ReversalEntry."Entry No.";
                    // budpay.Insert();

                    // end;
                    //   Error(ReversalEntry."Document No.");

                    Clear(budpay9);

                    amt := 0;

                    budpay3.Reset();
                    budpay3.SetRange(budpay3."Document No.", ReversalEntry."Document No.");
                    budpay3.SetFilter("Posting G/L", '<>%1', '');
                    budpay3.SetRange(budpay3."Refrence Entry No.", WHTENtr."Entry No.");
                    if budpay3.FindFirst() then;
                    Repeat
                        budpay9.Copy(budpay3);

                        Message('pravriti');
                        // eft reversal

                        budpay9.Insert();

                    until budpay3.Next() = 0;
                    // amt := 0;
                    // budpay12.Reset();
                    // budpay12.SetRange("Document No.", ReversalEntry."Document No.");
                    // budpay12.SetFilter(budpay12.Amount, '<0');
                    // if budpay12.FindFirst() then
                    //     repeat
                    //         amt += budpay12.Amount;
                    //         Message('amount budget paymnet ..%1', budpay12.Amount);
                    //     until budpay12.Next() = 0;//h.d 20082025 eft excel mei data insert at time reversal

                    Clear(ent2);
                    EftexcelGen.Reset();
                    if EftexcelGen.FindLast() then begin
                        ent2 := EftexcelGen."Entry No.";
                        message('ok Pravriti1');
                        // EftexcelGen.Reset();
                        EftexcelGen.Init();
                        EftexcelGen."Entry No." := ent2 + 1;
                        EftexcelGen.Insert();
                        EftexcelGen."PA Debit account" := budpay9."Account No.";
                        EftexcelGen."Originator Reference" := ReversalEntry."Document No.";
                        EftexcelGen."Debit Account" := ReversalEntry."Bal. Account No.";//for account name
                        EftexcelGen."Acc no" := ReversalEntry."Bal. Account No.";
                        EftexcelGen."Approved invoice Date" := Today;
                        EftexcelGen."INV no" := budpay9."Invoice number";
                        EftexcelGen."PA Ref Entry No" := ReversalEntry."Entry No.";
                        EftexcelGen."PA Description" := budpay9."Document Narration";
                        EftexcelGen.Reversal := true;
                        EftexcelGen."PA AMount" := ReversalEntry.Amount;
                        EftexcelGen."Approved invoice Date" := Today;
                        EftexcelGen.Modify();

                    end;



                    Clear(entry);
                    budpay1.Reset();
                    if budpay1.FindLast() then
                        entry := budpay1."Entry No.";

                    //Message('%1..%2', budpay2."Document No.", entry);

                    if budpay9.FindFirst() then
                        repeat
                            //  Message('%1..%2', budpay9."Document No.", entry);
                            entry := entry + 1;
                            budpay8.Init();
                            budpay8."Entry No." := entry;
                            budpay8.Insert();
                            budpay8."Payment Type" := budpay9."Payment Type"::Vendor;
                            budpay8."Account No." := budpay9."Account No.";
                            budpay8."Account Name" := budpay9."Account Name";
                            budpay8."Document Narration" := budpay9."Document Narration";
                            budpay8.Amount := -(ABS(budpay9."Amount"));


                            budpay8."Dimension Set ID" := budpay9."Dimension Set ID";
                            budpay8."Document No." := ReversalEntry."Document No.";
                            budpay8."Posting Date" := ReversalEntry."Posting Date";
                            budpay8."Posting G/L" := budpay9."Posting G/L";
                            budpay8.SD9 := budpay9."SD9";
                            budpay8.SD10 := budpay9."SD10";//S.M
                            budpay8."Invoice number" := budpay9."Invoice number";//h.d invoice number
                            budpay8."Refrence Entry No." := ReversalEntry."Entry No.";


                            // end;


                            budpay8.Modify();

                        Until budpay9.next = 0;


                end;
                //         Error(ReversalEntry."Document No.");
                // END;
            end;
            /*
                END;
            end;
            /*
            if ReversalEntry."Document Type" = ReversalEntry."Document Type"::Payment then begin
                if ReversalEntry."Source Type" <> ReversalEntry."Source Type"::Vendor then begin
                    Clear(entry);
                    budpay.Reset();
                    if budpay.FindLast() then
                        entry := budpay."Entry No.";

                    budpay2.Reset();
                    budpay2.SetRange(budpay2."Document No.", ReversalEntry."Document No.");
                    budpay2.SetFilter("Posting G/L", '<>%1', '');
                    if budpay2.FindFirst() then;



                    WHTENtr.Reset();
                    WHTENtr.SetRange("Entry No.", budpay2."Refrence Entry No.");
                    if WHTENtr.FindFirst() then begin
                        WHTENtr.Closed := false;
                        WHTENtr.Modify();
                    end;

                    budpay.Reset();
                    budpay.Init();
                    budpay."Entry No." := entry + 1;
                    budpay."Payment Type" := budpay."Payment Type"::Vendor;
                    budpay."Account No." := ReversalEntry."Source No.";
                    //  budpay."Account Name" := ReversalEntry."Vendor Name";
                    budpay.Amount := -(ABS(ReversalEntry."Amount (LCY)"));
                    budpay."Dimension Set ID" := budpay2."Dimension Set ID";
                    budpay."Document No." := ReversalEntry."Document No.";
                    budpay."Posting Date" := ReversalEntry."Posting Date";
                    budpay."Posting G/L" := budpay2."Posting G/L";
                    budpay.SD9 := budpay2."SD9";
                    budpay.SD10 := budpay2."SD10";
                    budpay."Refrence Entry No." := ReversalEntry."Entry No.";
                    budpay.Insert();
                end;
            */
        END;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Reverse", 'OnReverseVendLedgEntryOnBeforeInsertVendLedgEntry', '', false, false)]
    local procedure "Gen. Jnl.-Post Reverse_OnReverseVendLedgEntryOnBeforeInsertVendLedgEntry"(var NewVendLedgEntry: Record "Vendor Ledger Entry"; VendLedgEntry: Record "Vendor Ledger Entry"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    var
        budpay: Record "Budget Payment List";
        budpay2: Record "Budget Payment List";
        entry: Integer;
        purinvline: Record "Purch. Inv. Line";
        purrec: Record "Purch. Rcpt. Header";
        puline: Record "Purchase Line";
        postingl: code[20];
        EftexcelGen: record "EFT Excel Generation";
        ent2: Integer;
        BudPay6: Record "Budget Payment List" temporary;
        gl: record "G/L Entry";
        vend: Record Vendor;
        amt: Decimal;
    begin
        if VendLedgEntry."Document Type" = VendLedgEntry."Document Type"::Payment then begin
            if vend.Get(VendLedgEntry."Vendor No.") then;
            Clear(BudPay6);
            budpay2.Reset();
            budpay2.SetRange(budpay2."Document No.", VendLedgEntry."Document No.");
            budpay2.SetFilter("Posting G/L", '<>%1', '');
            if budpay2.FindFirst() then
                repeat
                    BudPay6.TransferFields(budpay2);
                    BudPay6.Insert();
                until budpay2.Next() = 0;
            clear(amt);
            if BudPay6.FindFirst() then
                repeat
                    Clear(entry);
                    budpay.Reset();
                    if budpay.FindLast() then
                        entry := budpay."Entry No.";
                    amt += BudPay6.Amount;

                    budpay.Reset();
                    budpay.Init();
                    budpay."Entry No." := entry + 1;
                    budpay."Payment Type" := BudPay6."Payment Type"::Vendor;
                    budpay."Account No." := BudPay6."Account No.";
                    budpay."Account Name" := vend."Name";
                    budpay."Document Narration" := BudPay6."Document Narration";
                    budpay.Amount := -BudPay6.Amount;
                    budpay."Dimension Set ID" := BudPay6."Dimension Set ID";
                    budpay."Document No." := BudPay6."Document No.";
                    budpay."Posting Date" := BudPay6."Posting Date";
                    budpay."Posting G/L" := BudPay6."Posting G/L";
                    budpay.SD9 := BudPay6."SD9";
                    budpay.SD10 := BudPay6."SD10";
                    budpay."Refrence Entry No." := NewVendLedgEntry."Entry No.";

                    //eft reversal

                    gl.Reset();
                    gl.SetRange("Entry No.", budpay6."Refrence Entry No.");
                    gl.SetRange("Document Type", gl."Document Type"::Payment);
                    gl.SetRange(Reversed, true);
                    if gl.FindFirst() then;
                    budpay.Insert();

                until BudPay6.Next() = 0;
            Clear(ent2);
            EftexcelGen.Reset();
            if EftexcelGen.FindLast() then begin
                ent2 := EftexcelGen."Entry No.";
                message('ok 11');

                EftexcelGen.Init();
                EftexcelGen."Entry No." := ent2 + 1;
                EftexcelGen.Insert();
                EftexcelGen."PA Debit account" := vend."No.";
                EftexcelGen."Debit Account" := gl."Source No.";// for account name go to general ledger entry filter  doc type payment reveral yes  entry no source code reversal source no se fr filter name uska
                EftexcelGen."Originator Reference" := BudPay6."Document No."; //for debit acc no
                EftexcelGen."Acc no" := format(budpay6."Refrence Entry No.");//for acc no doc type payment 
                EftexcelGen."PA Ref Entry No" := budpay6."Refrence Entry No.";
                EftexcelGen."INV no" := BudPay6."Invoice number"; //for inv no
                EftexcelGen."Approved invoice Date" := Today;
                EftexcelGen."PA Description" := budpay6."Document Narration";
                EftexcelGen.Reversal := true;
                EftexcelGen."PA AMount" := -amt;
                EftexcelGen.Modify();
            end;


        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Reverse", 'OnReverseBankAccLedgEntryOnBeforeInsert', '', false, false)]
    local procedure "Gen. Jnl.-Post Reverse_OnReverseBankAccLedgEntryOnBeforeInsert"(var NewBankAccLedgEntry: Record "Bank Account Ledger Entry"; BankAccLedgEntry: Record "Bank Account Ledger Entry")
    var
        EftexcelGen: record "EFT Excel Generation";
        ent2: Integer;
        amt: decimal;
    begin
        // Clear(ent2);
        // EftexcelGen.Reset();
        // if EftexcelGen.FindLast() then begin
        //     ent2 := EftexcelGen."Entry No.";
        message('ok 12');

        // EftexcelGen.Init();
        // EftexcelGen."Entry No." := ent2 + 1;
        // EftexcelGen.Insert();
        // EftexcelGen."PA Debit account" := BankAccLedgEntry.;

        // EftexcelGen."Originator Reference" := ReversalEntry."Document No.";
        // EftexcelGen."Debit Account" := ReversalEntry."Bal. Account No.";//for account name
        // EftexcelGen."Acc no" := ReversalEntry."Bal. Account No.";
        // EftexcelGen."Approved invoice Date" := Today;
        // EftexcelGen."INV no" := budpay9."Invoice number";


        // EftexcelGen."Debit Account" := gl."Source No.";// for account name go to general ledger entry filter  doc type payment reveral yes  entry no source code reversal source no se fr filter name uska
        // EftexcelGen."Originator Reference" := BankAccLedgEntry."Document No."; //for debit acc no
        // EftexcelGen."Acc no" := format(BankAccLedgEntry.entr);//for acc no doc type payment 
        // EftexcelGen."PA Ref Entry No" := BankAccLedgEntry."Refrence Entry No.";
        // EftexcelGen."INV no" := BankAccLedgEntry."Invoice number"; //for inv no
        // EftexcelGen."Approved invoice Date" := Today;
        // EftexcelGen."PA Description" := BankAccLedgEntry."Document Narration";
        // EftexcelGen.Reversal := true;
        //   EftexcelGen."PA AMount" := BankAccLedgEntry.Amount;
        // EftexcelGen.Modify();
    end;

    // end;



    [EventSubscriber(ObjectType::Table, Database::"Reversal Entry", 'OnAfterInsertFromBankAccLedgEntry', '', false, false)]
    local procedure "Reversal Entry_OnAfterInsertFromBankAccLedgEntry"(var Sender: Record "Reversal Entry"; var TempRevertTransactionNo: Record Integer; Number: Integer; RevType: Option; var NextLineNo: Integer; var TempReversalEntry: Record "Reversal Entry" temporary; var BankAccLedgEntry: Record "Bank Account Ledger Entry")
    var
        EftexcelGen: record "EFT Excel Generation";
        ent2: Integer;
        amt: decimal;
    begin
        Message('he');
        // Clear(ent2);
        // EftexcelGen.Reset();
        // if EftexcelGen.FindLast() then begin
        //     ent2 := EftexcelGen."Entry No.";
        //     // message('ok 12');
        //     EftexcelGen.Init();
        //     EftexcelGen."Entry No." := ent2 + 1;
        //     EftexcelGen.Insert();
        //     EftexcelGen."PA Debit account" := Sender."Account No.";
        //     EftexcelGen."Originator Reference" := Sender."Document No.";
        //     EftexcelGen."Debit Account" := Sender."Bal. Account No.";//for account name
        //     EftexcelGen."Acc no" := Sender."Bal. Account No.";


        //     // EftexcelGen."PA Ref Entry No" := BankAccLedgEntry.;
        //     // EftexcelGen."INV no" := BankAccLedgEntry."Invoice number"; //for inv no
        //     EftexcelGen."Approved invoice Date" := Today;
        //     EftexcelGen."PA Description" := BankAccLedgEntry."Document Narration";
        //     EftexcelGen.Reversal := true;
        //     EftexcelGen."PA AMount" := BankAccLedgEntry.Amount;
        //     EftexcelGen.Modify();
        // end;


    end;






    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Reverse", 'OnReverseEmplLedgEntryOnBeforeInsertEmplLedgEntry', '', false, false)]
    local procedure "Gen. Jnl.-Post Reverse_OnReverseEmplLedgEntryOnBeforeInsertEmplLedgEntry"(var NewEmployeeLedgerEntry: Record "Employee Ledger Entry"; EmployeeLedgerEntry: Record "Employee Ledger Entry")
    var
        budpay: Record "Budget Payment List";
        entry: Integer;
        emp: Record Employee;
        empgrop: Record "Employee Posting Group";
        EftexcelGen: record "EFT Excel Generation";
        ent2: Integer;
    begin
        Clear(entry);
        budpay.Reset();
        if budpay.FindLast() then
            entry := budpay."Entry No.";
        EmployeeLedgerEntry.CalcFields(Amount, "Amount (LCY)");
        emp.Get(EmployeeLedgerEntry."Employee No.");
        emp.TestField("Employee Posting Group");
        empgrop.get(emp."Employee Posting Group");

        budpay.Reset();
        budpay.Init();
        budpay."Entry No." := entry + 1;
        budpay."Payment Type" := budpay."Payment Type"::Employee;
        budpay."Account No." := EmployeeLedgerEntry."Employee No.";
        budpay."Account Name" := emp.FullName();
        budpay.Amount := -EmployeeLedgerEntry."Amount (LCY)";
        budpay."Dimension Set ID" := EmployeeLedgerEntry."Dimension Set ID";
        budpay."Document No." := EmployeeLedgerEntry."Document No.";
        budpay."Posting Date" := EmployeeLedgerEntry."Posting Date";
        budpay."Document Narration" := EmployeeLedgerEntry."Document Narration";
        budpay."Posting G/L" := empgrop."Payables Account";
        // budpay.SD9 := GenJournalLine."Shortcut dimension 9";
        // budpay.SD10 := GenJournalLine."Shortcut dimension 10";
        budpay."Refrence Entry No." := EmployeeLedgerEntry."Entry No.";
        Clear(ent2);
        EftexcelGen.Reset();
        if EftexcelGen.FindLast() then begin
            ent2 := EftexcelGen."Entry No.";
            message('ok 8');
            // EftexcelGen.Reset();
            EftexcelGen.Init();
            EftexcelGen."Entry No." := ent2 + 1;
            EftexcelGen.Insert();
            EftexcelGen."PA Debit account" := EmployeeLedgerEntry."Employee No.";
            EftexcelGen."Originator Reference" := EmployeeLedgerEntry."Document No.";
            EftexcelGen."Debit Account" := EmployeeLedgerEntry."Bal. Account No.";//for account name
            EftexcelGen."Acc no" := EmployeeLedgerEntry."Bal. Account No.";
            // EftexcelGen."INV no" := EmployeeLedgerEntry."Invoice number";
            EftexcelGen."PA Ref Entry No" := EmployeeLedgerEntry."Entry No.";
            EftexcelGen."PA Description" := EmployeeLedgerEntry.Description;
            // EftexcelGen."Approved invoice Date" := EmployeeLedgerEntry."Posting Date";
            EftexcelGen.Reversal := true;
            EftexcelGen."PA AMount" := EmployeeLedgerEntry."Amount (LCY)";
            EftexcelGen."Approved invoice Date" := Today;
            EftexcelGen.Modify();

        end;
        budpay.Insert();

    end;



    var
        fnl: Codeunit "Approvals Mgmt.";

    procedure GetWeek(dt: Date): Integer
    var
        frstdate: Date;
        currday: Integer;
        frstday: Integer;
        AdjustedDay: Integer;
    begin
        frstdate := CALCDATE('<-CM>', dt);
        frstday := Date2DWY(frstdate, 1);

        currday := Date2DMY(dt, 1);
        AdjustedDay := currday + (frstday - 1);

        exit((AdjustedDay - 1) DIV 7 + 1);
    end;


}
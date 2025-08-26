codeunit 50013 HCM
{

    trigger OnRun()
    begin

    end;

    procedure FETCHDETAILS(VendNo: code[20]; Bankcode: code[20]; TINNO: code[20]; BAnkName: text[100]; BanAccNo: code[20]; BranchName: text[100])
    var
        Vend: record Vendor;
        VendBAnk: record "Vendor Bank Account";
    begin
        VendBAnk.Reset();
        VendBAnk.SetRange("Vendor No.", VendNo);
        VendBAnk.SetRange(Code, Bankcode);
        if VendBAnk.FindFirst() then begin
            VendBAnk.Name := bankname;
            VendBAnk."Bank Account No." := BanAccNo;
            VendBAnk."Address 2" := BranchName;

            VendBAnk.Modify();
        end else begin
            VendBAnk.Reset();
            VendBAnk.SetRange("Vendor No.", VendNo);
            VendBAnk.SetRange(Block, false);
            if VendBAnk.FindFirst() then begin
                VendBAnk.Block := true;
                VendBAnk.Modify(true);
            END;
            VendBAnk.Reset();
            VendBAnk.SetRange("Vendor No.", VendNo);
            VendBAnk.SetRange(Code, Bankcode);
            if not VendBAnk.FindFirst() then begin
                VendBAnk.Init();
                VendBAnk."Vendor No." := VendNo;
                VendBAnk.Code := Bankcode;
                VendBAnk.Name := bankname;
                VendBAnk."Bank Account No." := BanAccNo;
                VendBAnk."Address 2" := BranchName;
                VendBAnk.Insert();
            end;
        END;
        vend.Reset();
        if Vend.get(VendNo) then;

        Vend."Preferred Bank Account Code" := Bankcode;
        vend."VAT Registration No." := TINNO;
        Vend.Modify();
    END;



}

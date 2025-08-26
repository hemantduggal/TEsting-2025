table 50042 "Encumerance Buffer Table"
{
    Caption = 'Encumerance Buffer Table';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "RecordID"; RecordId)
        {
            Caption = 'RecordID';
            DataClassification = ToBeClassified;
        }
        field(2; Amount; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(3; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            DataClassification = ToBeClassified;
        }
        field(4; SD9; Code[20])
        {
            Caption = 'SD9';
            DataClassification = ToBeClassified;
        }
        field(5; SD10; Code[20])
        {
            Caption = 'SD10';
            DataClassification = ToBeClassified;
        }
        field(6; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Posting Gl"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(9; No; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(10; Description; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(11; Status; Enum "Purchase Document Status")
        {
            //OptionMembers= "",Open,Released;
            DataClassification = ToBeClassified;
        }
        field(12; encumdate; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(13; documenttype; Enum "Purchase Document Type")
        {
            //OptionMembers=
            DataClassification = ToBeClassified;
        }

    }
    keys
    {
        key(PK; "RecordID")
        {
            Clustered = true;
        }
    }
    procedure Calc()
    var
        Flag5: Boolean;
        Flag6: Boolean;
        AmouInWht1: Decimal;
        AmouInWht: Decimal;
        AmounInPre: Decimal;
        SINgWHT: Integer;
        WHTAM1: Decimal;
        amtinwht: Decimal;
        WhtAmt2: Decimal;
        VatWhtAmt1: Decimal;
        PHRec: Record "Purchase Header";
        PRH: Record "Purch. Rcpt. Header";
        LINENo: Integer;
        PIL2: Record "Purch. Inv. Line";
        PIL1: Record "Purch. Inv. Line";
        WHTAMT1: decimal;
        PH: Record "Purchase Header";
        PL: Record "Purchase Line";
        PIH: Record "Purch. Inv. Header";
        PIL: Record "Purch. Inv. Line";
        Encum: Record "Encumerance Buffer Table";
        prepay: Decimal;
        i: Integer;
        WHTENtyr: Record "WHT Entry";
        AMT: Decimal;
        ApplicationEntryNo: Integer;
        DtldVendLedgEntry: Record "Detailed Vendor Ledg. Entry";
        Flag4: Boolean;
        VenLed: Record "Vendor Ledger Entry";
        Ve: Page 624;
        Flag: Boolean;
        flag1: Boolean;
        vatwht: Decimal;
        VatWhtAMt: Decimal;
        WHTPostingSetup: Record "WHT Posting Setup";
        QTYWHT: Decimal;
    begin
        Encum.DeleteAll();
        PH.Reset();
        PH.SetFilter("Document Type", '%1|%2', PH."Document Type"::Order, PH."Document Type"::Invoice);
        PH.SetFilter(Status, '<>%1', PH.Status::Open);
        if PH.FindFirst() then
            repeat

                Clear(i);
                PL.Reset();
                PL.SetRange("Document Type", PH."Document Type");
                PL.SetRange("Document No.", PH."No.");
                PL.SetRange(paid, false);
                if PH."Document Type" = PH."Document Type"::Invoice then
                    PL.SetRange("Receipt No.", '');
                if PL.FindFirst() then begin
                    repeat
                        //Prepay
                        Clear(prepay);
                        if Ph."Prepayment %" > 0 then begin
                            prepay := ((PL."Amount Including VAT" * PH."Prepayment %") / 100);
                        end;
                        //Prepay
                        if PL.Quantity <> PL."Quantity Invoiced" then begin
                            i += 1;
                            Encum.Init();
                            Encum.RecordID := PL.RecordId;
                            Encum."Posting Date" := PH."Document Date";
                            Encum."Document No." := PH."No.";
                            IF PH."Currency Code" = 'UGX' then begin
                                if prepay <> 0 then
                                    Encum.Amount := (PL."Amount Including VAT" - prepay)
                                else
                                    Encum.Amount := PL."Amount Including VAT";
                            END ELSE begin
                                if prepay <> 0 then
                                    Encum.Amount := (PL."Amount Including VAT" - prepay) / PH."Currency Factor"
                                else
                                    Encum.Amount := PL."Amount Including VAT" / PH."Currency Factor";
                            end;
                            Encum."Dimension Set ID" := PL."Dimension Set ID";
                            Encum.SD9 := PL."Shortcut dimension 9";
                            Encum.SD10 := PL."Shortcut dimension 10";
                            Encum."Posting Gl" := updatepostingacc(PL);
                            Encum.Insert();
                        END;
                    until PL.Next() = 0;
                end;
            until PH.Next() = 0;
        PIH.Reset();
        PIH.SetAutoCalcFields(Closed);
        PIH.SetRange(Closed, false);
        PIH.SetFilter("Prepayment Order No.", '%1', '');
        if PIH.FindFirst() then
            repeat
                //S.M
                If PIH."No." IN ['PPI/24-25/000063', 'PPI/24-25/000222', 'PPI/24-25/000219', 'PPI/24-25/000221', 'PPI/24-25/000218'
                , 'PPI/24-25/000244', 'PPI/24-25/000248', 'PPI/24-25/000225', 'PPI/24-25/000224', 'PPI/24-25/000223', 'PPI/24-25/000220', 'PPI/24-25/000226'] then begin
                END ELSE Begin
                    //S.M
                    Clear(AMT);
                    Flag := false;
                    flag1 := false;
                    WHTENtyr.Reset();
                    WHTENtyr.SetRange("Document No.", PIH."No.");
                    WHTENtyr.SetRange(Closed, true);
                    if WHTENtyr.FindFirst() then
                        repeat
                            if WHTENtyr."Transaction Type" = WHTENtyr."Transaction Type"::"Vat-WHT" then
                                Flag := true;

                            if WHTENtyr."Transaction Type" = WHTENtyr."Transaction Type"::"WHT entry" then
                                Flag1 := true;
                        until WHTENtyr.Next() = 0;

                    Flag4 := false;
                    VenLed.Reset();
                    VenLed.SetRange("Document No.", PIH."No.");
                    if VenLed.FindFirst() then begin
                        DtldVendLedgEntry.Reset();
                        ;
                        DtldVendLedgEntry.SetCurrentKey("Vendor Ledger Entry No.", "Entry Type");
                        DtldVendLedgEntry.SetRange("Vendor Ledger Entry No.", VenLed."Entry No.");
                        DtldVendLedgEntry.SetRange("Entry Type", DtldVendLedgEntry."Entry Type"::Application);
                        DtldVendLedgEntry.SetRange(Unapplied, false);

                        ApplicationEntryNo := 0;
                        if DtldVendLedgEntry.Find('-') then
                            repeat
                                if DtldVendLedgEntry."Entry No." > ApplicationEntryNo then
                                    ApplicationEntryNo := DtldVendLedgEntry."Entry No.";
                            until DtldVendLedgEntry.Next() = 0;
                        if ApplicationEntryNo = 0 then
                            Flag4 := true;
                    end;
                    Clear(LINENo);
                    PIL1.Reset();
                    PIL1.SetRange("Document No.", PIH."No.");
                    // PIL.SetRange("Receipt No.", '');
                    PIL1.SetFilter("No.", '<>%1', '');
                    PIL1.SetRange(PIL1."Prepayment Line", TRUe);
                    if PIL1.FindFirst() then begin
                        PIL.Reset();
                        PIL.SetRange("Document No.", PIH."No.");
                        PIL.SetFilter("No.", '<>%1', '');
                        PIL.SetRange(PIL."Prepayment Line", false);
                        if PIL.FindFirst() then
                            repeat
                                // if PIL."Document No." = 'PPI/24-25/000290' then
                                //   Message('%1..%2hllo1', Flag, flag1);
                                Clear(AMT);
                                LINENo += 10000;
                                IF PIH."Currency Code" = 'UGX' then begin
                                    if Flag = true then begin
                                        VatWhtAMt := PIL."Amount Including VAT" - PIL.Amount;
                                        Clear(VatWhtAmt1);
                                        PRH.Reset();
                                        PRH.SetRange("No.", pil."Receipt No.");
                                        if PRH.FindFirst() then begin
                                            PHRec.Reset();
                                            PHRec.SetRange("No.", PRH."Order No.");
                                            if PHRec.FindFirst() then
                                                VatWhtAmt1 := (VatWhtAMt * PHRec."Prepayment %") / 100;
                                        END;
                                        if (VatWhtAMt <> 0) then begin
                                            VatWhtAMt := Round(((VatWhtAMt - VatWhtAmt1) * 1) / 3, 0.01, '>');
                                        end;
                                        //  if PIL."Document No." = 'PPI/24-25/000290' then
                                        //    Message('%1..%2hllo', VatWhtAmt1, VatWhtAMt);

                                        AMT := (VatWhtAMt);
                                    end;

                                    if flag1 = true then begin
                                        Clear(amtinwht);
                                        PRH.Reset();
                                        PRH.SetRange("No.", PIL."Receipt No.");
                                        if PRH.FindFirst() then begin
                                            PHRec.Reset();
                                            PHRec.SetRange("No.", PRH."Order No.");
                                            if PHRec.FindFirst() then
                                                amtinwht := (PIL."VAT Base Amount" * PHRec."Prepayment %") / 100;
                                        END;
                                        if WHTPostingSetup.Get(PIL."WHT Business Posting Group", PIL."WHT Product Posting Group") then;


                                        if WHTPostingSetup."WHT %" <> 0 then
                                            AMT += ABS(((PIL."VAT Base Amount" - amtinwht) * WHTPostingSetup."WHT %") / 100)
                                        else
                                            AMT += ABS((PIL."VAT Base Amount" - amtinwht));
                                    END;

                                END ELSE begin
                                    if Flag = true then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor";
                                    if flag1 = true then
                                        AMT += (PIL."WHT Amount") / PIH."Currency Factor";
                                end;
                                Encum.Init();
                                Encum.RecordID := PIL.RecordId;
                                Encum."Posting Date" := PIH."Document Date";
                                Encum."Document No." := PIH."No.";
                                encum.encumdate := PiH.encumdate;
                                Encum.No := pil."No.";
                                // Encum.Amount := PIL."Amount Including VAT" - ABS(AMT);
                                Clear(VatWhtAMt);
                                Clear(vatwht);
                                Clear(amtinwht);
                                IF PIH."Currency Code" = 'UGX' then begin
                                    PRH.Reset();
                                    PRH.SetRange("No.", pil."Receipt No.");
                                    if PRH.FindFirst() then begin
                                        PHRec.Reset();
                                        PHRec.SetRange("No.", PRH."Order No.");
                                        if PHRec.FindFirst() then
                                            amtinwht := (pil."Amount Including VAT" * PHRec."Prepayment %") / 100;
                                    END;
                                    if Flag4 = true then begin
                                        //   if PIL."Document No." = 'PPI/24-25/000290' then
                                        //     Message('%1..%2..%3..%4', PIL."Amount Including VAT", ABS(amtinwht), Abs(AMT), updatepostingaccInv(PIL));



                                        Encum.Amount := ABS(PIL."Amount Including VAT" - ABS(amtinwht)) - Abs(AMT) //S.M
                                    end else
                                        if (Flag = true) OR (flag1 = true) then
                                            Encum.Amount := ABS(((PIL."Amount Including VAT" - PIL.Amount) - ABS(amtinwht)) / 3 + PIL."WHT Amount") - Abs(AMT)
                                        else
                                            Encum.Amount := ABS(PIL."Amount Including VAT" - ABS(amtinwht)); //S.M
                                END ELSE begin
                                    if Flag4 = true then begin
                                        Encum.Amount := ABS((PIL."Amount Including VAT") / PIH."Currency Factor") - Abs(AMT);//S.M
                                                                                                                             // message('%1..%2..%3..%4', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor", Abs(AMT));
                                    end
                                    else begin
                                        PRH.Reset();
                                        PRH.SetRange("No.", pil."Receipt No.");
                                        if PRH.FindFirst() then begin
                                            PHRec.Reset();
                                            PHRec.SetRange("No.", PRH."Order No.");
                                            if PHRec.FindFirst() then
                                                amtinwht := ((pil."Amount Including VAT" / PIH."Currency Factor") * PHRec."Prepayment %") / 100;
                                        END;
                                        if (Flag = true) OR (flag1 = true) then begin
                                            Encum.Amount := ABS(((PIL."Amount Including VAT") / PIH."Currency Factor") - ABS(amtinwht)) - ABS((PIL.Amount / PIH."Currency Factor")) / 3 + ABS((PIL."WHT Amount" / PIH."Currency Factor")) - Abs(AMT);
                                            // message('2nd %1..%2..%3..%4..%5', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor", PIL.Amount, PIL."WHT Amount");
                                        end
                                        else
                                            Encum.Amount := ABS(PIL."Amount Including VAT" / PIH."Currency Factor") - ABS(amtinwht); //S.M
                                                                                                                                     // message('%1..%2..%3..%4', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor");
                                    end;
                                end;
                                // Message('%1..%2..%3..%4..%5', PIL."Amount Including VAT", VatWhtAMt, vatwht, Flag, flag1);
                                //   vatwht

                                //    Encum.Amount := PIL."Amount Including VAT" - ABS(AMT);

                                Encum."Dimension Set ID" := PIL."Dimension Set ID";
                                Encum.documenttype := Encum.documenttype::Invoice;
                                Encum.SD9 := PIL."Shortcut dimension 9";
                                Encum.SD10 := PIL."Shortcut dimension 10";

                                Encum."Posting Gl" := updatepostingaccInv(PIL);
                                Encum.Insert();
                            until PIL.Next() = 0;
                    end else begin
                        PIL.Reset();
                        PIL.SetRange("Document No.", PIH."No.");
                        // PIL.SetRange("Receipt No.", '');
                        PIL.SetFilter("No.", '<>%1', '');
                        if PIL.FindFirst() then
                            repeat
                                if PIL."Document No." = 'PPPI/23-24/000010' then
                                    Message('hll');
                                Clear(AMT);
                                IF PIH."Currency Code" = 'UGX' then begin
                                    if Flag = true then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3;
                                    if flag1 = true then
                                        AMT += PIL."WHT Amount";
                                END ELSE begin
                                    if Flag = true then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor";
                                    if flag1 = true then
                                        AMT += (PIL."WHT Amount") / PIH."Currency Factor";
                                end;
                                Encum.Init();
                                Encum.RecordID := PIL.RecordId;
                                Encum."Posting Date" := PIH."Document Date";
                                Encum."Document No." := PIH."No.";
                                encum.encumdate := PiH.encumdate;
                                Encum.No := pil."No.";
                                // Encum.Amount := PIL."Amount Including VAT" - ABS(AMT);
                                Clear(VatWhtAMt);
                                Clear(vatwht);
                                IF PIH."Currency Code" = 'UGX' then begin
                                    if Flag4 = true then
                                        Encum.Amount := ABS(PIL."Amount Including VAT") - Abs(AMT) //S.M
                                    else
                                        if (Flag = true) OR (flag1 = true) then
                                            Encum.Amount := ABS((PIL."Amount Including VAT" - PIL.Amount) / 3 + PIL."WHT Amount") - Abs(AMT)
                                        else
                                            Encum.Amount := ABS(PIL."Amount Including VAT"); //S.M
                                END ELSE begin
                                    if Flag4 = true then begin
                                        Encum.Amount := ABS((PIL."Amount Including VAT") / PIH."Currency Factor") - Abs(AMT);//S.M
                                                                                                                             // message('%1..%2..%3..%4', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor", Abs(AMT));
                                    end
                                    else begin
                                        if (Flag = true) OR (flag1 = true) then begin
                                            Encum.Amount := ABS(((PIL."Amount Including VAT") / PIH."Currency Factor")) - ABS((PIL.Amount / PIH."Currency Factor")) / 3 + ABS((PIL."WHT Amount" / PIH."Currency Factor")) - Abs(AMT);
                                            // message('2nd %1..%2..%3..%4..%5', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor", PIL.Amount, PIL."WHT Amount");
                                        end
                                        else
                                            Encum.Amount := ABS(PIL."Amount Including VAT" / PIH."Currency Factor"); //S.M
                                                                                                                     // message('%1..%2..%3..%4', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor");
                                    end;
                                end;
                                // Message('%1..%2..%3..%4..%5', PIL."Amount Including VAT", VatWhtAMt, vatwht, Flag, flag1);
                                //   vatwht

                                //    Encum.Amount := PIL."Amount Including VAT" - ABS(AMT);

                                Encum."Dimension Set ID" := PIL."Dimension Set ID";
                                Encum.documenttype := Encum.documenttype::Invoice;
                                Encum.SD9 := PIL."Shortcut dimension 9";
                                Encum.SD10 := PIL."Shortcut dimension 10";
                                Encum."Posting Gl" := updatepostingaccInv(PIL);
                                Encum.Insert();
                            until PIL.Next() = 0;
                    END;
                END;
            until PIH.Next() = 0;


        PIH.Reset();
        PIH.SetAutoCalcFields(Closed);
        PIH.SetRange(Closed, false);
        PIH.SetFilter("Prepayment Order No.", '<>%1', '');
        if PIH.FindFirst() then
            repeat
                //S.M
                If PIH."No." IN ['PPI/24-25/000063', 'PPI/24-25/000222', 'PPI/24-25/000219', 'PPI/24-25/000221', 'PPI/24-25/000218'
                , 'PPI/24-25/000244', 'PPI/24-25/000248', 'PPI/24-25/000225', 'PPI/24-25/000224', 'PPI/24-25/000223', 'PPI/24-25/000220', 'PPI/24-25/000226'] then begin
                END ELSE Begin
                    //S.M
                    Clear(WHTAM1);
                    Clear(AMT);
                    Flag := false;
                    flag1 := false;
                    Flag5 := false;
                    Flag6 := false;

                    PL.Reset();
                    PL.SetRange("Document No.", PIH."Prepayment Order No.");
                    PL.SetFilter("No.", '<>%1', '');
                    PL.SetFilter("WHT Business Posting Group", '<>%1', '');
                    if PL.FindFirst() then
                        repeat
                            QTYWHT += PL.Quantity;
                        until PL.Next() = 0;




                    WHTENtyr.Reset();
                    WHTENtyr.SetRange("Document No.", PIH."No.");
                    WHTENtyr.SetRange(Closed, true);
                    if WHTENtyr.FindFirst() then
                        repeat

                            if WHTENtyr."Transaction Type" = WHTENtyr."Transaction Type"::"Vat-WHT" then begin
                                Flag := true;
                                Flag5 := true;
                            END;
                            if WHTENtyr."Transaction Type" = WHTENtyr."Transaction Type"::"WHT entry" then BEgin
                                Flag1 := true;
                                Flag6 := true;
                            END;
                        until WHTENtyr.Next() = 0;

                    Clear(WHTAM1);
                    Flag4 := false;
                    VenLed.Reset();
                    VenLed.SetRange("Document No.", PIH."No.");
                    if VenLed.FindFirst() then begin
                        DtldVendLedgEntry.Reset();
                        ;
                        DtldVendLedgEntry.SetCurrentKey("Vendor Ledger Entry No.", "Entry Type");
                        DtldVendLedgEntry.SetRange("Vendor Ledger Entry No.", VenLed."Entry No.");
                        DtldVendLedgEntry.SetRange("Entry Type", DtldVendLedgEntry."Entry Type"::Application);
                        DtldVendLedgEntry.SetRange(Unapplied, false);

                        ApplicationEntryNo := 0;
                        if DtldVendLedgEntry.Find('-') then
                            repeat
                                if DtldVendLedgEntry."Entry No." > ApplicationEntryNo then
                                    ApplicationEntryNo := DtldVendLedgEntry."Entry No.";
                            until DtldVendLedgEntry.Next() = 0;
                        if ApplicationEntryNo = 0 then
                            Flag4 := true;
                    end;


                    PIL1.Reset();
                    PIL1.SetRange("Document No.", PIH."No.");
                    // PIL.SetRange("Receipt No.", '');
                    PIL1.SetFilter("No.", '<>%1', '');
                    PIL1.SetRange(PIL1."Prepayment Line", false);
                    if PIL1.FindFirst() then begin
                        PIL.Reset();
                        PIL.SetRange("Document No.", PIH."No.");
                        // PIL.SetRange("Receipt No.", '');
                        PIL.SetFilter("No.", '<>%1', '');
                        PIL.SetRange(PIL."Prepayment Line", false);
                        if PIL.FindFirst() then
                            repeat
                                Clear(AMT);
                                Clear(WHTAM1);
                                IF PIH."Currency Code" = 'UGX' then begin
                                    if Flag = false then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3;
                                    if flag1 = false then begin

                                        AMT += PIL."WHT Amount";
                                    END;
                                    Clear(AmouInWht);
                                    Clear(AmouInWht1);
                                    Clear(AmounInPre);
                                    PL.Reset();
                                    PL.SetRange("Document No.", PIH."Prepayment Order No.");
                                    PL.SetFilter("No.", '<>%1', '');
                                    //                       PL.SetFilter("WHT Business Posting Group", '<>%1', '');
                                    PL.SetRange("Line No.", PIL."Line No.");
                                    if PL.FindFirst() then begin
                                        PH.Reset();
                                        if PH.get(PL."Document Type", PL."Document No.") then;
                                        AmouInWht := PL."Amount Including VAT";
                                        AmounInPre := (PL."Amount Including VAT" * PH."Prepayment %") / 100;
                                        AmouInWht1 := ABS(AmouInWht) - ABS(AmounInPre);
                                        // if PIL."Document No." = 'PPPI/23-24/000018' then
                                        //   Message('%1..%2..%3', PIL.postingaccountno, ABS(AmouInWht1), PIL."Line No.");

                                    end;
                                    Clear(VatWhtAMt);
                                    if Flag = true then begin
                                        VatWhtAMt := pil."Amount Including VAT" - pil."VAT Base Amount";
                                        WHTAM1 := Round(((VatWhtAMt) * 1) / 3, 0.01, '>');
                                    END;
                                    if Flag1 = true then begin


                                        WHTAMT1 += Round(((pil."Line Amount") * WHTPostingSetup."WHT %") / 100, 0.01, '>');
                                    END;
                                END ELSE begin
                                    if Flag = true then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor";
                                    if flag1 = true then
                                        AMT += (PIL."WHT Amount") / 2 * PIH."Currency Factor";
                                end;

                                Encum.Init();
                                Encum.RecordID := PIL.RecordId;
                                Encum."Posting Date" := PIH."Document Date";
                                Encum."Document No." := PIH."No.";
                                encum.encumdate := PiH.encumdate;
                                Encum.No := PIL."No.";
                                // Encum.Amount := PIL."Amount Including VAT" - ABS(AMT);
                                Clear(VatWhtAMt);
                                Clear(vatwht);
                                //  if PIL."Document No." = 'PPPI/23-24/000019' then
                                //    Message('%1..%2', AmounInPre, (WHTAM1));

                                IF PIH."Currency Code" = 'UGX' then begin
                                    if Flag4 = true then
                                        Encum.Amount := ABS(AmounInPre) - Abs(WHTAM1) //S.M
                                    else
                                        if (Flag = true) OR (flag1 = true) then
                                            Encum.Amount := ABS((AmounInPre)) - Abs(WHTAM1)
                                        else
                                            Encum.Amount := ABS(AmounInPre); //S.M
                                END ELSE begin
                                    if Flag4 = true then begin
                                        Encum.Amount := ABS((PIL."Amount Including VAT") / PIH."Currency Factor") - Abs(AMT);//S.M
                                                                                                                             // message('%1..%2..%3..%4', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor", Abs(AMT));
                                    end
                                    else begin
                                        if (Flag = true) OR (flag1 = true) then begin
                                            Encum.Amount := ABS(((PIL."Amount Including VAT") / PIH."Currency Factor")) - ABS((PIL.Amount / PIH."Currency Factor")) / 3 + ABS((PIL."WHT Amount" / PIH."Currency Factor")) - Abs(AMT);
                                            // message('2nd %1..%2..%3..%4..%5', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor", PIL.Amount, PIL."WHT Amount");
                                        end
                                        else
                                            Encum.Amount := ABS(PIL."Amount Including VAT" / PIH."Currency Factor"); //S.M
                                                                                                                     // message('%1..%2..%3..%4', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor");
                                    end;
                                end;
                                // Message('%1..%2..%3..%4..%5', PIL."Amount Including VAT", VatWhtAMt, vatwht, Flag, flag1);
                                //   vatwht

                                //    Encum.Amount := PIL."Amount Including VAT" - ABS(AMT);

                                Encum."Dimension Set ID" := PIL."Dimension Set ID";
                                Encum.documenttype := Encum.documenttype::Invoice;
                                Encum.SD9 := PIL."Shortcut dimension 9";
                                Encum.SD10 := PIL."Shortcut dimension 10";
                                Encum."Posting Gl" := PIL.postingaccountno;
                                Encum.Insert();
                            until PIL.Next() = 0;
                    END ELSE BEGIN
                        PIL.Reset();
                        PIL.SetRange("Document No.", PIH."No.");
                        // PIL.SetRange("Receipt No.", '');
                        PIL.SetFilter("No.", '<>%1', '');
                        if PIL.FindFirst() then
                            repeat
                                Clear(AMT);
                                IF PIH."Currency Code" = 'UGX' then begin
                                    if Flag = true then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3;
                                    if flag1 = true then begin

                                        AMT += PIL."WHT Amount" / 2;
                                    END;
                                END ELSE begin
                                    if Flag = true then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor";
                                    if flag1 = true then
                                        AMT += (PIL."WHT Amount") / 2 * PIH."Currency Factor";
                                end;
                                if PIL."Document No." = 'PPPI/23-24/000020' then
                                    Message('%1..%2', PIL.postingaccountno, ABS((PIL."WHT Amount") / PIH."Currency Factor") - Abs(AMT));
                                Encum.Init();
                                Encum.RecordID := PIL.RecordId;
                                Encum."Posting Date" := PIH."Document Date";
                                Encum."Document No." := PIH."No.";
                                encum.encumdate := PiH.encumdate;
                                Encum.No := PIL."No.";
                                // Encum.Amount := PIL."Amount Including VAT" - ABS(AMT);
                                Clear(VatWhtAMt);
                                Clear(vatwht);
                                IF PIH."Currency Code" = 'UGX' then begin
                                    if Flag4 = true then
                                        Encum.Amount := ABS(PIL."Amount Including VAT") - Abs(WHTAM1) //S.M
                                    else
                                        if (Flag = true) OR (flag1 = true) then
                                            Encum.Amount := ABS((PIL."Amount Including VAT")) - Abs(WHTAM1)
                                        else
                                            Encum.Amount := ABS(PIL."Amount Including VAT"); //S.M
                                END ELSE begin
                                    if Flag4 = true then begin
                                        Encum.Amount := ABS((PIL."Amount Including VAT") / PIH."Currency Factor") - Abs(AMT);//S.M
                                                                                                                             // message('%1..%2..%3..%4', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor", Abs(AMT));
                                    end
                                    else begin
                                        if (Flag = true) OR (flag1 = true) then begin
                                            Encum.Amount := ABS(((PIL."Amount Including VAT") / PIH."Currency Factor")) - ABS((PIL.Amount / PIH."Currency Factor")) / 3 + ABS((PIL."WHT Amount" / PIH."Currency Factor")) - Abs(AMT);
                                            // message('2nd %1..%2..%3..%4..%5', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor", PIL.Amount, PIL."WHT Amount");
                                        end
                                        else
                                            Encum.Amount := ABS(PIL."Amount Including VAT" / PIH."Currency Factor"); //S.M
                                                                                                                     // message('%1..%2..%3..%4', pil."Document No.", PIL."Amount Including VAT", PIH."Currency Factor");
                                    end;
                                end;
                                // Message('%1..%2..%3..%4..%5', PIL."Amount Including VAT", VatWhtAMt, vatwht, Flag, flag1);
                                //   vatwht

                                //    Encum.Amount := PIL."Amount Including VAT" - ABS(AMT);

                                Encum."Dimension Set ID" := PIL."Dimension Set ID";
                                Encum.documenttype := Encum.documenttype::Invoice;
                                Encum.SD9 := PIL."Shortcut dimension 9";
                                Encum.SD10 := PIL."Shortcut dimension 10";
                                Encum."Posting Gl" := PIL.postingaccountno;
                                Encum.Insert();
                            until PIL.Next() = 0;
                    END;
                END;

            until PIH.Next() = 0;



        PIH.Reset();
        PIH.SetAutoCalcFields(Closed);
        PIH.SetRange(Closed, true);
        PIH.SetFilter("Prepayment Order No.", '%1', '');
        if PIH.FindFirst() then
            repeat
                //S.M
                If PIH."No." IN ['PPI/24-25/000063', 'PPI/24-25/000222', 'PPI/24-25/000219', 'PPI/24-25/000221', 'PPI/24-25/000218'
                   , 'PPI/24-25/000244', 'PPI/24-25/000248', 'PPI/24-25/000225', 'PPI/24-25/000224', 'PPI/24-25/000223', 'PPI/24-25/000220', 'PPI/24-25/000226'] then begin
                END ELSE Begin
                    //S.M
                    Clear(AMT);
                    Clear(amtinwht);
                    Flag := false;
                    flag1 := false;
                    WHTENtyr.Reset();
                    WHTENtyr.SetRange("Document No.", PIH."No.");
                    WHTENtyr.SetRange(Closed, true);
                    if WHTENtyr.FindFirst() then
                        repeat
                            amtinwht += WHTENtyr.Amount;
                            if WHTENtyr."Transaction Type" = WHTENtyr."Transaction Type"::"Vat-WHT" then
                                Flag := true;

                            if WHTENtyr."Transaction Type" = WHTENtyr."Transaction Type"::"WHT entry" then
                                Flag1 := true;
                        until WHTENtyr.Next() = 0;



                    Clear(SINgWHT);
                    WHTENtyr.Reset();
                    WHTENtyr.SetRange("Document No.", PIH."No.");
                    WHTENtyr.SetFilter(Amount, '<>%1', 0);
                    if WHTENtyr.FindFirst() then
                        SINgWHT := WHTENtyr.Count
                    else
                        SINgWHT := 0;



                    PIL1.Reset();
                    PIL1.SetRange("Document No.", PIH."No.");
                    // PIL.SetRange("Receipt No.", '');
                    PIL1.SetFilter("No.", '<>%1', '');
                    PIL1.SetRange(PIL1."Prepayment Line", true);
                    if PIL1.FindFirst() then begin
                        Clear(LINENo);
                        PIL.Reset();
                        PIL.SetRange("Document No.", PIH."No.");
                        // PIL.SetRange("Receipt No.", '');
                        PIL.SetFilter("No.", '<>%1', '');
                        PIL.SetRange(PIL."Prepayment Line", false);
                        PIL.SetFilter("WHT Business Posting Group", '<>%1', '');
                        PIL.SetRange(PIL."Prepayment Line", false);
                        if PIL.FindFirst() then
                            repeat
                                LINENo += 10000;

                                // if PIH."No." = 'PPI/24-25/000276' then
                                //     message('%1..%2..%3..%4..%5..%6..%7', PIH."No.", PIL."Amount Including VAT", PIH."Currency Factor", PIL.Amount, flag, (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor", flag1);

                                Clear(AMT);
                                IF PIH."Currency Code" = 'UGX' then begin
                                    if Flag = true then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3;
                                    if flag1 = true then
                                        AMT += PIL."WHT Amount";
                                END ELSE begin
                                    if Flag = true then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor";
                                    if flag1 = true then
                                        AMT += PIL."WHT Amount" / PIH."Currency Factor";
                                    ;
                                end;
                                //         if ABS((PIL."Amount Including VAT" - PIL.Amount) / 3 + PIL."WHT Amount") - Abs(AMT) <> 0 then begin

                                if SINgWHT = 0 then begin

                                end else
                                    if SINgWHT = 1 then begin
                                        if (Flag = true) OR (Flag1 = true) then begin
                                        end else begin
                                            Encum.Init();
                                            Encum.RecordID := PIL.RecordId;
                                            Encum."Posting Date" := PIH."Document Date";
                                            Encum."Document No." := PIH."No.";
                                            encum.encumdate := PiH.encumdate;
                                            Encum.No := pil."No.";

                                            IF PIH."Currency Code" = 'UGX' then begin
                                                Clear(VatWhtAMt);
                                                Clear(vatwht);

                                                WHTPostingSetup.Reset();
                                                WHTPostingSetup.SetRange("WHT Business Posting Group", pil."WHT Business Posting Group");
                                                WHTPostingSetup.SetRange("WHT Product Posting Group", pil."WHT Product Posting Group");
                                                if WHTPostingSetup.FindFirst() then begin
                                                    VatWhtAMt := pil."Amount Including VAT" - pil."VAT Base Amount";
                                                    Clear(VatWhtAmt1);
                                                    PRH.Reset();
                                                    PRH.SetRange("No.", pil."Receipt No.");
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
                                                    PRH.SetRange("No.", pil."Receipt No.");
                                                    if PRH.FindFirst() then begin
                                                        PHRec.Reset();
                                                        PHRec.SetRange("No.", PRH."Order No.");
                                                        if PHRec.FindFirst() then
                                                            WhtAmt1 := (pil."Line Amount" * PHRec."Prepayment %") / 100;

                                                    END;

                                                    vatwht := Round(((pil."Line Amount" - ABS(WhtAmt1)) * WHTPostingSetup."WHT %") / 100, 0.01, '>');
                                                    //     Error('%1..%2..%3..%4', purinvline."Receipt No.", (ABS(purinvline."Amount Including VAT") - ABS(VatWhtAMt) - ABS(vatwht)), VatWhtAMt, vatwht);


                                                END;
                                                Clear(amtinwht);
                                                PRH.Reset();
                                                PRH.SetRange("No.", pil."Receipt No.");
                                                if PRH.FindFirst() then begin
                                                    PHRec.Reset();
                                                    PHRec.SetRange("No.", PRH."Order No.");
                                                    if PHRec.FindFirst() then
                                                        amtinwht := (pil."Amount Including VAT" * PHRec."Prepayment %") / 100;

                                                END;
                                                if (Flag = false) and (flag1 = false) then
                                                    Encum.Amount := ABS(VatWhtAMt) + ABS(vatwht)
                                                else if Flag = true then
                                                    Encum.Amount := VatWhtAMt
                                                else
                                                    Encum.Amount := vatwht;
                                            END else begin
                                                PRH.Reset();
                                                PRH.SetRange("No.", pil."Receipt No.");
                                                if PRH.FindFirst() then begin
                                                    PHRec.Reset();
                                                    PHRec.SetRange("No.", PRH."Order No.");
                                                    if PHRec.FindFirst() then
                                                        amtinwht := ((pil."Amount Including VAT" / PIH."Currency Factor") * PHRec."Prepayment %") / 100;
                                                END;
                                                Encum.Amount := abs(amtinwht);
                                            END;
                                            //     if PIH."No." = 'PPI/24-25/000276' then
                                            // message('%1..%2..%3..%4..%5..%6..%7', PIH."No.", PIL."Amount Including VAT", PIH."Currency Factor", PIL.Amount, flag, (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor", flag1);


                                            Encum."Dimension Set ID" := PIL."Dimension Set ID";
                                            Encum.documenttype := Encum.documenttype::Invoice;
                                            Encum.SD9 := PIL."Shortcut dimension 9";
                                            Encum.SD10 := PIL."Shortcut dimension 10";

                                            Encum."Posting Gl" := updatepostingaccInv(PIL);
                                            Encum.Insert();
                                        END;
                                    END ELSE
                                        if (Flag <> true) OR (flag1 <> True) then begin

                                            Encum.Init();
                                            Encum.RecordID := PIL.RecordId;
                                            Encum."Posting Date" := PIH."Document Date";
                                            Encum."Document No." := PIH."No.";
                                            encum.encumdate := PiH.encumdate;
                                            Encum.No := pil."No.";

                                            IF PIH."Currency Code" = 'UGX' then begin
                                                Clear(VatWhtAMt);
                                                Clear(vatwht);

                                                WHTPostingSetup.Reset();
                                                WHTPostingSetup.SetRange("WHT Business Posting Group", pil."WHT Business Posting Group");
                                                WHTPostingSetup.SetRange("WHT Product Posting Group", pil."WHT Product Posting Group");
                                                if WHTPostingSetup.FindFirst() then begin
                                                    VatWhtAMt := pil."Amount Including VAT" - pil."VAT Base Amount";
                                                    Clear(VatWhtAmt1);
                                                    PRH.Reset();
                                                    PRH.SetRange("No.", pil."Receipt No.");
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
                                                    PRH.SetRange("No.", pil."Receipt No.");
                                                    if PRH.FindFirst() then begin
                                                        PHRec.Reset();
                                                        PHRec.SetRange("No.", PRH."Order No.");
                                                        if PHRec.FindFirst() then
                                                            WhtAmt1 := (pil."Line Amount" * PHRec."Prepayment %") / 100;

                                                    END;

                                                    vatwht := Round(((pil."Line Amount" - ABS(WhtAmt1)) * WHTPostingSetup."WHT %") / 100, 0.01, '>');
                                                    //     Error('%1..%2..%3..%4', purinvline."Receipt No.", (ABS(purinvline."Amount Including VAT") - ABS(VatWhtAMt) - ABS(vatwht)), VatWhtAMt, vatwht);


                                                END;
                                                Clear(amtinwht);
                                                PRH.Reset();
                                                PRH.SetRange("No.", pil."Receipt No.");
                                                if PRH.FindFirst() then begin
                                                    PHRec.Reset();
                                                    PHRec.SetRange("No.", PRH."Order No.");
                                                    if PHRec.FindFirst() then
                                                        amtinwht := (pil."Amount Including VAT" * PHRec."Prepayment %") / 100;

                                                END;
                                                if (Flag = false) and (flag1 = false) then
                                                    Encum.Amount := ABS(VatWhtAMt) + ABS(vatwht)
                                                else if Flag = true then
                                                    Encum.Amount := VatWhtAMt
                                                else
                                                    Encum.Amount := vatwht;
                                            END else begin
                                                PRH.Reset();
                                                PRH.SetRange("No.", pil."Receipt No.");
                                                if PRH.FindFirst() then begin
                                                    PHRec.Reset();
                                                    PHRec.SetRange("No.", PRH."Order No.");
                                                    if PHRec.FindFirst() then
                                                        amtinwht := ((pil."Amount Including VAT" / PIH."Currency Factor") * PHRec."Prepayment %") / 100;
                                                END;
                                                Encum.Amount := abs(amtinwht);
                                            END;
                                            //     if PIH."No." = 'PPI/24-25/000276' then
                                            // message('%1..%2..%3..%4..%5..%6..%7', PIH."No.", PIL."Amount Including VAT", PIH."Currency Factor", PIL.Amount, flag, (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor", flag1);


                                            Encum."Dimension Set ID" := PIL."Dimension Set ID";
                                            Encum.documenttype := Encum.documenttype::Invoice;
                                            Encum.SD9 := PIL."Shortcut dimension 9";
                                            Encum.SD10 := PIL."Shortcut dimension 10";

                                            Encum."Posting Gl" := updatepostingaccInv(PIL);
                                            Encum.Insert();
                                        END;
                            until PIL.Next() = 0;
                    end else begin
                        PIL.Reset();
                        PIL.SetRange("Document No.", PIH."No.");
                        // PIL.SetRange("Receipt No.", '');
                        PIL.SetFilter("No.", '<>%1', '');
                        PIL.SetRange(PIL."Prepayment Line", false);
                        PIL.SetFilter("WHT Business Posting Group", '<>%1', '');
                        if PIL.FindFirst() then
                            repeat

                                // if PIH."No." = 'PPI/24-25/000276' then
                                //     message('%1..%2..%3..%4..%5..%6..%7', PIH."No.", PIL."Amount Including VAT", PIH."Currency Factor", PIL.Amount, flag, (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor", flag1);

                                Clear(AMT);
                                IF PIH."Currency Code" = 'UGX' then begin
                                    if Flag = true then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3;
                                    if flag1 = true then
                                        AMT += PIL."WHT Amount";
                                END ELSE begin
                                    if Flag = true then
                                        AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor";
                                    if flag1 = true then
                                        AMT += PIL."WHT Amount" / PIH."Currency Factor";
                                    ;
                                end;
                                //         if ABS((PIL."Amount Including VAT" - PIL.Amount) / 3 + PIL."WHT Amount") - Abs(AMT) <> 0 then begin
                                if ABS(((PIL."Amount Including VAT") / PIH."Currency Factor" - (PIL.Amount) / PIH."Currency Factor") / 3 + (PIL."WHT Amount") / PIH."Currency Factor") - Abs(AMT) <> 0 then begin

                                    Encum.Init();
                                    Encum.RecordID := PIL.RecordId;
                                    Encum."Posting Date" := PIH."Document Date";
                                    Encum."Document No." := PIH."No.";
                                    encum.encumdate := PiH.encumdate;
                                    Encum.No := pil."No.";
                                    IF PIH."Currency Code" = 'UGX' then begin
                                        Encum.Amount := ABS((PIL."Amount Including VAT" - PIL.Amount) / 3 + PIL."WHT Amount") - Abs(AMT);
                                    END else
                                        Encum.Amount := ABS(((PIL."Amount Including VAT") / PIH."Currency Factor" - (PIL.Amount) / PIH."Currency Factor") / 3 + (PIL."WHT Amount") / PIH."Currency Factor") - Abs(AMT);
                                    //     if PIH."No." = 'PPI/24-25/000276' then
                                    // message('%1..%2..%3..%4..%5..%6..%7', PIH."No.", PIL."Amount Including VAT", PIH."Currency Factor", PIL.Amount, flag, (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor", flag1);


                                    Encum."Dimension Set ID" := PIL."Dimension Set ID";
                                    Encum.documenttype := Encum.documenttype::Invoice;
                                    Encum.SD9 := PIL."Shortcut dimension 9";
                                    Encum.SD10 := PIL."Shortcut dimension 10";

                                    Encum."Posting Gl" := updatepostingaccInv(PIL);
                                    Encum.Insert();
                                END;
                            until PIL.Next() = 0;
                    END;
                END;
            until PIH.Next() = 0;


        //Prepay
        PIH.Reset();
        PIH.SetAutoCalcFields(Closed);
        PIH.SetRange(Closed, true);
        PIH.SetFilter("Prepayment Order No.", '<>%1', '');
        if PIH.FindFirst() then
            repeat
                //S.M
                If PIH."No." IN ['PPI/24-25/000063', 'PPI/24-25/000222', 'PPI/24-25/000219', 'PPI/24-25/000221', 'PPI/24-25/000218'
                   , 'PPI/24-25/000244', 'PPI/24-25/000248', 'PPI/24-25/000225', 'PPI/24-25/000224', 'PPI/24-25/000223', 'PPI/24-25/000220', 'PPI/24-25/000226'] then begin
                END ELSE Begin
                    Clear(QTYWHT);
                    PL.Reset();
                    PL.SetRange("Document No.", PIH."Prepayment Order No.");
                    PL.SetFilter("No.", '<>%1', '');
                    PL.SetFilter("WHT Business Posting Group", '<>%1', '');
                    if PL.FindFirst() then
                        repeat
                            QTYWHT += PL.Quantity;
                        until PL.Next() = 0;

                    //S.M
                    Clear(AMT);
                    Clear(WHTAM1);
                    Flag := false;
                    flag1 := false;
                    Flag5 := false;
                    Flag6 := false;
                    WHTENtyr.Reset();
                    WHTENtyr.SetRange("Document No.", PIH."No.");
                    WHTENtyr.SetRange(Closed, true);
                    if WHTENtyr.FindFirst() then
                        repeat
                            if WHTENtyr."Transaction Type" = WHTENtyr."Transaction Type"::"Vat-WHT" then begin
                                Flag := true;
                                Flag5 := true;
                                //   WHTAM1 += ABS(WHTENtyr.Amount) / QTYWHT;
                            END;
                            if WHTENtyr."Transaction Type" = WHTENtyr."Transaction Type"::"WHT entry" then BEgin
                                Flag1 := true;
                                Flag6 := true;
                                // WHTAM1 += ABS(WHTENtyr.Amount) / QTYWHT;
                            END;
                        until WHTENtyr.Next() = 0;
                    // Mark

                end;
                if (Flag = false) AND (Flag1 = false) then begin
                    Clear(WHTAM1);
                    WHTENtyr.Reset();
                    WHTENtyr.SetRange("Document No.", PIH."No.");
                    WHTENtyr.SetRange(Closed, false);
                    if WHTENtyr.FindFirst() then
                        repeat

                            if WHTENtyr."Transaction Type" = WHTENtyr."Transaction Type"::"Vat-WHT" then begin
                                Flag5 := true;


                            END;
                            if WHTENtyr."Transaction Type" = WHTENtyr."Transaction Type"::"WHT entry" then BEgin
                                Flag6 := true;

                            END;
                        until WHTENtyr.Next() = 0;
                end;

                Clear(SINgWHT);
                WHTENtyr.Reset();
                WHTENtyr.SetRange("Document No.", PIH."No.");
                WHTENtyr.SetFilter(Amount, '<>%1', 0);
                if WHTENtyr.FindFirst() then
                    SINgWHT := WHTENtyr.Count
                else
                    SINgWHT := 0;


                PIL.Reset();
                PIL.SetRange("Document No.", PIH."No.");
                PIL.SetFilter("No.", '<>%1', '');
                PIL.SetFilter("WHT Business Posting Group", '<>%1', '');
                if PIL.FindFirst() then
                    repeat


                        Clear(AMT);
                        Clear(WHTAM1);
                        IF PIH."Currency Code" = 'UGX' then begin
                            if Flag = true then
                                AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3;
                            if flag1 = true then
                                AMT += PIL."WHT Amount" / 2;


                            Clear(VatWhtAMt);
                            WHTAM1 := 0;

                            if Flag5 = true then begin
                                VatWhtAMt := PIL."Amount Including VAT" - pil."VAT Base Amount";
                                WHTAM1 := Round(((VatWhtAMt) * 1) / 3, 0.01, '>');
                                // if PIH."No." = 'PPPI/23-24/000022' then begin
                                //     Message('%1..%2..%3..%4..%5He', WHTAM1, Flag5, Flag6, PIL."Line Amount", WHTPostingSetup."WHT %");
                                //   EN//D;
                            END;

                            if Flag6 = true then begin
                                if WHTPostingSetup.Get(PIL."WHT Business Posting Group", PIL."WHT Product Posting Group") then;
                                if WHTPostingSetup."WHT %" <> 0 then
                                    WHTAM1 += Round(((PIL."Line Amount") * WHTPostingSetup."WHT %") / 100, 0.01, '>')
                                else
                                    WHTAM1 += Round((PIL."Line Amount"), 0.01, '>');
                                if PIH."No." = 'PPPI/23-24/000024' then begin
                                    Message('%1..%2..%3..%4..%5', WHTAM1, Flag5, Flag6, PIL."Line Amount", WHTPostingSetup."WHT %");
                                END;
                            END;

                        END ELSE begin
                            if Flag = true then
                                AMT := (PIL."Amount Including VAT" - PIL.Amount) / 3 * PIH."Currency Factor";
                            if flag1 = true then
                                AMT += PIL."WHT Amount" / 2 * PIH."Currency Factor";
                            ;
                        end;
                        if SINgWHT = 0 then begin

                        end else
                            if SINgWHT = 1 then begin
                                if (Flag = true) OR (Flag1 = true) then begin
                                end else begin
                                    Encum.Init();
                                    Encum.RecordID := PIL.RecordId;
                                    Encum."Posting Date" := PIH."Document Date";
                                    Encum."Document No." := PIH."No.";
                                    encum.encumdate := PiH.encumdate;
                                    Encum.No := pil."No.";

                                    IF PIH."Currency Code" = 'UGX' then begin
                                        Encum.Amount := Abs(WHTAM1);
                                    END else
                                        Encum.Amount := Abs(WHTAM1);

                                    Encum."Dimension Set ID" := PIL."Dimension Set ID";
                                    Encum.documenttype := Encum.documenttype::Invoice;
                                    Encum.SD9 := PIL."Shortcut dimension 9";
                                    Encum.SD10 := PIL."Shortcut dimension 10";

                                    Encum."Posting Gl" := PIL.postingaccountno;
                                    Encum.Insert();
                                end;
                            end else begin
                                if (Flag <> true) OR (Flag1 <> true) then begin
                                    Encum.Init();
                                    Encum.RecordID := PIL.RecordId;
                                    Encum."Posting Date" := PIH."Document Date";
                                    Encum."Document No." := PIH."No.";
                                    encum.encumdate := PiH.encumdate;
                                    Encum.No := pil."No.";

                                    IF PIH."Currency Code" = 'UGX' then begin
                                        Encum.Amount := Abs(WHTAM1);
                                    END else
                                        Encum.Amount := Abs(WHTAM1);

                                    Encum."Dimension Set ID" := PIL."Dimension Set ID";
                                    Encum.documenttype := Encum.documenttype::Invoice;
                                    Encum.SD9 := PIL."Shortcut dimension 9";
                                    Encum.SD10 := PIL."Shortcut dimension 10";

                                    Encum."Posting Gl" := PIL.postingaccountno;
                                    Encum.Insert();
                                END;
                            END;

                    until PIL.Next() = 0;
            //     END;
            until PIH.Next() = 0;
    end;
    //Prepay

    procedure updatepostingacc(Rec: Record "Purchase Line"): Code[20]
    var
        itemrec: Record item;
        invepostset: Record "General Posting Setup";
        farec: Record "FA Depreciation Book";
        fapostset: Record "FA Posting Group";
    begin
        if rec.Type = rec.Type::Item then begin
            if itemrec.get(rec."No.") then
                if invepostset.get(Rec."Gen. Bus. Posting Group", Rec."Gen. Prod. Posting Group") then
                    exit(invepostset."Purch. Account");
        end else if rec.type = rec.type::"G/L Account" then
                Exit(rec."No.")
        else
            if rec.Type = rec.Type::"Fixed Asset" then begin
                farec.setrange("FA No.", rec."No.");
                if farec.FindFirst() then begin
                    fapostset.SetRange(Code, FARec."FA Posting Group");
                    if fapostset.FindFirst() then
                        Exit(fapostset."Acquisition Cost Account");
                end;
            end;
    end;

    procedure updatepostingaccInv(Rec: Record "Purch. Inv. Line"): Code[20]
    var
        itemrec: Record item;
        invepostset: Record "General Posting Setup";
        farec: Record "FA Depreciation Book";
        fapostset: Record "FA Posting Group";
    begin
        if rec.Type = rec.Type::Item then begin
            if itemrec.get(rec."No.") then
                if invepostset.get(Rec."Gen. Bus. Posting Group", Rec."Gen. Prod. Posting Group") then
                    exit(invepostset."Purch. Account");
        end else if rec.type = rec.type::"G/L Account" then
                Exit(rec."No.")
        else
            if rec.Type = rec.Type::"Fixed Asset" then begin
                farec.setrange("FA No.", rec."No.");
                if farec.FindFirst() then begin
                    fapostset.SetRange(Code, FARec."FA Posting Group");
                    if fapostset.FindFirst() then
                        Exit(fapostset."Acquisition Cost Account");
                end;
            end;
    end;

}

report 50036 "Change Unit Of Measure"
{
    ApplicationArea = All;
    Caption = 'Change Unit Of Measure';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    dataset
    {
        dataitem(Item; Item)
        {
            trigger OnPreDataItem()
            begin
                SetRange("No.", itmRec);
            end;

            trigger OnAfterGetRecord()
            var
                ileRec: Record "Item Ledger Entry";
                purline: Record "Purchase Line";
                purinvline: Record "Purch. Inv. Line";
                purrcptline: Record "Purch. Rcpt. Line";
                reqline: Record "Requisition Line";
                areqline: Record "Archieve Req_Line";
                uomRec: Record "Unit of Measure";
            begin
                uomRec.get(uom);
                //item ledger entry
                ileRec.Reset();
                ileRec.SetRange("Item No.", itmRec);
                if ileRec.FindFirst() then
                    repeat
                        ileRec."Unit of Measure Code" := uom;
                        ileRec.Modify();
                    until ileRec.Next() = 0;
                //purchase line
                purline.Reset();
                purline.SetRange(Type, purline.Type::Item);
                purline.SetRange("No.", itmRec);
                if purline.FindFirst() then
                    repeat
                        purline."Unit of Measure Code" := uom;
                        purline."Unit of Measure" := uomRec.Description;
                        purline.Modify();
                    until purline.Next() = 0;
                //purchase invoice lines
                purinvline.Reset();
                purinvline.SetRange(Type, purinvline.Type::Item);
                purinvline.SetRange("No.", itmRec);
                if purinvline.FindFirst() then
                    repeat
                        purinvline."Unit of Measure Code" := uom;
                        purinvline."Unit of Measure" := uomRec.Description;
                        purinvline.Modify();
                    until purinvline.Next() = 0;

                purrcptline.Reset();
                purrcptline.SetRange(Type, purrcptline.Type::Item);
                purrcptline.SetRange("No.", itmRec);
                if purrcptline.FindFirst() then
                    repeat
                        purrcptline."Unit of Measure Code" := uom;
                        purrcptline."Unit of Measure" := uomRec.Description;
                        purrcptline.Modify();
                    until purrcptline.Next() = 0;
                //requisitions
                reqline.Reset();
                reqline.SetRange("No.", itmRec);
                if reqline.FindFirst() then
                    repeat
                        reqline."Unit of Measure Code" := uom;
                        reqline.Modify();
                    until reqline.Next() = 0;
                //archived requistion
                areqline.Reset();
                areqline.SetRange("No.", itmRec);
                if areqline.FindFirst() then
                    repeat
                        areqline."Unit of Measure Code" := uom;
                        areqline.Modify();
                    until areqline.Next() = 0;
                //item
                Item."Base Unit of Measure" := uom;
                Item.Modify();
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(itmRec; itmRec)
                    {
                        Caption = 'Item No.';
                        TableRelation = Item;
                        NotBlank = true;
                        ApplicationArea = all;
                    }
                    field(uom; uom)
                    {
                        Caption = 'Unit Of Measure';
                        TableRelation = "Unit of Measure";
                        NotBlank = true;
                        ApplicationArea = all;
                    }
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
        itmRec, uom : code[20];
}

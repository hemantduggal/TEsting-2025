report 50053 UpdateDimensionSet
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(BudgetQuater; BudgetQuater)
        {
            RequestFilterFields = "Entry No.", BudgetName, glacc;

            trigger OnAfterGetRecord()
            begin
                BudgetQuater.DimSetId := dimensionsetentry;
                BudgetQuater.sd1 := programcode;
                BudgetQuater.Modify();
            end;
        }
    }
    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {

                    field(Programcode; programcode)
                    {
                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1), Blocked = filter(false));

                    }
                    field(dimensionsetentry; dimensionsetentry)
                    {
                        ApplicationArea = all;
                        TableRelation = "Dimension Set Entry";
                    }

                }
            }
        }



    }

    var
        dimensionsetentry: Integer;


    //     dataset
    //     {
    //         dataitem("Purch. Inv. Line"; "Purch. Inv. Line")
    //         {
    //             RequestFilterFields = "Dimension Set ID", "Line No.", "Document No.";
    //             trigger OnAfterGetRecord()
    //             var
    //                 dimensionsetentry: Record "Dimension Set Entry";
    //             begin
    //                 "Purch. Inv. Line"."Dimension Set ID" := dim;
    //                 if sd9 <> '' then
    //                     "Purch. Inv. Line"."Shortcut dimension 9" := sd9;
    //                 if sd10 <> '' then
    //                     "Purch. Inv. Line"."Shortcut dimension 10" := sd10;
    //                 "Purch. Inv. Line".Modify();

    //             end;
    //         }
    //     }

    //     requestpage
    //     {
    //         AboutTitle = 'Teaching tip title';
    //         AboutText = 'Teaching tip content';
    //         layout
    //         {
    //             area(Content)
    //             {
    //                 group(GroupName)
    //                 {
    //                     field(dim; dim)
    //                     {
    //                         TableRelation = "Dimension Set Entry";
    //                         ApplicationArea = all;

    //                         trigger OnLookup(var Text: Text): Boolean
    //                         begin

    //                         end;

    //                     }
    //                     field(sd9; sd9)
    //                     {
    //                         ApplicationArea = all;
    //                     }
    //                     field(sd10; sd10)
    //                     {
    //                         ApplicationArea = all;
    //                     }
    //                 }
    //             }
    //         }

    //         actions
    //         {
    //             area(processing)
    //             {
    //                 action(LayoutName)
    //                 {

    //                 }
    //             }
    //         }
    //     }



    var
        //         myInt: Integer;
        //         dim: Integer;
        programcode: code[20];
    //         sd10: code[20];
}
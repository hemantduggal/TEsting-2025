pageextension 50124 "Project Card" extends "Job Card"
{
    Caption = 'Project Card';
    layout
    {
        // modify("Sell-to Customer No.")
        // {
        //     Visible = false;
        // }
        // modify("Sell-to Customer Name")
        // {
        //     Visible = false;
        // }
        modify("Invoice and Shipping")//Vishal 05082025
        {
            Visible = false;
        }
        modify("WIP and Recognition")
        {
            Visible = false;
        }
        addafter(Description)
        {
            field("Vendor Code"; Rec."Vendor Code")
            {
                ApplicationArea = all;
            }
            field("Vendor Description"; Rec."Vendor Description")
            {
                ApplicationArea = all;
            }

        }
        addafter("Project Manager")
        {
            field("Prepared By"; Rec."Prepared By")
            {
                ApplicationArea = all;
            }
            field("Approved By"; Rec."Approved By")
            {
                ApplicationArea = all;
            }
            field("Project Type"; Rec."Project Type")
            {
                ApplicationArea = all;
            }
            field("Prepared(Month)"; Rec."Prepared(Month)")
            {
                ApplicationArea = all;
                trigger OnLookup(var Text: Text): Boolean
                var
                    dim2: Record "Accounting Period";
                    pg: page "Accounting Periods";
                    d: Date;
                begin
                    dim2.Reset();
                    pg.SETTABLEVIEW(dim2);
                    pg.LOOKUPMODE(TRUE);
                    if (pg.RunModal() = Action::LookupOK) then begin
                        pg.GetRecord(dim2);
                        pg.SetSelectionFilter(dim2);
                        if dim2.FindFirst() then begin
                            d := dim2."Starting Date";
                            rec."Prepared(Month)" := Date2DMY(d, 2);

                        end;
                        // rec."Prepared(Month)" := dim2."Starting Date";
                    end;

                end;
            }
            field("Prepared(Year)"; Rec."Prepared(Year)")
            {
                ApplicationArea = all;
                trigger OnLookup(var Text: Text): Boolean
                var
                    dim2: Record "Accounting Period";
                    pg: page "Accounting Periods";
                    d: Date;
                begin
                    dim2.Reset();
                    pg.SETTABLEVIEW(dim2);
                    pg.LOOKUPMODE(TRUE);
                    if (pg.RunModal() = Action::LookupOK) then begin
                        pg.GetRecord(dim2);
                        pg.SetSelectionFilter(dim2);
                        if dim2.FindFirst() then begin
                            d := dim2."Starting Date";
                            rec."Prepared(year)" := Date2DMY(d, 3);

                        end;
                        // rec."Prepared(Month)" := dim2."Starting Date";
                    end;

                end;
            }
            field("Donor (if applicable)"; Rec."Donor (if applicable)")
            {
                ApplicationArea = all;
            }
            field("Project Concept No."; Rec."Project Concept No.")
            {
                ApplicationArea = all;

            }
            // field("Currency Codes"; Rec."Currency Codes")
            // {
            //     ApplicationArea = all;
            // }
            field("Related Project Code"; Rec."Related Project Code")
            {
                ApplicationArea = all;
            }
            // field(NStatus; Rec.NStatus)
            // {
            //     ApplicationArea = all;
            //     Caption = 'Status';
            // }
            field("Converted to Project Code"; Rec."Converted to Project Code")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }


        // addbefore(JobTaskLines)
        // {
        //     part("project Budget"; "Project Budget Subform")
        //     {
        //         ApplicationArea = Jobs;
        //         SubPageLink = "Job No" = field("No.");
        //         // SubPageView = SORTING("Job No.")
        //         //   ORDER(Ascending);s
        //         UpdatePropagation = Both;
        //     }
        // }
        addafter(general)
        {
            group("Tasks and Milestones")
            {
                field("Preparatory work"; Rec."Preparatory work")
                {
                    ApplicationArea = all;
                }
                field("Project Performance tracker"; Rec."Project Performance tracker")
                {
                    ApplicationArea = all;
                }
                // field("Risks/ Issues"; Rec."Risks/ Issues")
                // {
                //     ApplicationArea = all;
                //     LookupPageId = 50103;
                //     // trigger OnDrillDown()
                //     // begin
                //     // page.Run(page::"RIsk/Issues", rec);
                //     // end;
                // }
                field(" Project review schedules"; Rec." Project review schedules")
                {
                    ApplicationArea = all;
                }
                field("Project plan"; Rec."Project plan")
                {
                    ApplicationArea = all;
                }
            }
            group("Project Title")

            {
                field("Trust Fund Code"; Rec."Trust Fund Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trust Fund Code field.', Comment = '%';
                }
                field("Total Project Budget"; Rec."Total Project Budget")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Project Budget field.', Comment = '%';
                }
                field("Funds allocated to Department/Office"; Rec."Funds allocated to Department/Office")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Funds allocated to Department/Office field.', Comment = '%';
                }
                field("Sub-project number and title (if applicable)"; Rec."Sub-project number and title (if applicable)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sub-project number and title (if applicable) field.', Comment = '%';
                }
                field("Implementation period"; Rec."Implementation period")
                {
                    ApplicationArea = All;

                    ToolTip = 'Specifies the value of the Implementation period field.', Comment = '%';
                }
                field("Region/Country"; Rec."Region/Country")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Region/Country field.', Comment = '%';
                }
                field("Donor(s)"; Rec."Donor(s)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Donor(s) field.', Comment = '%';
                }
            }
        }
        addafter(General)
        {

            group("General information")
            {
                field("Contributes to  OAG Strategic Goal"; Rec."Contributes to  OAG Strategic Goal")
                {
                    ApplicationArea = all;
                }
                field("Lead Department"; Rec."Lead Department")
                {
                    ApplicationArea = all;
                }
                field("Other concerned Department(s)"; Rec."Other concerned Department(s)")
                {
                    ApplicationArea = all;
                }
                field("Project Manager - if already identified"; Rec."Project Manager - if already identified")
                {
                    ApplicationArea = all;
                }
                field("Project Executive - if already identified"; Rec."Project Executive - if already identified")
                {
                    ApplicationArea = all;
                }
            }


        }
        addafter("General information")
        {
            // group("Project life cycles")
            // {
            //     repeater("Project life cycle")
            //     {
            //         Caption = 'Project life cycle';
            //         field("Project No."; Rec."Project No")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field(Descriptions; Rec."Project Description")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field("Project Identification"; Rec."Project Identification")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field("Project Preparation"; Rec."Project Preparation")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field("Project Implementation"; Rec."Project Implementation")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field("Project Completion"; Rec."Project Completion")
            //         {
            //             ApplicationArea = all;
            //         }
            //     }

            // }



            part("Project Lifecycle"; "Project Lifecycle")
            {
                // Editable = rec."Converted to Project Code" = false;
                ApplicationArea = Jobs;
                SubPageLink = "Document No" = field("No.");
                // SubPageView = SORTING("Job No.")
                //   ORDER(Ascending);s

                UpdatePropagation = Both;
            }
        }
    }
    actions
    {

        addafter("Copy Job Tasks &from...")
        {
            action("Risk/issues")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    Risk: Record "Risk/issues";
                    RiskIss: page "RIsk/Issues";
                begin
                    Risk.Reset();
                    Risk.SetRange("Document No", Rec."Project No");
                    RiskIss.SetTableView(risk);
                    RiskIss.Run();
                end;
            }
            //     //         action("Print Report")
            //     //         {
            //     //             ApplicationArea = all;
            //     //             Promoted = true;
            //     //             PromotedCategory = Process;
            //     //             PromotedIsBig = true;
            //     //             trigger OnAction()
            //     //             var
            //     //             begin

            //     //             end;

            //     //         }
            //     //         action("Send For Approval")
            //     //         {
            //     //             ApplicationArea = all;
            //     //             Promoted = true;
            //     //             PromotedCategory = Process;
            //     //             PromotedIsBig = true;
            //     //             trigger OnAction()
            //     //             var
            //     //                 pm: record "PM Stakeholders lookup";
            //     //             begin
            //     //                 pm.Reset();
            //     //                 pm.SetRange("Document No", Rec."No.");
            //     //                 if pm.FindFirst() then begin
            //     //                     repeat
            //     //                         pm.TestField("Responsibility Users");
            //     //                     until pm.Next() = 0;
            //     //                 end;

            //     //             end;

            //     //         }
            //     //         action("Cancel Approval Request")
            //     //         {
            //     //             ApplicationArea = all;
            //     //             Promoted = true;
            //     //             PromotedCategory = Process;
            //     //             PromotedIsBig = true;
            //     //             trigger OnAction()
            //     //             var
            //     //             begin

            //     //             end;

            //     //         }
            //     //         action("Convert to Project")
            //     //         {
            //     //             ApplicationArea = all;
            //     //             Promoted = true;
            //     //             PromotedCategory = Process;
            //     //             PromotedIsBig = true;
            //     //             trigger OnAction()
            //     //             var
            //     //             begin

            //     //             end;

            //     //         }
            //     //         action("Implementation Entitied Master")
            //     //         {
            //     //             ApplicationArea = all;
            //     //             Promoted = true;
            //     //             PromotedCategory = Process;
            //     //             PromotedIsBig = true;
            //     //             // RunObject = page 50090;
            //     //         }
            action("Stakeholders")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                // RunObject = page 50090;
                trigger OnAction()
                var
                    Pm: record "PM Stakeholders lookup";
                    Pm1: record "PM Stakeholders";
                    pm2: Record "PM Stakeholders lookup";
                    lineno: Integer;
                begin
                    pm.Reset();
                    pm.SetRange("Document No", Rec."No.");
                    if pm.FindFirst() then begin
                        page.Run(page::"Pm Stakeholders Lookup", pm);
                    end else begin
                        Pm1.Reset();
                        pm1.SetRange("Document No", '');
                        if Pm1.FindFirst() then
                            repeat
                                lineno += 10000;
                                pm2.Init();
                                pm2.TransferFields(pm1);
                                pm2."Document No" := Rec."No.";
                                pm2."line No" := lineno;
                                pm2.Insert();
                            until pm1.Next() = 0;
                        //open page
                        pm2.Reset();
                        pm2.SetRange("Document No", rec."No.");
                        if pm2.FindFirst() then begin
                            page.Run(page::"Pm Stakeholders Lookup", pm2);
                        end;

                    end;
                end;

            }
        }
    }

}

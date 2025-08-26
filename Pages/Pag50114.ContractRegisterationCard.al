page 50114 "Contract Registration card"
{

    PageType = Card;
    SourceTable = "Contract Registration";


    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = rec."Converted to Contract Code" = false;
                Caption = 'General';

                field("Contract Code"; Rec."Contract Code")
                {
                    ApplicationArea = all;
                }
                field("Contract Name"; Rec."Contract Name")
                {
                    ApplicationArea = all;
                }
                field("Reference Number"; Rec."Reference Number")
                {
                    ApplicationArea = all;
                }
                field(Value; Rec.Value)
                {
                    ApplicationArea = all;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = all;
                }
                field(Deliverables; Rec.Deliverables)

                {
                    ApplicationArea = all;
                }
                field(Milestones; Rec.Milestones)
                {
                    ApplicationArea = all;
                }
                field("Associated Tasks"; Rec."Associated Tasks")
                {
                    ApplicationArea = all;
                }
                field("Contract No"; Rec."Contract Code")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        rec."Prepared By" := UserId;
                    end;
                }

                field("Prepared By"; Rec."Prepared By")
                {
                    ApplicationArea = all;
                }
                field("Approved By"; Rec."Approved By")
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
                // field("Contract Concept No."; Rec."Contract Concept No.")
                // {
                //     ApplicationArea = all;

                // }
                field("Currency Codes"; Rec."Currency Codes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Currency Code field.', Comment = '%';
                }
                field("Related Contract Code"; Rec."Related Contract Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Related Contract Code field.', Comment = '%';
                }
                field("Converted to Contract Code"; Rec."Converted to Contract Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Converted to Contract Code field.', Comment = '%';
                    Editable = false;
                }
                field("Contract Identification"; Rec."Contract Identification")
                {
                    ApplicationArea = all;
                }
                field("Contract Preparation"; Rec."Contract Preparation")
                {
                    ApplicationArea = all;
                }
                field("Contract Implementation"; Rec."Contract Implementation")
                {
                    ApplicationArea = all;
                }
                field("Contract Completion"; Rec."Contract Completion")
                {
                    ApplicationArea = all;
                }
                field("Contract Justification"; Rec."Contract Justification")
                {
                    ApplicationArea = all;
                }
                field("Contract Arrangement"; Rec."Contract Arrangement")
                {
                    ApplicationArea = all;
                }
                field("Sustainability Mechanisms"; Rec."Sustainability Mechanisms")
                {
                    ApplicationArea = all;
                }
                field("Recruitment Requirements"; Rec."Recruitment Requirements")
                {
                    ApplicationArea = all;
                    Width = 50;
                    MultiLine = true;
                }
                field("Procurement Requirements"; Rec."Procurement Requirements")
                {
                    ApplicationArea = all;
                    Width = 50;
                    MultiLine = true;
                }
            }
            group("General information")
            {
                Editable = rec."Converted to Contract Code" = false;
                field("Contributes to  OAG Strategic Goal"; Rec."Contributes to  OAG Strategic Goal")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contributes to  OAG Strategic Goal field.', Comment = '%';
                }
                field("Lead Department"; Rec."Lead Department")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Lead Department field.', Comment = '%';
                }
                field("Other concerned Department(s)"; Rec."Other concerned Department(s)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Other concerned Department(s) field.', Comment = '%';
                }
                field("Contract Manager - if already identified"; Rec."Contract Manager - if already identified")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract Manager - if already identified field.', Comment = '%';
                }
                field("Contract Executive - if already identified"; Rec."Contract Executive - if already identified")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract Executive - if already identified field.', Comment = '%';
                }
                field("Vendor Code"; Rec."Vendor Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Code field.', Comment = '%';
                }
                field("Vendor Description"; Rec."Vendor Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Description field.', Comment = '%';
                }
            }
            group("Contract Title")

            {
                Editable = rec."Converted to Contract Code" = false;
                field("Trust Fund Code"; Rec."Trust Fund Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trust Fund Code field.', Comment = '%';
                }
                field("Total Contract Budget"; Rec."Total Contract Budget")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Contract Budget field.', Comment = '%';
                }
                field("Funds allocated to Department/Office"; Rec."Funds allocated to Department/Office")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Funds allocated to Department/Office field.', Comment = '%';
                }
                field("Sub-Contract number and title (if applicable)"; Rec."Sub-Contract number and title (if applicable)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sub-Contract number and title (if applicable) field.', Comment = '%';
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


            // group("Contract life cycles")
            // {
            //     repeater("Contract life cycle")
            //     {
            //         Caption = 'Contract life cycle';
            //         field("Contract No."; Rec."Contract No")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field(Descriptions; Rec."Contract Description")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field("Contract Identification"; Rec."Contract Identification")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field("Contract Preparation"; Rec."Contract Preparation")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field("Contract Implementation"; Rec."Contract Implementation")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field("Contract Completion"; Rec."Contract Completion")
            //         {
            //             ApplicationArea = all;
            //         }
            //     }
            // }

            part("Contract Budget"; "Contract Budget Subform")
            {
                Editable = rec."Converted to Contract Code" = false;
                ApplicationArea = Jobs;
                SubPageLink = "Job No" = field("Contract Code");
                // SubPageView = SORTING("Job No.")
                //   ORDER(Ascending);s
                UpdatePropagation = Both;
            }

            part("COntract Lifecycle"; "Contract Lifecycle")
            {
                Editable = rec."Converted to Contract Code" = false;
                ApplicationArea = Jobs;
                SubPageLink = "Document No" = field("Contract Code");
                // SubPageView = SORTING("Job No.")
                //   ORDER(Ascending);s
                UpdatePropagation = Both;
            }

            // part("Attached Documents Reversal"; "Document Attachment Factbox")
            // {
            //     ApplicationArea = all;
            //     SubPageLink = "Table ID" = const(17), "No." = field("Document No.");
            // }
        }
        area(factboxes)
        {
            part(AttachedDocuments; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(50062),
                              "No." = field("Contract Code");

            }
        }



    }
    actions
    {
        area(Creation)
        {

            action("Print Report")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                begin

                end;

            }
            action("Send For Approval")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Enabled = rec.status = rec.Status::Open;
                trigger OnAction()
                var
                    pm: record "PM Stakeholders lookup";
                    ApprovalsMgmt: Codeunit "Approval Management Custom";
                begin
                    rec.TestField("Vendor Code");
                    rec.TestField("Prepared(Month)");
                    rec.TestField("Prepared(Year)");
                    rec.TestField("Lead Department");
                    rec.TestField("Other concerned Department(s)");
                    // pm.Reset();
                    // pm.SetRange("Document No", Rec."Contract No");
                    // if pm.FindFirst() then begin
                    //     repeat
                    //         pm.TestField("Responsibility Users");
                    //     until pm.Next() = 0;
                    // end;
                    // if ApprovalsMgmt.CheckPMApprovalsWorkflowEnabled(Rec) then begin
                    //     ApprovalsMgmt.OnSendPMForApproval(Rec);

                    //     Message('Approval request sent');

                    // end;

                end;

            }
            action("Cancel Approval Request")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Enabled = rec.status <> rec.Status::Approved;
                trigger OnAction()

                var
                    ApprovalsMgmt: Codeunit "Approval Management Custom";//"Approvals Mgmt.";
                    recotoapp: Record "Approval Entry";
                // batch: record "Gen. Journal Batch";
                begin


                    recotoapp.RESET;
                    recotoapp.SETRANGE("Record ID to Approve", Rec.RECORDID);
                    recotoapp.SETFILTER(Status, '%1|%2', recotoapp.Status::Open, recotoapp.Status::Created);
                    IF recotoapp.FINDFIRST THEN
                        REPEAT
                            recotoapp.Status := recotoapp.Status::Canceled;
                            recotoapp.MODIFY;
                        // edi := true;
                        UNTIL recotoapp.NEXT = 0;
                    Rec."Status" := Rec."Status"::Open;
                    Rec.MODIFY;
                    Message('Approval request cancelled');

                end;

            }
            action("Convert to Contract")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    pm: record Job;
                    pm1: record Job;
                    pm2: record job;
                    line: record "contract Budget";
                    lineno: integer;
                    jobssetup: record "Jobs Setup";
                    Noseriemgmt: Codeunit NoSeriesManagement;
                begin
                    /*
                    JobsSetup.Get();
                    Pm1.Reset();
                    if Pm1.findfirst() then
                        // repeat
                        // lineno += 10000;
                        pm2.Init();
                    // pm2.TransferFields(pm1);
                    pm2."No." := Noseriemgmt.GetNextNo(JobsSetup."Job Nos.", Today, true);
                    pm2.Insert();
                    pm2."Contract Concept No." := rec."Contract code";
                    pm2."Prepared By" := rec."Prepared By";
                    pm2."Prepared(Month)" := rec."Prepared(Month)";
                    pm2."Prepared(Year)" := rec."Prepared(Year)";
                    pm2."Approved By" := rec."Approved By";
                    pm2."Donor (if applicable)" := rec."Donor (if applicable)";
                    pm2."Currency Code" := rec."Currency Codes";
                    pm2."Related Contract Code" := rec."Related Contract Code";
                    pm2."Converted to Contract Code" := rec."Converted to Contract Code";
                    pm2."Contributes to  OAG Strategic Goal" := rec."Contributes to  OAG Strategic Goal";
                    pm2."Lead Department" := rec."Lead Department";
                    pm2."Other concerned Department(s)" := rec."Other concerned Department(s)";
                    pm2."Contract Manager - if already identified" := rec."Contract Manager - if already identified";
                    pm2."Contract Executive - if already identified" := rec."Contract Executive - if already identified";
                    pm2."Vendor Code" := rec."Vendor Code";
                    pm2."Vendor Description" := rec."Vendor Description";
                    pm2."Trust Fund Code" := rec."Trust Fund Code";
                    pm2."Total Contract Budget" := rec."Total Contract Budget";
                    pm2."Funds allocated to Department/Office" := rec."Funds allocated to Department/Office";
                    pm2."Sub-Contract number and title (if applicable)" := rec."Sub-Contract number and title (if applicable)";
                    pm2."Implementation period" := rec."Implementation period";
                    pm2."Region/Country" := rec."Region/Country";
                    pm2."Donor(s)" := rec."Donor(s)";
                    pm2."Contract No" := rec."Contract code";
                    pm2."Contract Description" := rec."Contract Description";
                    pm2."Contract Identification" := rec."Contract Identification";
                    pm2."Contract Preparation" := rec."Contract Preparation";
                    pm2."Contract Implementation" := rec."Contract Implementation";
                    pm2."Contract Completion" := rec."Contract Completion";
                    // pm2.


                    // until pm1.Next() = 0;
                    pm2.Modify();
                    rec."Converted to Contract Code" := true;
                    rec.Modify();
                    Message('Contract Converted');
                    CurrPage.Editable(false);
                    if Dialog.Confirm('Do you want to open the page') then
                        Page.Run(Page::"Job Card", pm2);
                        */

                end;

            }
            action("Implementation Entitied Master")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = page 50098;
                trigger OnAction()
                var
                    pm: record "Implementation Entities Master";
                    pm1: record "Implementation Entities Master";
                    pm2: record "Implementation Entities Master";
                    lineno: Integer;
                begin
                    pm.Reset();
                    pm.SetRange("project code", Rec."Contract Code");
                    if pm.FindFirst() then begin
                        page.Run(50098, pm);
                    end else begin
                        Pm1.Reset();
                        // pm1.SetRange("project code", '');
                        if Pm1.FindFirst() then
                            repeat
                                lineno += 10000;
                                pm2.Init();
                                // pm2.TransferFields(pm1);
                                pm2."project code" := Rec."Contract Code";
                                pm2.lineno := lineno;
                                pm2.Insert();
                            until pm1.Next() = 0;
                        //open page
                        pm2.Reset();
                        pm2.SetRange("project code", rec."Contract Code");
                        if pm2.FindFirst() then begin
                            page.Run(50098, pm2);
                        end;

                    end;

                end;
            }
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
                    pm.SetRange("Document No", Rec."Contract Code");
                    if pm.FindFirst() then begin
                        page.Run(page::"Pm Stakeholders Lookup", pm);
                    end else begin
                        Pm1.Reset();
                        // pm1.SetRange("Document No", '');
                        if Pm1.FindFirst() then
                            repeat
                                lineno += 10000;
                                pm2.Init();
                                pm2.TransferFields(pm1);
                                pm2."Document No" := Rec."Contract Code";
                                pm2."line No" := lineno;
                                pm2.Insert();
                            until pm1.Next() = 0;
                        //open page
                        pm2.Reset();
                        pm2.SetRange("Document No", Rec."Contract Code");
                        if pm2.FindFirst() then begin
                            page.Run(page::"Pm Stakeholders Lookup", pm2);
                        end;

                    end;
                end;

            }

        }

    }
}

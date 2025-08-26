page 50102 "Project Idea Card"
{
    Caption = 'Project Idea card';
    PageType = Card;
    SourceTable = "Project Idea";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Project No"; Rec."Project No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project No field.', Comment = '%';
                }
                field("Project Name"; Rec."Project Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Name field.', Comment = '%';
                }
                field("Project Type"; Rec."Project Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Type field.', Comment = '%';
                }
                field("Project Description"; Rec."Project Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Description field.', Comment = '%';
                    Width = 50;
                    MultiLine = true;

                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Department field.', Comment = '%';
                }
                field("Possible Sponser"; Rec."Possible Sponser")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Possible Sponser field.', Comment = '%';
                }
                field("Identified By"; Rec."Identified By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Identified By field.', Comment = '%';
                }
                field("Project location"; Rec."Project location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project location field.', Comment = '%';
                }
                field("Project Objective"; Rec."Project Objective")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Objective field.', Comment = '%';
                    Width = 50;
                    MultiLine = true;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
            }
            group("Project Identification")
            {
                field(Rationale; Rec.Rationale)
                {
                    ApplicationArea = all;
                }
                field(Relevance; Rec.Relevance)
                {
                    ApplicationArea = all;
                }
                field(Feasibility; Rec.Feasibility)
                {
                    ApplicationArea = all;
                }
                field("Feasibility Remarks"; Rec."Feasibility Remarks")
                {
                    ApplicationArea = all;
                }
                // field("Risk/Issues"; Rec."Risk/issues")
                // {
                //     ApplicationArea = all;
                //     // LookupPageId = 50103;



                //     // trigger OnDrillDown()
                //     // var
                //     //     recref: RecordRef;
                //     // begin
                //     //     page.run(page::"RIsk/Issues", rec);
                //     // end;
                // }


            }
        }
    }
    actions
    {
        area(Creation)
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

            action("Release")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                begin
                    if rec.Status <> rec.Status::Release then begin
                        rec.Status := rec.Status::Release;
                        Message('Document Released');
                    end;

                end;

            }
            action("Send For Approval")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                // Enabled = rec.status = rec.Status::Open;
                trigger OnAction()
                begin

                end;
                // trigger OnAction()
                // var
                //     pm: record "PM Stakeholders lookup";
                //     ApprovalsMgmt: Codeunit "Approval Management Custom";
                // // begin
                // //     rec.TestField("Vendor Code");
                //     rec.TestField("Prepared(Month)");
                //     rec.TestField("Prepared(Year)");
                //     rec.TestField("Lead Department");
                //     rec.TestField("Other concerned Department(s)");
                //     // pm.Reset();
                //     // pm.SetRange("Document No", Rec."Project No");
                //     // if pm.FindFirst() then begin
                //     //     repeat
                //     //         pm.TestField("Responsibility Users");
                //     //     until pm.Next() = 0;
                //     // end;
                //     if ApprovalsMgmt.CheckPMApprovalsWorkflowEnabled(Rec) then begin
                //         ApprovalsMgmt.OnSendPMForApproval(Rec);

                //         Message('Approval request sent');

                //     end;

                // end;

            }
            action("Cancel Approval Request")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin

                end;
                // Enabled = rec.status <> rec.Status::Approved;
                // trigger OnAction()

                // var
                //     ApprovalsMgmt: Codeunit "Approval Management Custom";//"Approvals Mgmt.";
                //     recotoapp: Record "Approval Entry";
                // // batch: record "Gen. Journal Batch";
                // begin


                //     recotoapp.RESET;
                //     recotoapp.SETRANGE("Record ID to Approve", Rec.RECORDID);
                //     recotoapp.SETFILTER(Status, '%1|%2', recotoapp.Status::Open, recotoapp.Status::Created);
                //     IF recotoapp.FINDFIRST THEN
                //         REPEAT
                //             recotoapp.Status := recotoapp.Status::Canceled;
                //             recotoapp.MODIFY;
                //         // edi := true;
                //         UNTIL recotoapp.NEXT = 0;
                //     Rec."Status" := Rec."Status"::Open;
                //     Rec.MODIFY;
                //     Message('Approval request cancelled');

                // end;

            }
            action("Convert to Project Concept Note")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                // trigger OnAction()
                // begin

                // end;
                trigger OnAction()
                var
                    pm: record PCN;
                    pm1: record PCN;
                    pm2: record PCN;
                    line: record "Project Budget";
                    lineno: integer;
                    jobssetup: record "Jobs Setup";
                    Noseriemgmt: Codeunit NoSeriesManagement;
                begin
                    if rec.status <> rec.status::Release then
                        Error('Status must be released first');
                    JobsSetup.Get();
                    Pm1.Reset();
                    if Pm1.findfirst() then
                        pm2.Init();

                    pm2."Project No" := rec."Project No";
                    // pm2."Project No" := Noseriemgmt.GetNextNo(JobsSetup."Project Concept Nos", Today, true);
                    pm2.Insert();
                    pm2."Project Description" := rec."Project Description";
                    pm2."Lead Department" := rec.Department;

                    pm2.Modify();
                    Message('Project Concept Note created');
                    CurrPage.Editable(false);
                    if Dialog.Confirm('Do you want to open the page') then
                        Page.Run(Page::"PCN card", pm2);

                end;

            }
        }
    }
}

page 50072 "MM Users CartPart"
{
    Caption = 'MM Users CartPart';
    PageType = CardPart;
    SourceTable = "MM User CardPart";

    layout
    {
        area(content)
        {
            cuegroup(General)
            {
                Caption = 'Pending Documents';
                field(Notifications; Rec.Notifications)
                {
                    ApplicationArea = All;
                    // StyleExpr = colorVar;
                    // Style = Standard;
                    trigger OnDrillDown()
                    var
                        noti: Record Notifications;
                    begin
                        noti.Reset();
                        noti.SetRange("User ID", UserId);
                        Page.RunModal(page::Notifications, noti);
                    end;
                }

                field("Pending Store Requisitions"; Rec."Pending Store Requisitions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Pending Store Requisitions field.';
                    trigger OnDrillDown()
                    var
                        reqhead: Record "Requisition Header";
                    begin
                        reqhead.Reset();
                        reqhead.SetRange("Requested User ID", UserId);
                        reqhead.SetRange(Status, reqhead.Status::"Pending for Approval");
                        //if reqhead.FindFirst() then
                        page.RunModal(page::RequisitionList, reqhead);
                    end;
                }
                field("Pending Catering Requistions"; Rec."Pending Catering Requistions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Pending Catering Requistions field.';
                    trigger OnDrillDown()
                    var
                        reqhead: Record "Catering Header";
                    begin
                        reqhead.Reset();
                        reqhead.SetRange(user, UserId);
                        reqhead.SetRange(Status, reqhead.Status::"Pending for Approval");
                        //if reqhead.FindFirst() then
                        page.RunModal(page::"Catering Requistion List", reqhead);
                    end;
                }
                field("Pending Purchase Orders"; Rec."Pending Purchase Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Pending Purchase Orders field.';
                    trigger OnDrillDown()
                    var
                        reqhead: Record "Purchase Header";
                    begin
                        reqhead.Reset();
                        reqhead.SetRange(Status, reqhead.Status::"Pending Approval");
                        //if reqhead.FindFirst() then
                        page.RunModal(page::"Purchase Order List", reqhead);
                    end;
                }
                field("Pending Vendor"; Rec."Pending Vendor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Pending Vendor field.';
                    trigger OnDrillDown()
                    var
                        reqhead: Record Vendor;
                    begin
                        reqhead.Reset();
                        reqhead.SetRange(Status, reqhead.Status::"Pending for approval");
                        //if reqhead.FindFirst() then
                        page.RunModal(page::"Vendor List", reqhead);
                    end;
                }
                // field("Pending Items"; Rec."Pending Items")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the Pending Items field.';
                //     trigger OnDrillDown()
                //     var
                //         reqhead: Record Item;
                //     begin
                //         reqhead.Reset();
                //         reqhead.SetRange(Status, reqhead.Status::"Pending for Approval");
                //         //if reqhead.FindFirst() then
                //         page.RunModal(page::"Item List", reqhead);
                //     end;
                // }
            }
            cuegroup(Approvals)
            {
                field("Request to Approve"; Rec."Request to Approve")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Request to Approve field.';
                    // DrillDownPageId = "Requests to Approve";
                    trigger OnDrillDown()
                    var
                        // CalcFormula = count("Approval Entry" where("Approver ID" = field("User Id"), Status = filter(Open)));
                        pg: page "Requests to Approve";
                        noti: record "Approval Entry";
                    begin
                        noti.Reset();
                        noti.SetRange("Approver ID", UserId);
                        noti.SetRange(Status, noti.Status::Open);
                        Page.RunModal(page::"Requests to Approve", noti);

                    end;

                }
                field("Requistion to Approve"; Rec."Requistion to Approve")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requistion to Approve field.';
                    DrillDownPageId = "Requests to Approve requistion";
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        das: page 9006;
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
            Commit();
        end;
    end;
}

report 50005 "Gate Pass (Requistion)"
{
    ApplicationArea = All;
    Caption = 'Gate Pass (Requistion)';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\GatepassR.rdl';
    dataset
    {
        dataitem(ArchieveReqHeader; "Archieve Req Header")
        {
            RequestFilterFields = "Archive Requisition Slip No.";
            column(ArchiveRequisitionSlipNo; "Archive Requisition Slip No.")
            {
            }
            // column(Description; Description)
            // {
            // }
            column(RequestedUserID; userrr)
            {
            }

            column(StoreLocation; "Store Location")
            {
            }
            column(LocationCode; "Location Code")
            {
            }
            column(SystemCreatedAt; SystemCreatedAt)
            {
            }
            column("frstApprover"; "1st Approved/Rejected User ID")
            {

            }
            column("scndApproved_Rejected_User_ID"; "2nd Approved/Rejected User ID")
            {

            }
            column(Comp_picture; CompInfo.Picture)
            {

            }
            column(CompNmae; CompInfo.Name)
            {

            }
            column(CompAddress; CompInfo.Address)
            {

            }

            column(Compcity; CompInfo.City)
            {

            }

            column(Compphone; CompInfo."Phone No.")
            {

            }



            dataitem("Archieve Req_Line"; "Archieve Req_Line")
            {
                DataItemLink = "Requisition Slip No." = field("Archive Requisition Slip No.");
                column(sno; sno)
                {

                }
                column(No_; "No.")
                {

                }
                column(Description; Description)
                {

                }
                column(Unit_Of_Measure_Code; "Unit Of Measure Code")
                {

                }
                column(Issued_Quantity; "Issued Quantity")
                {

                }
                column(Request_Quantity; "Request Quantity")
                {

                }
            }
            trigger OnAfterGetRecord()
            begin
                Clear(userrr);
                userRec.reset();
                userRec.SetRange("User Name", ArchieveReqHeader."Requested User ID");
                if userRec.FindFirst() then
                    userrr := userRec."Full Name";
            end;
        }

    }

    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
    }
    trigger OnPreReport()
    var
    begin
        sno := 0;
        CompInfo.Get;
        CompInfo.CalcFields(CompInfo.Picture);
    end;

    var
        CompInfo: Record "Company Information";
        sno: Integer;
        userRec: Record User;
        frstapprover: Text;
        secondapprover: Text;
        userrr: Text;
        approved1: Text;
        approved2: Text;
}

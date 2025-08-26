// query 50000 SalaryInvoiceReport
// {
//     Caption = 'SalaryInvoiceReport';
//     QueryType = Normal;

//     elements
//     {
//         dataitem(Employeeledgerentry; "Employee Ledger Entry")
//         {
//             // DataItemTableView = sorting("Entry No.") order(ascending);
//             column(FromDate; FromDate)
//             {

//             }
//             column(emppno; emppno)
//             {

//             }
//             column(ToDate; ToDate)
//             {

//             }
//             column(CompanyName; CompanyInfo.Name)
//             {

//             }
//             column(comppic; CompanyInfo.Picture)
//             {

//             }

//             column(Sno; Sno) { }
//             column(Document_No_; "Document No.") { }
//             column(Amount; Amount) { }
//             column(Description; Description) { }
//             column(Posting_Date; "Posting Date")
//             {

//             }
//             column(bank; bank)

//             {

//             }
//             column(bankacc; bankacc)

//             {

//             }
//             column(emppostgroup; emppostgroup)

//             {

//             }
//             column(Employee_No_; "Employee No.")

//             {

//             }
//             column(empname; empname)
//             {

//             }


//             trigger OnAfterGetRecord()
//             var
//             begin
//                 Sno := Sno + 1;
//                 emp.Reset();
//                 emp.SetRange("No.", Employeeledgerentry."Employee No.");
//                 if emp.FindFirst() then begin
//                     bank := emp."Bank Account No.";
//                     bankacc := emp."Bank Name";
//                     empname := emp.FullName();
//                     emppostgroup := emp."Employee Posting Group";
//                     if EMPPPOOST.get(emppostgroup) then
//                         emppno := EMPPPOOST."Payables Account";


//                 end;
//             end;

//             trigger OnPreDataItem()
//             begin

//                 Employeeledgerentry.SetRange("Posting Date", FromDate, ToDate);

//             end;






//         }

//  }

//  requestpage
//     {
//         // SaveValues = true;

//         layout
//         {
//             area(content)
//             {
//                 field(startdate; FromDate)
//                 {
//                     Caption = 'Start Date';
//                     ApplicationArea = all;
//                 }
//                 field(Enddate; ToDate)
//                 {
//                     Caption = 'End Date';
//                     ApplicationArea = all;
//                 }
//             }
//         }
//     }


//     trigger OnPreReport()
//     var

//     begin
//         CompanyInfo.GET;
//         CompanyInfo.CALCFIELDS(CompanyInfo.Picture);

//         Sno := 0;


//     end;

//     var
//         CompanyInfo: Record "Company Information";
//         FromDate: Date;
//         ToDate: Date;
//         Sno: integer;
//         emp: Record Employee;
//         bankacc: text;
//         bank: code[50];
//         emppostgroup: code[50];
//         empname: text;
//         EMPPPOOST: RECORD "Employee Posting Group";
//         emppno: code[50];

// }
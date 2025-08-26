// report 50044 "Payment Advice Report-WHT"
// {
//     UsageCategory = Administration;
//     ApplicationArea = All;
//     Caption = ' URA Payment Advice Report';
//     DefaultLayout = RDLC;
//     RDLCLayout = 'ReportLayout\PaymentAdvice_ReportWHT.rdl';


//     dataset
//     {
//         dataitem("WHT Entry";"WHT Entry")
//         {
//             // RequestFilterFields = "Bal. Account No.";
//             DataItemTableView = where(closed = filter(True));
//             column(CompanyName; CompanyInfo.Name)
//             {

//             }
//             column(Companypicture; CompanyInfo.Picture)
//             {

//             }
//             column(docno; docno)
//             {

//             }
//             column(FromDate; FromDate)
//             {

//             }
//             column(ToDate; ToDate)
//             {

//             }
//             column(Vendbankname; Vendbank.Name)
//             {

//             }
//             column(Vendbankbranchname; Vendbank."Address 2")
//             {

//             }
//             column(Vendbank; vendbank."Bank Account No.")
//             {

//             }
//             column(Document_No_; "Document No.")
//             {

//             }
//             column(SystemCreatedAt; SystemCreatedAt)
//             {

//             }
//             column(Description; Description)
//             { }
//             column(Amount; Amount)
//             { }
//             column(vendcurrency; vend."Currency Code")
//             { }
//             column(accno; bank."Bank Account No.")
//             { }
//             column(accname; bank.Name) { }


//             //>>>>>Header Trigger
//             trigger OnPreDataItem()
//             var
//             begin
//                 if FromDate <> 0D then
//                     SetRange("Posting Date", FromDate, ToDate);

//                 // SetRange("Vendor No.", "vend no");
//                 // SetRange("Bal. Account Type", balacctype);
//                 // SetRange("Bal. Account Type", "Bal. Account Type"::"Bank Account");
//                 // SetRange("Bal. Account No.", "Bal. acc no");
//             end;

//             trigger OnAfterGetRecord()
//             begin
//                 // vend.Reset();
//                 // if vend.get("Vendor No.") then;
//                 // if vend."Tax Authority" = true then;
//                 // wht.reset();
//                 // wht.setrange(closed,true);
//                 // wht.setrange

//                 clear(docno);
//                 vle.Reset();
//                 vle.SetRange("Vendor No.", "Vendor Ledger Entry"."Vendor No.");
//                 vle.SetRange("Closed by Entry No.", "Vendor Ledger Entry"."Entry No.");
//                 if vle.findfirst then
//                     docno := vle."Document No.";
//                 message('%1', docno);


//                 if vend.get("Vendor No.") then;
//                 Vendbank.Reset();
//                 vendbank.SetRange("Vendor No.", vend."No.");
//                 vendbank.SetRange(Code, vend."Preferred Bank Account Code");
//                 if vendbank.FindFirst() then;
//                 bank.Reset();
//                 if bank.get("Bal. Account No.") then;


//             end;
//         }
//     }
//     requestpage
//     {
//         SaveValues = true;

//         layout
//         {
//             area(content)
//             {
//                 group("Filter")
//                 {
//                     Caption = 'Filter';
//                     // field(balacctype; balacctype)
//                     // {
//                     //     ApplicationArea = all;
//                     //     Caption = 'Bal. Account Type';
//                     //     TableRelation = "Vendor Ledger Entry"."Bal. Account Type";
//                     // }
//                     field(FromDate; FromDate)
//                     {
//                         ApplicationArea = all;
//                     }
//                     field(ToDate; ToDate)
//                     {
//                         ApplicationArea = all;
//                     }
//                     // field("Bal. Acount No"; "Bal. acc no")
//                     // {
//                     //     ApplicationArea = all;
//                     //     TableRelation = "Bank Account"."No.";
//                     //     // Visible = false;
//                     //     ShowMandatory = true;
//                     //     trigger OnValidate()
//                     //     begin

//                     //     end;
//                     // }
//                     // field("Vendor No"; "Vend no")
//                     // {
//                     //     ApplicationArea = all;
//                     //     ShowMandatory = true;
//                     //     TableRelation = Vendor."No.";
//                     //     trigger OnValidate()
//                     //     begin

//                     //     end;
//                     // }
//                 }
//             }
//         }
//     }
//     trigger OnPreReport()
//     var

//     begin
//         // if balacctype = '' then
//         //     Error('Enter Bal. Account type');
//         if "vend no" = '' then
//             Error('Enter Vendor No. First');
//         if "Bal. acc no" = '' then
//             Error('Enter Bal.Account No. First');
//         CompanyInfo.GET;
//         CompanyInfo.CALCFIELDS(CompanyInfo.Picture);


//     end;

//     trigger OnPostReport()
//     var

//     begin

//     end;

//     var
//         CompanyInfo: Record "Company Information";
//         FromDate: Date;

//         ToDate: Date;
//         vend: record Vendor;
//         "vend no": code[20];
//         balacctype: code[20];
//         "Bal. acc no": code[20];
//         Vendbank: record "Vendor Bank Account";
//         p: page "Vendor Bank Account Card";
//         bank: record "Bank Account";
//         vle: record "Vendor Ledger Entry";
//         docno: code[20];
//         wht: record "WHT Entry";
// }
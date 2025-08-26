page 50086 "Notification Matrix"
{
    Caption = 'Notification Matrix';
    PageType = Card;
    SourceTable = "Notification Matrix";
    //UsageCategory = Administration;
    ApplicationArea = all;
    // DeleteAllowed = false;
    // InsertAllowed = false;
    PromotedActionCategories = 'New,Process,Report,Customer Groups,Payments';
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Credit Memo E-MAILS';


                field("Credit Memo CC1"; Rec."Credit Memo CC1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Credit Memo CC1 field.', Comment = '%';
                }
                field("Credit Memo CC2"; Rec."Credit Memo CC2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Credit Memo CC2 field.', Comment = '%';
                }
                field("Credit Memo CC3"; Rec."Credit Memo CC3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Credit Memo CC3 field.', Comment = '%';
                }
                field("Credit Memo To1"; Rec."Credit Memo To1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Credit Memo To field.', Comment = '%';
                }
                field("Credit Memo To2"; Rec."Credit Memo To2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Credit Memo To field.', Comment = '%';
                }
            }
            group(General2)
            {
                Caption = 'Direct Invoice E-MAILS';

                field("Direct invoice CC1"; Rec."Direct invoice CC1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Direct invoice CC1 field.', Comment = '%';
                }
                field("Direct invoice CC2"; Rec."Direct invoice CC2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Direct invoice CC2 field.', Comment = '%';
                }
                field("Direct invoice To1"; Rec."Direct invoice To1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Direct invoice To field.', Comment = '%';
                }
                field("Direct invoice To2"; Rec."Direct invoice To2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Direct invoice To field.', Comment = '%';
                }
                field("Direct invoiceCC3"; Rec."Direct invoiceCC3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Direct invoiceCC3 field.', Comment = '%';
                }
            }
            group(General3)
            {
                Caption = 'FA Reclass E-MAILS';


                field("FA Reclass CC1"; Rec."FA Reclass CC1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the FA Reclass CC1 field.', Comment = '%';
                }
                field("FA Reclass CC2"; Rec."FA Reclass CC2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the FA Reclass CC2 field.', Comment = '%';
                }
                field("FA Reclass CC3"; Rec."FA Reclass CC3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the FA Reclass CC3 field.', Comment = '%';
                }
                field("FA Reclass To1"; Rec."FA Reclass To1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the FA Reclass To field.', Comment = '%';
                }
                field("FA Reclass To2"; Rec."FA Reclass To2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the FA Reclass To field.', Comment = '%';
                }
            }
            group(General9)
            {
                Caption = 'Budget Reallocation E-MAILS';


                field("Budget Reallocation CC1"; Rec."Budget Reallocation CC1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Budget Reallocation CC1 field.', Comment = '%';
                }
                field("Budget Reallocation CC2"; Rec."Budget Reallocation CC2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Budget Reallocation CC2 field.', Comment = '%';
                }
                field("Budget Reallocation CC3"; Rec."Budget Reallocation CC3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Budget Reallocation CC3 field.', Comment = '%';
                }
                field("Budget Reallocation To1"; Rec."Budget Reallocation To1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Budget Reallocation To field.', Comment = '%';
                }
                field("Budget Reallocation To2"; Rec."Budget Reallocation To2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Budget Reallocation To field.', Comment = '%';
                }
            }
            group(General4)
            {
                Caption = 'General Journal E-MAILS';

                field("General Journal CC3"; Rec."General CC3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the General CC3 field.', Comment = '%';
                }
                field("General journal CC1"; Rec."General journal CC1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the General journal CC1 field.', Comment = '%';
                }
                field("General journal CC2"; Rec."General journal CC2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the General journal CC2 field.', Comment = '%';
                }
                field("General journal To1"; Rec."General journal To1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the General journal To field.', Comment = '%';
                }
                field("General journal To2"; Rec."General journal To2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the General journal To field.', Comment = '%';
                }
            }
            group(General5)
            {
                Caption = 'Payment E-MAILS';
                field("Payment To1"; Rec."Payment To1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment To field.', Comment = '%';
                }
                field("Payment To2"; Rec."Payment To2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment To field.', Comment = '%';
                }
                field("Payment CC1"; Rec."Payment CC1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment CC1 field.', Comment = '%';
                }
                field("Payment CC2"; Rec."Payment CC2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment CC2 field.', Comment = '%';
                }
                field("Payment CC3"; Rec."Payment CC3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment CC3 field.', Comment = '%';
                }
            }
            group(General6)
            {
                Caption = 'Payment Journal E-MAILS';

                field("Payment Journal CC1"; Rec."Payment Journal CC1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Journal CC1 field.', Comment = '%';
                }
                field("Payment Journal CC2"; Rec."Payment Journal CC2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Journal CC2 field.', Comment = '%';
                }
                field("Payment Journal CC3"; Rec."Payment Journal CC3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Journal CC3 field.', Comment = '%';
                }

                field("Payment Journal To1"; Rec."Payment Journal To1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Journal To field.', Comment = '%';
                }
                field("Payment Journal To2"; Rec."Payment Journal To2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Journal To field.', Comment = '%';
                }

            }
            group(General7)
            {
                Caption = 'Purchase Invoice E-MAILS';

                field("Purchase invoice CC1"; Rec."Purchase invoice CC1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchase invoice CC1 field.', Comment = '%';
                }
                field("Purchase invoice CC2"; Rec."Purchase invoice CC2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchase invoice CC2 field.', Comment = '%';
                }
                field("Purchase invoice To1"; Rec."Purchase invoice To1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchase invoice To field.', Comment = '%';
                }
                field("Purchase invoice To2"; Rec."Purchase invoice To2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchase invoice To field.', Comment = '%';
                }
                field("Purchase invoiceCC3"; Rec."Purchase invoiceCC3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchase invoiceCC3 field.', Comment = '%';
                }
            }
            group(General8)
            {
                Caption = 'Staff invoice E-MAILS';

                field("Staff invoice CC1"; Rec."Staff invoice CC1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Staff invoice CC1 field.', Comment = '%';
                }
                field("Staff invoice CC2"; Rec."Staff invoice CC2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Staff invoice CC2 field.', Comment = '%';
                }
                field("Staff invoice To1"; Rec."Staff invoice To1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Staff invoice To field.', Comment = '%';
                }
                field("Staff invoice To2"; Rec."Staff invoice To2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Staff invoice To field.', Comment = '%';
                }
                field("Staff invoiceCC3"; Rec."Staff invoiceCC3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Staff invoiceCC3 field.', Comment = '%';
                }
            }
        }
    }
}

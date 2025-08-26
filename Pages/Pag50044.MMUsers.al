page 50071 "Inventory Management"
{
    Caption = 'Inventory Management';
    // ApplicationArea = All;
    UsageCategory = Lists;
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(headline; "Headline RC Team Member")
            {
                ApplicationArea = all;
            }

            part("MM Users"; "MM Users CartPart")
            {
                Caption = 'Inventory Modules';
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        area(embedding)
        {
            action("Store Requisition")
            {
                Image = Card;
                ApplicationArea = All;
                RunObject = Page RequisitionList;
                RunPageMode = View;
            }

            action("Catering Requisition")
            {
                Image = Card;
                ApplicationArea = All;
                RunObject = Page "Catering Requistion List";
                RunPageMode = View;
            }

            action("Approved Store Requisition")
            {
                Image = Card;
                ApplicationArea = All;
                RunObject = Page approvedRequisitionList;
                RunPageMode = View;
            }
            action("Approved Catering Requisition")
            {
                Image = Card;
                ApplicationArea = All;
                RunObject = Page "Approved Catering List";
            }
            action("Purchase Quote")
            {
                Image = Card;
                ApplicationArea = All;
                RunObject = Page "Purchase Quotes";
            }
            action("Purchase Order")
            {
                Image = Card;
                ApplicationArea = All;
                RunObject = Page 9307;
            }
            action("Purchase Invoice")
            {
                Image = Card;
                ApplicationArea = All;
                RunObject = Page "Purchase Invoices";
            }
            action("Posted Purchase Receipt")
            {
                Image = Card;
                ApplicationArea = All;
                RunObject = Page "Posted Purchase receipts";
            }

            action("Items")
            {
                Image = Card;
                ApplicationArea = All;
                RunObject = page "Item List";
            }


        }
        area(creation)
        {
            action("Catering Requistion")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Catering Requistion';
                Image = NewSalesQuote;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Catering Card";
                RunPageMode = Create;
                ToolTip = 'Create a new sales quote to offer items or services to a customer.';
            }
            action("Store Requistion")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Store Requistion';
                Image = NewSalesInvoice;
                Promoted = false;
                RunObject = Page RequisitionCard;
                RunPageMode = Create;
            }
        }
    }

    var
        myInt: Integer;
}

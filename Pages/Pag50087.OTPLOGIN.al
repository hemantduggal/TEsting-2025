page 50087 "OTP LOGIN"
{
    Caption = 'OTP LOGIN';
    PageType = Card;
    SourceTable = "OTP LOGIN";
    //ApplicationArea = all;
    //  UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(Otp; Rec.Otp)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Otp field.', Comment = '%';
                }
            }
        }
    }
}

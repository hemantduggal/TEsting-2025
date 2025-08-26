xmlport 50003 Usersettings
{
    Caption = 'Usersettings';
    Format = VariableText;
    Direction = Import;
    TextEncoding = WINDOWS;
    schema
    {
        textelement(RootNodeName)
        {
            tableelement(UserPersonalization; "User Personalization")
            {
                fieldelement(UserSID; UserPersonalization."User SID")
                {
                }
                fieldelement(UserID; UserPersonalization."User ID")
                {
                }
                fieldelement(Scope; UserPersonalization.Scope)
                {
                }
                fieldelement(LanguageID; UserPersonalization."Language ID")
                {
                }
                fieldelement(LanguageName; UserPersonalization."Language Name")
                {
                }
                fieldelement(Company; UserPersonalization.Company)
                {
                }
                fieldelement(LocaleID; UserPersonalization."Locale ID")
                {
                }
                fieldelement(Region; UserPersonalization.Region)
                {
                }
                fieldelement(TimeZone; UserPersonalization."Time Zone")
                {
                }
                fieldelement(LicenseType; UserPersonalization."License Type")
                {
                }
            }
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
}

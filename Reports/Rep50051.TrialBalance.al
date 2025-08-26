report 50050 "Trial_Balance"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout/TrialBalance.rdl';
    AdditionalSearchTerms = 'year closing,close accounting period,close fiscal year';
    ApplicationArea = Basic, Suite;
    Caption = 'Trial_Balance';
    PreviewMode = PrintLayout;
    UsageCategory = ReportsAndAnalysis;
    DataAccessIntent = ReadOnly;

    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            DataItemTableView = sorting("G/L Account No.");
            RequestFilterFields = "entry No.", "Global Dimension 1 Code", "Global Dimension 2 Code";
            column(STRSUBSTNO_Text000_PeriodText_; StrSubstNo(Text000, PeriodText))
            {
            }
            column(COMPANYNAME; COMPANYPROPERTY.DisplayName())
            {
            }
            column(PeriodText; PeriodText)
            {
            }
            column(G_L_Account__TABLECAPTION__________GLFilter; TableCaption + ': ' + GLFilter)
            {
            }
            column(GLFilter; GLFilter)
            {
            }
            column(G_L_Account_No_; "G/l account No.")
            {
            }
            column(Trial_BalanceCaption; Trial_BalanceCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Net_ChangeCaption; Net_ChangeCaptionLbl)
            {
            }
            column(BalanceCaption; BalanceCaptionLbl)
            {
            }
            column(G_L_Account___No__Caption; FieldCaption("G/L Account No."))
            {
            }
            column(PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaption; PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaptionLbl)
            {
            }
            column(G_L_Account___Net_Change_Caption; G_L_Account___Net_Change_CaptionLbl)
            {
            }
            column(G_L_Account___Net_Change__Control22Caption; G_L_Account___Net_Change__Control22CaptionLbl)
            {
            }
            column(G_L_Account___Balance_at_Date_Caption; G_L_Account___Balance_at_Date_CaptionLbl)
            {
            }
            column(G_L_Account___Balance_at_Date__Control24Caption; G_L_Account___Balance_at_Date__Control24CaptionLbl)
            {
            }
            column(PageGroupNo; PageGroupNo)
            {
            }
            column(glentryamount; "G/L Entry"."Debit Amount")
            {
            }
            column(G_L_Account___Net_Change__Control22; "G/L Entry"."Credit Amount")
            {
                AutoFormatType = 1;
            }
            dataitem("Integer"; "Integer")
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                column(G_L_Account___No__; "G/L Entry"."G/L Account No.")
                {
                }
                column(PADSTR_____G_L_Account__Indentation___2___G_L_Account__Name; PadStr('', "G/L Account".Indentation * 2) + "G/L Account".Name)
                {
                }
                column(G_L_Account___Net_Change_; "G/L Account"."Net Change")
                {
                }
                // column(G_L_Account___Net_Change__Control22; -"G/L Account"."Net Change")
                // {
                //     AutoFormatType = 1;
                // }
                column(G_L_Account___Balance_at_Date_; "G/L Account"."Balance at Date")
                {
                }
                column(G_L_Account___Balance_at_Date__Control24; -"G/L Account"."Balance at Date")
                {
                    AutoFormatType = 1;
                }
                column(G_L_Account___Account_Type_; Format("G/L Account"."Account Type", 0, 2))
                {
                }
                column(No__of_Blank_Lines; "G/L Account"."No. of Blank Lines")
                {
                }
                dataitem(BlankLineRepeater; "Integer")
                {
                    DataItemTableView = sorting(Number);
                    column(BlankLineNo; BlankLineNo)
                    {
                    }
                    trigger OnPreDataItem()
                    begin
                        BlankLineRepeater.SetRange(Number, 1);
                    end;

                    trigger OnAfterGetRecord()
                    begin
                        if BlankLineNo = 0 then
                            CurrReport.Break();

                        BlankLineNo -= 1;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    BlankLineNo := 1;


                end;
            }

            trigger OnAfterGetRecord()
            begin


                if ChangeGroupNo then begin
                    PageGroupNo += 1;
                    ChangeGroupNo := false;
                end;

                ChangeGroupNo := "G/L Account"."New Page";
                "G/L Account".Get("G/L Entry"."G/L Account No.");
                "G/L Account".CalcFields("Net Change", "Balance at Date");
            end;

            trigger OnPreDataItem()
            begin
                PageGroupNo := 0;
                ChangeGroupNo := false;
                if sd3 <> '' then
                    "G/L Entry".SetRange("Shortcut Dimension 3 Code", sd3);
                if sd4 <> '' then
                    "G/L Entry".SetRange("Shortcut Dimension 4 Code", sd4);
                if sd5 <> '' then
                    "G/L Entry".SetRange("Shortcut Dimension 5 Code", sd5);
                if sd6 <> '' then
                    "G/L Entry".SetRange("Shortcut Dimension 6 Code", sd6);
                if sd7 <> '' then
                    "G/L Entry".SetRange("Shortcut Dimension 7 Code", sd7);
                if sd8 <> '' then
                    "G/L Entry".SetRange("Shortcut Dimension 8 Code", sd8);



            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(GroupName)
                {
                    field(sd3; sd3)
                    {
                        Caption = '01 FUND CODE';

                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3), Blocked = filter(false));
                    }
                    field(sd4; sd4)
                    {
                        Caption = '02 FUNDING SOURCE';
                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4), Blocked = filter(false));
                    }
                    field(sd5; sd5)
                    {
                        Caption = '04 VOTE/COST CENTRE';
                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5), Blocked = filter(false));



                    }
                    field(sd6; sd6)
                    {
                        Caption = '05 PROJECTS';
                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Global Dimension No." = const(6), Blocked = filter(false));



                    }
                    field(sd7; sd7)
                    {
                        Caption = '06 BUDGET OUTPUT';
                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Global Dimension No." = const(7), Blocked = filter(false));



                    }
                    field(sd8; sd8)
                    {
                        Caption = '07 BUDGET CATEGORY';
                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Global Dimension No." = const(8), Blocked = filter(false));



                    }
                    field(sd9; sd9)
                    {
                        Caption = '09 AUDIT ENTITIES';
                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Dimension Code" = const('09 AUDIT ENTITIES'), Blocked = filter(false));



                    }
                    field(sd10; sd10)
                    {
                        Caption = '10 AUDIT TYPES';
                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Dimension Code" = const('10 AUDIT TYPES'), Blocked = filter(false));


                    }

                }

            }
        }
        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        "G/L Entry".SecurityFiltering(SecurityFilter::Filtered);
        GLFilter := "G/L Entry".GetFilters();
        PeriodText := "G/L Account".GetFilter("Date Filter");
    end;

    var
        Text000: Label 'Period: %1';
        Trial_BalanceCaptionLbl: Label 'Trial Balance';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Net_ChangeCaptionLbl: Label 'Net Change';
        BalanceCaptionLbl: Label 'Balance';
        PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaptionLbl: Label 'Name';
        G_L_Account___Net_Change_CaptionLbl: Label 'Debit';
        G_L_Account___Net_Change__Control22CaptionLbl: Label 'Credit';
        G_L_Account___Balance_at_Date_CaptionLbl: Label 'Debit';
        G_L_Account___Balance_at_Date__Control24CaptionLbl: Label 'Credit';
        sd3: Code[20];
        sd4: Code[20];
        sd5: Code[20];
        sd6: Code[20];
        sd7: Code[20];
        sd8: Code[20];
        sd9: Code[20];
        sd10: Code[20];

    protected var
        GLFilter: Text;
        PeriodText: Text[30];
        PageGroupNo: Integer;
        ChangeGroupNo: Boolean;
        BlankLineNo: Integer;
        gle: Record "G/L Entry";
        "G/L Account": Record "G/L Account";
}


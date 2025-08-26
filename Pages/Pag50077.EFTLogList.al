page 50077 "EFT Log List"
{
    ApplicationArea = All;
    Caption = 'EFT Log List';
    PageType = List;
    SourceTable = "EFT Logs";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the File Name field.', Comment = '%';
                }
                field(Destination; Rec.Destination)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Destination field.', Comment = '%';
                }
                field("Created At"; Rec."Created At")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Created At field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("PGP Decryption")
            {
                // Caption = 'Issued';
                Image = Post;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ApplicationArea = all;
                trigger OnAction()
                var
                // PGP_DecryptionCode: DotNet PGP_DecryptionCode;
                begin

                    // Message(DELCHR(Rec."File Name", '=', '.txt') + '.pgp');

                    // Message(PGP_DecryptionCode.Decrypt('C:\PGP\PGP_FILE_OUTPUT\OutputFile\', DELCHR(Rec."File Name", '=', '.txt') + '.pgp', 'C:\PGP\PGP_FILE_OUTPUT\privatekey\privateKey.asc', '123', 'C:\PGP\PGP_FILE_OUTPUT\DecryptFILE\'));
                    Message('File Has been Decrypt');
                end;
            }
            action(downloadDescrypted)
            {
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ApplicationArea = all;
                trigger OnAction()
                var
                    TempFile: File;
                    NewStream: InsTream;
                    ToFileName: Variant;
                begin
                    TempFile.CreateTempFile();
                    TempFile.Write(Rec.content);
                    TempFile.CreateInStream(NewStream);
                    DownloadFromStream(NewStream, 'Export', '', 'All Files (*.*)|*.*', Rec."File Name");
                end;
            }
        }
    }
}

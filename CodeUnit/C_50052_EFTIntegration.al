
codeunit 50052 EFTIntegration
{
    procedure EncryptFile()
    var
    // EDMSLin1: DotNet PGP_EncryptionCode;
    // EDMSGenrateKey: DotNet GenerateKey;

    begin
        //FileName := 'D:\Upload\' + 'Upload' + '.pdf';
        //REPORT.SaveAsPdf(REPORT::"budgetperformance", FileName, GLBudgetEntry);

        //EDMSGenrateKey.EDML_PgpKeyGenerator_PublicPrivateKey.GenerateKeyPair()
        //  EDMSLin1 := EDMSLin1.EDML_PGPEncryptDecrypt.EncryptFile('C:\PGP\PGP_FILE\input_file.txt','C:\PGP\PGP_FILE\OutputFile\output_file.txt',)
        // Message(EDMSLin1.EDML_PGPEncryptDecrypt.EncryptFile('C:\PGP\PGP_FILE_OUTPUT\Input FIle\', 'input_file.txt', 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\', 'C:\PGP\PGP_FILE_OUTPUT\PublicKey\publicKey.asc', false, true));
    end;

    procedure DecryptFile()
    var
    // EDMSLin1: DotNet PGP_DecryptionCode;
    begin
        //FileName := 'D:\Upload\' + 'Upload' + '.pdf';
        // REPORT.SaveAsPdf(REPORT::"budgetperformance", FileName, GLBudgetEntry);
        // EDMSLin1 := EDMSLin1.EDMSUpload();
    end;


}
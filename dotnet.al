dotnet
{

    //vs// assembly(EDMSLib)
    // {
    //     Version = '1.0.0.20';
    //     Culture = neutral;
    //     PublicKeyToken = null;
    //     type(EDMSLib.EDMSUpload; EDMSL)
    //     { }
    // }

    assembly(mscorlib)
    {
        Version = '4.0.0.0';
        //  Version = '21.0.0.0';
        Culture = 'neutral';
        PublicKeyToken = 'b77a5c561934e089';
        type("System.IO.Stream"; Stream)
        { }
        type("System.IO.File"; File1)
        { }
        type("System.Text.UTF8Encoding"; UTF)
        { }
        type(System.Array; ArrayByte)
        { }
    }

    //vs// assembly(PGP_EncryptionDecryptionCode)
    // {
    //     Version = '1.0.0.0';
    //     Culture = neutral;
    //     PublicKeyToken = null;
    //     type(PGP_EncryptionDecryptionCode.EDML_PGPEncryptDecrypt; PGP_EncryptionCode)
    //     { }
    //     type(PGP_EncryptionDecryptionCode.EDML_PGPEncryptDecrypt; PGP_DecryptionCode)
    //     { }
    //     type(PGP_EncryptionDecryptionCode.EDML_PgpKeyGenerator_PublicPrivateKey; GenerateKey)
    //     { }

    // }

    //vs // assembly(System)
    // {
    //     Version = '4.0.0.0';
    //     //  Version = '21.0.0.0';
    //     Culture = 'neutral';
    //     PublicKeyToken = 'b77a5c561934e089';
    //     type("System.Net.FtpWebRequest"; FtpWebRequest)
    //     { }
    //     type("System.Net.FtpWebResponse"; FtpWebResponse)
    //     { }
    //     type("System.Net.NetworkCredential"; NetworkCredential)
    //     { }


    // }

    // assembly("SFTPUploadFile")
    // {
    //     Version = '1.0.0.0';
    //     //  Version = '21.0.0.0';
    //     Culture = neutral;
    //     PublicKeyToken = null;
    //     type(SFTPUploadFile.UploadFileOverSFTP; SendFileOverSFTP)
    //     { }
    // }
    // assembly(WinSCPnet)
    // {
    //     Version = '1.15.0.14955';
    //     Culture = 'neutral';
    //     PublicKeyToken = '2271ec4a3c56d0bf';
    //     type("WinSCP.Protocol"; WinSCP_Protocol1)
    //     { }

    //     type("WinSCP.Session"; WinSCP_Session1)
    //     { }
    //     type("WinSCP.SessionOptions"; WinSCP_SessionOptions1)
    //     { }
    //     type("WinSCP.TransferOptions"; WinSCP_TransferOptions1)
    //     { }
    //     type("WinSCP.TransferOperationResult"; WinSCP_TransferResult1)
    //     { }
    //     type("WinSCP.TransferEventArgsCollection"; WinSCP_Transfers1)
    //     { }
    //     type("WinSCP.TransferResumeSupport"; WinSCP_TransferResumeSupport1)
    //     { }
    //     type("WinSCP.TransferResumeSupportState"; WinSCP_TransferResumeSupportState1)
    //     { }

    // }//vs

}
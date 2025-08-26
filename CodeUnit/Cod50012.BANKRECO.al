codeunit 50012 BANKRECO
{
    trigger OnRun()
    begin
        path();
    end;

    local procedure path()
    var
        recfile: record File;
        gene: Codeunit 50054;
        genli: Record 81;
    begin
        WITH recFile DO BEGIN
            RESET;
            SETRANGE(Path, 'C:\Users\mistest1\Desktop\Excelfiles');
            SETRANGE("Is a file", TRUE);
            IF FIND('-') THEN
                REPEAT
                    // MESSAGE(Name);
                    // gene.PostEFT2(genli, recfile.Path + recfile.Name, recfile.Name, '');
                    gene.GetFileContent(recfile.Path + recfile.Name);
                    if File.Copy('C:\Users\mistest1\Desktop\Excelfiles\' + recFile.Name, 'C:\Users\mistest1\Desktop\CopyExcelfiles' + recFile.Name) then;
                    if File.Exists('C:\Users\mistest1\Desktop\Excelfiles\' + recFile.Name) then
                        Erase('C:\Users\mistest1\Desktop\Excelfiles\' + recFile.Name);
                UNTIL NEXT = 0;
        END;
    end;



}

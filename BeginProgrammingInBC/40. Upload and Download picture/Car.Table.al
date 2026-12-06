table 50100 Car
{
    Caption = 'Car';
    DataClassification = ToBeClassified;
    LookupPageId = "Car List";

    fields
    {
        field(1; Code; Code[10])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(3; "Picture"; Blob)
        {
            Caption = 'Picture';
            DataClassification = ToBeClassified;
            Subtype = Bitmap;
        }
        field(4; "Picture File Name"; Text[250])
        {
            Caption = 'Picture File Name';
            DataClassification = ToBeClassified;
        }


    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }

    internal procedure UploadPicture()
    var
        PictureInStream: InStream;
        PictureOutStream: OutStream;
        UploadedFileName: Text;
    begin
        if not UploadIntoStream('Select picture', '', 'Images|*.jpg;*.jpeg;*.png', UploadedFileName, PictureInStream) then
            exit;

        Picture.CreateOutStream(PictureOutStream);
        CopyStream(PictureOutStream, PictureInStream);
        "Picture File Name" := CopyStr(UploadedFileName, 1, MaxStrLen("Picture File Name"));
        Modify();
    end;

    internal procedure DownloadPicture()
    var
        PictureInStream: InStream;
        FileName: Text;
    begin
        CalcFields(Picture);
        if not Picture.HasValue() then
            exit;

        Picture.CreateInStream(PictureInStream);
        FileName := "Picture File Name";
        DownloadFromStream(PictureInStream, 'Downloading...', '', '', FileName);
    end;
}
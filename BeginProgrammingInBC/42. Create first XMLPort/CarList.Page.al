page 50100 "Car List"
{
    Caption = 'Car List';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = Car;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Code of the car';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Description of the car';
                }
            }
        }
        area(FactBoxes)
        {
            part(CarPicture; "Car Picture Factbox")
            {
                ApplicationArea = All;
                SubPageLink = Code = field(Code);
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(UploadPicture)
            {
                ApplicationArea = All;
                Caption = 'Upload Picture';
                Image = Import;
                ToolTip = 'Upload a picture for the selected car.';
                trigger OnAction()
                begin
                    Rec.UploadPicture();
                end;
            }
            action(DownloadPicture)
            {
                ApplicationArea = All;
                Caption = 'Download Picture';
                Image = Export;
                ToolTip = 'Downloads the picture for the selected car.';

                trigger OnAction()
                begin
                    Rec.DownloadPicture();
                end;
            }
            action(ImportCars)
            {
                ApplicationArea = All;
                Caption = 'Import Cars';
                Image = Import;
                ToolTip = 'Imports cars';

                trigger OnAction()
                begin
                    Xmlport.Run(Xmlport::"Car Import Export", false, true);
                end;
            }
            action(ExportCars)
            {
                ApplicationArea = All;
                Caption = 'Export Cars';
                Image = Export;
                ToolTip = 'Exports cars';

                trigger OnAction()
                begin
                    Xmlport.Run(Xmlport::"Car Import Export", false, false, Rec);
                end;
            }
        }
    }
}
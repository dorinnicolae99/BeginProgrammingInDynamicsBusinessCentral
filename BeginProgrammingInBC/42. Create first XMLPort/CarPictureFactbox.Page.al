page 50101 "Car Picture Factbox"
{
    Caption = 'Car Picture';
    PageType = CardPart;
    SourceTable = Car;

    layout
    {
        area(Content)
        {
            field(Picture; Rec.Picture)
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Picture of the car.';
            }

        }
    }

    trigger OnOpenPage()
    begin
        Rec.CalcFields(Picture);
    end;
}
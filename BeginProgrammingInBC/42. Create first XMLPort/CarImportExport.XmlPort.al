xmlport 50100 "Car Import Export"
{
    Caption = 'Car CSV Import Export';
    Direction = Both;
    Format = VariableText;
    FieldSeparator = ',';
    FieldDelimiter = '"';
    FileName = 'Cars.csv';

    schema
    {
        textelement(Root)
        {
            tableelement(Car; Car)
            {
                fieldattribute(Code; Car.Code)
                {
                }
                fieldattribute(Description; Car.Description)
                {
                }
            }
        }
    }
}
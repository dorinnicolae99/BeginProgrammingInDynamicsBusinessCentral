// Welcome to your new AL extension.
// Remember that object names and IDs should be unique across all extensions.
// AL snippets start with t*, like tpageext - give them a try and happy coding!

namespace DefaultPublisher.ALProject64;

using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;

pageextension 50106 CustomerListExt extends "Customer List"
{
    actions
    {
        addlast(processing)
        {
            action(ShowLastSalesOrder)
            {
                ApplicationArea = All;
                Caption = 'Show Last Sales Order';
                Image = Order;

                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                begin
                    SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
                    SalesHeader.SetRange("Sell-to Customer No.", Rec."No.");
                    SalesHeader.SetLoadFields(SalesHeader."Order Date");

                    if not SalesHeader.FindLast() then
                        exit;

                    Message('%1 Order No, %2 Order Date',
                        SalesHeader."No.",
                        SalesHeader."Order Date");
                end;
            }
        }
    }
    trigger OnOpenPage();
    begin
        Message('App published: Hello world');
    end;
}
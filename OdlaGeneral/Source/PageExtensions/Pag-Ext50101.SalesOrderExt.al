namespace OdlaGeneral.OdlaGeneral;

using Microsoft.Sales.Document;

pageextension 50102 SalesOrder_Ext extends "Sales Order List"
{
    layout
    {
        addafter("Location Code")
        {
            field(pickExists; Rec."Pick Exists")
            {
                Style = Unfavorable;
                StyleExpr = Rec."Pick Exists" = false;
                ApplicationArea = All;
                Caption = 'Pick Exists', comment = 'DAN="Pluk er oprettet"';
                Editable = false;
            }
            field(errorMessage; Rec.ErrorMessage)
            {
                Style = Unfavorable;
                StyleExpr = Rec.ErrorMessage <> '';
                ApplicationArea = All;
                Caption = 'Error Message', comment = 'DAN="Fejlbesked"';
                Editable = false;
            }
        }
    }

}

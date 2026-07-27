@ObjectModel: {
    query: {
       implementedBy: 'ABAP:ZCL_GSTTAX_REPORT_DATA'
    }
}


@UI.headerInfo: { typeName: 'GST Tax Report' ,
                  typeNamePlural: 'GST Tax Report' }

@EndUserText.label: 'GST Tax Report'
define custom entity zgsttax_getdata

{

      @UI.facet             : [{ id : '',
          purpose           : #STANDARD,
          type              : #IDENTIFICATION_REFERENCE,
          label             : 'Company Code',
          position          : 10 }

          ]

      @UI.selectionField    : [{position: 10 }]
      @UI.lineItem          : [{label: 'Company Code', position: 10 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Company Code', position: 10 }]
  key CompanyCode           : bukrs;

      @UI.selectionField    : [{position: 20 }]
      @UI.lineItem          : [{label: 'Posting Date', position: 20 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Posting Date', position: 20 }]
  key PostingDate           : budat;

      @UI.selectionField    : [{position: 30 }]
      @UI.lineItem          : [{label: 'Journal Entry Date', position: 30 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Journal Entry Date', position: 30 }]
  key Journal_EntryDate     : bldat;

      @UI.selectionField    : [{position: 40 }]
      @UI.lineItem          : [{label: 'Journal Entry Type', position: 40 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Journal Entry Type', position: 40 }]
  key Journal_EntryType     : blart;


      @UI.selectionField    : [{position: 50 }]
      @UI.lineItem          : [{label: 'Business Place', position: 50 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Business Place', position: 50 }]
  key Business_Place        : brnch;


      //      @UI.selectionField : [{position: 60 }]

      @UI.lineItem          : [{label: 'Journal Entry', position: 60 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Journal Entry', position: 60 }]
      AccountingDocument    : belnr_d;

      @UI.lineItem          : [{label: 'Business Place Name', position: 70 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Business Place Name', position: 70 }]
      Business_Placename    : abap.char(50);

      @UI.lineItem          : [{label: 'Supplier', position: 80 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Supplier', position: 80 }]
      Supplier              : lifnr;

      @UI.lineItem          : [{label: 'GST no', position: 90 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'GST no', position: 90 }]
      GST_no                : stcd1;

      @UI.lineItem          : [{label: 'Reference', position: 100 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Reference', position: 100 }]
      Reference             : belnr_d;

      @UI.lineItem          : [{label: 'Doc.Header Text', position: 110 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Doc.Header Text', position: 110 }]
      DocHeaderText         : abap.char(100);

      @UI.lineItem          : [{label: 'Vendor Amount', position: 120 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Vendor Amount', position: 120 }]
      VendorAmount          : abap.char(20);

      @UI.lineItem          : [{label: 'Inventory/Purchase Amt', position: 130 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Inventory/Purchase Amt', position: 130 }]
      Inventory_PurchaseAmt : abap.char(20);

      @UI.lineItem          : [{label: 'Freight Amt', position: 140 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Freight Amt', position: 140 }]
      FreightAmt            : abap.char(20);

      @UI.lineItem          : [{label: 'Round off Amt', position: 150 ,importance: #HIGH }]
      @UI.identification    : [{ label: 'Round off Amt', position: 150 }]
      RoundoffAmt           : abap.char(20);

      @UI.lineItem          : [{ label: 'Product', position: 160, importance: #HIGH }]
      @UI.identification    : [{ label: 'Product', position: 160 }]
      Product               : abap.char(40);

      @UI.lineItem          : [{ label: 'HSN', position: 170, importance: #HIGH }]
      @UI.identification    : [{ label: 'HSN', position: 170 }]
      HSN                   : abap.char(20);

      @UI.lineItem          : [{ label: 'CGST Tax Base', position: 180, importance: #HIGH }]
      @UI.identification    : [{ label: 'CGST Tax Base', position: 180 }]
      CGSTTaxBase           : abap.char(20);

      @UI.lineItem          : [{ label: 'CGST Tax Amt', position: 190, importance: #HIGH }]
      @UI.identification    : [{ label: 'CGST Tax Amt', position: 190 }]
      CGSTTaxAmt            : abap.char(20);

      @UI.lineItem          : [{ label: 'SGST Tax Base', position: 200, importance: #HIGH }]
      @UI.identification    : [{ label: 'SGST Tax Base', position: 200 }]
      SGSTTaxBase           : abap.char(20);

      @UI.lineItem          : [{ label: 'SGST Tax Amt', position: 210, importance: #HIGH }]
      @UI.identification    : [{ label: 'SGST Tax Amt', position: 210 }]
      SGSTTaxAmt            : abap.char(20);

      @UI.lineItem          : [{ label: 'IGST Tax Base', position: 220, importance: #HIGH }]
      @UI.identification    : [{ label: 'IGST Tax Base', position: 220 }]
      IGSTTaxBase           : abap.char(20);

      @UI.lineItem          : [{ label: 'IGST Tax Amt', position: 230, importance: #HIGH }]
      @UI.identification    : [{ label: 'IGST Tax Amt', position: 230 }]
      IGSTTaxAmt            : abap.char(20);


}

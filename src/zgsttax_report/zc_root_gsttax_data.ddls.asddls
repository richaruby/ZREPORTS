@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consuption Root View For GST Tax Data'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true

@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define root view entity ZC_ROOT_GSTTAX_DATA
  as select from    I_JournalEntry             as head
    left outer join ZI_GSTTSX_VALUES           as gsttax on  gsttax.CompanyCode        = head.CompanyCode
                                                         and gsttax.AccountingDocument = head.AccountingDocument
                                                         and gsttax.FiscalYear         = head.FiscalYear
    left outer join I_JournalEntryItem         as Item   on  Item.CompanyCode                  = head.CompanyCode
                                                         and Item.AccountingDocument           = head.AccountingDocument
                                                         and Item.FiscalYear                   = head.FiscalYear
                                                         and Item.TransactionTypeDetermination = 'WRX'
                                                         and Item.Ledger             = '0L'
                                                         
    left outer join I_Supplier                 as Supp   on Item.Supplier = Supp.Supplier

    left outer join I_ProductTaxClassification as PTC    on  Item.Product = PTC.Product
                                                         and PTC.Country  = 'IN'

{
  key head.CompanyCode,
  key head.AccountingDocument,
  key head.FiscalYear,
      head.Branch                         as BusinessPlace,
      head.AccountingDocumentHeaderText   as DocHeaderText,
      head.AccountingDocumentCreationDate as JournalEntryDate,
      head.AccountingDocumentType         as JournalEntryType,
      head.PostingDate,
      head.AlternativeReferenceDocument   as Reference,
      Item.Product,
      PTC.TaxClassification1              as HSN,
      Item.Supplier,
      Supp.TaxNumber1                     as GST_NO,
      head.CompanyCodeCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      @EndUserText.label: 'Vendor Amount'
      gsttax.VendorAmount,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      @EndUserText.label: 'Roundoff Amt'
      gsttax.RoundoffAmt,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      @EndUserText.label: 'Inventory PurchaseAmt'
      gsttax.Inventory_PurchaseAmt,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      @EndUserText.label: 'Freight Amt'
      gsttax.FreightAmt,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      @EndUserText.label: 'CGST Tax Amt'
      gsttax.CGSTTaxAmt,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      @EndUserText.label: 'SGST Tax Amt'
      gsttax.SGSTTaxAmt,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      @EndUserText.label: 'IGST Tax Amt'
      gsttax.IGSTTaxAmt,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      @EndUserText.label: 'Custom Amt'      
      gsttax.CustomAmt

}

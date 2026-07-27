@AbapCatalog.sqlViewName: 'ZC_GSTTAX_DATAC'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #CHECK
@Metadata.allowExtensions: true
@EndUserText.label: 'GST Purchase Journal Entry Overview'
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED }

define view ZC_GSTTAX_DATA_COPY
  as select from    I_JournalEntry             as JE
    inner join      I_JournalEntryItem         as JI   on  JE.AccountingDocument = JI.AccountingDocument
                                                       and JE.CompanyCode        = JI.CompanyCode
                                                       and JE.FiscalYear         = JI.FiscalYear
                                                       and JI.Ledger             = '0L'

    left outer join I_Supplier                 as Supp on JI.Supplier = Supp.Supplier

    left outer join I_ProductTaxClassification as PTC  on  JI.Product  = PTC.Product
                                                       and PTC.Country = 'IN'

    left outer join ZC_GST_DOC_COND            as COND on JE.AccountingDocumentType = COND.txt2
  //                                                       and JI.TransactionTypeDetermination = COND.Ktosl
  //                                                       and JI.FinancialAccountType         = COND.koart

{
  key JE.CompanyCode,
  key JE.AccountingDocument,
  key JE.FiscalYear,
      JE.Branch                                             as BusinessPlace,
      JE.AccountingDocumentHeaderText                       as DocHeaderText,
      JE.AccountingDocumentCreationDate                     as JournalEntryDate,
      JE.AccountingDocumentType                             as JournalEntryType,
      JE.PostingDate,
      JE.AlternativeReferenceDocument                       as Reference,
      JI.Product,
      PTC.TaxClassification1                                as HSN,
      JI.Supplier,
      Supp.TaxNumber1                                       as GST_NO,

      JI.CompanyCodeCurrency,


      sum(
           case
           when COND.col = 'VendorAmount' and JI.TransactionTypeDetermination = COND.Ktosl
           and JI.FinancialAccountType = COND.koart and JE.AccountingDocumentType = COND.txt2
           then JI.AmountInCompanyCodeCurrency else 0 end ) as VendorAmount,

      sum(
           case
           when COND.col = 'RoundoffAmt' and JI.TransactionTypeDetermination = COND.Ktosl
           and JI.FinancialAccountType = COND.koart and JE.AccountingDocumentType = COND.txt2
           then JI.AmountInCompanyCodeCurrency else 0 end ) as RoundoffAmt,

      sum(
           case
           when COND.col = 'Inventory_PurchaseAmt' and JI.TransactionTypeDetermination = COND.Ktosl
           and JI.FinancialAccountType = COND.koart and JE.AccountingDocumentType = COND.txt2
           then JI.AmountInCompanyCodeCurrency else 0 end ) as Inventory_PurchaseAmt,

      sum(
           case
           when COND.col = 'CGSTTaxAmt' and JI.TransactionTypeDetermination = COND.Ktosl
           and JI.FinancialAccountType = COND.koart and JE.AccountingDocumentType = COND.txt2
           then JI.AmountInCompanyCodeCurrency else 0 end ) as CGSTTaxAmt,

      sum(
           case
           when COND.col = 'SGSTTaxAmt' and JI.TransactionTypeDetermination = COND.Ktosl
           and JI.FinancialAccountType = COND.koart and JE.AccountingDocumentType = COND.txt2
           then JI.AmountInCompanyCodeCurrency else 0 end ) as SGSTTaxAmt,

      sum(
           case
           when COND.col = 'IGSTTaxAmt' and JI.TransactionTypeDetermination = COND.Ktosl
           and JI.FinancialAccountType = COND.koart and JE.AccountingDocumentType = COND.txt2
           then JI.AmountInCompanyCodeCurrency else 0 end ) as IGSTTaxAmt,

      sum(
           case
           when COND.col = 'FreightAmt' and JI.TransactionTypeDetermination = COND.Ktosl
           and JI.FinancialAccountType = COND.koart and JE.AccountingDocumentType = COND.txt2
           then JI.AmountInCompanyCodeCurrency else 0 end ) as FreightAmt,

      sum(
           case
           when COND.col = 'CustomAmt' and JI.TransactionTypeDetermination = COND.Ktosl
           and JI.FinancialAccountType = COND.koart and JE.AccountingDocumentType = COND.txt2
           then JI.AmountInCompanyCodeCurrency else 0 end ) as CustomAmt

}
group by
  JE.CompanyCode,
  JE.AccountingDocument,
  JE.FiscalYear,
  JE.Branch,
  JE.AccountingDocumentHeaderText,
  JE.AccountingDocumentCreationDate,
  JE.AccountingDocumentType,
  JE.PostingDate,
  JE.AlternativeReferenceDocument,
  JI.Product,
  JI.Supplier,
  JI.CompanyCodeCurrency,
  PTC.TaxClassification1,
  Supp.TaxNumber1

@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MIRO GST Tax Data'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true

@UI.presentationVariant: [
  {
    sortOrder: [
      { by: 'AccountingDocument', direction: #ASC },
      { by: 'AccountingDocumentItem', direction: #ASC }
    ]
  }
]

define root view entity ZI_MIRO_GSTTAXDATA
  as select from    I_OperationalAcctgDocItem      as Item


    inner join      I_JournalEntry                 as JE            on  Item.CompanyCode        = JE.CompanyCode
                                                                    and Item.FiscalYear         = JE.FiscalYear
                                                                    and Item.AccountingDocument = JE.AccountingDocument

    inner join      I_OperationalAcctgDocItem      as Item_2        on  Item_2.CompanyCode                =  Item.CompanyCode
                                                                    and Item_2.FiscalYear                 =  Item.FiscalYear
                                                                    and Item_2.AccountingDocument         =  Item.AccountingDocument
                                                                    and Item_2.TaxItemGroup               =  Item.TaxItemGroup
                                                                    and Item_2.AccountingDocumentItemType <> 'T'

    left outer join I_OperationalAcctgDocItem      as Item_All      on  Item_All.CompanyCode                = Item.CompanyCode
                                                                    and Item_All.FiscalYear                 = Item.FiscalYear
                                                                    and Item_All.AccountingDocument         = Item.AccountingDocument
                                                                    and Item_All.TaxItemGroup               = Item.TaxItemGroup
                                                                    and Item_All.AccountingDocumentItemType = 'T'

    left outer join I_BusinessPlaceVH              as BUSPLACE      on  BUSPLACE.CompanyCode   = Item.CompanyCode
                                                                    and BUSPLACE.BusinessPlace = Item.BusinessPlace

    left outer join I_OperationalAcctgDocItem      as Item_3        on  Item_3.CompanyCode          = Item.CompanyCode
                                                                    and Item_3.FiscalYear           = Item.FiscalYear
                                                                    and Item_3.AccountingDocument   = Item.AccountingDocument
                                                                    and Item_3.FinancialAccountType = 'K'

    left outer join I_BusinessPartner              as BUSPARTNER    on BUSPARTNER.BusinessPartner = Item_3.Supplier

    left outer join I_Businesspartnertaxnumber     as gstin         on  gstin.BusinessPartner = Item_3.Supplier
                                                                    and gstin.BPTaxType       = 'IN3'

    left outer join I_TaxCodeText                  as _TaxCode      on  _TaxCode.TaxCode  = Item.TaxCode
                                                                    and _TaxCode.Language = 'E'

    left outer join I_GLAccountText                as glacc         on  glacc.GLAccount = Item.GLAccount
                                                                    and glacc.Language  = 'E'

    left outer join I_ProductText                  as mtext         on  mtext.Product  = Item_2.Product
                                                                    and mtext.Language = 'E'

    left outer join I_BusinessPartnerLegalFormText as LegalFormtext on  LegalFormtext.LegalForm = BUSPARTNER.LegalForm
                                                                    and LegalFormtext.Language  = 'E'

    left outer join I_BusinessPartnerTypeText      as bptypetext    on  bptypetext.BusinessPartnerType = BUSPARTNER.BusinessPartnerType
                                                                    and bptypetext.Language            = 'E'

    left outer join I_BuPaIdentification           as bupa          on  bupa.BusinessPartner      = BUSPARTNER.BusinessPartner
                                                                    and bupa.BPIdentificationType = 'ZMSME'

    left outer join I_SupplierCompany              as sup_com       on  sup_com.Supplier    = BUSPARTNER.BusinessPartner
                                                                    and sup_com.CompanyCode = JE.CompanyCode

{

  key JE.CompanyCode,
  key JE.FiscalYear,
  key JE.AccountingDocument,
  key Item.AccountingDocumentItem,
  key bupa.BPIdentificationNumber                                                      as MSMENumber,
  key sup_com.PaymentTerms                                                             as PaymentTerm,
  key bupa.Region                                                                      as SupplierState,
      @EndUserText.label: 'Minority Group'
  key sup_com.MinorityGroup,
  key Item.GLAccount                                                                   as TaxLedgerNo,
  key Item.TaxItemGroup,
  key Item.CompanyCodeCurrency,
  key Item.AssignmentReference                                                         as AssignmentReference,
  key Item.OriginalReferenceDocument                                                   as ReferenceDoc,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      @EndUserText.label: 'Tax Base Amt'
  key Item.OriginalTaxBaseAmtInAddlCrcy1                                               as TaxBaseAmount,
  key Item.PostingDate                                                                 as PostingDate,
  key Item.TaxCode                                                                     as TaxCode,
      // From Item_2 (Non-tax line)
      Item_3.Supplier,
      BUSPARTNER.BusinessPartnerName,

      // From Journal Entry
      JE.Branch,
      JE.DocumentReferenceID,
      JE.AccountingDocumentHeaderText,

      // From Item (Tax line)
      //      Item.GLAccount                                                               as TaxLedgerNo,
      glacc.GLAccountLongName                                                          as TaxLedgerName,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      @EndUserText.label: 'Tax Amt'
      Item_All.AmountInCompanyCodeCurrency                                             as TaxAmount,
      //      Item.CompanyCodeCurrency,
      //      Item.AssignmentReference                                                         as AssignmentReference,
      Item.BusinessPlace                                                               as BusinessPlace,
      BUSPLACE.BusinessPlaceDescription                                                as BusinessPlaceDescription,
      JE.AccountingDocumentCreationDate                                                as DocumentDate,
      JE.AccountingDocumentType                                                        as VoucherType,
      //      Item.OriginalReferenceDocument                                                   as ReferenceDoc,
      //      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      //      @EndUserText.label: 'Tax Base Amt'
      //      Item.OriginalTaxBaseAmtInAddlCrcy1                                               as TaxBaseAmount,
      //      Item.PostingDate                                                                 as PostingDate,
      //      Item.TaxCode                                                                     as TaxCode,
      _TaxCode.TaxCodeName                                                             as TaxCodeName,

      // From Item_2
      Item_2.BaseUnit                                                                  as BuM,
      @EndUserText.label: 'GSTIN'
      gstin.BPTaxNumber                                                                as GSTIN,
      Item_2.IN_HSNOrSACCode                                                           as HSN_SAC,
      @EndUserText.label: 'Document Item Text'
      Item_2.DocumentItemText                                                          as ItemText,
      Item_2.Material                                                                  as Material,
      Item_2.Plant                                                                     as Plant,
      Item_2.Product                                                                   as ProductNumber,
      mtext.ProductName                                                                as ProductName,
      Item_2.ProfitCenter,
      @Semantics.quantity.unitOfMeasure: 'BuM'
      Item_2.PurchaseOrderQty,
      Item_2.PurchasingDocument,
      Item_2.PurchasingDocumentItem,
      Item_2.PurchasingDocumentPriceUnit,
      @EndUserText.label: 'Legal Form'
      BUSPARTNER.LegalForm,
      @EndUserText.label: 'Legal Form Text'
      LegalFormtext.LegalFormDescription,
      @EndUserText.label: 'Business Partner Type'
      BUSPARTNER.BusinessPartnerType,
      @EndUserText.label: 'Business Partner Type Dec.'
      bptypetext.BusinessPartnerTypeDesc,
      //      @EndUserText.label: 'Minority Group'
      //      sup_com.MinorityGroup,

      // Added by Omkar

      Item_All.TransactionCurrency                                                     as TransactionCurrency,

      substring( cast( Item.PostingDate as abap.char(8) ), 5, 2 )                      as Month1,
      left(Item.OriginalReferenceDocument, length(Item.OriginalReferenceDocument) - 4) as SupplierInvoiceNumber,
      gstin.BPTaxNumber                                                                as SupplierPANNumber,
      JE.AccountingDocumentCreationDate                                                as SupplierInvoiceDate,
      JE.PostingDate                                                                   as PaymentDueDate,
      //      sup_com.PaymentTerms                                                             as PaymentTerm,
      //      bupa.Region                                                                      as SupplierState,
      //      bupa.BPIdentificationNumber                                                      as MSMENumber,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(cast(Item_All.WithholdingTaxBaseAmount as abap.dec(15,2)))                   as WT_TaxBasicValue,

      Item_All.WithholdingTaxCode                                                      as WT_SectionCode,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(cast(Item_All.WithholdingTaxAmount as abap.dec(15,2)))                       as WT_TaxValue,


      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZR'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else cast(0 as abap.dec(15,2))
        end
      )                                                                                as RoundoffAmt,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZF'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else cast(0 as abap.dec(15,2))
        end
      )                                                                                as FreightAmt,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZP'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else cast(0 as abap.dec(15,2))
        end
      )                                                                                as Packing,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZC'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else cast(0 as abap.dec(15,2))
        end
      )                                                                                as UnplannedCost,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZK'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else cast(0 as abap.dec(15,2))
        end
      )                                                                                as Discount,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case when Item_All.TransactionTypeDetermination  = 'JII'
             then cast( Item_All.AmountInTransactionCurrency as abap.dec(15,2) )
             else cast( 0 as abap.dec(15,2) )
        end
      )                                                                                as IGSTTaxAmt,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case when Item_All.TransactionTypeDetermination = 'JIC'
             then cast( Item_All.AmountInTransactionCurrency as abap.dec(15,2) )
             else cast( 0 as abap.dec(15,2) )
        end
      )                                                                                as CGSTTaxAmt,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case when Item_All.TransactionTypeDetermination = 'JIS'
             then cast( Item_All.AmountInTransactionCurrency as abap.dec(15,2) )
             else cast( 0 as abap.dec(15,2) )
        end
      )                                                                                as SGSTTaxAmt,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case when Item_All.TransactionTypeDetermination = 'JRI'
             then cast( Item_All.AmountInTransactionCurrency as abap.dec(15,2) )
             else cast( 0 as abap.dec(15,2) )
        end
      )                                                                                as RCM_IGST,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case when Item_All.TransactionTypeDetermination = 'JRC'
             then cast( Item_All.AmountInTransactionCurrency as abap.dec(15,2) )
             else cast( 0 as abap.dec(15,2) )
        end
      )                                                                                as RCM_CGST,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case when Item_All.TransactionTypeDetermination = 'JRS'
             then cast( Item_All.AmountInTransactionCurrency as abap.dec(15,2) )
             else cast( 0 as abap.dec(15,2) )
        end
      )                                                                                as RCM_SGST,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
        case
          when cast(Item_All.TransactionTypeDetermination as abap.char(3)) = 'JII'
               and (cast(Item_All.TaxCode as abap.char(4)) = 'TX01' or cast(Item.TaxCode as abap.char(4)) = 'TX02')
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else cast( 0 as abap.dec(15,2))
        end
      )                                                                                as Ineligible_IGST,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
          case when Item_All.TransactionTypeDetermination = 'JIC'
                and (cast(Item_All.TaxCode as abap.char(4)) = 'TX03' or cast(Item.TaxCode as abap.char(4)) = 'TX04')
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else cast( 0 as abap.dec(15,2))
        end
      )                                                                                as Ineligible_CGST,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(
          case when Item_All.TransactionTypeDetermination = 'JIS'
                and (cast(Item_All.TaxCode as abap.char(4)) = 'TX05' or cast(Item.TaxCode as abap.char(4)) = 'TX06')
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else cast( 0 as abap.dec(15,2))
        end
      )                                                                                as Ineligible_SGST,

      @EndUserText.label: 'Total (Tax Invoice Excl. Ineligible ITC)'
      @Semantics.amount.currencyCode: 'TransactionCurrency'

      cast(Item.OriginalTaxBaseAmtInAddlCrcy1 as abap.dec(15,2)) +

      sum(

      + case
          when Item_All.TransactionTypeDetermination = 'JII'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

       + case
          when Item_All.TransactionTypeDetermination = 'JIC'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

       + case
          when Item_All.TransactionTypeDetermination = 'JIS'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZP'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZF'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZC'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      - case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZK'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end
      )                                                                                as Total_Excl_ITC,

      @EndUserText.label: 'Total (Reverse Charges)'
      @Semantics.amount.currencyCode: 'TransactionCurrency'

      cast(Item.OriginalTaxBaseAmtInAddlCrcy1 as abap.dec(15,2)) +

      sum(

      + case
          when Item_All.TransactionTypeDetermination = 'JII'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

       + case
          when Item_All.TransactionTypeDetermination = 'JIC'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

       + case
          when Item_All.TransactionTypeDetermination = 'JIS'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when Item_All.TransactionTypeDetermination = 'JRI'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

       + case
          when Item_All.TransactionTypeDetermination = 'JRC'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

       + case
          when Item_All.TransactionTypeDetermination = 'JRS'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZP'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZF'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZC'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZR'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end
      )                                                                                as Total_Reverse,

      @EndUserText.label: 'Total (Ineligible ITC)'
      @Semantics.amount.currencyCode: 'TransactionCurrency'

      cast(Item.OriginalTaxBaseAmtInAddlCrcy1 as abap.dec(15,2)) +

      sum(

      + case
          when Item_All.TransactionTypeDetermination = 'JII'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

       + case
          when Item_All.TransactionTypeDetermination = 'JIC'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

       + case
          when Item_All.TransactionTypeDetermination = 'JIS'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZP'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZF'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZC'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      + case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZR'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end

      - case
          when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZK'
          then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
          else 0
      end
      )                                                                                as Total_Ineligible_ITC,

      @EndUserText.label: 'Net'
      @Semantics.amount.currencyCode: 'TransactionCurrency'

      cast(Item.OriginalTaxBaseAmtInAddlCrcy1 as abap.dec(15,2)) +

      sum(

            case
                when Item_All.TransactionTypeDetermination = 'JII'
                then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
                else 0
            end

          + case
                when Item_All.TransactionTypeDetermination = 'JIC'
                then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
                else 0
            end

          + case
                when Item_All.TransactionTypeDetermination = 'JIS'
                then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
                else 0
            end

          + case
                when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZP'
                then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
                else 0
            end

          + case
                when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZF'
                then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
                else 0
            end

          + case
                when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZC'
                then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
                else 0
            end

          - case
                when cast(Item_All.AccountingDocumentItemType as abap.char(2)) = 'ZK'
                then cast(Item_All.AmountInTransactionCurrency as abap.dec(15,2))
                else 0
            end

          - cast(Item_All.WithholdingTaxAmount as abap.dec(15,2))

      )                                                                                as NetAmount


}
where
      Item.AccountingDocumentItemType = 'T'
  and JE.TransactionCode              = 'MIRO'

group by
  JE.CompanyCode,
  JE.FiscalYear,
  JE.AccountingDocument,
  Item.AccountingDocumentItem,
  Item_3.Supplier,
  BUSPARTNER.BusinessPartnerName,
  JE.Branch,
  JE.DocumentReferenceID,
  JE.AccountingDocumentHeaderText,
  Item.TaxItemGroup,
  Item.GLAccount,
  glacc.GLAccountLongName,
  Item_All.AmountInCompanyCodeCurrency,
  Item.CompanyCodeCurrency,
  Item.AssignmentReference,
  Item.BusinessPlace,
  BUSPLACE.BusinessPlaceDescription,
  JE.AccountingDocumentCreationDate,
  JE.AccountingDocumentType,
  Item.OriginalReferenceDocument,
  Item.OriginalTaxBaseAmtInAddlCrcy1,
  Item.PostingDate,
  Item.TaxCode,
  _TaxCode.TaxCodeName,
  Item_2.BaseUnit,
  gstin.BPTaxNumber,
  Item_2.IN_HSNOrSACCode,
  Item_2.DocumentItemText,
  Item_2.Material,
  Item_2.Plant,
  Item_2.Product,
  mtext.ProductName,
  Item_2.ProfitCenter,
  Item_2.PurchaseOrderQty,
  Item_2.PurchasingDocument,
  Item_2.PurchasingDocumentItem,
  Item_2.PurchasingDocumentPriceUnit,
  BUSPARTNER.LegalForm,
  LegalFormtext.LegalFormDescription,
  BUSPARTNER.BusinessPartnerType,
  bptypetext.BusinessPartnerTypeDesc,
  sup_com.MinorityGroup,
  JE.PostingDate,
  Item_All.TransactionCurrency,
  Item_All.WithholdingTaxCode,
  sup_com.PaymentTerms,
  bupa.Region,
  bupa.BPIdentificationNumber;

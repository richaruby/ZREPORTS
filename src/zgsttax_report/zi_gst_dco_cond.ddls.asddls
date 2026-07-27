@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GST DOC TYPES AND CONDITIONS'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_GST_DCO_COND
  as select from zgst_doc_cond
{
  key srno  as Srno,
      txt2  as txt2,
      ktosl as Ktosl,
      koart as koart,
      col   as col
}

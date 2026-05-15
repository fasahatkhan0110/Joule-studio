namespace sap;

@ODM.entityName : 'BillingDocument'
@EndUserText.label : 'Billing Document'
@ObjectModel.compositionRoot : true
@ObjectModel.modelingPattern : #ANALYTICAL_DIMENSION
@EntityRelationship.entityType : 'sap.vdm.sont:BillingDocument'
@ObjectModel.representativeKey : 'BillingDocument'
@ObjectModel.tenantWideUniqueName : 'BillingDocument'
@ObjectModel.supportedCapabilities : [
  #ANALYTICAL_DIMENSION,
  #CDS_MODELING_DATA_SOURCE,
  #CDS_MODELING_ASSOCIATION_TARGET,
  #SQL_DATA_SOURCE,
  #EXTRACTION_DATA_SOURCE
]
@ObjectModel.usageType.sizeCategory : #L
entity ![s4com:apiResource:BillingDocument:v1].BillingDocument {
  _Item : Association to many ![s4com:apiResource:BillingDocument:v1].BillingDocumentItem on BillingDocument = _Item.BillingDocument;
  @EndUserText.label : 'County Code'
  @EndUserText.heading : 'Cty'
  @EndUserText.quickInfo : 'County Code'
  County : String(3);
  @EndUserText.label : 'Region'
  @EndUserText.heading : 'Rg'
  @EndUserText.quickInfo : 'Region (State, Province, County)'
  Region : String(3);
  @EndUserText.label : 'Dest. Country/Region'
  @EndUserText.heading : 'Dest. Ctry/Reg'
  @EndUserText.quickInfo : 'Destination Country/Region'
  Country : String(3);
  @EndUserText.label : 'City Code'
  @EndUserText.heading : 'Code'
  @EndUserText.quickInfo : 'City Code'
  CityCode : String(4);
  @EndUserText.label : 'Division'
  @EndUserText.heading : 'Dv'
  @EndUserText.quickInfo : 'Division'
  Division : String(2);
  @EndUserText.label : 'Dunning Key'
  @EndUserText.heading : 'Dunn.Key'
  @EndUserText.quickInfo : 'Dunning Key'
  DunningKey : String(1);
  @EndUserText.label : 'Fiscal Year'
  @EndUserText.heading : 'Year'
  @EndUserText.quickInfo : 'Fiscal Year'
  FiscalYear : String(4);
  @EndUserText.label : 'Payer'
  @EndUserText.heading : 'Payer'
  @EndUserText.quickInfo : 'Payer'
  @PersonalData.isPotentiallyPersonal : true
  PayerParty : String(10);
  @EndUserText.label : 'Company Code'
  @EndUserText.heading : 'CoCd'
  @EndUserText.quickInfo : 'Company Code'
  CompanyCode : String(4);
  @EndUserText.label : 'Dunning Area'
  @EndUserText.heading : 'Area'
  @EndUserText.quickInfo : 'Dunning Area'
  DunningArea : String(2);
  @EndUserText.label : 'Number of Pages'
  @EndUserText.heading : 'Pages'
  @EndUserText.quickInfo : 'Number of pages of invoice'
  NmbrOfPages : String(3);
  @EndUserText.label : 'Mandate Reference'
  @EndUserText.heading : 'Mandate Reference'
  @EndUserText.quickInfo : 'Unique Reference to Mandate for each Payee'
  SEPAMandate : String(35);
  @EndUserText.label : 'Sold-to Party'
  @EndUserText.heading : 'Sold-to'
  @EndUserText.quickInfo : 'Sold-to Party'
  @PersonalData.isPotentiallyPersonal : true
  SoldToParty : String(10);
  @EndUserText.label : 'Created On'
  @EndUserText.heading : 'Created On'
  @EndUserText.quickInfo : 'Record Creation Date'
  CreationDate : Date;
  @EndUserText.label : 'Time'
  @EndUserText.heading : 'Time'
  @EndUserText.quickInfo : 'Entry time'
  CreationTime : String(6);
  @EndUserText.label : 'Posting Period'
  @EndUserText.heading : 'Period'
  @EndUserText.quickInfo : 'Posting Period'
  FiscalPeriod : String(3);
  @EndUserText.label : 'Business Place'
  @EndUserText.heading : 'BP'
  @EndUserText.quickInfo : 'Business Place'
  BusinessPlace : String(4);
  @EndUserText.label : 'Created By'
  @EndUserText.heading : 'Created By'
  @EndUserText.quickInfo : 'Name of Person Responsible for Creating the Object'
  @PersonalData.isPotentiallyPersonal : true
  CreatedByUser : String(12);
  @EndUserText.label : 'Customer Group'
  @EndUserText.heading : 'CGrp'
  @EndUserText.quickInfo : 'Customer Group'
  CustomerGroup : String(2);
  @EndUserText.label : 'Logical system'
  @EndUserText.heading : 'Log.System'
  @EndUserText.quickInfo : 'Logical system'
  LogicalSystem : String(10);
  @EndUserText.label : 'Payment Method'
  @EndUserText.heading : 'PM'
  @EndUserText.quickInfo : 'Payment Method'
  PaymentMethod : String(1);
  @EndUserText.label : 'Sppl. No. Plnt'
  @EndUserText.heading : 'Supplier Number Plant'
  @EndUserText.quickInfo : 'Supplier Number of Plant'
  PlantSupplier : String(10);
  @EndUserText.label : 'Price List Type'
  @EndUserText.heading : 'PL'
  @EndUserText.quickInfo : 'Price List Type'
  PriceListType : String(2);
  @EndUserText.label : 'Sales District'
  @EndUserText.heading : 'SDst'
  @EndUserText.quickInfo : 'Sales District'
  SalesDistrict : String(6);
  @EndUserText.label : 'Fixed Value Date'
  @EndUserText.heading : 'FixValDate'
  @EndUserText.quickInfo : 'Fixed Value Date'
  FixedValueDate : Date;
  @EndUserText.label : 'Changed On'
  @EndUserText.heading : 'Chngd On'
  @EndUserText.quickInfo : 'Last Changed On'
  LastChangeDate : Date;
  @EndUserText.label : 'Trading Partner No.'
  @EndUserText.heading : 'Tr.Prt'
  @EndUserText.quickInfo : 'Company ID of Trading Partner'
  PartnerCompany : String(6);
  @EndUserText.label : 'Reversal Reason'
  @EndUserText.heading : 'Rev.Reas.'
  @EndUserText.quickInfo : 'Reason for Reversal or Inverse Posting'
  ReversalReason : String(2);
  @EndUserText.label : 'Net Value'
  @EndUserText.heading : 'Net Value'
  @EndUserText.quickInfo : 'Net Value in Document Currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  TotalNetAmount : Decimal(34, 4);
  @EndUserText.label : 'Tax Amount'
  @EndUserText.heading : 'Tax Amount'
  @EndUserText.quickInfo : 'Tax Amount in Document Currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  TotalTaxAmount : Decimal(34, 4);
  @EndUserText.label : 'Billing Document'
  @EndUserText.heading : 'Bill. Doc.'
  @EndUserText.quickInfo : 'Billing Document'
  key BillingDocument : String(10);
  @EndUserText.label : 'Contract Account'
  @EndUserText.heading : 'Cont.Account'
  @EndUserText.quickInfo : 'Contract Account Number'
  ContractAccount : String(12);
  @EndUserText.label : 'Invoice List Type'
  @EndUserText.heading : 'ILTyp'
  @EndUserText.quickInfo : 'Invoice List Type'
  InvoiceListType : String(4);
  @EndUserText.label : 'Doc. Condition No.'
  @EndUserText.heading : 'Doc.Cond.'
  @EndUserText.quickInfo : 'Number of the Document Condition'
  PricingDocument : String(10);
  @EndUserText.label : 'VAT Registration No.'
  @EndUserText.heading : 'VAT Registration No.'
  @EndUserText.quickInfo : 'VAT Registration Number'
  VATRegistration : String(20);
  @EndUserText.label : 'Issue Type'
  @EndUserText.heading : 'Issue Type'
  @EndUserText.quickInfo : 'Billing Issue Type'
  BillingIssueType : String(1) enum {
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
  };
  @EndUserText.label : 'Translation Date'
  @EndUserText.heading : 'TranslDate'
  @EndUserText.quickInfo : 'Translation Date'
  ExchangeRateDate : Date;
  @EndUserText.label : 'Exchange Rate Type'
  @EndUserText.heading : 'Exchange Rate Type'
  @EndUserText.quickInfo : 'Exchange Rate Type'
  ExchangeRateType : String(4);
  @EndUserText.label : 'Incoterms Version'
  @EndUserText.heading : 'IncoV'
  @EndUserText.quickInfo : 'Incoterms Version'
  IncotermsVersion : String(4);
  @EndUserText.label : 'Payment reference'
  @EndUserText.heading : 'Payment reference'
  @EndUserText.quickInfo : 'Payment Reference'
  PaymentReference : String(30);
  @EndUserText.label : 'Credit Control Area'
  @EndUserText.heading : 'CCAr'
  @EndUserText.quickInfo : 'Credit Control Area'
  CreditControlArea : String(4);
  @EndUserText.label : 'Invoice List Status'
  @EndUserText.heading : 'ILSt'
  @EndUserText.quickInfo : 'Invoice list status of billing document'
  InvoiceListStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Sales Organization'
  @EndUserText.heading : 'SOrg.'
  @EndUserText.quickInfo : 'Sales Organization'
  SalesOrganization : String(4);
  @EndUserText.label : 'Shipping Conditions'
  @EndUserText.heading : 'Shipping Conditions'
  @EndUserText.quickInfo : 'Shipping Conditions'
  ShippingCondition : String(2);
  @EndUserText.label : 'Document Number'
  @EndUserText.heading : 'DocumentNo'
  @EndUserText.quickInfo : 'Document Number of an Accounting Document'
  AccountingDocument : String(10);
  @EndUserText.label : 'Customer Price Group'
  @EndUserText.heading : 'CPG'
  @EndUserText.quickInfo : 'Customer Price Group'
  CustomerPriceGroup : String(2);
  @EndUserText.label : 'Incoterms Location 1'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Incoterms Location 1'
  IncotermsLocation1 : String(70);
  @EndUserText.label : 'Incoterms Location 2'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Incoterms Location 2'
  IncotermsLocation2 : String(70);
  @EndUserText.label : 'EU Triangular Deal'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Indicator: Triangular Deal Within the EU'
  IsEUTriangularDeal : Boolean;
  @EndUserText.label : 'Time Stamp'
  @EndUserText.heading : 'Time Stamp'
  @EndUserText.quickInfo : 'UTC Time Stamp in Long Form (YYYYMMDDhhmmssmmmuuun)'
  LastChangeDateTime : Timestamp;
  @EndUserText.label : 'SD Document Category'
  @EndUserText.heading : 'Doc.Cat.'
  @EndUserText.quickInfo : 'SD Document Category'
  SDDocumentCategory : String(4) enum {
    ![0] = '0';
    ![1] = '1';
    ![2] = '2';
    ![3] = '3';
    ![4] = '4';
    ![5] = '5';
    ![6] = '6';
    ![7] = '7';
    ![8] = '8';
    ![#] = '#';
    $ = '$';
    ![&] = '&';
    ![*] = '*';
    ![+] = '+';
    ![,] = ',';
    ![-] = '-';
    ![.] = '.';
    ![:] = ':';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    J = 'J';
    K = 'K';
    L = 'L';
    M = 'M';
    N = 'N';
    O = 'O';
    P = 'P';
    Q = 'Q';
    R = 'R';
    S = 'S';
    T = 'T';
    U = 'U';
    V = 'V';
    W = 'W';
    X = 'X';
    Y = 'Y';
    ![^] = '^';
    a = 'a';
    b = 'b';
    c = 'c';
    d = 'd';
    e = 'e';
    g = 'g';
    h = 'h';
    i = 'i';
    j = 'j';
    k = 'k';
    n = 'n';
    o = 'o';
    p = 'p';
    q = 'q';
    r = 'r';
    s = 's';
    t = 't';
    u = 'u';
    v = 'v';
    w = 'w';
    x = 'x';
    ![|] = '|';
    ![~] = '~';
    ![Â§] = 'Â§';
    BOS = 'BOS';
    CEM = 'CEM';
    PBD = 'PBD';
    CMMA = 'CMMA';
    CSCO = 'CSCO';
    CSCT = 'CSCT';
    CSVO = 'CSVO';
    DPCC = 'DPCC';
    DPIN = 'DPIN';
    DPRQ = 'DPRQ';
    EBDR = 'EBDR';
    GBRQ = 'GBRQ';
    ICPF = 'ICPF';
    JITC = 'JITC';
    JITP = 'JITP';
    PBDR = 'PBDR';
    PBRQ = 'PBRQ';
    SBRQ = 'SBRQ';
    SOLO = 'SOLO';
    TMFO = 'TMFO';
    TMFU = 'TMFU';
    f001 = 'f001';
    f002 = 'f002';
    f003 = 'f003';
    f004 = 'f004';
  };
  @EndUserText.label : 'Pricing Procedure'
  @EndUserText.heading : 'PriPr.'
  @EndUserText.quickInfo : 'Pricing Procedure in Pricing'
  SDPricingProcedure : String(6);
  @EndUserText.label : 'Statistics Currency'
  @EndUserText.heading : 'Curr.'
  @EndUserText.quickInfo : 'Statistics Currency'
  @Semantics.currencyCode : true
  StatisticsCurrency : String(5);
  @EndUserText.label : 'Addit. Value Days'
  @EndUserText.heading : 'AValD'
  @EndUserText.quickInfo : 'Additional Value Days'
  AdditionalValueDays : String(2);
  @EndUserText.label : 'Assignment'
  @EndUserText.heading : 'Assignment'
  @EndUserText.quickInfo : 'Assignment Number'
  AssignmentReference : String(18);
  @EndUserText.label : 'Billing Date'
  @EndUserText.heading : 'Billing Date'
  @EndUserText.quickInfo : 'Billing Date'
  BillingDocumentDate : Date;
  @EndUserText.label : 'Billing Type'
  @EndUserText.heading : 'BillT'
  @EndUserText.quickInfo : 'Billing Type'
  BillingDocumentType : String(4);
  @EndUserText.label : 'Distribution Channel'
  @EndUserText.heading : 'DChl'
  @EndUserText.quickInfo : 'Distribution Channel'
  DistributionChannel : String(2);
  @EndUserText.label : 'Reference'
  @EndUserText.heading : 'Reference'
  @EndUserText.quickInfo : 'Reference Document Number'
  DocumentReferenceID : String(16);
  @EndUserText.label : '{i18n>I_BILLINGDOCUMENT.PRICINGISINCOMPLETE@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_BILLINGDOCUMENT.PRICINGISINCOMPLETE@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_BILLINGDOCUMENT.PRICINGISINCOMPLETE@ENDUSERTEXT.QUICKINFO}'
  @ObjectModel.upperCase : true
  @Semantics.booleanIndicator : true
  PricingIsIncomplete : String(128);
  @EndUserText.label : 'Tax Departure C/R'
  @EndUserText.heading : 'TDC'
  @EndUserText.quickInfo : 'Tax Departure Country/Region'
  TaxDepartureCountry : String(3);
  @EndUserText.label : 'Document Currency'
  @EndUserText.heading : 'Crcy'
  @EndUserText.quickInfo : 'SD Document Currency'
  @Semantics.currencyCode : true
  TransactionCurrency : String(5);
  @EndUserText.label : 'Terms of Payment'
  @EndUserText.heading : 'Terms of Payment'
  @EndUserText.quickInfo : 'Key for Terms of Payment'
  CustomerPaymentTerms : String(4);
  @EndUserText.label : 'Dev. Posting Date'
  @EndUserText.heading : 'Deviating Posting Date for Financial Accounting'
  @EndUserText.quickInfo : 'Deviating Posting Date for Financial Accounting'
  DeviatingPostingDate : Date;
  @EndUserText.label : 'HierarchyTypePricing'
  @EndUserText.heading : 'HPr'
  @EndUserText.quickInfo : 'Hierarchy type for pricing'
  HierarchyTypePricing : String(1);
  @EndUserText.label : 'Relevant for Accrual'
  @EndUserText.heading : 'Is Relevant for Accrual'
  @EndUserText.quickInfo : 'Is relevant for accrual'
  IsRelevantForAccrual : Boolean;
  @EndUserText.label : 'Status'
  @EndUserText.heading : 'Status'
  @EndUserText.quickInfo : 'SD Billing Status'
  OverallBillingStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
  };
  @EndUserText.label : 'Dunning Block'
  @EndUserText.heading : 'Block'
  @EndUserText.quickInfo : 'Dunning Block'
  DunningBlockingReason : String(1);
  @EndUserText.label : 'Clearing Status'
  @EndUserText.heading : 'Clearing Status'
  @EndUserText.quickInfo : 'Clearing Status of Billing Document'
  InvoiceClearingStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Origin Sales Tax No.'
  @EndUserText.heading : 'OSI'
  @EndUserText.quickInfo : 'Origin of Sales Tax Number'
  VATRegistrationOrigin : String(1) enum {
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    J = 'J';
    K = 'K';
    L = 'L';
  };
  @EndUserText.label : 'Accounting Exchange Rate'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Exchange Rate for FI Postings'
  AccountingExchangeRate : Decimal(9, 5);
  @EndUserText.label : 'Inv. List Bill. Date'
  @EndUserText.heading : 'InvList BD'
  @EndUserText.quickInfo : 'Billing date for the invoice list'
  InvoiceListBillingDate : Date;
  @EndUserText.label : 'Overall Status'
  @EndUserText.heading : 'OS'
  @EndUserText.quickInfo : 'Overall Processing Status (Header/All Items)'
  OverallSDProcessStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Ctry/Rgn Sls Tax No.'
  @EndUserText.heading : 'STC'
  @EndUserText.quickInfo : 'Country/Region of Sales Tax ID Number'
  VATRegistrationCountry : String(3);
  @EndUserText.label : 'Posting Status'
  @EndUserText.heading : 'PS'
  @EndUserText.quickInfo : 'Posting Status of Billing Document'
  AccountingPostingStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Billing Category'
  @EndUserText.heading : 'BlCat'
  @EndUserText.quickInfo : 'Billing Category'
  BillingDocumentCategory : String(1) enum {
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    I = 'I';
    K = 'K';
    L = 'L';
    N = 'N';
    O = 'O';
    P = 'P';
    R = 'R';
    S = 'S';
    U = 'U';
    W = 'W';
    X = 'X';
  };
  @EndUserText.label : 'Agreement'
  @EndUserText.heading : 'Agreement'
  @EndUserText.quickInfo : 'Agreement (various conditions grouped together)'
  CustomerRebateAgreement : String(10);
  @EndUserText.label : 'Incoterms'
  @EndUserText.heading : 'IncoT'
  @EndUserText.quickInfo : 'Incoterms (Part 1)'
  IncotermsClassification : String(3);
  @EndUserText.label : 'Customer Reference'
  @EndUserText.heading : 'Customer Reference'
  @EndUserText.quickInfo : 'Customer Reference'
  PurchaseOrderByCustomer : String(35);
  @EndUserText.label : 'Posting Status'
  @EndUserText.heading : 'PsSt'
  @EndUserText.quickInfo : 'Status for Transfer to Accounting'
  AccountingTransferStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    K = 'K';
    L = 'L';
    M = 'M';
    N = 'N';
    O = 'O';
    T = 'T';
  };
  @EndUserText.label : 'Canceled Bill. Doc.'
  @EndUserText.heading : 'CancBillDc'
  @EndUserText.quickInfo : 'Number of canceled billing document'
  CancelledBillingDocument : String(10);
  @EndUserText.label : 'Incoterms (Part 2)'
  @EndUserText.heading : 'Inco. 2'
  @EndUserText.quickInfo : 'Incoterms (Part 2)'
  IncotermsTransferLocation : String(28);
  @EndUserText.label : 'Financial Doc. No.'
  @EndUserText.heading : 'FD No.'
  @EndUserText.quickInfo : 'Financial doc. processing: Internal financial doc. number'
  InternalFinancialDocument : String(10);
  @EndUserText.label : 'Canceled'
  @EndUserText.heading : 'Can'
  @EndUserText.quickInfo : 'Billing document is canceled'
  BillingDocumentIsCancelled : Boolean;
  @EndUserText.label : 'Draft Indicator'
  @EndUserText.heading : 'Is Draft'
  @EndUserText.quickInfo : 'IsDraft Indicator'
  BillingDocumentIsTemporary : Boolean;
  @EndUserText.label : 'Tax Class.1 Customer'
  @EndUserText.heading : 'Tx2Cs'
  @EndUserText.quickInfo : 'Tax Classification 1 for Customer'
  CustomerTaxClassification1 : String(1);
  @EndUserText.label : 'Tax Class.2 Customer'
  @EndUserText.heading : 'Tx2Cs'
  @EndUserText.quickInfo : 'Tax Classification 2 for Customer'
  CustomerTaxClassification2 : String(1);
  @EndUserText.label : 'Tax Class.3 Customer'
  @EndUserText.heading : 'Tx3Cs'
  @EndUserText.quickInfo : 'Tax Classification 3 for Customer'
  CustomerTaxClassification3 : String(1);
  @EndUserText.label : 'Tax Class.4 Customer'
  @EndUserText.heading : 'Tx4Cs'
  @EndUserText.quickInfo : 'Tax Classification 4 for Customer'
  CustomerTaxClassification4 : String(1);
  @EndUserText.label : 'Tax Class.5 Customer'
  @EndUserText.heading : 'Tx5Cs'
  @EndUserText.quickInfo : 'Tax Classification 5 for Customer'
  CustomerTaxClassification5 : String(1);
  @EndUserText.label : 'Tax Class.6 Customer'
  @EndUserText.heading : 'Tx6Cs'
  @EndUserText.quickInfo : 'Tax Classification 6 for Customer'
  CustomerTaxClassification6 : String(1);
  @EndUserText.label : 'Tax Class.7 Customer'
  @EndUserText.heading : 'Tx7Cs'
  @EndUserText.quickInfo : 'Tax Classification 7 for Customer'
  CustomerTaxClassification7 : String(1);
  @EndUserText.label : 'Tax Class.8 Customer'
  @EndUserText.heading : 'Tx8Cs'
  @EndUserText.quickInfo : 'Tax Classification 8 for Customer'
  CustomerTaxClassification8 : String(1);
  @EndUserText.label : 'Tax Class.9 Customer'
  @EndUserText.heading : 'Tx9Cs'
  @EndUserText.quickInfo : 'Tax Classification 9 for Customer'
  CustomerTaxClassification9 : String(1);
  @EndUserText.label : 'Currency'
  @EndUserText.heading : 'Curr.'
  @EndUserText.quickInfo : 'Currency of statistical values for foreign trade'
  @Semantics.currencyCode : true
  ForeignTradeStstclCurrency : String(5);
  @EndUserText.label : 'Set Exchange Rate'
  @EndUserText.heading : 'SRate'
  @EndUserText.quickInfo : 'Exchange Rate Setting'
  AccountingExchangeRateIsSet : Boolean;
  @EndUserText.label : 'Intrastat Exclusion'
  @EndUserText.heading : 'exclude from Intrastat'
  @EndUserText.quickInfo : 'Exclude from Intrastat Reporting'
  IsIntrastatReportingExcluded : Boolean;
  @EndUserText.label : 'Intrastat Relevance'
  @EndUserText.heading : 'relevant for Intrastat'
  @EndUserText.quickInfo : 'Relevant for Intrastat Reporting'
  IsIntrastatReportingRelevant : Boolean;
  @EndUserText.label : 'Man. Invoice Maint.'
  @EndUserText.heading : 'InM'
  @EndUserText.quickInfo : 'Manual Invoice Maintenance'
  ManualInvoiceMaintIsRelevant : Boolean;
  @EndUserText.label : 'Combination Criteria'
  @EndUserText.heading : 'Combination Criteria in the Billing Doc.'
  @EndUserText.quickInfo : 'Combination criteria in the billing document'
  BillingDocCombinationCriteria : String(40);
  @EndUserText.label : 'Pricing â All Items'
  @EndUserText.heading : 'PI'
  @EndUserText.quickInfo : 'Pricing Incompletion Status (All Items)'
  OverallPricingIncompletionSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'All Items'
  @EndUserText.heading : 'AI'
  @EndUserText.quickInfo : 'Incompletion Status (All Items)'
  OvrlItmGeneralIncompletionSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Acct Assmt Grp Cust.'
  @EndUserText.heading : 'AAGC'
  @EndUserText.quickInfo : 'Account Assignment Group for Customer'
  CustomerAccountAssignmentGroup : String(2);
};

@EndUserText.label : 'Billing Document Item'
@ObjectModel.modelingPattern : #ANALYTICAL_DIMENSION
@EntityRelationship.entityType : 'sap.vdm.sont:BillingDocumentItem'
@ObjectModel.representativeKey : 'BillingDocumentItem'
@ObjectModel.tenantWideUniqueName : 'BillingDocumentItem'
@ObjectModel.supportedCapabilities : [
  #ANALYTICAL_DIMENSION,
  #CDS_MODELING_DATA_SOURCE,
  #CDS_MODELING_ASSOCIATION_TARGET,
  #SQL_DATA_SOURCE,
  #EXTRACTION_DATA_SOURCE
]
@ObjectModel.usageType.sizeCategory : #XL
entity ![s4com:apiResource:BillingDocument:v1].BillingDocumentItem {
  @EndUserText.label : 'Batch'
  @EndUserText.heading : 'Batch'
  @EndUserText.quickInfo : 'Batch Number'
  Batch : String(10);
  @EndUserText.label : 'Plant'
  @EndUserText.heading : 'Plnt'
  @EndUserText.quickInfo : 'Plant'
  Plant : String(4);
  @EndUserText.label : 'County Code'
  @EndUserText.heading : 'Cty'
  @EndUserText.quickInfo : 'County Code'
  County : String(3);
  @EndUserText.label : 'Region'
  @EndUserText.heading : 'Rg'
  @EndUserText.quickInfo : 'Region (State, Province, County)'
  Region : String(3);
  @EndUserText.label : 'Dest. Country/Region'
  @EndUserText.heading : 'Dest. Ctry/Reg'
  @EndUserText.quickInfo : 'Destination Country/Region'
  Country : String(3);
  @EndUserText.label : 'Order'
  @EndUserText.heading : 'Order'
  @EndUserText.quickInfo : 'Order Number'
  OrderID : String(12);
  @EndUserText.label : 'Product'
  @EndUserText.heading : 'Product'
  @EndUserText.quickInfo : 'Product Number'
  Product : String(40);
  @EndUserText.label : 'Tax Code'
  @EndUserText.heading : 'Tx'
  @EndUserText.quickInfo : 'Tax on Sales/Purchases Code'
  TaxCode : String(2);
  @EndUserText.label : 'Base Unit of Measure'
  @EndUserText.heading : 'BUn'
  @EndUserText.quickInfo : 'Base Unit of Measure'
  @Semantics.unitOfMeasure : true
  BaseUnit : String(3);
  @EndUserText.label : 'City Code'
  @EndUserText.heading : 'Code'
  @EndUserText.quickInfo : 'City Code'
  CityCode : String(4);
  @EndUserText.label : 'Division'
  @EndUserText.heading : 'Dv'
  @EndUserText.quickInfo : 'Division'
  Division : String(2);
  @EndUserText.label : 'Material'
  @EndUserText.heading : 'Material'
  @EndUserText.quickInfo : 'Material Number'
  Material : String(40);
  @EndUserText.label : 'Net Value'
  @EndUserText.heading : 'Net Value'
  @EndUserText.quickInfo : 'Net Value of Billing item in Document Currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  NetAmount : Decimal(34, 4);
  @EndUserText.label : 'City of Deliv. Plant'
  @EndUserText.heading : 'Cty'
  @EndUserText.quickInfo : 'City in which plant is located'
  PlantCity : String(4);
  @EndUserText.label : 'Sales Deal'
  @EndUserText.heading : 'Sales Deal'
  @EndUserText.quickInfo : 'Sales Deal'
  SalesDeal : String(10);
  @EndUserText.label : 'Tax Amount'
  @EndUserText.heading : 'Tax Amount'
  @EndUserText.quickInfo : 'Tax Amount in Document Currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  TaxAmount : Decimal(34, 4);
  @EndUserText.label : 'Cost'
  @EndUserText.heading : 'Cost'
  @EndUserText.quickInfo : 'Cost in Document Currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  CostAmount : Decimal(34, 4);
  @EndUserText.label : 'Cost Center'
  @EndUserText.heading : 'Cost Ctr'
  @EndUserText.quickInfo : 'Cost Center'
  CostCenter : String(10);
  @EndUserText.label : 'Volume'
  @EndUserText.heading : 'Volume'
  @EndUserText.quickInfo : 'Volume'
  @Semantics.quantity.unitOfMeasure : 'ItemVolumeUnit'
  ItemVolume : Decimal(15, 3);
  @EndUserText.label : 'Payer'
  @EndUserText.heading : 'Payer'
  @EndUserText.quickInfo : 'Payer'
  @PersonalData.isPotentiallyPersonal : true
  PayerParty : String(10);
  @EndUserText.label : 'Sales Group'
  @EndUserText.heading : 'SGrp'
  @EndUserText.quickInfo : 'Sales Group'
  SalesGroup : String(3);
  @EndUserText.label : 'WBS Element'
  @EndUserText.heading : 'WBS Element'
  @EndUserText.quickInfo : 'Work Breakdown Structure Element (WBS Element)'
  WBSElement : String(8);
  @EndUserText.label : 'Reason 0 VAT'
  @EndUserText.heading : 'RZ'
  @EndUserText.quickInfo : 'Reason for Zero VAT'
  ZeroVATRsn : String(1);
  @EndUserText.label : 'Bill-to Party'
  @EndUserText.heading : 'Bill-to'
  @EndUserText.quickInfo : 'Bill-to Party'
  @PersonalData.isPotentiallyPersonal : true
  BillToParty : String(10);
  @EndUserText.label : 'Bill. Plan No.'
  @EndUserText.heading : 'Bill. Plan'
  @EndUserText.quickInfo : 'Billing Plan Number / Invoicing Plan Number'
  BillingPlan : String(10);
  @EndUserText.label : 'Company Code'
  @EndUserText.heading : 'CoCd'
  @EndUserText.quickInfo : 'Company Code'
  CompanyCode : String(4);
  @EndUserText.label : 'Gross Value'
  @EndUserText.heading : 'Gross Value'
  @EndUserText.quickInfo : 'Gross Value of the Billing Item in Document Currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  GrossAmount : Decimal(34, 4);
  @EndUserText.label : 'County of Dlv. Plant'
  @EndUserText.heading : 'Cty'
  @EndUserText.quickInfo : 'County in which plant is located'
  PlantCounty : String(3);
  @EndUserText.label : 'Region of Dlv. Plant'
  @EndUserText.heading : 'Reg'
  @EndUserText.quickInfo : 'Region in which plant is located'
  PlantRegion : String(3);
  @EndUserText.label : 'Pricing Date'
  @EndUserText.heading : 'Pricing Dt'
  @EndUserText.quickInfo : 'Date for Pricing and Exchange Rate'
  PricingDate : Date;
  @EndUserText.label : 'Sales Office'
  @EndUserText.heading : 'SOff.'
  @EndUserText.quickInfo : 'Sales Office'
  SalesOffice : String(4);
  @EndUserText.label : 'Ship-to Party'
  @EndUserText.heading : 'Ship-to'
  @EndUserText.quickInfo : 'Ship-to Party'
  @PersonalData.isPotentiallyPersonal : true
  ShipToParty : String(10);
  @EndUserText.label : 'Product Sold'
  @EndUserText.heading : 'Product Sold'
  @EndUserText.quickInfo : 'Sales Billing: Product Sold'
  SoldProduct : String(40);
  @EndUserText.label : 'Sold-to Party'
  @EndUserText.heading : 'Sold-to'
  @EndUserText.quickInfo : 'Sold-to Party'
  @PersonalData.isPotentiallyPersonal : true
  SoldToParty : String(10);
  @EndUserText.label : 'BOM Explosion Number'
  @EndUserText.heading : 'BOMExpNo'
  @EndUserText.quickInfo : 'BOM Explosion Number'
  BOMExplosion : String(8);
  @EndUserText.label : 'Business Area'
  @EndUserText.heading : 'BusA'
  @EndUserText.quickInfo : 'Business Area'
  BusinessArea : String(4);
  @EndUserText.label : 'Created On'
  @EndUserText.heading : 'Created On'
  @EndUserText.quickInfo : 'Record Creation Date'
  CreationDate : Date;
  @EndUserText.label : 'Time'
  @EndUserText.heading : 'Time'
  @EndUserText.quickInfo : 'Entry time'
  CreationTime : String(6);
  @EndUserText.label : 'Product Group'
  @EndUserText.heading : 'Prd Group'
  @EndUserText.quickInfo : 'Product Group'
  ProductGroup : String(9);
  @EndUserText.label : 'Profit Center'
  @EndUserText.heading : 'Profit Ctr'
  @EndUserText.quickInfo : 'Profit Center'
  ProfitCenter : String(10);
  @EndUserText.label : 'Transit Plant'
  @EndUserText.heading : 'Trnst Plnt'
  @EndUserText.quickInfo : 'Transit Plant'
  TransitPlant : String(4);
  @EndUserText.label : 'Commodity Code'
  @EndUserText.heading : 'Commodity Code'
  @EndUserText.quickInfo : 'Commodity Code'
  CommodityCode : String(30);
  @EndUserText.label : 'Created By'
  @EndUserText.heading : 'Created By'
  @EndUserText.quickInfo : 'Name of Person Responsible for Creating the Object'
  @PersonalData.isPotentiallyPersonal : true
  CreatedByUser : String(12);
  @EndUserText.label : 'Customer Group'
  @EndUserText.heading : 'CGrp'
  @EndUserText.quickInfo : 'Customer Group'
  CustomerGroup : String(2);
  @EndUserText.label : 'Net Weight'
  @EndUserText.heading : 'Net Weight'
  @EndUserText.quickInfo : 'Net Weight'
  @Semantics.quantity.unitOfMeasure : 'ItemWeightUnit'
  ItemNetWeight : Decimal(15, 3);
  @EndUserText.label : 'Material Group'
  @EndUserText.heading : 'Matl Group'
  @EndUserText.quickInfo : 'Material Group'
  MaterialGroup : String(9);
  @EndUserText.label : 'Sales District'
  @EndUserText.heading : 'SDst'
  @EndUserText.quickInfo : 'Sales District'
  SalesDistrict : String(6);
  @EndUserText.label : 'Sales Document'
  @EndUserText.heading : 'Sales Doc.'
  @EndUserText.quickInfo : 'Sales Document'
  SalesDocument : String(10);
  @EndUserText.label : 'Sales Employee'
  @EndUserText.heading : 'SalesEmpl.'
  @EndUserText.quickInfo : 'Sales Employee'
  @PersonalData.isPotentiallyPersonal : true
  SalesEmployee : String(8);
  @EndUserText.label : 'Shipping Point'
  @EndUserText.heading : 'ShPt'
  @EndUserText.quickInfo : 'Shipping Point / Receiving Point'
  ShippingPoint : String(4);
  @EndUserText.label : 'Volume Unit'
  @EndUserText.heading : 'VUn'
  @EndUserText.quickInfo : 'Volume Unit'
  @Semantics.unitOfMeasure : true
  ItemVolumeUnit : String(3);
  @EndUserText.label : 'Unit of Weight'
  @EndUserText.heading : 'WUn'
  @EndUserText.quickInfo : 'Unit of Weight'
  @Semantics.unitOfMeasure : true
  ItemWeightUnit : String(3);
  @EndUserText.label : 'Region of Origin'
  @EndUserText.heading : 'ROr'
  @EndUserText.quickInfo : 'Region of Origin of Material (Non-Preferential Origin)'
  RegionOfOrigin : String(3);
  @EndUserText.label : 'Promotion'
  @EndUserText.heading : 'Promotion'
  @EndUserText.quickInfo : 'Promotion'
  SalesPromotion : String(10);
  @EndUserText.label : 'Billing Document'
  @EndUserText.heading : 'Bill. Doc.'
  @EndUserText.quickInfo : 'Billing Document'
  @ObjectModel.foreignKey.association : '_BillingDocument'
  key BillingDocument : String(10);
  @EndUserText.label : 'Item'
  @EndUserText.heading : 'Item'
  @EndUserText.quickInfo : 'Item for billing plan/invoice plan/payment cards'
  BillingPlanItem : String(6);
  @EndUserText.label : 'Billing Rule'
  @EndUserText.heading : 'BR'
  @EndUserText.quickInfo : 'Rule in billing plan/invoice plan'
  BillingPlanRule : String(1) enum {
    ![1] = '1';
    ![2] = '2';
    ![3] = '3';
    ![4] = '4';
    ![5] = '5';
    ![6] = '6';
  };
  @EndUserText.label : 'Invoiced Quantity'
  @EndUserText.heading : 'Invoiced Quantity'
  @EndUserText.quickInfo : 'Actual Invoiced Quantity'
  @Semantics.quantity.unitOfMeasure : 'BillingQuantityUnit'
  BillingQuantity : Decimal(13, 3);
  @EndUserText.label : 'Controlling Area'
  @EndUserText.heading : 'COAr'
  @EndUserText.quickInfo : 'Controlling Area'
  ControllingArea : String(4);
  @EndUserText.label : 'Cntry/Reg of Origin'
  @EndUserText.heading : 'Orig'
  @EndUserText.quickInfo : 'Country/Region of Origin of Material (Non-Preferential Ori.)'
  CountryOfOrigin : String(3);
  @EndUserText.label : 'Higher-Level Item'
  @EndUserText.heading : 'HgLvIt'
  @EndUserText.quickInfo : 'Higher-Level Item in Bill of Material Structures'
  HigherLevelItem : String(6);
  @EndUserText.label : 'Gross Weight'
  @EndUserText.heading : 'Gross Weight'
  @EndUserText.quickInfo : 'Gross Weight'
  @Semantics.quantity.unitOfMeasure : 'ItemWeightUnit'
  ItemGrossWeight : Decimal(15, 3);
  @EndUserText.label : 'Doc. Condition No.'
  @EndUserText.heading : 'Doc.Cond.'
  @EndUserText.quickInfo : 'Number of the Document Condition'
  PricingDocument : String(10);
  @EndUserText.label : 'Retail Promotion'
  @EndUserText.heading : 'Promotion'
  @EndUserText.quickInfo : 'Retail Promotion'
  RetailPromotion : String(10);
  @EndUserText.label : 'Service Document'
  @EndUserText.heading : 'Service Document'
  @EndUserText.quickInfo : 'Service Document ID'
  ServiceDocument : String(10);
  @EndUserText.label : 'Storage Location'
  @EndUserText.heading : 'Storage Location'
  @EndUserText.quickInfo : 'Storage Location'
  StorageLocation : String(4);
  @EndUserText.label : 'Subtotal 1'
  @EndUserText.heading : 'Subtotal 1'
  @EndUserText.quickInfo : 'Subtotal 1 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal1Amount : Decimal(34, 4);
  @EndUserText.label : 'Subtotal 2'
  @EndUserText.heading : 'Subtotal 2'
  @EndUserText.quickInfo : 'Subtotal 2 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal2Amount : Decimal(34, 4);
  @EndUserText.label : 'Subtotal 3'
  @EndUserText.heading : 'Subtotal 3'
  @EndUserText.quickInfo : 'Subtotal 3 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal3Amount : Decimal(34, 4);
  @EndUserText.label : 'Subtotal 4'
  @EndUserText.heading : 'Subtotal 4'
  @EndUserText.quickInfo : 'Subtotal 4 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal4Amount : Decimal(34, 4);
  @EndUserText.label : 'Subtotal 5'
  @EndUserText.heading : 'Subtotal 5'
  @EndUserText.quickInfo : 'Subtotal 5 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal5Amount : Decimal(34, 4);
  @EndUserText.label : 'Subtotal 6'
  @EndUserText.heading : 'Subtotal 6'
  @EndUserText.quickInfo : 'Subtotal 6 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal6Amount : Decimal(34, 4);
  @EndUserText.label : 'Tax Jurisdiction'
  @EndUserText.heading : 'Tax Jur.'
  @EndUserText.quickInfo : 'Tax Jurisdiction'
  TaxJurisdiction : String(15);
  @EndUserText.label : 'Departure Ctry/Reg.'
  @EndUserText.heading : 'DeCR'
  @EndUserText.quickInfo : 'Departure Country/Region (from which the goods are sent)'
  DepartureCountry : String(3);
  @EndUserText.label : 'Originating document'
  @EndUserText.heading : 'OriginDoc.'
  @EndUserText.quickInfo : 'Originating Document'
  OriginSDDocument : String(10);
  @EndUserText.label : 'Pricing Relevance'
  @EndUserText.heading : 'Prcg.'
  @EndUserText.quickInfo : 'Pricing Relevance'
  PricingRelevance : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    X = 'X';
  };
  @EndUserText.label : 'Provider Contract'
  @EndUserText.heading : 'Provider Contract'
  @EndUserText.quickInfo : 'Identification of a Provider Contract'
  ProviderContract : String(20);
  @EndUserText.label : 'Order Reason'
  @EndUserText.heading : 'OrdRs'
  @EndUserText.quickInfo : 'Order Reason (Reason for the Business Transaction)'
  SDDocumentReason : String(3);
  _BillingDocument : Association[1..1] to ![s4com:apiResource:BillingDocument:v1].BillingDocument on BillingDocument = _BillingDocument.BillingDocument;
  @EndUserText.label : 'Region Order'
  @EndUserText.heading : 'RO'
  @EndUserText.quickInfo : 'Region of Sales Order'
  BillToPartyRegion : String(3);
  @EndUserText.label : '{i18n>I_BILLINGDOCUMENTITEM.CUSTOMSPREFERENCE@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_BILLINGDOCUMENTITEM.CUSTOMSPREFERENCE@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_BILLINGDOCUMENTITEM.CUSTOMSPREFERENCE@ENDUSERTEXT.QUICKINFO}'
  @ObjectModel.upperCase : true
  CustomsPreference : String(128);
  @EndUserText.label : 'Rebate Basis'
  @EndUserText.heading : 'Reb. Basis'
  @EndUserText.quickInfo : 'Rebate Basis 1'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  RebateBasisAmount : Decimal(34, 4);
  @EndUserText.label : 'Sales Document Item'
  @EndUserText.heading : 'SDItem'
  @EndUserText.quickInfo : 'Sales Document Item'
  SalesDocumentItem : String(6);
  @EndUserText.label : 'Sales Organization'
  @EndUserText.heading : 'SOrg.'
  @EndUserText.quickInfo : 'Sales Organization'
  SalesOrganization : String(4);
  @EndUserText.label : 'Volume Rebate Group'
  @EndUserText.heading : 'VRG'
  @EndUserText.quickInfo : 'Volume rebate group'
  VolumeRebateGroup : String(2);
  @EndUserText.label : 'Dest. Ctry/Reg. Ord.'
  @EndUserText.heading : 'DCRO'
  @EndUserText.quickInfo : 'Destination Country/Region of Sales Order'
  BillToPartyCountry : String(3);
  @EndUserText.label : 'Credit Price'
  @EndUserText.heading : 'Credit Price'
  @EndUserText.quickInfo : 'Item credit price'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  CreditRelatedPrice : Decimal(34, 4);
  @EndUserText.label : 'Customer Price Group'
  @EndUserText.heading : 'CPG'
  @EndUserText.quickInfo : 'Customer Price Group'
  CustomerPriceGroup : String(2);
  @EndUserText.label : 'SD Document Category'
  @EndUserText.heading : 'Doc.Cat.'
  @EndUserText.quickInfo : 'SD Document Category'
  SDDocumentCategory : String(4) enum {
    ![0] = '0';
    ![1] = '1';
    ![2] = '2';
    ![3] = '3';
    ![4] = '4';
    ![5] = '5';
    ![6] = '6';
    ![7] = '7';
    ![8] = '8';
    ![#] = '#';
    $ = '$';
    ![&] = '&';
    ![*] = '*';
    ![+] = '+';
    ![,] = ',';
    ![-] = '-';
    ![.] = '.';
    ![:] = ':';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    J = 'J';
    K = 'K';
    L = 'L';
    M = 'M';
    N = 'N';
    O = 'O';
    P = 'P';
    Q = 'Q';
    R = 'R';
    S = 'S';
    T = 'T';
    U = 'U';
    V = 'V';
    W = 'W';
    X = 'X';
    Y = 'Y';
    ![^] = '^';
    a = 'a';
    b = 'b';
    c = 'c';
    d = 'd';
    e = 'e';
    g = 'g';
    h = 'h';
    i = 'i';
    j = 'j';
    k = 'k';
    n = 'n';
    o = 'o';
    p = 'p';
    q = 'q';
    r = 'r';
    s = 's';
    t = 't';
    u = 'u';
    v = 'v';
    w = 'w';
    x = 'x';
    ![|] = '|';
    ![~] = '~';
    ![Â§] = 'Â§';
    BOS = 'BOS';
    CEM = 'CEM';
    PBD = 'PBD';
    CMMA = 'CMMA';
    CSCO = 'CSCO';
    CSCT = 'CSCT';
    CSVO = 'CSVO';
    DPCC = 'DPCC';
    DPIN = 'DPIN';
    DPRQ = 'DPRQ';
    EBDR = 'EBDR';
    GBRQ = 'GBRQ';
    ICPF = 'ICPF';
    JITC = 'JITC';
    JITP = 'JITP';
    PBDR = 'PBDR';
    PBRQ = 'PBRQ';
    SBRQ = 'SBRQ';
    SOLO = 'SOLO';
    TMFO = 'TMFO';
    TMFU = 'TMFU';
    f001 = 'f001';
    f002 = 'f002';
    f003 = 'f003';
    f004 = 'f004';
  };
  @EndUserText.label : 'Value Chain Category'
  @EndUserText.heading : 'Value Chain Category'
  @EndUserText.quickInfo : 'Value Chain Category'
  ValueChainCategory : String(4);
  @EndUserText.label : '{i18n>I_BILLINGDOCUMENTITEM.YY1_SOLBUNDITM_BDI@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_BILLINGDOCUMENTITEM.YY1_SOLBUNDITM_BDI@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_BILLINGDOCUMENTITEM.YY1_SOLBUNDITM_BDI@ENDUSERTEXT.QUICKINFO}'
  YY1_SolBundItm_BDI : String(128);
  @EndUserText.label : 'Billing Date'
  @EndUserText.heading : 'Billing Date'
  @EndUserText.quickInfo : 'Billing Date'
  BillingDocumentDate : Date;
  @EndUserText.label : 'Item'
  @EndUserText.heading : 'Item'
  @EndUserText.quickInfo : 'Billing Item'
  @ObjectModel.text.element : [ 'BillingDocumentItemText' ]
  key BillingDocumentItem : String(6);
  @EndUserText.label : 'Billing Type'
  @EndUserText.heading : 'BillT'
  @EndUserText.quickInfo : 'Billing Type'
  BillingDocumentType : String(4);
  @EndUserText.label : 'Sales unit'
  @EndUserText.heading : 'SU'
  @EndUserText.quickInfo : 'Sales unit'
  @Semantics.unitOfMeasure : true
  BillingQuantityUnit : String(3);
  @EndUserText.label : 'Distribution Channel'
  @EndUserText.heading : 'DChl'
  @EndUserText.quickInfo : 'Distribution Channel'
  DistributionChannel : String(2);
  @EndUserText.label : '{i18n>I_BILLINGDOCUMENTITEM.PRICINGISINCOMPLETE@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_BILLINGDOCUMENTITEM.PRICINGISINCOMPLETE@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_BILLINGDOCUMENTITEM.PRICINGISINCOMPLETE@ENDUSERTEXT.QUICKINFO}'
  @ObjectModel.upperCase : true
  @Semantics.booleanIndicator : true
  PricingIsIncomplete : String(128);
  @EndUserText.label : 'Reference Document'
  @EndUserText.heading : 'Ref. Doc.'
  @EndUserText.quickInfo : 'Document Number of Reference Document'
  ReferenceSDDocument : String(10);
  @EndUserText.label : 'Replacement Part'
  @EndUserText.heading : 'R'
  @EndUserText.quickInfo : 'Replacement part'
  ReplacementPartType : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
  };
  @EndUserText.label : 'Employee Responsible'
  @EndUserText.heading : 'Empl.Resp.'
  @EndUserText.quickInfo : 'Employee Responsible'
  @PersonalData.isPotentiallyPersonal : true
  ResponsibleEmployee : String(8);
  @EndUserText.label : 'Service Doc. Item'
  @EndUserText.heading : 'Service Document Item'
  @EndUserText.quickInfo : 'Service Document Item ID'
  ServiceDocumentItem : String(6);
  @EndUserText.label : 'Service Doc. Type'
  @EndUserText.heading : 'Service Document Type'
  @EndUserText.quickInfo : 'Service Document Type'
  ServiceDocumentType : String(4);
  @EndUserText.label : 'Document Currency'
  @EndUserText.heading : 'Crcy'
  @EndUserText.quickInfo : 'SD Document Currency'
  @Semantics.currencyCode : true
  TransactionCurrency : String(5);
  @EndUserText.label : '{i18n>I_BILLINGDOCUMENTITEM.YY1_SOLBUNDPROD_BDI@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_BILLINGDOCUMENTITEM.YY1_SOLBUNDPROD_BDI@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_BILLINGDOCUMENTITEM.YY1_SOLBUNDPROD_BDI@ENDUSERTEXT.QUICKINFO}'
  YY1_SolBundProd_BDI : String(128);
  @EndUserText.label : 'Usage of HL Item'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'ID for higher-level item usage'
  HigherLevelItemUsage : String(1) enum {
    ![5] = '5';
    ![6] = '6';
    ![7] = '7';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    K = 'K';
    R = 'R';
  };
  @EndUserText.label : 'Material Price Grp'
  @EndUserText.heading : 'MPG'
  @EndUserText.quickInfo : 'Material Price Group'
  MaterialPricingGroup : String(2);
  @EndUserText.label : 'Division of Order'
  @EndUserText.heading : 'DivOr'
  @EndUserText.quickInfo : 'Division in Sales Order Header'
  OrganizationDivision : String(2);
  @EndUserText.label : 'Originating Item'
  @EndUserText.heading : 'Orig .Item'
  @EndUserText.quickInfo : 'Originating Item'
  OriginSDDocumentItem : String(6);
  @EndUserText.label : 'Status'
  @EndUserText.heading : 'Status'
  @EndUserText.quickInfo : 'SD Billing Status'
  OverallBillingStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
  };
  @EndUserText.label : 'Configuration'
  @EndUserText.heading : 'Configuration'
  @EndUserText.quickInfo : 'Configuration'
  ProductConfiguration : String(18);
  @EndUserText.label : 'Product Hierarchy'
  @EndUserText.heading : 'Product Hierarchy'
  @EndUserText.quickInfo : 'Product Hierarchy'
  ProductHierarchyNode : String(18);
  @EndUserText.label : 'Profitability Segment (Deprecated)'
  @EndUserText.heading : 'Profitability Segment (Deprecated)'
  @EndUserText.quickInfo : 'Deprecated: Profitability Segment'
  ProfitabilitySegment : String(10);
  @EndUserText.label : 'Provider Contract Item'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Provider Contract Item'
  ProviderContractItem : String(6);
  @EndUserText.label : 'Serv. Rendered Date'
  @EndUserText.heading : 'Serv.R.Dte'
  @EndUserText.quickInfo : 'Date on which services are rendered'
  ServicesRenderedDate : Date;
  @EndUserText.label : 'WBS Internal ID'
  @EndUserText.heading : 'WBS Elem'
  @EndUserText.quickInfo : 'WBS Element'
  WBSElementInternalID : String(8);
  @EndUserText.label : 'Solution Order'
  @EndUserText.heading : 'Solution Order'
  @EndUserText.quickInfo : 'Solution Order'
  BusinessSolutionOrder : String(10);
  @EndUserText.label : 'Manual Price'
  @EndUserText.heading : 'MPr'
  @EndUserText.quickInfo : 'Status manual price change'
  ManualPriceChangeType : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Prelimin. Bill. Doc.'
  @EndUserText.heading : 'Preliminary Billing Document'
  @EndUserText.quickInfo : 'Preliminary Billing Document'
  PrelimBillingDocument : String(10);
  @EndUserText.label : 'Exchange Rate'
  @EndUserText.heading : 'Exch.Rate'
  @EndUserText.quickInfo : 'Exchange Rate for Price Determination'
  PriceDetnExchangeRate : Decimal(9, 5);
  @EndUserText.label : 'Item Type'
  @EndUserText.heading : 'IT'
  @EndUserText.quickInfo : 'Item Type'
  SalesDocumentItemType : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
  };
  @EndUserText.label : 'Overall Status'
  @EndUserText.heading : 'OS'
  @EndUserText.quickInfo : 'Overall Processing Status (Header/All Items)'
  OverallSDProcessStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Profitability Segment'
  @EndUserText.heading : 'Profitability Segment'
  @EndUserText.quickInfo : 'Profitability Segment'
  ProfitabilitySegment_2 : String(10);
  @EndUserText.label : 'Logical system'
  @EndUserText.heading : 'Log.System'
  @EndUserText.quickInfo : 'Logical system'
  ReferenceLogicalSystem : String(10);
  @EndUserText.label : 'Exchange Rate Stats.'
  @EndUserText.heading : 'ExRateStat'
  @EndUserText.quickInfo : 'Exchange rate for statistics (Exch.rate at time of creation)'
  StatisticsExchangeRate : Decimal(9, 5);
  @EndUserText.label : 'Billing Category'
  @EndUserText.heading : 'BlCat'
  @EndUserText.quickInfo : 'Billing Category'
  BillingDocumentCategory : String(1) enum {
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    I = 'I';
    K = 'K';
    L = 'L';
    N = 'N';
    O = 'O';
    P = 'P';
    R = 'R';
    S = 'S';
    U = 'U';
    W = 'W';
    X = 'X';
  };
  @Semantics.text : true
  @EndUserText.label : 'Item Description'
  @EndUserText.heading : 'Item Description'
  @EndUserText.quickInfo : 'Short Text for Sales Order Item'
  BillingDocumentItemText : String(40);
  @EndUserText.label : 'Condition group 1'
  @EndUserText.heading : 'CGr1'
  @EndUserText.quickInfo : 'Customer condition group 1'
  CustomerConditionGroup1 : String(2);
  @EndUserText.label : 'Condition group 2'
  @EndUserText.heading : 'CGr2'
  @EndUserText.quickInfo : 'Customer condition group 2'
  CustomerConditionGroup2 : String(2);
  @EndUserText.label : 'Condition group 3'
  @EndUserText.heading : 'CGr3'
  @EndUserText.quickInfo : 'Customer condition group 3'
  CustomerConditionGroup3 : String(2);
  @EndUserText.label : 'Condition group 4'
  @EndUserText.heading : 'CGr4'
  @EndUserText.quickInfo : 'Customer condition group 4'
  CustomerConditionGroup4 : String(2);
  @EndUserText.label : 'Condition group 5'
  @EndUserText.heading : 'CGr5'
  @EndUserText.quickInfo : 'Customer condition group 5'
  CustomerConditionGroup5 : String(2);
  @EndUserText.label : 'Agreement'
  @EndUserText.heading : 'Agreement'
  @EndUserText.quickInfo : 'Agreement (various conditions grouped together)'
  CustomerRebateAgreement : String(10);
  @EndUserText.label : 'Credit Funct. Active'
  @EndUserText.heading : 'Credit Active'
  @EndUserText.quickInfo : 'ID: Item with active credit function / relevant for credit'
  ItemIsRelevantForCredit : Boolean;
  @EndUserText.label : 'Commission Group'
  @EndUserText.heading : 'Com'
  @EndUserText.quickInfo : 'Commission Group'
  MaterialCommissionGroup : String(2);
  @EndUserText.label : 'Material Group 1'
  @EndUserText.heading : 'MH1'
  @EndUserText.quickInfo : 'Material Group Hierarchy 1'
  MaterialGroupHierarchy1 : String(18);
  @EndUserText.label : 'Material Group 2'
  @EndUserText.heading : 'MH2'
  @EndUserText.quickInfo : 'Material Group Hierarchy 2'
  MaterialGroupHierarchy2 : String(18);
  @EndUserText.label : 'Reference Item'
  @EndUserText.heading : 'RefItm'
  @EndUserText.quickInfo : 'Item Number of the Reference Item'
  ReferenceSDDocumentItem : String(6);
  @EndUserText.label : 'Customer Grp Order'
  @EndUserText.heading : 'CGrO'
  @EndUserText.quickInfo : 'Customer group of sales order'
  SalesOrderCustomerGroup : String(2);
  @EndUserText.label : 'Price List Order'
  @EndUserText.heading : 'PO'
  @EndUserText.quickInfo : 'Price list type of sales order'
  SalesOrderPriceListType : String(2);
  @EndUserText.label : 'Sales Distr. Order'
  @EndUserText.heading : 'DisO'
  @EndUserText.quickInfo : 'Sales district of sales order'
  SalesOrderSalesDistrict : String(6);
  @EndUserText.label : 'Sales Doc. Category'
  @EndUserText.heading : 'Doc.Cat.'
  @EndUserText.quickInfo : 'Sales Document Category'
  SalesSDDocumentCategory : String(4) enum {
    ![0] = '0';
    ![1] = '1';
    ![2] = '2';
    ![3] = '3';
    ![4] = '4';
    ![5] = '5';
    ![6] = '6';
    ![7] = '7';
    ![8] = '8';
    ![#] = '#';
    $ = '$';
    ![&] = '&';
    ![*] = '*';
    ![+] = '+';
    ![,] = ',';
    ![-] = '-';
    ![.] = '.';
    ![:] = ':';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    J = 'J';
    K = 'K';
    L = 'L';
    M = 'M';
    N = 'N';
    O = 'O';
    P = 'P';
    Q = 'Q';
    R = 'R';
    S = 'S';
    T = 'T';
    U = 'U';
    V = 'V';
    W = 'W';
    X = 'X';
    Y = 'Y';
    ![^] = '^';
    a = 'a';
    b = 'b';
    c = 'c';
    d = 'd';
    e = 'e';
    g = 'g';
    h = 'h';
    i = 'i';
    j = 'j';
    k = 'k';
    n = 'n';
    o = 'o';
    p = 'p';
    q = 'q';
    r = 'r';
    s = 's';
    t = 't';
    u = 'u';
    v = 'v';
    w = 'w';
    x = 'x';
    ![|] = '|';
    ![~] = '~';
    ![Â§] = 'Â§';
    BOS = 'BOS';
    CEM = 'CEM';
    PBD = 'PBD';
    CMMA = 'CMMA';
    CSCO = 'CSCO';
    CSCT = 'CSCT';
    CSVO = 'CSVO';
    DPCC = 'DPCC';
    DPIN = 'DPIN';
    DPRQ = 'DPRQ';
    EBDR = 'EBDR';
    GBRQ = 'GBRQ';
    ICPF = 'ICPF';
    JITC = 'JITC';
    JITP = 'JITP';
    PBDR = 'PBDR';
    PBRQ = 'PBRQ';
    SBRQ = 'SBRQ';
    SOLO = 'SOLO';
    TMFO = 'TMFO';
    TMFU = 'TMFU';
    f001 = 'f001';
    f002 = 'f002';
    f003 = 'f003';
    f004 = 'f004';
  };
  @EndUserText.label : 'Statistical Value'
  @EndUserText.heading : 'Stat.'
  @EndUserText.quickInfo : 'Statistical Values'
  StatisticalValueControl : String(1) enum {
    ![ ] = '';
    X = 'X';
    Y = 'Y';
  };
  @EndUserText.label : '{i18n>I_BILLINGDOCUMENTITEM.YY1_SOLBUNDPRODDESC_BDI@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_BILLINGDOCUMENTITEM.YY1_SOLBUNDPRODDESC_BDI@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_BILLINGDOCUMENTITEM.YY1_SOLBUNDPRODDESC_BDI@ENDUSERTEXT.QUICKINFO}'
  YY1_SolBundProdDesc_BDI : String(128);
  @EndUserText.label : 'Customer Group 1'
  @EndUserText.heading : 'Grp1'
  @EndUserText.quickInfo : 'Customer Group 1'
  AdditionalCustomerGroup1 : String(3);
  @EndUserText.label : 'Customer Group 2'
  @EndUserText.heading : 'Grp2'
  @EndUserText.quickInfo : 'Customer Group 2'
  AdditionalCustomerGroup2 : String(3);
  @EndUserText.label : 'Customer Group 3'
  @EndUserText.heading : 'Grp3'
  @EndUserText.quickInfo : 'Customer Group 3'
  AdditionalCustomerGroup3 : String(3);
  @EndUserText.label : 'Customer Group 4'
  @EndUserText.heading : 'Grp4'
  @EndUserText.quickInfo : 'Customer Group 4'
  AdditionalCustomerGroup4 : String(3);
  @EndUserText.label : 'Customer Group 5'
  @EndUserText.heading : 'Grp5'
  @EndUserText.quickInfo : 'Customer Group 5'
  AdditionalCustomerGroup5 : String(3);
  @EndUserText.label : 'Material Group 1'
  @EndUserText.heading : 'MG 1'
  @EndUserText.quickInfo : 'Material Group 1'
  AdditionalMaterialGroup1 : String(3);
  @EndUserText.label : 'Material Group 2'
  @EndUserText.heading : 'MG 2'
  @EndUserText.quickInfo : 'Material Group 2'
  AdditionalMaterialGroup2 : String(3);
  @EndUserText.label : 'Material Group 3'
  @EndUserText.heading : 'MG 3'
  @EndUserText.quickInfo : 'Material Group 3'
  AdditionalMaterialGroup3 : String(3);
  @EndUserText.label : 'Material Group 4'
  @EndUserText.heading : 'MG 4'
  @EndUserText.quickInfo : 'Material Group 4'
  AdditionalMaterialGroup4 : String(3);
  @EndUserText.label : 'Material Group 5'
  @EndUserText.heading : 'MG 5'
  @EndUserText.quickInfo : 'Material Group 5'
  AdditionalMaterialGroup5 : String(3);
  @EndUserText.label : 'Canceled Bill. Doc.'
  @EndUserText.heading : 'CancBillDc'
  @EndUserText.quickInfo : 'Number of canceled billing document'
  @ObjectModel.foreignKey.association : '_CancelledBillingDocument'
  CancelledBillingDocument : String(10);
  @EndUserText.label : 'Cash Discount'
  @EndUserText.heading : 'CDc'
  @EndUserText.quickInfo : 'Cash Discount Indicator'
  CashDiscountIsDeductible : Boolean;
  @EndUserText.label : 'HigherLevelItemBatch'
  @EndUserText.heading : 'HgItBt'
  @EndUserText.quickInfo : 'Higher-Level Item of Batch Split Item'
  HigherLvlItmOfBatSpltItm : String(6);
  @EndUserText.label : 'Pricing Ref. Matl'
  @EndUserText.heading : 'Pricing Ref. Matl'
  @EndUserText.quickInfo : 'Pricing Reference Material'
  PricingReferenceMaterial : String(40);
  @EndUserText.label : 'Returns'
  @EndUserText.heading : 'Ret'
  @EndUserText.quickInfo : 'Returns item'
  ReturnItemProcessingType : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    X = 'X';
  };
  @EndUserText.label : 'Tax Rate Valid-From'
  @EndUserText.heading : 'Tax Rate Valid-From'
  @EndUserText.quickInfo : 'Valid-From Date of the Tax Rate'
  TaxRateValidityStartDate : Date;
  @EndUserText.label : 'Billing Qty in SKU'
  @EndUserText.heading : 'Bill. Qty in SKU'
  @EndUserText.quickInfo : 'Billing quantity in stock keeping unit'
  @Semantics.quantity.unitOfMeasure : 'BaseUnit'
  BillingQuantityInBaseUnit : Decimal(13, 3);
  @EndUserText.label : 'Solution Order Item'
  @EndUserText.heading : 'Solution Order Item'
  @EndUserText.quickInfo : 'Solution Order Item'
  BusinessSolutionOrderItem : String(6);
  @EndUserText.label : 'Ext. Reference Document'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'External Reference Document'
  ExternalReferenceDocument : String(10);
  @EndUserText.label : 'Mat.Determ.Active'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'ID for material determination'
  MaterialDeterminationType : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
  };
  @EndUserText.label : 'Prelimin. Doc. Item'
  @EndUserText.heading : 'Preliminary Billing Document Item'
  @EndUserText.quickInfo : 'Preliminary Billing Document Item'
  PrelimBillingDocumentItem : String(6);
  @EndUserText.label : 'Translation Date'
  @EndUserText.heading : 'TranslDate'
  @EndUserText.quickInfo : 'Translation Date'
  PriceDetnExchangeRateDate : Date;
  @EndUserText.label : 'Product Tax Classification 1'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Tax Classification 1'
  ProductTaxClassification1 : String(1);
  @EndUserText.label : 'Product Tax Classification 2'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Tax Classification 2'
  ProductTaxClassification2 : String(1);
  @EndUserText.label : 'Product Tax Classification 3'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Tax Classification 3'
  ProductTaxClassification3 : String(1);
  @EndUserText.label : 'Product Tax Classification 4'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Tax Classification 4'
  ProductTaxClassification4 : String(1);
  @EndUserText.label : 'Product Tax Classification 5'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Tax Classification 5'
  ProductTaxClassification5 : String(1);
  @EndUserText.label : 'Product Tax Classification 6'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Tax Classification 6'
  ProductTaxClassification6 : String(1);
  @EndUserText.label : 'Product Tax Classification 7'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Tax Classification 7'
  ProductTaxClassification7 : String(1);
  @EndUserText.label : 'Product Tax Classification 8'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Tax Classification 8'
  ProductTaxClassification8 : String(1);
  @EndUserText.label : 'Product Tax Classification 9'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Tax Classification 9'
  ProductTaxClassification9 : String(1);
  @EndUserText.label : 'Sales Doc. Item Cat.'
  @EndUserText.heading : 'Sales Doc. Item Category'
  @EndUserText.quickInfo : 'Sales Document Item Category'
  SalesDocumentItemCategory : String(4);
  @EndUserText.label : 'Overtime Category'
  @EndUserText.heading : 'Overtime Category'
  @EndUserText.quickInfo : 'Overtime Category'
  TimeSheetOvertimeCategory : String(4);
  _CancelledBillingDocument : Association to one ![s4com:apiResource:BillingDocument:v1].BillingDocument on CancelledBillingDocument = _CancelledBillingDocument.BillingDocument;
  @EndUserText.label : 'Draft Indicator'
  @EndUserText.heading : 'Is Draft'
  @EndUserText.quickInfo : 'IsDraft Indicator'
  BillingDocumentIsTemporary : Boolean;
  @EndUserText.label : 'Per. of Perf. End'
  @EndUserText.heading : 'End Date'
  @EndUserText.quickInfo : 'Period of Performance End Date'
  BillingPeriodOfPerfEndDate : Date;
  @EndUserText.label : 'Numerator'
  @EndUserText.heading : 'Numerator'
  @EndUserText.quickInfo : 'Numerator (factor) for conversion of sales quantity into SKU'
  BillingToBaseQuantityNmrtr : Decimal(5, 0);
  @EndUserText.label : 'EAN/UPC'
  @EndUserText.heading : 'EAN/UPC'
  @EndUserText.quickInfo : 'International Article Number (EAN/UPC)'
  InternationalArticleNumber : String(18);
  @EndUserText.label : 'Pricing Ref.Material'
  @EndUserText.heading : 'Pricing Ref.Matl'
  @EndUserText.quickInfo : 'Pricing reference material of main item'
  MainItemPricingRefMaterial : String(40);
  @EndUserText.label : 'Acct Assmt Grp Mat.'
  @EndUserText.heading : 'AAGM'
  @EndUserText.quickInfo : 'Account Assignment Group for Material'
  MatlAccountAssignmentGroup : String(2);
  @EndUserText.label : 'Denominator'
  @EndUserText.heading : 'Denominator'
  @EndUserText.quickInfo : 'Denominator (divisor) for conversion of sales Qty into SKU'
  BillingToBaseQuantityDnmntr : Decimal(5, 0);
  @EndUserText.label : 'Material Entered'
  @EndUserText.heading : 'Material Entered'
  @EndUserText.quickInfo : 'Material Entered'
  OriginallyRequestedMaterial : String(40);
  @EndUserText.label : 'Ref. Doc. Category'
  @EndUserText.heading : 'RDCat'
  @EndUserText.quickInfo : 'Reference Document Category'
  ReferenceSDDocumentCategory : String(4) enum {
    ![0] = '0';
    ![1] = '1';
    ![2] = '2';
    ![3] = '3';
    ![4] = '4';
    ![5] = '5';
    ![6] = '6';
    ![7] = '7';
    ![8] = '8';
    ![#] = '#';
    $ = '$';
    ![&] = '&';
    ![*] = '*';
    ![+] = '+';
    ![,] = ',';
    ![-] = '-';
    ![.] = '.';
    ![:] = ':';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    J = 'J';
    K = 'K';
    L = 'L';
    M = 'M';
    N = 'N';
    O = 'O';
    P = 'P';
    Q = 'Q';
    R = 'R';
    S = 'S';
    T = 'T';
    U = 'U';
    V = 'V';
    W = 'W';
    X = 'X';
    Y = 'Y';
    ![^] = '^';
    a = 'a';
    b = 'b';
    c = 'c';
    d = 'd';
    e = 'e';
    g = 'g';
    h = 'h';
    i = 'i';
    j = 'j';
    k = 'k';
    n = 'n';
    o = 'o';
    p = 'p';
    q = 'q';
    r = 'r';
    s = 's';
    t = 't';
    u = 'u';
    v = 'v';
    w = 'w';
    x = 'x';
    ![|] = '|';
    ![~] = '~';
    ![Â§] = 'Â§';
    BOS = 'BOS';
    CEM = 'CEM';
    PBD = 'PBD';
    CMMA = 'CMMA';
    CSCO = 'CSCO';
    CSCT = 'CSCT';
    CSVO = 'CSVO';
    DPCC = 'DPCC';
    DPIN = 'DPIN';
    DPRQ = 'DPRQ';
    EBDR = 'EBDR';
    GBRQ = 'GBRQ';
    ICPF = 'ICPF';
    JITC = 'JITC';
    JITP = 'JITP';
    PBDR = 'PBDR';
    PBRQ = 'PBRQ';
    SBRQ = 'SBRQ';
    SOLO = 'SOLO';
    TMFO = 'TMFO';
    TMFU = 'TMFU';
    f001 = 'f001';
    f002 = 'f002';
    f003 = 'f003';
    f004 = 'f004';
  };
  @EndUserText.label : 'Sales Org. of Order'
  @EndUserText.heading : 'SOOrd'
  @EndUserText.quickInfo : 'Sales organization of sales order'
  SalesOrderSalesOrganization : String(4);
  @EndUserText.label : 'Per. of Perf. Start'
  @EndUserText.heading : 'Start Date'
  @EndUserText.quickInfo : 'Period of Performance Start Date'
  BillingPeriodOfPerfStartDate : Date;
  @EndUserText.label : 'Down Payment Variant'
  @EndUserText.heading : 'Down Payment Processing Variant'
  @EndUserText.quickInfo : 'Variant for Down Payment Processing'
  DownPaymentProcessingVariant : String(1) enum {
    ![ ] = '';
    R = 'R';
  };
  @EndUserText.label : 'MnItem MatPricingGrp'
  @EndUserText.heading : 'MnItem MPG'
  @EndUserText.quickInfo : 'Material pricing group of main item'
  MainItemMaterialPricingGroup : String(2);
  @EndUserText.label : 'Price Group of Order'
  @EndUserText.heading : 'PO'
  @EndUserText.quickInfo : 'Price group of sales order'
  SalesOrderCustomerPriceGroup : String(2);
  @EndUserText.label : 'Ext. Reference Doc. Item'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'External Reference Document Item of Bllg Process Doc. Item'
  BillingDocExtReferenceDocItem : String(6);
  @EndUserText.label : 'Partner Item'
  @EndUserText.heading : 'ParItm'
  @EndUserText.quickInfo : 'Item Number in the Partner Segment'
  BillingDocumentItemInPartSgmt : String(6);
  @EndUserText.label : 'Cash Disc. Bas.'
  @EndUserText.heading : 'CashDiscount Basis'
  @EndUserText.quickInfo : 'Amount eligible for cash discount in document currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  EligibleAmountForCashDiscount : Decimal(34, 4);
  @EndUserText.label : 'Ext. Ref. Document Item'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'External Reference Document Item'
  ExternalReferenceDocumentItem : String(6);
  @EndUserText.label : 'Required Quantity'
  @EndUserText.heading : 'Required Quantity'
  @EndUserText.quickInfo : 'Required quantity for mat.management in stockkeeping units'
  @Semantics.quantity.unitOfMeasure : 'BaseUnit'
  MRPRequiredQuantityInBaseUnit : Decimal(13, 3);
  @EndUserText.label : 'Distr. Channel Order'
  @EndUserText.heading : 'DCOr'
  @EndUserText.quickInfo : 'Distribution channel of sales order'
  SalesOrderDistributionChannel : String(2);
  @EndUserText.label : 'Per. of Perf. End'
  @EndUserText.heading : 'End Date'
  @EndUserText.quickInfo : 'Period of Performance End Date'
  BillingPerformancePeriodEndDte : Date;
  @EndUserText.label : 'Per. of Perf. Start'
  @EndUserText.heading : 'Start Date'
  @EndUserText.quickInfo : 'Period of Performance Start Date'
  BillingPerformancePeriodStrDte : Date;
  @EndUserText.label : 'Scale Quantity'
  @EndUserText.heading : 'Scale Quantity'
  @EndUserText.quickInfo : 'Scale Quantity in base unit of measure'
  @Semantics.quantity.unitOfMeasure : 'BaseUnit'
  PricingScaleQuantityInBaseUnit : Decimal(13, 3);
  @EndUserText.label : 'SalesDocumentRefer'
  @EndUserText.heading : 'Sales document was created from reference'
  @EndUserText.quickInfo : 'Sales document was created from reference'
  SalesDocIsCreatedFromReference : Boolean;
  @EndUserText.label : '{i18n>I_BILLINGDOCUMENTITEM.TRDPREFSTMNTEXTERNALORIGINCODE@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_BILLINGDOCUMENTITEM.TRDPREFSTMNTEXTERNALORIGINCODE@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_BILLINGDOCUMENTITEM.TRDPREFSTMNTEXTERNALORIGINCODE@ENDUSERTEXT.QUICKINFO}'
  @ObjectModel.upperCase : true
  TrdPrefStmntExternalOriginCode : String(128);
  @EndUserText.label : '{i18n>I_BILLINGDOCUMENTITEM.TRDPREFSTMNTINTERNALORIGINCODE@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_BILLINGDOCUMENTITEM.TRDPREFSTMNTINTERNALORIGINCODE@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_BILLINGDOCUMENTITEM.TRDPREFSTMNTINTERNALORIGINCODE@ENDUSERTEXT.QUICKINFO}'
  TrdPrefStmntInternalOriginCode : String(128);
};

@EndUserText.label : 'Sales Order Item'
@ObjectModel.modelingPattern : #ANALYTICAL_DIMENSION
@EntityRelationship.entityIds : [
  {
    name: '_SALESORDERTYPE',
    propertyTypes: [ 'sap.vdm.gfn:SalesOrderType' ]
  }
]
@EntityRelationship.entityType : 'sap.vdm.sont:SalesOrderItem'
@ObjectModel.representativeKey : 'SalesOrderItem'
@ObjectModel.tenantWideUniqueName : 'SalesOrderItem'
@ObjectModel.supportedCapabilities : [
  #ANALYTICAL_DIMENSION,
  #CDS_MODELING_ASSOCIATION_TARGET,
  #SQL_DATA_SOURCE,
  #CDS_MODELING_DATA_SOURCE,
  #EXTRACTION_DATA_SOURCE
]
@ObjectModel.usageType.sizeCategory : #XL
entity ![s4com:apiResource:SalesOrder:v1].SalesOrderItem {
  @EndUserText.label : 'Batch'
  @EndUserText.heading : 'Batch'
  @EndUserText.quickInfo : 'Batch Number'
  Batch : String(10);
  @EndUserText.label : 'Plant'
  @EndUserText.heading : 'Plnt'
  @EndUserText.quickInfo : 'Plant (Own or External)'
  Plant : String(4);
  @EndUserText.label : 'Route'
  @EndUserText.heading : 'Route'
  @EndUserText.quickInfo : 'Route'
  Route : String(6);
  @EndUserText.label : 'Origin region'
  @EndUserText.heading : 'Orig'
  @EndUserText.quickInfo : 'Origin region'
  State : String(3);
  @EndUserText.label : 'Origin Cntry/Regn'
  @EndUserText.heading : 'C/R'
  @EndUserText.quickInfo : 'Origin Country/Region'
  Origin : String(3);
  @EndUserText.label : 'MRP Area'
  @EndUserText.heading : 'MRP Area'
  @EndUserText.quickInfo : 'MRP Area'
  MRPArea : String(10);
  @EndUserText.label : 'Order'
  @EndUserText.heading : 'Order'
  @EndUserText.quickInfo : 'Order Number'
  OrderID : String(12);
  @EndUserText.label : 'Product'
  @EndUserText.heading : 'Product'
  @EndUserText.quickInfo : 'Product Number'
  Product : String(40);
  @EndUserText.label : 'Mode of transport'
  @EndUserText.heading : 'MT'
  @EndUserText.quickInfo : 'IS-OIL MAP external details mode of transport'
  oic_mot : String(2);
  @EndUserText.label : 'Base Unit of Measure'
  @EndUserText.heading : 'BUn'
  @EndUserText.quickInfo : 'Base Unit of Measure'
  @Semantics.unitOfMeasure : true
  BaseUnit : String(3);
  @EndUserText.label : 'Division'
  @EndUserText.heading : 'Dv'
  @EndUserText.quickInfo : 'Division'
  Division : String(2);
  @EndUserText.label : 'Material'
  @EndUserText.heading : 'Material'
  @EndUserText.quickInfo : 'Material Number'
  Material : String(40);
  @EndUserText.label : 'Net Value'
  @EndUserText.heading : 'Net Value'
  @EndUserText.quickInfo : 'Net Value of the Document Item in Document Currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  NetAmount : Decimal(34, 4);
  @EndUserText.label : 'Sales Deal'
  @EndUserText.heading : 'Sales Deal'
  @EndUserText.quickInfo : 'Sales Deal'
  SalesDeal : String(10);
  @EndUserText.label : 'Tax Amount'
  @EndUserText.heading : 'Tax Amount'
  @EndUserText.quickInfo : 'Tax Amount in Document Currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  TaxAmount : Decimal(34, 4);
  @EndUserText.label : 'Supplier'
  @EndUserText.heading : 'Supplier'
  @EndUserText.quickInfo : 'Account Number of Supplier'
  oic_lifnr : String(10);
  @EndUserText.label : 'Pipe trip no.'
  @EndUserText.heading : 'Pipe trip no.'
  @EndUserText.quickInfo : 'Pipeline trip number (external)'
  oic_ptrip : String(16);
  @EndUserText.label : 'Val.ind.for pipeline'
  @EndUserText.heading : 'Val'
  @EndUserText.quickInfo : 'Validation indicator for pipeline fields (X=ON, blank=OFF)'
  oipipeval : Boolean;
  @EndUserText.label : 'Cost'
  @EndUserText.heading : 'Cost'
  @EndUserText.quickInfo : 'Cost in Document Currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  CostAmount : Decimal(34, 4);
  @EndUserText.label : 'Fiscal Year'
  @EndUserText.heading : 'Year'
  @EndUserText.quickInfo : 'Fiscal Year'
  FiscalYear : String(4);
  @EndUserText.label : 'Volume'
  @EndUserText.heading : 'Volume'
  @EndUserText.quickInfo : 'Volume of the item'
  @Semantics.quantity.unitOfMeasure : 'ItemVolumeUnit'
  ItemVolume : Decimal(15, 3);
  @EndUserText.label : 'Payer'
  @EndUserText.heading : 'Payer'
  @EndUserText.quickInfo : 'Payer'
  @PersonalData.isPotentiallyPersonal : true
  PayerParty : String(10);
  @EndUserText.label : 'Sales Group'
  @EndUserText.heading : 'SGrp'
  @EndUserText.quickInfo : 'Sales Group'
  SalesGroup : String(3);
  @EndUserText.label : 'Sales Order'
  @EndUserText.heading : 'SO'
  @EndUserText.quickInfo : 'Sales Order'
  @ObjectModel.foreignKey.association : '_SalesOrder'
  key SalesOrder : String(10);
  @EndUserText.label : 'Tax origin'
  @EndUserText.heading : 'Tax origin'
  @EndUserText.quickInfo : 'Tax origin'
  Tax_Origin : String(15);
  @EndUserText.label : 'WBS Element'
  @EndUserText.heading : 'WBS Element'
  @EndUserText.quickInfo : 'Work Breakdown Structure Element (WBS Element)'
  WBSElement : String(8);
  @EndUserText.label : 'Base loc. (ext.det.)'
  @EndUserText.heading : 'BasLo'
  @EndUserText.quickInfo : 'Base location'
  oia_baselo : String(15);
  @EndUserText.label : 'Altern. destination'
  @EndUserText.heading : 'Alt.destination'
  @EndUserText.quickInfo : 'Alternate destination'
  oic_adestn : String(15);
  @EndUserText.label : 'Alternate origin'
  @EndUserText.heading : 'Alt.origin'
  @EndUserText.quickInfo : 'Alternate origin'
  oic_aorgin : String(15);
  @EndUserText.label : 'Dest.city code'
  @EndUserText.heading : 'DCity'
  @EndUserText.quickInfo : 'Destination city code'
  oic_dcityc : String(4);
  @EndUserText.label : 'Dest.county code'
  @EndUserText.heading : 'DCty'
  @EndUserText.quickInfo : 'Destination county code'
  oic_dcounc : String(3);
  @EndUserText.label : 'Destination C/R'
  @EndUserText.heading : 'Dest'
  @EndUserText.quickInfo : 'Destination country/Region'
  oic_dland1 : String(3);
  @EndUserText.label : 'Destination region'
  @EndUserText.heading : 'DestReg.'
  @EndUserText.quickInfo : 'Destination region'
  oic_dregio : String(3);
  @EndUserText.label : 'Origin city code'
  @EndUserText.heading : 'Orig'
  @EndUserText.quickInfo : 'Origin city code'
  oic_ocityc : String(4);
  @EndUserText.label : 'Origin county code'
  @EndUserText.heading : 'Orig'
  @EndUserText.quickInfo : 'Origin county code'
  oic_ocounc : String(3);
  @EndUserText.label : 'Pipe ex.batch no.'
  @EndUserText.heading : 'Pipe batch'
  @EndUserText.quickInfo : 'Pipeline operatorÂ´s external batch number'
  oic_pbatch : String(16);
  @EndUserText.label : 'Miscell.deliv.no.'
  @EndUserText.heading : 'Misc.delivery no'
  @EndUserText.quickInfo : 'Miscellaneous delivery number'
  oid_miscdl : String(16);
  @EndUserText.label : 'Bill-to Party'
  @EndUserText.heading : 'Bill-to'
  @EndUserText.quickInfo : 'Bill-to Party'
  @PersonalData.isPotentiallyPersonal : true
  BillToParty : String(10);
  @EndUserText.label : 'Bill. Plan No.'
  @EndUserText.heading : 'Bill. Plan'
  @EndUserText.quickInfo : 'Billing Plan Number / Invoicing Plan Number'
  BillingPlan : String(10);
  @EndUserText.label : 'Pricing Date'
  @EndUserText.heading : 'Pricing Dt'
  @EndUserText.quickInfo : 'Date for Pricing and Exchange Rate'
  PricingDate : Date;
  @EndUserText.label : 'Sales Office'
  @EndUserText.heading : 'SOff.'
  @EndUserText.quickInfo : 'Sales Office'
  SalesOffice : String(4);
  @EndUserText.label : 'Ship-to Party'
  @EndUserText.heading : 'Ship-to'
  @EndUserText.quickInfo : 'Ship-to Party'
  @PersonalData.isPotentiallyPersonal : true
  ShipToParty : String(10);
  @EndUserText.label : 'Sold-to Party'
  @EndUserText.heading : 'Sold-to'
  @EndUserText.quickInfo : 'Sold-to Party'
  @PersonalData.isPotentiallyPersonal : true
  SoldToParty : String(10);
  _SalesOrder : Association[1..1] to ![s4com:apiResource:SalesOrder:v1].SalesOrder on SalesOrder = _SalesOrder.SalesOrder;
  @EndUserText.label : 'Business Area'
  @EndUserText.heading : 'BusA'
  @EndUserText.quickInfo : 'Business Area'
  BusinessArea : String(4);
  @EndUserText.label : 'Origin county code'
  @EndUserText.heading : 'Orig'
  @EndUserText.quickInfo : 'Origin county code'
  Country_Code : String(3);
  @EndUserText.label : 'Created On'
  @EndUserText.heading : 'Created On'
  @EndUserText.quickInfo : 'Record Creation Date'
  CreationDate : Date;
  @EndUserText.label : 'Created At'
  @EndUserText.heading : 'Created At'
  @EndUserText.quickInfo : 'Time at Which Record Was Created'
  CreationTime : String(6);
  @EndUserText.label : 'Posting Period'
  @EndUserText.heading : 'Period'
  @EndUserText.quickInfo : 'Posting Period'
  FiscalPeriod : String(3);
  @EndUserText.label : 'Product Group'
  @EndUserText.heading : 'Prd Group'
  @EndUserText.quickInfo : 'Product Group'
  ProductGroup : String(9);
  @EndUserText.label : 'Theme'
  @EndUserText.heading : 'Theme'
  @EndUserText.quickInfo : 'Fashion Theme'
  ProductTheme : String(10);
  @EndUserText.label : 'Profit Center'
  @EndUserText.heading : 'Profit Ctr'
  @EndUserText.quickInfo : 'Profit Center'
  ProfitCenter : String(10);
  @EndUserText.label : 'Shipping Type'
  @EndUserText.heading : 'ST'
  @EndUserText.quickInfo : 'Shipping Type'
  ShippingType : String(2);
  @EndUserText.label : 'Transit Plant'
  @EndUserText.heading : 'Trnst Plnt'
  @EndUserText.quickInfo : 'Transit Plant'
  TransitPlant : String(4);
  @EndUserText.label : 'Truck number'
  @EndUserText.heading : 'Truck no.'
  @EndUserText.quickInfo : 'Truck number'
  Truck_Number : String(10);
  @EndUserText.label : 'Created By'
  @EndUserText.heading : 'Created By'
  @EndUserText.quickInfo : 'Name of Person Responsible for Creating the Object'
  @PersonalData.isPotentiallyPersonal : true
  CreatedByUser : String(12);
  @EndUserText.label : 'Customer Group'
  @EndUserText.heading : 'CGrp'
  @EndUserText.quickInfo : 'Customer Group'
  CustomerGroup : String(2);
  @EndUserText.label : 'Delivery Group'
  @EndUserText.heading : 'Grp'
  @EndUserText.quickInfo : 'Delivery Group (Items are delivered together)'
  DeliveryGroup : String(3);
  @EndUserText.label : 'Returns'
  @EndUserText.heading : 'Ret'
  @EndUserText.quickInfo : 'Returns Item'
  IsReturnsItem : Boolean;
  @EndUserText.label : 'Net Weight'
  @EndUserText.heading : 'Net Weight'
  @EndUserText.quickInfo : 'Net Weight of the Item'
  @Semantics.quantity.unitOfMeasure : 'ItemWeightUnit'
  ItemNetWeight : Decimal(15, 3);
  @EndUserText.label : 'Material Group'
  @EndUserText.heading : 'Matl Group'
  @EndUserText.quickInfo : 'Material Group'
  MaterialGroup : String(9);
  @EndUserText.label : 'Order Quantity'
  @EndUserText.heading : 'Order Quantity'
  @EndUserText.quickInfo : 'Cumulative order quantity in sales units'
  @Semantics.quantity.unitOfMeasure : 'OrderQuantityUnit'
  OrderQuantity : Decimal(15, 3);
  @EndUserText.label : 'Original Plant'
  @EndUserText.heading : 'Original Plant'
  @EndUserText.quickInfo : 'Original Plant in Plant Substitution'
  OriginalPlant : String(4);
  @EndUserText.label : 'Payment Method'
  @EndUserText.heading : 'PM'
  @EndUserText.quickInfo : 'Payment Method'
  PaymentMethod : String(1);
  @EndUserText.label : 'Season'
  @EndUserText.heading : 'Season'
  @EndUserText.quickInfo : 'Season'
  ProductSeason : String(10);
  @EndUserText.label : 'Sales District'
  @EndUserText.heading : 'SDst'
  @EndUserText.quickInfo : 'Sales District'
  SalesDistrict : String(6);
  @EndUserText.label : 'Sales Employee'
  @EndUserText.heading : 'SalesEmpl.'
  @EndUserText.quickInfo : 'Sales Employee'
  @PersonalData.isPotentiallyPersonal : true
  SalesEmployee : String(8);
  @EndUserText.label : 'Shipping Point'
  @EndUserText.heading : 'ShPt'
  @EndUserText.quickInfo : 'Shipping Point / Receiving Point'
  ShippingPoint : String(4);
  @EndUserText.label : 'Delivery Status'
  @EndUserText.heading : 'DS'
  @EndUserText.quickInfo : 'Delivery Status (Item)'
  DeliveryStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'External Item ID'
  @EndUserText.heading : 'Ext.Itm.ID'
  @EndUserText.quickInfo : 'External Item ID'
  ExternalItemID : String(40);
  @EndUserText.label : 'Financial Chain ID'
  @EndUserText.heading : 'Financial Chain ID'
  @EndUserText.quickInfo : 'Financial Chain ID'
  @ObjectModel.text.element : [ 'FinancialChainName' ]
  FinancialChain : String(10);
  @EndUserText.label : 'Fixed Value Date'
  @EndUserText.heading : 'FixValDate'
  @EndUserText.quickInfo : 'Fixed Value Date'
  FixedValueDate : Date;
  @EndUserText.label : 'Volume Unit'
  @EndUserText.heading : 'VUn'
  @EndUserText.quickInfo : 'Volume Unit'
  @Semantics.unitOfMeasure : true
  ItemVolumeUnit : String(3);
  @EndUserText.label : 'Unit of Weight'
  @EndUserText.heading : 'WUn'
  @EndUserText.quickInfo : 'Unit of Weight'
  @Semantics.unitOfMeasure : true
  ItemWeightUnit : String(3);
  @EndUserText.label : 'Changed On'
  @EndUserText.heading : 'Chngd On'
  @EndUserText.quickInfo : 'Last Changed On'
  LastChangeDate : Date;
  @EndUserText.label : 'Net Price'
  @EndUserText.heading : 'Net Price'
  @EndUserText.quickInfo : 'Net Price'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  NetPriceAmount : Decimal(34, 4);
  @EndUserText.label : 'Catalog'
  @EndUserText.heading : 'Prod. Catalog'
  @EndUserText.quickInfo : 'Product Catalog Number'
  ProductCatalog : String(10);
  @EndUserText.label : 'Receiving Point'
  @EndUserText.heading : 'Receiving Point'
  @EndUserText.quickInfo : 'Receiving Point'
  ReceivingPoint : String(25);
  @EndUserText.label : 'Document Date'
  @EndUserText.heading : 'Doc. Date'
  @EndUserText.quickInfo : 'Document Date (Date Received/Sent)'
  SalesOrderDate : Date;
  @EndUserText.label : 'Item'
  @EndUserText.heading : 'SO Item'
  @EndUserText.quickInfo : 'Sales Order Item'
  @ObjectModel.text.element : [ 'SalesOrderItemText' ]
  key SalesOrderItem : String(6);
  @EndUserText.label : 'Sales Order Type'
  @EndUserText.heading : 'Sales Order Type'
  @EndUserText.quickInfo : 'Sales Order Type'
  @EntityRelationship.reference : [
    {
      name: '_SALESORDERTYPE',
      referencedEntityType: 'sap.vdm.sont:SalesOrderType',
      referencedPropertyType: 'sap.vdm.gfn:SalesOrderType'
    }
  ]
  @EntityRelationship.propertyType : 'sap.vdm.gfn:SalesOrderType'
  SalesOrderType : String(4);
  @EndUserText.label : 'Promotion'
  @EndUserText.heading : 'Promotion'
  @EndUserText.quickInfo : 'Promotion'
  SalesPromotion : String(10);
  @EndUserText.label : 'Target Quantity'
  @EndUserText.heading : 'Target Quantity'
  @EndUserText.quickInfo : 'Target Quantity in Sales Units'
  @Semantics.quantity.unitOfMeasure : 'TargetQuantityUnit'
  TargetQuantity : Decimal(13, 3);
  @EndUserText.label : 'Net Amount Cap'
  @EndUserText.heading : 'Net Amount Cap'
  @EndUserText.quickInfo : 'Net Amount Cap'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  CappedNetAmount : Decimal(34, 4);
  @EndUserText.label : 'Contract Account'
  @EndUserText.heading : 'Cont.Account'
  @EndUserText.quickInfo : 'Contract Account Number'
  ContractAccount : String(12);
  @EndUserText.label : 'Controlling Area'
  @EndUserText.heading : 'COAr'
  @EndUserText.quickInfo : 'Controlling Area'
  ControllingArea : String(4);
  @EndUserText.label : 'Higher-Level Item'
  @EndUserText.heading : 'HgLvIt'
  @EndUserText.quickInfo : 'Higher-Level Item in Bill of Material Structures'
  HigherLevelItem : String(6);
  @EndUserText.label : 'Gross Weight'
  @EndUserText.heading : 'Gross Weight'
  @EndUserText.quickInfo : 'Gross Weight of the Item'
  @Semantics.quantity.unitOfMeasure : 'ItemWeightUnit'
  ItemGrossWeight : Decimal(15, 3);
  @EndUserText.label : 'Retail Promotion'
  @EndUserText.heading : 'Promotion'
  @EndUserText.quickInfo : 'Retail Promotion'
  RetailPromotion : String(10);
  @EndUserText.label : 'Overall Status'
  @EndUserText.heading : 'OS'
  @EndUserText.quickInfo : 'Overall Processing Status (Item)'
  SDProcessStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Storage Location'
  @EndUserText.heading : 'Storage Location'
  @EndUserText.quickInfo : 'Storage Location'
  StorageLocation : String(4);
  @EndUserText.label : 'Subtotal 1'
  @EndUserText.heading : 'Subtotal 1'
  @EndUserText.quickInfo : 'Subtotal 1 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal1Amount : Decimal(34, 4);
  @EndUserText.label : 'Subtotal 2'
  @EndUserText.heading : 'Subtotal 2'
  @EndUserText.quickInfo : 'Subtotal 2 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal2Amount : Decimal(34, 4);
  @EndUserText.label : 'Subtotal 3'
  @EndUserText.heading : 'Subtotal 3'
  @EndUserText.quickInfo : 'Subtotal 3 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal3Amount : Decimal(34, 4);
  @EndUserText.label : 'Subtotal 4'
  @EndUserText.heading : 'Subtotal 4'
  @EndUserText.quickInfo : 'Subtotal 4 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal4Amount : Decimal(34, 4);
  @EndUserText.label : 'Subtotal 5'
  @EndUserText.heading : 'Subtotal 5'
  @EndUserText.quickInfo : 'Subtotal 5 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal5Amount : Decimal(34, 4);
  @EndUserText.label : 'Subtotal 6'
  @EndUserText.heading : 'Subtotal 6'
  @EndUserText.quickInfo : 'Subtotal 6 from Pricing Procedure for Price Element'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  Subtotal6Amount : Decimal(34, 4);
  @EndUserText.label : 'Tax destination'
  @EndUserText.heading : 'Tax destin'
  @EndUserText.quickInfo : 'Tax destination'
  Tax_Destination : String(15);
  @EndUserText.label : 'BOM Key Date'
  @EndUserText.heading : 'BOM Key Dt'
  @EndUserText.quickInfo : 'Key Date of the Bill of Material'
  BOMExplosionDate : Date;
  @EndUserText.label : 'Product Marketability Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Marketability Status (Item)'
  ChmlCmplncStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    G = 'G';
    H = 'H';
  };
  @EndUserText.label : 'Delivery Priority'
  @EndUserText.heading : 'DPrio'
  @EndUserText.quickInfo : 'Delivery Priority'
  DeliveryPriority : String(2);
  @EndUserText.label : 'Translation Date'
  @EndUserText.heading : 'TranslDate'
  @EndUserText.quickInfo : 'Translation Date'
  ExchangeRateDate : Date;
  @EndUserText.label : 'Incoterms Version'
  @EndUserText.heading : 'IncoV'
  @EndUserText.quickInfo : 'Incoterms Version'
  IncotermsVersion : String(4);
  @EndUserText.label : 'Pricing Unit'
  @EndUserText.heading : 'per'
  @EndUserText.quickInfo : 'Condition Pricing Unit'
  @Semantics.quantity.unitOfMeasure : 'NetPriceQuantityUnit'
  NetPriceQuantity : Decimal(5, 0);
  @EndUserText.label : 'Originating document'
  @EndUserText.heading : 'OriginDoc.'
  @EndUserText.quickInfo : 'Originating Document'
  OriginSDDocument : String(10);
  @EndUserText.label : 'Order Reason'
  @EndUserText.heading : 'OrdRs'
  @EndUserText.quickInfo : 'Order Reason (Reason for the Business Transaction)'
  SDDocumentReason : String(3);
  @EndUserText.label : 'Object No.Item'
  @EndUserText.heading : 'ObjNo Item'
  @EndUserText.quickInfo : 'Object Number at Item Level'
  ControllingObject : String(22);
  @EndUserText.label : 'Cancellation Date'
  @EndUserText.heading : 'Cancellation Date'
  @EndUserText.quickInfo : 'Cancellation Date'
  FashionCancelDate : Date;
  @EndUserText.label : 'Sales unit'
  @EndUserText.heading : 'SU'
  @EndUserText.quickInfo : 'Sales unit'
  @Semantics.unitOfMeasure : true
  OrderQuantityUnit : String(3);
  @EndUserText.label : 'Collection'
  @EndUserText.heading : 'Collection'
  @EndUserText.quickInfo : 'Fashion Collection'
  ProductCollection : String(10);
  @EndUserText.label : 'Season Year'
  @EndUserText.heading : 'Season Year'
  @EndUserText.quickInfo : 'Season Year'
  ProductSeasonYear : String(4);
  @EndUserText.label : 'Requested Quantity'
  @EndUserText.heading : 'Reqd Qty'
  @EndUserText.quickInfo : 'Requested Quantity'
  @Semantics.quantity.unitOfMeasure : 'RequestedQuantityUnit'
  RequestedQuantity : Decimal(15, 3);
  @EndUserText.label : 'Sales Organization'
  @EndUserText.heading : 'SOrg.'
  @EndUserText.quickInfo : 'Sales Organization'
  SalesOrganization : String(4);
  @EndUserText.label : 'Shipping Conditions'
  @EndUserText.heading : 'Shipping Conditions'
  @EndUserText.quickInfo : 'Shipping Conditions'
  ShippingCondition : String(2);
  @EndUserText.label : 'PSST Grouping Rule'
  @EndUserText.heading : 'PSST Grouping Rule'
  @EndUserText.quickInfo : 'PSST Grouping Rule'
  ShippingGroupRule : String(4);
  @EndUserText.label : 'Billing Block Status'
  @EndUserText.heading : 'BS'
  @EndUserText.quickInfo : 'Billing Block Status (Item)'
  BillingBlockStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Consumption'
  @EndUserText.heading : 'Cns'
  @EndUserText.quickInfo : 'Consumption posting'
  ConsumptionPosting : String(1) enum {
    ![ ] = '';
    A = 'A';
    E = 'E';
    P = 'P';
    V = 'V';
  };
  @EndUserText.label : 'Customer Price Group'
  @EndUserText.heading : 'CPG'
  @EndUserText.quickInfo : 'Customer Price Group'
  CustomerPriceGroup : String(2);
  @EndUserText.label : 'Incoterms Location 1'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Incoterms Location 1'
  IncotermsLocation1 : String(70);
  @EndUserText.label : 'Incoterms Location 2'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Incoterms Location 2'
  IncotermsLocation2 : String(70);
  @EndUserText.label : 'Customer Material'
  @EndUserText.heading : 'Customer Material Number'
  @EndUserText.quickInfo : 'Material Number Used by Customer'
  MaterialByCustomer : String(35);
  @EndUserText.label : 'Requirement Segment'
  @EndUserText.heading : 'Requirement Segment'
  @EndUserText.quickInfo : 'Requirement Segment'
  RequirementSegment : String(40);
  @Semantics.text : true
  @EndUserText.label : 'Item Description'
  @EndUserText.heading : 'Item Description'
  @EndUserText.quickInfo : 'Short Text for Sales Order Item'
  SalesOrderItemText : String(40);
  @EndUserText.label : 'Item Type'
  @EndUserText.heading : 'IT'
  @EndUserText.quickInfo : 'Item Type'
  SalesOrderItemType : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
  };
  @EndUserText.label : 'GUID 16'
  @EndUserText.heading : 'GUID 16'
  @EndUserText.quickInfo : 'GUID in ''CHAR'' Format in Uppercase'
  SalesOrderItemUUID : UUID;
  @EndUserText.label : 'Target Quantity UoM'
  @EndUserText.heading : 'UoM'
  @EndUserText.quickInfo : 'Target Quantity UoM'
  @Semantics.unitOfMeasure : true
  TargetQuantityUnit : String(3);
  @EndUserText.label : 'Value Chain Category'
  @EndUserText.heading : 'Value Chain Category'
  @EndUserText.quickInfo : 'Value Chain Category'
  ValueChainCategory : String(4);
  @EndUserText.label : 'Addit. Value Days'
  @EndUserText.heading : 'AValD'
  @EndUserText.quickInfo : 'Additional Value Days'
  AdditionalValueDays : String(2);
  @EndUserText.label : 'Billing Date'
  @EndUserText.heading : 'Billing Date'
  @EndUserText.quickInfo : 'Billing Date'
  BillingDocumentDate : Date;
  @EndUserText.label : 'Delivery Block Status'
  @EndUserText.heading : 'Delivery Block Status'
  @EndUserText.quickInfo : 'Delivery Block Status (Item)'
  DeliveryBlockStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Distribution Channel'
  @EndUserText.heading : 'DChl'
  @EndUserText.quickInfo : 'Distribution Channel'
  DistributionChannel : String(2);
  @EndUserText.label : 'Reference Document'
  @EndUserText.heading : 'Ref. Doc.'
  @EndUserText.quickInfo : 'Document Number of Reference Document'
  ReferenceSDDocument : String(10);
  @EndUserText.label : 'Employee Responsible'
  @EndUserText.heading : 'Empl.Resp.'
  @EndUserText.quickInfo : 'Employee Responsible'
  @PersonalData.isPotentiallyPersonal : true
  ResponsibleEmployee : String(8);
  @EndUserText.label : 'Doc. Condition No.'
  @EndUserText.heading : 'Doc.Cond.'
  @EndUserText.quickInfo : 'Number of the Document Condition'
  SalesOrderCondition : String(10);
  @EndUserText.label : 'PSST Group'
  @EndUserText.heading : 'PSST Group'
  @EndUserText.quickInfo : 'PSST Group'
  ShippingGroupNumber : String(10);
  @EndUserText.label : 'Ovrl Delivery Status'
  @EndUserText.heading : 'DS'
  @EndUserText.quickInfo : 'Overall Delivery Status (Item)'
  TotalDeliveryStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Document Currency'
  @EndUserText.heading : 'Crcy'
  @EndUserText.quickInfo : 'SD Document Currency'
  @Semantics.currencyCode : true
  TransactionCurrency : String(5);
  @EndUserText.label : 'Embargo Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Embargo Status (Item)'
  TrdCmplncEmbargoSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
  };
  @EndUserText.label : 'Terms of Payment'
  @EndUserText.heading : 'Terms of Payment'
  @EndUserText.quickInfo : 'Key for Terms of Payment'
  CustomerPaymentTerms : String(4);
  @EndUserText.label : 'Dangerous Goods Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Dangerous Goods Status (Item)'
  DangerousGoodsStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
  };
  @EndUserText.label : 'Deliv Date Rule'
  @EndUserText.heading : 'DlvDteRule'
  @EndUserText.quickInfo : 'Delivery Date Rule'
  DeliveryDateTypeRule : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
  };
  @EndUserText.label : 'Usage of HL Item'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'ID for higher-level item usage'
  HigherLevelItemUsage : String(1) enum {
    ![5] = '5';
    ![6] = '6';
    ![7] = '7';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    K = 'K';
    R = 'R';
  };
  @EndUserText.label : 'Product Price Group'
  @EndUserText.heading : 'PPG'
  @EndUserText.quickInfo : 'Product Price Group'
  MaterialPricingGroup : String(2);
  @EndUserText.label : 'Unit of Measure'
  @EndUserText.heading : 'UoM'
  @EndUserText.quickInfo : 'Condition Unit'
  @Semantics.unitOfMeasure : true
  NetPriceQuantityUnit : String(3);
  @EndUserText.label : 'Division'
  @EndUserText.heading : 'Dv'
  @EndUserText.quickInfo : 'Division'
  OrganizationDivision : String(2);
  @EndUserText.label : 'Originating Item'
  @EndUserText.heading : 'Orig .Item'
  @EndUserText.quickInfo : 'Originating Item'
  OriginSDDocumentItem : String(6);
  @EndUserText.label : 'Configuration'
  @EndUserText.heading : 'Configuration'
  @EndUserText.quickInfo : 'Configuration'
  ProductConfiguration : String(18);
  @EndUserText.label : 'Product Hierarchy'
  @EndUserText.heading : 'Product Hierarchy'
  @EndUserText.quickInfo : 'Product Hierarchy'
  ProductHierarchyNode : String(18);
  @EndUserText.label : 'Profitability Segment (Deprecated)'
  @EndUserText.heading : 'Profitability Segment (Deprecated)'
  @EndUserText.quickInfo : 'Deprecated: Profitability Segment'
  ProfitabilitySegment : String(10);
  @EndUserText.label : 'Reference Status'
  @EndUserText.heading : 'RS'
  @EndUserText.quickInfo : 'Reference Status (Item)'
  SDDocReferenceStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Date of Services Rendered'
  @EndUserText.heading : 'Date of Services Rendered'
  @EndUserText.quickInfo : 'Date on which services are rendered'
  ServicesRenderedDate : Date;
  @EndUserText.label : 'WBS Internal ID'
  @EndUserText.heading : 'WBS Elem'
  @EndUserText.quickInfo : 'WBS Element'
  WBSElementInternalID : String(8);
  @EndUserText.label : 'Solution Order'
  @EndUserText.heading : 'Solution Order'
  @EndUserText.quickInfo : 'Solution Order'
  BusinessSolutionOrder : String(10);
  @EndUserText.label : 'Committed Delivery Date'
  @EndUserText.heading : 'Committed Delivery Date'
  @EndUserText.quickInfo : 'Delivery Date that the Supplier has Committed to'
  CommittedDeliveryDate : Date;
  @EndUserText.label : 'Relevant for Billing'
  @EndUserText.heading : 'BilRl'
  @EndUserText.quickInfo : 'Relevant for Billing'
  ItemIsBillingRelevant : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    J = 'J';
    K = 'K';
    L = 'L';
    M = 'M';
    N = 'N';
    O = 'O';
    P = 'P';
    Q = 'Q';
    R = 'R';
    S = 'S';
    T = 'T';
    U = 'U';
    V = 'V';
    W = 'W';
    X = 'X';
    Y = 'Y';
  };
  @EndUserText.label : 'Exchange Rate'
  @EndUserText.heading : 'Exch.Rate'
  @EndUserText.quickInfo : 'Exchange Rate for Price Determination'
  PriceDetnExchangeRate : Decimal(9, 5);
  @EndUserText.label : 'Requested Delivery Date'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Requested Delivery Date'
  RequestedDeliveryDate : Date;
  @EndUserText.label : 'Requested Qty Unit'
  @EndUserText.heading : 'RQ Unit'
  @EndUserText.quickInfo : 'Unit of the Requested Quantity'
  @Semantics.unitOfMeasure : true
  RequestedQuantityUnit : String(3);
  @EndUserText.label : 'Safety Data Sheet Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Safety Data Sheet Status (Item)'
  SafetyDataSheetStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
  };
  @EndUserText.label : 'Exchng. Rate Accntg.'
  @EndUserText.heading : 'ExchRt-Act'
  @EndUserText.quickInfo : 'Exchange Rate for Postings to Financial Accounting'
  AccountingExchangeRate : Decimal(9, 5);
  @EndUserText.label : 'Billing Block'
  @EndUserText.heading : 'BB'
  @EndUserText.quickInfo : 'Billing Block for Item'
  ItemBillingBlockReason : String(2);
  @EndUserText.label : 'Itm Relev.for Deliv.'
  @EndUserText.heading : 'DlI'
  @EndUserText.quickInfo : 'Item Is Relevant for Delivery'
  ItemIsDeliveryRelevant : Boolean;
  @EndUserText.label : 'Characteristic 1'
  @EndUserText.heading : 'Characteristic Value 1'
  @EndUserText.quickInfo : 'Characteristic Value 1'
  ProductCharacteristic1 : String(18);
  @EndUserText.label : 'Characteristic 2'
  @EndUserText.heading : 'Characteristic Value 2'
  @EndUserText.quickInfo : 'Characteristic Value 2'
  ProductCharacteristic2 : String(18);
  @EndUserText.label : 'Characteristic 3'
  @EndUserText.heading : 'Characteristic Value 3'
  @EndUserText.quickInfo : 'Characteristic Value 3'
  ProductCharacteristic3 : String(18);
  @EndUserText.label : 'Profitability Segment'
  @EndUserText.heading : 'Profitability Segment'
  @EndUserText.quickInfo : 'Profitability Segment'
  ProfitabilitySegment_2 : String(10);
  @EndUserText.label : 'Item category'
  @EndUserText.heading : 'ItCa'
  @EndUserText.quickInfo : 'Sales document item category'
  SalesOrderItemCategory : String(4);
  @EndUserText.label : 'Condition Group 1'
  @EndUserText.heading : 'CGr1'
  @EndUserText.quickInfo : 'Customer Condition Group 1'
  CustomerConditionGroup1 : String(2);
  @EndUserText.label : 'Condition Group 2'
  @EndUserText.heading : 'CGr2'
  @EndUserText.quickInfo : 'Customer Condition Group 2'
  CustomerConditionGroup2 : String(2);
  @EndUserText.label : 'Condition Group 3'
  @EndUserText.heading : 'CGr3'
  @EndUserText.quickInfo : 'Customer Condition Group 3'
  CustomerConditionGroup3 : String(2);
  @EndUserText.label : 'Condition Group 4'
  @EndUserText.heading : 'CGr4'
  @EndUserText.quickInfo : 'Customer Condition Group 4'
  CustomerConditionGroup4 : String(2);
  @EndUserText.label : 'Condition Group 5'
  @EndUserText.heading : 'CGr5'
  @EndUserText.quickInfo : 'Customer Condition Group 5'
  CustomerConditionGroup5 : String(2);
  @EndUserText.label : 'Incoterms'
  @EndUserText.heading : 'IncoT'
  @EndUserText.quickInfo : 'Incoterms (Part 1)'
  IncotermsClassification : String(3);
  @EndUserText.label : 'Customer Reference'
  @EndUserText.heading : 'Customer Reference'
  @EndUserText.quickInfo : 'Customer Reference'
  PurchaseOrderByCustomer : String(35);
  @EndUserText.label : 'Reference Item'
  @EndUserText.heading : 'RefItm'
  @EndUserText.quickInfo : 'Item Number of the Reference Item'
  ReferenceSDDocumentItem : String(6);
  @EndUserText.label : 'Reason for Rejection'
  @EndUserText.heading : 'Rj'
  @EndUserText.quickInfo : 'Reason for Rejection of Sales Documents'
  SalesDocumentRjcnReason : String(2);
  @EndUserText.label : 'Statistical Value'
  @EndUserText.heading : 'Stat.'
  @EndUserText.quickInfo : 'Statistical Values'
  StatisticalValueControl : String(1) enum {
    ![ ] = '';
    X = 'X';
    Y = 'Y';
  };
  @EndUserText.label : 'Customer Group 1'
  @EndUserText.heading : 'Grp1'
  @EndUserText.quickInfo : 'Customer Group 1'
  AdditionalCustomerGroup1 : String(3);
  @EndUserText.label : 'Customer Group 2'
  @EndUserText.heading : 'Grp2'
  @EndUserText.quickInfo : 'Customer Group 2'
  AdditionalCustomerGroup2 : String(3);
  @EndUserText.label : 'Customer Group 3'
  @EndUserText.heading : 'Grp3'
  @EndUserText.quickInfo : 'Customer Group 3'
  AdditionalCustomerGroup3 : String(3);
  @EndUserText.label : 'Customer Group 4'
  @EndUserText.heading : 'Grp4'
  @EndUserText.quickInfo : 'Customer Group 4'
  AdditionalCustomerGroup4 : String(3);
  @EndUserText.label : 'Customer Group 5'
  @EndUserText.heading : 'Grp5'
  @EndUserText.quickInfo : 'Customer Group 5'
  AdditionalCustomerGroup5 : String(3);
  @EndUserText.label : 'Material Group 1'
  @EndUserText.heading : 'MG 1'
  @EndUserText.quickInfo : 'Material Group 1'
  AdditionalMaterialGroup1 : String(3);
  @EndUserText.label : 'Material Group 2'
  @EndUserText.heading : 'MG 2'
  @EndUserText.quickInfo : 'Material Group 2'
  AdditionalMaterialGroup2 : String(3);
  @EndUserText.label : 'Material Group 3'
  @EndUserText.heading : 'MG 3'
  @EndUserText.quickInfo : 'Material Group 3'
  AdditionalMaterialGroup3 : String(3);
  @EndUserText.label : 'Material Group 4'
  @EndUserText.heading : 'MG 4'
  @EndUserText.quickInfo : 'Material Group 4'
  AdditionalMaterialGroup4 : String(3);
  @EndUserText.label : 'Material Group 5'
  @EndUserText.heading : 'MG 5'
  @EndUserText.quickInfo : 'Material Group 5'
  AdditionalMaterialGroup5 : String(3);
  @EndUserText.label : 'Bundle Item No.'
  @EndUserText.heading : 'Bundle Item Number'
  @EndUserText.quickInfo : 'Bundle Item Number in Document'
  BusSolnOrdItemBundleItem : String(6);
  @EndUserText.label : 'Number of Partial Deliveries'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Number of Allowed Partial Deliveries'
  MaxNmbrOfPartialDelivery : Decimal(1, 0);
  @EndUserText.label : 'Minimum Delivery Qty'
  @EndUserText.heading : 'Min. Dely Qty'
  @EndUserText.quickInfo : 'Minimum Delivery Quantity in Delivery Note Processing'
  @Semantics.quantity.unitOfMeasure : 'BaseUnit'
  MinDeliveryQtyInBaseUnit : Decimal(13, 3);
  @EndUserText.label : 'Numerator'
  @EndUserText.heading : 'Numerator'
  @EndUserText.quickInfo : 'Numerator (factor) for conversion of sales quantity into SKU'
  OrderToBaseQuantityNmrtr : Decimal(5, 0);
  @EndUserText.label : 'Partial Delivery for Item'
  @EndUserText.heading : 'Partial Delivery at Item Level'
  @EndUserText.quickInfo : 'Partial Delivery at Item Level'
  PartialDeliveryIsAllowed : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
  };
  @EndUserText.label : 'Pricing Ref. Matl'
  @EndUserText.heading : 'Pricing Ref. Matl'
  @EndUserText.quickInfo : 'Pricing Reference Material'
  PricingReferenceMaterial : String(40);
  @EndUserText.label : 'Season Comp.Ind'
  @EndUserText.heading : 'Season Completeness Indicator'
  @EndUserText.quickInfo : 'Season Completeness Indicator'
  SeasonCompletenessStatus : String(1) enum {
    ![1] = '1';
    ![2] = '2';
    ![ ] = '';
  };
  @EndUserText.label : 'Solution Order Item'
  @EndUserText.heading : 'Solution Order Item'
  @EndUserText.quickInfo : 'Solution Order Item'
  BusinessSolutionOrderItem : String(6);
  @EndUserText.label : 'Customer Ref. Date'
  @EndUserText.heading : 'CustRefDat'
  @EndUserText.quickInfo : 'Customer Reference Date'
  CustomerPurchaseOrderDate : Date;
  @EndUserText.label : 'Incoterms (Part 2)'
  @EndUserText.heading : 'Inco. 2'
  @EndUserText.quickInfo : 'Incoterms (Part 2)'
  IncotermsTransferLocation : String(28);
  @EndUserText.label : 'Special Stock'
  @EndUserText.heading : 'S'
  @EndUserText.quickInfo : 'Special Stock Indicator'
  InventorySpecialStockType : String(1);
  @EndUserText.label : 'OmniChnl PromoID'
  @EndUserText.heading : 'Promotion ID'
  @EndUserText.quickInfo : 'ID for Omnichannel Sales Promotion'
  OmniChannelSalesPromotion : Integer64;
  @EndUserText.label : 'Order Combination'
  @EndUserText.heading : 'Order Combination'
  @EndUserText.quickInfo : 'Order Combination'
  OrderCombinationIsAllowed : Boolean;
  @EndUserText.label : 'Order-Related Billing Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Order-Related Billing Status (Item)'
  OrderRelatedBillingStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Denominator'
  @EndUserText.heading : 'Denominator'
  @EndUserText.quickInfo : 'Denominator (divisor) for conversion of sales Qty into SKU'
  OrderToBaseQuantityDnmntr : Decimal(5, 0);
  @EndUserText.label : 'Pricing â Item'
  @EndUserText.heading : 'PI'
  @EndUserText.quickInfo : 'Pricing Incompletion Status (Item)'
  PricingIncompletionStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Tax Classifc. Mat.'
  @EndUserText.heading : 'TaxCl'
  @EndUserText.quickInfo : 'Tax Classification for Material'
  ProductTaxClassification1 : String(1);
  @EndUserText.label : 'Tax Classifc. Mat.'
  @EndUserText.heading : 'TaxCl'
  @EndUserText.quickInfo : 'Tax Classification for Material'
  ProductTaxClassification2 : String(1);
  @EndUserText.label : 'Tax Classifc. Mat.'
  @EndUserText.heading : 'TaxCl'
  @EndUserText.quickInfo : 'Tax Classification for Material'
  ProductTaxClassification3 : String(1);
  @EndUserText.label : 'Tax Classifc. Mat.'
  @EndUserText.heading : 'TaxCl'
  @EndUserText.quickInfo : 'Tax Classification for Material'
  ProductTaxClassification4 : String(1);
  @EndUserText.label : 'Tax Classifc. Mat.'
  @EndUserText.heading : 'TaxCl'
  @EndUserText.quickInfo : 'Tax Classification for Material'
  ProductTaxClassification5 : String(1);
  @EndUserText.label : 'Tax Classifc. Mat.'
  @EndUserText.heading : 'TaxCl'
  @EndUserText.quickInfo : 'Tax Classification for Material'
  ProductTaxClassification6 : String(1);
  @EndUserText.label : 'Tax Classifc. Mat.'
  @EndUserText.heading : 'TaxCl'
  @EndUserText.quickInfo : 'Tax Classification for Material'
  ProductTaxClassification7 : String(1);
  @EndUserText.label : 'Tax Classifc. Mat.'
  @EndUserText.heading : 'TaxCl'
  @EndUserText.quickInfo : 'Tax Classification for Material'
  ProductTaxClassification8 : String(1);
  @EndUserText.label : 'Tax Classifc. Mat.'
  @EndUserText.heading : 'TaxCl'
  @EndUserText.quickInfo : 'Tax Classification for Material'
  ProductTaxClassification9 : String(1);
  @EndUserText.label : 'Rejection Status'
  @EndUserText.heading : 'Rejection Status'
  @EndUserText.quickInfo : 'Rejection Status (Item)'
  SDDocumentRejectionStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Conversion Factor'
  @EndUserText.heading : 'ConvFactor'
  @EndUserText.quickInfo : 'Factor for Converting Sales Units to Base Units (Target Qty)'
  TargetToBaseQuantityNmrtr : Decimal(5, 0);
  @EndUserText.label : 'Ovrl Reference Sts'
  @EndUserText.heading : 'RS'
  @EndUserText.quickInfo : 'Overall Reference Status (Item)'
  TotalSDDocReferenceStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Screening Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Screening Status (Item)'
  TrdCmplncSnctndListChkSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
  };
  @EndUserText.label : 'Cap Notif. Threshold'
  @EndUserText.heading : 'Cap Notification Threshold'
  @EndUserText.quickInfo : 'Notification Threshold (in Pct) for Exceeded Net Amount Cap'
  CappedNetAmtAlertThldInPct : String(3);
  @EndUserText.label : 'Committed Delivery Creation Date'
  @EndUserText.heading : 'Committed Delivery Creation Date'
  @EndUserText.quickInfo : 'Deliv. Creation Date in Order to Meet Committed Deliv. Date'
  CommittedDelivCreationDate : Date;
  @EndUserText.label : 'Cumltv Confd Qty(BU)'
  @EndUserText.heading : 'Cumltv Confd Qty(BU)'
  @EndUserText.quickInfo : 'Cumulative Confirmed Quantity in Base Unit'
  @Semantics.quantity.unitOfMeasure : 'BaseUnit'
  ConfdDeliveryQtyInBaseUnit : Decimal(15, 3);
  @EndUserText.label : 'Your Reference'
  @EndUserText.heading : 'Your Ref.'
  @EndUserText.quickInfo : 'Your Reference'
  CorrespncExternalReference : String(12);
  @EndUserText.label : 'Delivery Conf. Sts'
  @EndUserText.heading : 'CS'
  @EndUserText.quickInfo : 'Delivery Confirmation Status (Item)'
  DeliveryConfirmationStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'EAN/UPC'
  @EndUserText.heading : 'EAN/UPC'
  @EndUserText.quickInfo : 'International Article Number (EAN/UPC)'
  InternationalArticleNumber : String(18);
  @EndUserText.label : 'Substitution Reason'
  @EndUserText.heading : 'Reasn'
  @EndUserText.quickInfo : 'Reason for Material Substitution'
  MaterialSubstitutionReason : String(4);
  @EndUserText.label : 'Acct Assmt Grp Mat.'
  @EndUserText.heading : 'AAGM'
  @EndUserText.quickInfo : 'Account Assignment Group for Material'
  MatlAccountAssignmentGroup : String(2);
  @EndUserText.label : 'Purchasing Conf. Sts'
  @EndUserText.heading : 'CoSt'
  @EndUserText.quickInfo : 'Purchasing Confirmation Status'
  PurchaseConfirmationStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Customer Reference (Ship-to Party)'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Ship-to Party''s Customer Reference'
  PurchaseOrderByShipToParty : String(35);
  @EndUserText.label : 'Processing Code'
  @EndUserText.heading : 'Item Processing Code'
  @EndUserText.quickInfo : 'Item Processing Code'
  SalesDocumentItemProcgCode : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
  };
  @EndUserText.label : 'Sales Employee'
  @EndUserText.heading : 'SalesEmpl.'
  @EndUserText.quickInfo : 'Sales Employee'
  @PersonalData.isPotentiallyPersonal : true
  SalesEmployeeWorkAgreement : String(8);
  @EndUserText.label : 'Conversion Factor'
  @EndUserText.heading : 'ConvFactor'
  @EndUserText.quickInfo : 'Factor for Converting Sales Units to Base Units (Target Qty)'
  TargetToBaseQuantityDnmntr : Decimal(5, 0);
  @EndUserText.label : 'Confirmed Quantity'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Cumulative Confirmed Quantity in Sales Unit'
  @Semantics.quantity.unitOfMeasure : 'OrderQuantityUnit'
  ConfdDelivQtyInOrderQtyUnit : Decimal(15, 3);
  @EndUserText.label : 'Fixed Date and Qty'
  @EndUserText.heading : 'Fix'
  @EndUserText.quickInfo : 'Delivery Date and Quantity Fixed'
  DeliveryDateQuantityIsFixed : Boolean;
  @EndUserText.label : 'Leading UoM'
  @EndUserText.heading : 'L'
  @EndUserText.quickInfo : 'ID: Leading unit of measure for completing a transaction'
  OpenDeliveryLeadingUnitCode : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
  };
  @EndUserText.label : 'Material Entered'
  @EndUserText.heading : 'Material Entered'
  @EndUserText.quickInfo : 'Material Entered'
  OriginallyRequestedMaterial : String(40);
  @EndUserText.label : 'Reference Document Category'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Reference Document Category'
  ReferenceSDDocumentCategory : String(4) enum {
    ![0] = '0';
    ![1] = '1';
    ![2] = '2';
    ![3] = '3';
    ![4] = '4';
    ![5] = '5';
    ![6] = '6';
    ![7] = '7';
    ![8] = '8';
    ![#] = '#';
    $ = '$';
    ![&] = '&';
    ![*] = '*';
    ![+] = '+';
    ![,] = ',';
    ![-] = '-';
    ![.] = '.';
    ![:] = ':';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    J = 'J';
    K = 'K';
    L = 'L';
    M = 'M';
    N = 'N';
    O = 'O';
    P = 'P';
    Q = 'Q';
    R = 'R';
    S = 'S';
    T = 'T';
    U = 'U';
    V = 'V';
    W = 'W';
    X = 'X';
    Y = 'Y';
    ![^] = '^';
    a = 'a';
    b = 'b';
    c = 'c';
    d = 'd';
    e = 'e';
    g = 'g';
    h = 'h';
    i = 'i';
    j = 'j';
    k = 'k';
    n = 'n';
    o = 'o';
    p = 'p';
    q = 'q';
    r = 'r';
    s = 's';
    t = 't';
    u = 'u';
    v = 'v';
    w = 'w';
    x = 'x';
    ![|] = '|';
    ![~] = '~';
    ![Â§] = 'Â§';
    BOS = 'BOS';
    CEM = 'CEM';
    PBD = 'PBD';
    CMMA = 'CMMA';
    CSCO = 'CSCO';
    CSCT = 'CSCT';
    CSVO = 'CSVO';
    DPCC = 'DPCC';
    DPIN = 'DPIN';
    DPRQ = 'DPRQ';
    EBDR = 'EBDR';
    GBRQ = 'GBRQ';
    ICPF = 'ICPF';
    JITC = 'JITC';
    JITP = 'JITP';
    PBDR = 'PBDR';
    PBRQ = 'PBRQ';
    SBRQ = 'SBRQ';
    SOLO = 'SOLO';
    TMFO = 'TMFO';
    TMFU = 'TMFU';
    f001 = 'f001';
    f002 = 'f002';
    f003 = 'f003';
    f004 = 'f004';
  };
  @EndUserText.label : 'Requ.SalesOrder Qty.'
  @EndUserText.heading : 'Requested Sales Order Quantity'
  @EndUserText.quickInfo : 'Requested Order Quantity in Base Unit'
  @Semantics.quantity.unitOfMeasure : 'BaseUnit'
  RequestedQuantityInBaseUnit : Decimal(15, 3);
  @EndUserText.label : 'Relevant for POD'
  @EndUserText.heading : 'POD-rel.'
  @EndUserText.quickInfo : 'Relevant for POD processing'
  SlsDocIsRlvtForProofOfDeliv : Boolean;
  @EndUserText.label : 'SSP'
  @EndUserText.heading : 'SSP'
  @EndUserText.quickInfo : 'IFRS 15: Standalone Selling Price'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  TotalStandAloneSellingPrice : Decimal(34, 4);
  @EndUserText.label : 'Purchase Order Item'
  @EndUserText.heading : 'POItem'
  @EndUserText.quickInfo : 'Item Number of the Underlying Purchase Order'
  UnderlyingPurchaseOrderItem : String(6);
  @EndUserText.label : 'Your Reference'
  @EndUserText.heading : 'Ship-to Char'
  @EndUserText.quickInfo : 'Ship-to Party Character'
  CorrespncExtRefByShipToParty : String(12);
  @EndUserText.label : 'Down Payment Variant'
  @EndUserText.heading : 'Down Payment Processing Variant'
  @EndUserText.quickInfo : 'Variant for Down Payment Processing'
  DownPaymentProcessingVariant : String(1) enum {
    ![ ] = '';
    R = 'R';
  };
  @EndUserText.label : 'Overdeliv. Tolerance'
  @EndUserText.heading : 'Overdel. Tol.'
  @EndUserText.quickInfo : 'Overdelivery Tolerance'
  OverdelivTolrtdLmtRatioInPct : Decimal(3, 1);
  @EndUserText.label : 'Legal Control Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Legal Control Status (All Schedule Lines)'
  OvrlTrdCmplncLegalCtrlChkSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
  };
  @EndUserText.label : 'Pur. Order Ext. Ref.'
  @EndUserText.heading : 'Purchase Order External Reference'
  @EndUserText.quickInfo : 'Purchase Order Correspondence External Reference'
  POCorrespncExternalReference : String(12);
  @EndUserText.label : 'Employee Responsible'
  @EndUserText.heading : 'Empl.Resp.'
  @EndUserText.quickInfo : 'Employee Responsible'
  @PersonalData.isPotentiallyPersonal : true
  ResponsibleEmployeeWorkAgrmt : String(8);
  @EndUserText.label : 'Required Deliv. Qty'
  @EndUserText.heading : 'Required Deliv. Qty'
  @EndUserText.quickInfo : 'Cumulative Required Delivery Qty (All Dlv-Relev.Sched.Lines)'
  @Semantics.quantity.unitOfMeasure : 'OrderQuantityUnit'
  TargetDelivQtyInOrderQtyUnit : Decimal(15, 3);
  @EndUserText.label : 'Purchase Order Item'
  @EndUserText.heading : 'POItem'
  @EndUserText.quickInfo : 'Item Number of the Underlying Purchase Order'
  UndrlgPurOrdItmByShipToParty : String(6);
  @EndUserText.label : 'Substitution Status'
  @EndUserText.heading : 'Substitution Status'
  @EndUserText.quickInfo : 'Substitution Status for Alternative-Based Confirmation (ABC)'
  AltvBsdConfSubstitutionStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    D = 'D';
  };
  @EndUserText.label : 'Committed Delivery Quantity'
  @EndUserText.heading : 'Committed Delivery Quantity in Order Quantity Unit'
  @EndUserText.quickInfo : 'Committed Delivery Quantity in Order Quantity Unit'
  @Semantics.quantity.unitOfMeasure : 'OrderQuantityUnit'
  CommittedDelivQtyInOrdQtyUnit : Decimal(15, 3);
  @EndUserText.label : 'Billing â Item'
  @EndUserText.heading : 'BI'
  @EndUserText.quickInfo : 'Billing Incompletion Status (Item)'
  ItemBillingIncompletionStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Incompletion Status'
  @EndUserText.heading : 'Item General Incompletion Status'
  @EndUserText.quickInfo : 'Incompletion Status (Item)'
  ItemGeneralIncompletionStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'FGID OmniChnl'
  @EndUserText.heading : 'FGID OmniChnl'
  @EndUserText.quickInfo : 'Free Goods ID of Omnichannel Sales Promotions'
  OmniChannelSalesPromotionRule : Integer64;
  @EndUserText.label : '{i18n>I_SALESORDERITEM.SALESDOCITEMSUPPLYBLOCKREASON@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_SALESORDERITEM.SALESDOCITEMSUPPLYBLOCKREASON@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_SALESORDERITEM.SALESDOCITEMSUPPLYBLOCKREASON@ENDUSERTEXT.QUICKINFO}'
  @ObjectModel.upperCase : true
  SalesDocItemSupplyBlockReason : String(128);
  @EndUserText.label : 'Contract Autom. Asmt'
  @EndUserText.heading : 'Sales Contract for Automatic Assignments'
  @EndUserText.quickInfo : 'Sales Contract for Automatic Assignments'
  SlsContrAutoAssgmtIDForSlsOrd : String(10);
  @EndUserText.label : 'Down Payment Status'
  @EndUserText.heading : 'Down Payment Status'
  @EndUserText.quickInfo : 'Down Payment Status'
  SlsOrderItemDownPaymentStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
  };
  @EndUserText.label : 'Underdel. Tolerance'
  @EndUserText.heading : 'Underdel.Tol.'
  @EndUserText.quickInfo : 'Underdelivery Tolerance'
  UnderdelivTolrtdLmtRatioInPct : Decimal(3, 1);
  @EndUserText.label : 'Acct Assmt Grp Cust.'
  @EndUserText.heading : 'AAGC'
  @EndUserText.quickInfo : 'Account Assignment Group for Customer'
  CustomerAccountAssignmentGroup : String(2);
  @EndUserText.label : 'Delivery â Item'
  @EndUserText.heading : 'DI'
  @EndUserText.quickInfo : 'Delivery Incompletion Status (Item)'
  ItemDeliveryIncompletionStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : '{i18n>I_SALESORDERITEM.SLSDOCITMOVRLSUPPLYBLOCKSTATUS@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_SALESORDERITEM.SLSDOCITMOVRLSUPPLYBLOCKSTATUS@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_SALESORDERITEM.SLSDOCITMOVRLSUPPLYBLOCKSTATUS@ENDUSERTEXT.QUICKINFO}'
  @ObjectModel.upperCase : true
  SlsDocItmOvrlSupplyBlockStatus : String(128);
  @EndUserText.label : 'Unlimited Tolerance'
  @EndUserText.heading : 'U'
  @EndUserText.quickInfo : 'Unlimited Overdelivery Allowed'
  UnlimitedOverdeliveryIsAllowed : Boolean;
};

@ODM.entityName : 'SalesOrder'
@EndUserText.label : 'Sales Order'
@ObjectModel.compositionRoot : true
@ObjectModel.modelingPattern : #ANALYTICAL_DIMENSION
@EntityRelationship.entityIds : [
  {
    name: '_SALESORDERAPPROVALREASON',
    propertyTypes: [ 'sap.vdm.gfn:SalesOrderApprovalReason' ]
  },
  {
    name: '_SALESORDERTYPE',
    propertyTypes: [ 'sap.vdm.gfn:SalesOrderType' ]
  }
]
@EntityRelationship.entityType : 'sap.vdm.sont:SalesOrder'
@ObjectModel.representativeKey : 'SalesOrder'
@ObjectModel.tenantWideUniqueName : 'SalesOrder'
@ObjectModel.supportedCapabilities : [
  #ANALYTICAL_DIMENSION,
  #CDS_MODELING_ASSOCIATION_TARGET,
  #SQL_DATA_SOURCE,
  #CDS_MODELING_DATA_SOURCE,
  #EXTRACTION_DATA_SOURCE
]
@ObjectModel.usageType.sizeCategory : #L
entity ![s4com:apiResource:SalesOrder:v1].SalesOrder {
  @EndUserText.label : 'Origin region'
  @EndUserText.heading : 'Orig'
  @EndUserText.quickInfo : 'Origin region'
  State : String(3);
  @EndUserText.label : 'Plant'
  @EndUserText.heading : 'Plnt'
  @EndUserText.quickInfo : 'Plant'
  Store : String(4);
  _Item : Association to many ![s4com:apiResource:SalesOrder:v1].SalesOrderItem on SalesOrder = _Item.SalesOrder;
  @EndUserText.label : 'Origin Cntry/Regn'
  @EndUserText.heading : 'C/R'
  @EndUserText.quickInfo : 'Origin Country/Region'
  Origin : String(3);
  @EndUserText.label : 'Order'
  @EndUserText.heading : 'Order'
  @EndUserText.quickInfo : 'Order Number'
  OrderID : String(12);
  @EndUserText.label : 'Supplier'
  @EndUserText.heading : 'Supplier'
  @EndUserText.quickInfo : 'Account Number of Supplier'
  oic_lifnr : String(10);
  @EndUserText.label : 'Pipe trip no.'
  @EndUserText.heading : 'Pipe trip no.'
  @EndUserText.quickInfo : 'Pipeline trip number (external)'
  oic_ptrip : String(16);
  @EndUserText.label : 'Cost Center'
  @EndUserText.heading : 'Cost Ctr'
  @EndUserText.quickInfo : 'Cost Center'
  CostCenter : String(10);
  @EndUserText.label : 'Fiscal Year'
  @EndUserText.heading : 'Year'
  @EndUserText.quickInfo : 'Fiscal Year'
  FiscalYear : String(4);
  @EndUserText.label : 'Sales Group'
  @EndUserText.heading : 'SGrp'
  @EndUserText.quickInfo : 'Sales Group'
  SalesGroup : String(3);
  @EndUserText.label : 'Sales Order'
  @EndUserText.heading : 'SO'
  @EndUserText.quickInfo : 'Sales Order'
  key SalesOrder : String(10);
  @EndUserText.label : 'Tax origin'
  @EndUserText.heading : 'Tax origin'
  @EndUserText.quickInfo : 'Tax origin'
  Tax_Origin : String(15);
  @EndUserText.label : 'Base loc. (ext.det.)'
  @EndUserText.heading : 'BasLo'
  @EndUserText.quickInfo : 'Base location'
  oia_baselo : String(15);
  @EndUserText.label : 'Altern. destination'
  @EndUserText.heading : 'Alt.destination'
  @EndUserText.quickInfo : 'Alternate destination'
  oic_adestn : String(15);
  @EndUserText.label : 'Alternate origin'
  @EndUserText.heading : 'Alt.origin'
  @EndUserText.quickInfo : 'Alternate origin'
  oic_aorgin : String(15);
  @EndUserText.label : 'Destination C/R'
  @EndUserText.heading : 'Dest'
  @EndUserText.quickInfo : 'Destination country/Region'
  oic_dland1 : String(3);
  @EndUserText.label : 'Pipe ex.batch no.'
  @EndUserText.heading : 'Pipe batch'
  @EndUserText.quickInfo : 'Pipeline operatorÂ´s external batch number'
  oic_pbatch : String(16);
  @EndUserText.label : 'Bill. Plan No.'
  @EndUserText.heading : 'Bill. Plan'
  @EndUserText.quickInfo : 'Billing Plan Number / Invoicing Plan Number'
  BillingPlan : String(10);
  @EndUserText.label : 'Paym. Card Plan No.'
  @EndUserText.heading : 'Paym. Plan'
  @EndUserText.quickInfo : 'Number of payment card plan type'
  PaymentPlan : String(10);
  @EndUserText.label : 'Pricing Date'
  @EndUserText.heading : 'Pricing Dt'
  @EndUserText.quickInfo : 'Date for Pricing and Exchange Rate'
  PricingDate : Date;
  @EndUserText.label : 'Sales Office'
  @EndUserText.heading : 'SOff.'
  @EndUserText.quickInfo : 'Sales Office'
  SalesOffice : String(4);
  @EndUserText.label : 'Sold-to Party'
  @EndUserText.heading : 'Sold-to'
  @EndUserText.quickInfo : 'Sold-to Party'
  @PersonalData.isPotentiallyPersonal : true
  SoldToParty : String(10);
  @EndUserText.label : 'Business Area'
  @EndUserText.heading : 'BusA'
  @EndUserText.quickInfo : 'Business Area'
  BusinessArea : String(4);
  @EndUserText.label : 'Created On'
  @EndUserText.heading : 'Created On'
  @EndUserText.quickInfo : 'Record Creation Date'
  CreationDate : Date;
  @EndUserText.label : 'Created At'
  @EndUserText.heading : 'Created At'
  @EndUserText.quickInfo : 'Time at Which Record Was Created'
  CreationTime : String(6);
  @EndUserText.label : 'Posting Period'
  @EndUserText.heading : 'Period'
  @EndUserText.quickInfo : 'Posting Period'
  FiscalPeriod : String(3);
  @EndUserText.label : 'Shipping Type'
  @EndUserText.heading : 'ST'
  @EndUserText.quickInfo : 'Shipping Type'
  ShippingType : String(2);
  @EndUserText.label : 'Truck number'
  @EndUserText.heading : 'Truck no.'
  @EndUserText.quickInfo : 'Truck number'
  Truck_Number : String(10);
  @EndUserText.label : 'Created By'
  @EndUserText.heading : 'Created By'
  @EndUserText.quickInfo : 'Name of Person Responsible for Creating the Object'
  @PersonalData.isPotentiallyPersonal : true
  CreatedByUser : String(12);
  @EndUserText.label : 'Customer Group'
  @EndUserText.heading : 'CGrp'
  @EndUserText.quickInfo : 'Customer Group'
  CustomerGroup : String(2);
  @EndUserText.label : 'Payment Method'
  @EndUserText.heading : 'PM'
  @EndUserText.quickInfo : 'Payment Method'
  PaymentMethod : String(1);
  @EndUserText.label : 'Price List Type'
  @EndUserText.heading : 'PL'
  @EndUserText.quickInfo : 'Price List Type'
  PriceListType : String(2);
  @EndUserText.label : 'Sales District'
  @EndUserText.heading : 'SDst'
  @EndUserText.quickInfo : 'Sales District'
  SalesDistrict : String(6);
  @EndUserText.label : 'Fixed Value Date'
  @EndUserText.heading : 'FixValDate'
  @EndUserText.quickInfo : 'Fixed Value Date'
  FixedValueDate : Date;
  @EndUserText.label : 'Changed On'
  @EndUserText.heading : 'Chngd On'
  @EndUserText.quickInfo : 'Last Changed On'
  LastChangeDate : Date;
  @EndUserText.label : 'Catalog'
  @EndUserText.heading : 'Prod. Catalog'
  @EndUserText.quickInfo : 'Product Catalog Number'
  ProductCatalog : String(10);
  @EndUserText.label : 'Receiving Point'
  @EndUserText.heading : 'Receiving Point'
  @EndUserText.quickInfo : 'Receiving Point'
  ReceivingPoint : String(25);
  @EndUserText.label : 'Document Date'
  @EndUserText.heading : 'Doc. Date'
  @EndUserText.quickInfo : 'Document Date (Date Received/Sent)'
  SalesOrderDate : Date;
  @EndUserText.label : 'Sales Order Type'
  @EndUserText.heading : 'Sales Order Type'
  @EndUserText.quickInfo : 'Sales Order Type'
  @EntityRelationship.reference : [
    {
      name: '_SALESORDERTYPE',
      referencedEntityType: 'sap.vdm.sont:SalesOrderType',
      referencedPropertyType: 'sap.vdm.gfn:SalesOrderType'
    }
  ]
  @EntityRelationship.propertyType : 'sap.vdm.gfn:SalesOrderType'
  SalesOrderType : String(4);
  @EndUserText.label : 'Net Value'
  @EndUserText.heading : 'Net Value'
  @EndUserText.quickInfo : 'Net Value of the Sales Document in Document Currency'
  @Semantics.amount.currencyCode : 'TransactionCurrency'
  TotalNetAmount : Decimal(34, 4);
  @EndUserText.label : 'Contract Account'
  @EndUserText.heading : 'Cont.Account'
  @EndUserText.quickInfo : 'Contract Account Number'
  ContractAccount : String(12);
  @EndUserText.label : 'Controlling Area'
  @EndUserText.heading : 'COAr'
  @EndUserText.quickInfo : 'Controlling Area'
  ControllingArea : String(4);
  @EndUserText.label : 'Retail Promotion'
  @EndUserText.heading : 'Promotion'
  @EndUserText.quickInfo : 'Retail Promotion'
  RetailPromotion : String(10);
  @EndUserText.label : 'Tax destination'
  @EndUserText.heading : 'Tax destin'
  @EndUserText.quickInfo : 'Tax destination'
  Tax_Destination : String(15);
  @EndUserText.label : 'Translation Date'
  @EndUserText.heading : 'TranslDate'
  @EndUserText.quickInfo : 'Translation Date'
  ExchangeRateDate : Date;
  @EndUserText.label : 'Exchange Rate Type'
  @EndUserText.heading : 'Exchange Rate Type'
  @EndUserText.quickInfo : 'Exchange Rate Type'
  ExchangeRateType : String(4);
  @EndUserText.label : 'Incoterms Version'
  @EndUserText.heading : 'IncoV'
  @EndUserText.quickInfo : 'Incoterms Version'
  IncotermsVersion : String(4);
  @EndUserText.label : 'Mode of transport'
  @EndUserText.heading : 'MT'
  @EndUserText.quickInfo : 'IS-OIL MAP external details mode of transport'
  Mod_of_Transport : String(2);
  @EndUserText.label : 'Order Reason'
  @EndUserText.heading : 'OrdRs'
  @EndUserText.quickInfo : 'Order Reason (Reason for the Business Transaction)'
  SDDocumentReason : String(3);
  @EndUserText.label : 'Overall Block Status'
  @EndUserText.heading : 'OB'
  @EndUserText.quickInfo : 'Overall Block Status (Header)'
  TotalBlockStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Object No. Header'
  @EndUserText.heading : 'ObjNo Hdr'
  @EndUserText.quickInfo : 'Object Number at Header Level'
  ControllingObject : String(22);
  @EndUserText.label : 'Credit Control Area'
  @EndUserText.heading : 'CCAr'
  @EndUserText.quickInfo : 'Credit Control Area'
  CreditControlArea : String(4);
  @EndUserText.label : 'Cancellation Date'
  @EndUserText.heading : 'Cancellation Date'
  @EndUserText.quickInfo : 'Cancellation Date'
  FashionCancelDate : Date;
  @EndUserText.label : 'Last Changed By'
  @EndUserText.heading : 'Changed By'
  @EndUserText.quickInfo : 'User Who Last Changed the Business Document'
  @PersonalData.isPotentiallyPersonal : true
  LastChangedByUser : String(12);
  @EndUserText.label : 'Sales Organization'
  @EndUserText.heading : 'SOrg.'
  @EndUserText.quickInfo : 'Sales Organization'
  SalesOrganization : String(4);
  @EndUserText.label : 'Shipping Conditions'
  @EndUserText.heading : 'Shipping Conditions'
  @EndUserText.quickInfo : 'Shipping Conditions'
  ShippingCondition : String(2);
  @EndUserText.label : 'CCode to Be Billed'
  @EndUserText.heading : 'CCdB'
  @EndUserText.quickInfo : 'Company Code to Be Billed'
  BillingCompanyCode : String(4);
  @EndUserText.label : 'Customer Price Group'
  @EndUserText.heading : 'CPG'
  @EndUserText.quickInfo : 'Customer Price Group'
  CustomerPriceGroup : String(2);
  @EndUserText.label : 'External Document ID'
  @EndUserText.heading : 'Ext.Doc.ID'
  @EndUserText.quickInfo : 'External Document ID'
  ExternalDocumentID : String(40);
  @EndUserText.label : 'Incoterms Location 1'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Incoterms Location 1'
  IncotermsLocation1 : String(70);
  @EndUserText.label : 'Incoterms Location 2'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Incoterms Location 2'
  IncotermsLocation2 : String(70);
  @EndUserText.label : 'EU Triangular Deal'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Indicator: Triangular Deal Within the EU'
  IsEUTriangularDeal : Boolean;
  @EndUserText.label : 'Time Stamp'
  @EndUserText.heading : 'Time Stamp'
  @EndUserText.quickInfo : 'UTC Time Stamp in Long Form (YYYYMMDDhhmmssmmmuuun)'
  LastChangeDateTime : Timestamp;
  @EndUserText.label : 'Pricing Procedure'
  @EndUserText.heading : 'PriPr.'
  @EndUserText.quickInfo : 'Pricing Procedure in Pricing'
  SDPricingProcedure : String(6);
  @EndUserText.label : 'Statistics Currency'
  @EndUserText.heading : 'Curr.'
  @EndUserText.quickInfo : 'Statistics Currency'
  @Semantics.currencyCode : true
  StatisticsCurrency : String(5);
  @EndUserText.label : 'Addit. Value Days'
  @EndUserText.heading : 'AValD'
  @EndUserText.quickInfo : 'Additional Value Days'
  AdditionalValueDays : String(2);
  @EndUserText.label : 'Assignment'
  @EndUserText.heading : 'Assignment'
  @EndUserText.quickInfo : 'Assignment Number'
  AssignmentReference : String(18);
  @EndUserText.label : 'Billing Date'
  @EndUserText.heading : 'Billing Date'
  @EndUserText.quickInfo : 'Billing Date'
  BillingDocumentDate : Date;
  @EndUserText.label : 'Delivery Block'
  @EndUserText.heading : 'DlBl'
  @EndUserText.quickInfo : 'Delivery Block (Document Header)'
  DeliveryBlockReason : String(2);
  @EndUserText.label : 'Distribution Channel'
  @EndUserText.heading : 'DChl'
  @EndUserText.quickInfo : 'Distribution Channel'
  DistributionChannel : String(2);
  @EndUserText.label : 'Next Credit Check'
  @EndUserText.heading : 'Next Chk'
  @EndUserText.quickInfo : 'Date of Next Credit Check of Document'
  NextCreditCheckDate : Date;
  @EndUserText.label : 'Reference Document'
  @EndUserText.heading : 'Ref. Doc.'
  @EndUserText.quickInfo : 'Document Number of Reference Document'
  ReferenceSDDocument : String(10);
  @EndUserText.label : 'Doc. Condition No.'
  @EndUserText.heading : 'Doc.Cond.'
  @EndUserText.quickInfo : 'Number of the Document Condition'
  SalesOrderCondition : String(10);
  @EndUserText.label : 'Tax Departure Country/Region'
  @EndUserText.heading : 'Tax Departure Country/Region'
  @EndUserText.quickInfo : 'Tax Departure Country/Region'
  TaxDepartureCountry : String(3);
  @EndUserText.label : 'Document Currency'
  @EndUserText.heading : 'Crcy'
  @EndUserText.quickInfo : 'SD Document Currency'
  @Semantics.currencyCode : true
  TransactionCurrency : String(5);
  @EndUserText.label : 'Terms of Payment'
  @EndUserText.heading : 'Terms of Payment'
  @EndUserText.quickInfo : 'Key for Terms of Payment'
  CustomerPaymentTerms : String(4);
  @EndUserText.label : 'Delivery Date Rule'
  @EndUserText.heading : 'Delivery Date Rule'
  @EndUserText.quickInfo : 'Delivery Date Rule'
  DeliveryDateTypeRule : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
  };
  @EndUserText.label : 'Means-of-Trans. Type'
  @EndUserText.heading : 'TrpT'
  @EndUserText.quickInfo : 'Means-of-Transport Type'
  MeansOfTransportType : String(4);
  @EndUserText.label : 'Division'
  @EndUserText.heading : 'Dv'
  @EndUserText.quickInfo : 'Division'
  OrganizationDivision : String(2);
  @EndUserText.label : 'Date of Services Rendered'
  @EndUserText.heading : 'Date of Services Rendered'
  @EndUserText.quickInfo : 'Date on which services are rendered'
  ServicesRenderedDate : Date;
  @EndUserText.label : 'Solution Order'
  @EndUserText.heading : 'Solution Order'
  @EndUserText.quickInfo : 'Solution Order'
  BusinessSolutionOrder : String(10);
  @EndUserText.label : 'Credit Account'
  @EndUserText.heading : 'Cred. Acct'
  @EndUserText.quickInfo : 'Customer''s Account Number with Credit Limit Reference'
  CustomerCreditAccount : String(10);
  @EndUserText.label : 'Delivery Status'
  @EndUserText.heading : 'DS'
  @EndUserText.quickInfo : 'Delivery Status (All Items)'
  OverallDeliveryStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Exchange Rate'
  @EndUserText.heading : 'Exch.Rate'
  @EndUserText.quickInfo : 'Exchange Rate for Price Determination'
  PriceDetnExchangeRate : Decimal(9, 5);
  @EndUserText.label : 'Requested Delivery Date'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Requested Delivery Date'
  RequestedDeliveryDate : Date;
  @EndUserText.label : 'Spec.Processing'
  @EndUserText.heading : 'SpPI'
  @EndUserText.quickInfo : 'Special Processing Indicator'
  SpecialProcessingCode : String(4);
  @EndUserText.label : 'Exchng. Rate Accntg.'
  @EndUserText.heading : 'ExchRt-Act'
  @EndUserText.quickInfo : 'Exchange Rate for Postings to Financial Accounting'
  AccountingExchangeRate : Decimal(9, 5);
  @EndUserText.label : 'CrossItemPricingDate'
  @EndUserText.heading : 'Cross-Item Pricing Date'
  @EndUserText.quickInfo : 'Cross-Item Pricing Date'
  AlternativePricingDate : Date;
  @EndUserText.label : 'Business Area'
  @EndUserText.heading : 'BsAr'
  @EndUserText.quickInfo : 'Business Area from Cost Center'
  CostCenterBusinessArea : String(4);
  @EndUserText.label : 'Delivery Conf. Sts'
  @EndUserText.heading : 'CS'
  @EndUserText.quickInfo : 'Delivery Confirmation Status (All Items)'
  OverallDelivConfStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Overall Status'
  @EndUserText.heading : 'OS'
  @EndUserText.quickInfo : 'Overall Processing Status (Header/All Items)'
  OverallSDProcessStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Approval Status'
  @EndUserText.heading : 'Approval Status'
  @EndUserText.quickInfo : 'Document Approval Status'
  SalesDocApprovalStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
  };
  @EndUserText.label : 'Credit Status'
  @EndUserText.heading : 'OvCS'
  @EndUserText.quickInfo : 'Overall Status of Credit Checks'
  TotalCreditCheckStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
  };
  @EndUserText.label : 'Tax Destination Country/Region'
  @EndUserText.heading : 'Tax Destination Country/Region'
  @EndUserText.quickInfo : 'Tax Destination Country/Region'
  VATRegistrationCountry : String(3);
  @EndUserText.label : 'Condition Group 1'
  @EndUserText.heading : 'CGr1'
  @EndUserText.quickInfo : 'Customer Condition Group 1'
  CustomerConditionGroup1 : String(2);
  @EndUserText.label : 'Condition Group 2'
  @EndUserText.heading : 'CGr2'
  @EndUserText.quickInfo : 'Customer Condition Group 2'
  CustomerConditionGroup2 : String(2);
  @EndUserText.label : 'Condition Group 3'
  @EndUserText.heading : 'CGr3'
  @EndUserText.quickInfo : 'Customer Condition Group 3'
  CustomerConditionGroup3 : String(2);
  @EndUserText.label : 'Condition Group 4'
  @EndUserText.heading : 'CGr4'
  @EndUserText.quickInfo : 'Customer Condition Group 4'
  CustomerConditionGroup4 : String(2);
  @EndUserText.label : 'Condition Group 5'
  @EndUserText.heading : 'CGr5'
  @EndUserText.quickInfo : 'Customer Condition Group 5'
  CustomerConditionGroup5 : String(2);
  @EndUserText.label : 'Agreement'
  @EndUserText.heading : 'Agreement'
  @EndUserText.quickInfo : 'Agreement (various conditions grouped together)'
  CustomerRebateAgreement : String(10);
  @EndUserText.label : 'Financial Document'
  @EndUserText.heading : 'FDoc'
  @EndUserText.quickInfo : 'Status of Credit Check Against Financial Document'
  FinDocCreditCheckStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    D = 'D';
  };
  @EndUserText.label : 'Incoterms'
  @EndUserText.heading : 'IncoT'
  @EndUserText.quickInfo : 'Incoterms (Part 1)'
  IncotermsClassification : String(3);
  @EndUserText.label : 'Last Contact Date'
  @EndUserText.heading : 'Last Cont.'
  @EndUserText.quickInfo : 'Last Customer Contact Date'
  LastCustomerContactDate : Date;
  @EndUserText.label : 'Product Marketability Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Product Marketability Status (All Items)'
  OverallChmlCmplncStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    H = 'H';
  };
  @EndUserText.label : 'Customer Reference'
  @EndUserText.heading : 'Customer Reference'
  @EndUserText.quickInfo : 'Customer Reference'
  PurchaseOrderByCustomer : String(35);
  @EndUserText.label : 'Customer Group 1'
  @EndUserText.heading : 'Grp1'
  @EndUserText.quickInfo : 'Customer Group 1'
  AdditionalCustomerGroup1 : String(3);
  @EndUserText.label : 'Customer Group 2'
  @EndUserText.heading : 'Grp2'
  @EndUserText.quickInfo : 'Customer Group 2'
  AdditionalCustomerGroup2 : String(3);
  @EndUserText.label : 'Customer Group 3'
  @EndUserText.heading : 'Grp3'
  @EndUserText.quickInfo : 'Customer Group 3'
  AdditionalCustomerGroup3 : String(3);
  @EndUserText.label : 'Customer Group 4'
  @EndUserText.heading : 'Grp4'
  @EndUserText.quickInfo : 'Customer Group 4'
  AdditionalCustomerGroup4 : String(3);
  @EndUserText.label : 'Customer Group 5'
  @EndUserText.heading : 'Grp5'
  @EndUserText.quickInfo : 'Customer Group 5'
  AdditionalCustomerGroup5 : String(3);
  @EndUserText.label : 'SAP Cred. Mgmt'
  @EndUserText.heading : 'SAPCM'
  @EndUserText.quickInfo : 'Status of Credit Check SAP Credit Management'
  CentralCreditCheckStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    D = 'D';
  };
  @EndUserText.label : 'Billing Block'
  @EndUserText.heading : 'BB'
  @EndUserText.quickInfo : 'Billing Block in SD Document'
  HeaderBillingBlockReason : String(2);
  @EndUserText.label : 'Payment Card Status'
  @EndUserText.heading : 'PaCa'
  @EndUserText.quickInfo : 'Status of Credit Check Against Payment Card Authorization'
  PaytAuthsnCreditCheckSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    D = 'D';
  };
  @EndUserText.label : 'Approval Request Reason'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Approval Request Reason ID'
  @EntityRelationship.reference : [
    {
      name: '_SALESORDERAPPROVALREASON',
      referencedEntityType: 'sap.vdm.sont:SalesOrderApprovalReason',
      referencedPropertyType: 'sap.vdm.gfn:SalesOrderApprovalReason'
    }
  ]
  @EntityRelationship.propertyType : 'sap.vdm.gfn:SalesOrderApprovalReason'
  SalesOrderApprovalReason : String(4);
  @EndUserText.label : 'Processing Type'
  @EndUserText.heading : 'P'
  @EndUserText.quickInfo : 'SD Document Processing Type'
  SalesOrderProcessingType : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    J = 'J';
    K = 'K';
    P = 'P';
    R = 'R';
    S = 'S';
  };
  @EndUserText.label : 'Ext. Bus. Syst. ID'
  @EndUserText.heading : 'External Business System ID'
  @EndUserText.quickInfo : 'External Business System ID'
  SenderBusinessSystemName : String(60);
  @EndUserText.label : 'Complete Delivery'
  @EndUserText.heading : 'CDl'
  @EndUserText.quickInfo : 'Complete Delivery Defined for Each Sales Order'
  CompleteDeliveryIsDefined : Boolean;
  @EndUserText.label : 'Customer Reference Date'
  @EndUserText.heading : 'Customer Reference Date'
  @EndUserText.quickInfo : 'Customer Reference Date'
  CustomerPurchaseOrderDate : Date;
  @EndUserText.label : 'Purchase Order Type'
  @EndUserText.heading : 'POtyp'
  @EndUserText.quickInfo : 'Customer Purchase Order Type'
  CustomerPurchaseOrderType : String(4);
  @EndUserText.label : 'Incoterms (Part 2)'
  @EndUserText.heading : 'Inco. 2'
  @EndUserText.quickInfo : 'Incoterms (Part 2)'
  IncotermsTransferLocation : String(28);
  @EndUserText.label : 'Order Combination'
  @EndUserText.heading : 'Order Combination'
  @EndUserText.quickInfo : 'Order Combination'
  OrderCombinationIsAllowed : Boolean;
  @EndUserText.label : 'Billing Block Status'
  @EndUserText.heading : 'Billing Block Status'
  @EndUserText.quickInfo : 'Billing Block Status (All Items)'
  OverallBillingBlockStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Purchasing Conf. Sts'
  @EndUserText.heading : 'CoSt'
  @EndUserText.quickInfo : 'Purchasing Confirmation Status'
  OverallPurchaseConfStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Paymt Guarant. Proc.'
  @EndUserText.heading : 'PaymentGuar'
  @EndUserText.quickInfo : 'Payment Guarantee Procedure'
  PaymentGuaranteeProcedure : String(6);
  @EndUserText.label : 'CrMa TE Status'
  @EndUserText.heading : 'CM TE'
  @EndUserText.quickInfo : 'Status of Technical Error SAP Credit Management'
  CentralCreditChkTechErrSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    D = 'D';
  };
  @EndUserText.label : 'Your Reference'
  @EndUserText.heading : 'Your Ref.'
  @EndUserText.quickInfo : 'Your Reference'
  CorrespncExternalReference : String(12);
  @EndUserText.label : 'Alt.Tax Classific.'
  @EndUserText.heading : 'ATCl'
  @EndUserText.quickInfo : 'Alternative Tax Classification'
  CustomerTaxClassification1 : String(1);
  @EndUserText.label : 'Tax Class.2 Customer'
  @EndUserText.heading : 'Tx2Cs'
  @EndUserText.quickInfo : 'Tax Classification 2 for Customer'
  CustomerTaxClassification2 : String(1);
  @EndUserText.label : 'Tax Class.3 Customer'
  @EndUserText.heading : 'Tx3Cs'
  @EndUserText.quickInfo : 'Tax Classification 3 for Customer'
  CustomerTaxClassification3 : String(1);
  @EndUserText.label : 'Tax Class.4 Customer'
  @EndUserText.heading : 'Tx4Cs'
  @EndUserText.quickInfo : 'Tax Classification 4 for Customer'
  CustomerTaxClassification4 : String(1);
  @EndUserText.label : 'Tax Class.5 Customer'
  @EndUserText.heading : 'Tx5Cs'
  @EndUserText.quickInfo : 'Tax Classification 5 for Customer'
  CustomerTaxClassification5 : String(1);
  @EndUserText.label : 'Tax Class.6 Customer'
  @EndUserText.heading : 'Tx6Cs'
  @EndUserText.quickInfo : 'Tax Classification 6 for Customer'
  CustomerTaxClassification6 : String(1);
  @EndUserText.label : 'Tax Class.7 Customer'
  @EndUserText.heading : 'Tx7Cs'
  @EndUserText.quickInfo : 'Tax Classification 7 for Customer'
  CustomerTaxClassification7 : String(1);
  @EndUserText.label : 'Tax Class.8 Customer'
  @EndUserText.heading : 'Tx8Cs'
  @EndUserText.quickInfo : 'Tax Classification 8 for Customer'
  CustomerTaxClassification8 : String(1);
  @EndUserText.label : 'Tax Class.9 Customer'
  @EndUserText.heading : 'Tx9Cs'
  @EndUserText.quickInfo : 'Tax Classification 9 for Customer'
  CustomerTaxClassification9 : String(1);
  @EndUserText.label : '{i18n>I_SALESORDER.ENTPROJTYPECUSTOMERPROJECT@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_SALESORDER.ENTPROJTYPECUSTOMERPROJECT@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_SALESORDER.ENTPROJTYPECUSTOMERPROJECT@ENDUSERTEXT.QUICKINFO}'
  @ObjectModel.upperCase : true
  EntProjTypeCustomerProject : String(128);
  @EndUserText.label : 'Delivery Block Status'
  @EndUserText.heading : 'Delivery Block Status'
  @EndUserText.quickInfo : 'Delivery Block Status (Item)'
  OverallDeliveryBlockStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Order-Related Billing Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Order-Related Billing Status (All Items)'
  OverallOrdReltdBillgStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Ovrl Delivery Status'
  @EndUserText.heading : 'DS'
  @EndUserText.quickInfo : 'Overall Delivery Status (All Items)'
  OverallTotalDeliveryStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Ovrl Reference Sts'
  @EndUserText.heading : 'OR'
  @EndUserText.quickInfo : 'Overall Reference Status (All Items)'
  OverallTotalSDDocRefStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Embargo Status'
  @EndUserText.heading : 'Embargo Status'
  @EndUserText.quickInfo : 'Embargo Status (All Items)'
  OverallTrdCmplncEmbargoSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
  };
  @EndUserText.label : 'Customer Reference (Ship-to Party)'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Ship-to Party''s Customer Reference'
  PurchaseOrderByShipToParty : String(35);
  @EndUserText.label : 'Collective Number'
  @EndUserText.heading : 'Coll. No.'
  @EndUserText.quickInfo : 'Collective Number (SD)'
  SDDocumentCollectiveNumber : String(10);
  @EndUserText.label : 'Expt Cred. Insurance'
  @EndUserText.heading : 'ECI'
  @EndUserText.quickInfo : 'Status of Credit Check Against Export Credit Insurance'
  ExprtInsurCreditCheckStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    D = 'D';
  };
  @EndUserText.label : 'Means of Transport'
  @EndUserText.heading : 'MoT'
  @EndUserText.quickInfo : 'Means of Transport'
  MeansOfTransportRefMaterial : String(40);
  @EndUserText.label : 'Dangerous Goods Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Dangerous Goods Status (All Items)'
  OverallDangerousGoodsStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    H = 'H';
  };
  @EndUserText.label : 'Reference Status'
  @EndUserText.heading : 'RS'
  @EndUserText.quickInfo : 'Reference Status (All Items)'
  OverallSDDocReferenceStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Delivery â All Items'
  @EndUserText.heading : 'DI'
  @EndUserText.quickInfo : 'Delivery Incompletion Status (All Items)'
  OvrlItmDelivIncompletionSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Order-Rel. Bill.Type'
  @EndUserText.heading : 'OrBlT'
  @EndUserText.quickInfo : 'Proposed billing type for an order-related billing document'
  ProposedBillingDocumentType : String(4);
  @EndUserText.label : 'Reference Document Category'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Reference Document Category'
  ReferenceSDDocumentCategory : String(4) enum {
    ![0] = '0';
    ![1] = '1';
    ![2] = '2';
    ![3] = '3';
    ![4] = '4';
    ![5] = '5';
    ![6] = '6';
    ![7] = '7';
    ![8] = '8';
    ![#] = '#';
    $ = '$';
    ![&] = '&';
    ![*] = '*';
    ![+] = '+';
    ![,] = ',';
    ![-] = '-';
    ![.] = '.';
    ![:] = ':';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
    G = 'G';
    H = 'H';
    I = 'I';
    J = 'J';
    K = 'K';
    L = 'L';
    M = 'M';
    N = 'N';
    O = 'O';
    P = 'P';
    Q = 'Q';
    R = 'R';
    S = 'S';
    T = 'T';
    U = 'U';
    V = 'V';
    W = 'W';
    X = 'X';
    Y = 'Y';
    ![^] = '^';
    a = 'a';
    b = 'b';
    c = 'c';
    d = 'd';
    e = 'e';
    g = 'g';
    h = 'h';
    i = 'i';
    j = 'j';
    k = 'k';
    n = 'n';
    o = 'o';
    p = 'p';
    q = 'q';
    r = 'r';
    s = 's';
    t = 't';
    u = 'u';
    v = 'v';
    w = 'w';
    x = 'x';
    ![|] = '|';
    ![~] = '~';
    ![Â§] = 'Â§';
    BOS = 'BOS';
    CEM = 'CEM';
    PBD = 'PBD';
    CMMA = 'CMMA';
    CSCO = 'CSCO';
    CSCT = 'CSCT';
    CSVO = 'CSVO';
    DPCC = 'DPCC';
    DPIN = 'DPIN';
    DPRQ = 'DPRQ';
    EBDR = 'EBDR';
    GBRQ = 'GBRQ';
    ICPF = 'ICPF';
    JITC = 'JITC';
    JITP = 'JITP';
    PBDR = 'PBDR';
    PBRQ = 'PBRQ';
    SBRQ = 'SBRQ';
    SOLO = 'SOLO';
    TMFO = 'TMFO';
    TMFU = 'TMFU';
    f001 = 'f001';
    f002 = 'f002';
    f003 = 'f003';
    f004 = 'f004';
  };
  @EndUserText.label : 'Down Payment Status'
  @EndUserText.heading : 'Down Payment Status'
  @EndUserText.quickInfo : 'Down Payment Status'
  SalesOrderDownPaymentStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
  };
  @EndUserText.label : 'Relevant for Proof of Delivery'
  @EndUserText.heading : 'Relevant for Proof of Delivery'
  @EndUserText.quickInfo : 'Relevant for Proof of Delivery'
  SlsDocIsRlvtForProofOfDeliv : Boolean;
  @EndUserText.label : '{i18n>I_SALESORDER.SLSDOCOVRLSUPPLYBLOCKSTATUS@ENDUSERTEXT.LABEL}'
  @ObjectModel.custom : true
  @EndUserText.heading : '{i18n>I_SALESORDER.SLSDOCOVRLSUPPLYBLOCKSTATUS@ENDUSERTEXT.HEADING}'
  @EndUserText.quickInfo : '{i18n>I_SALESORDER.SLSDOCOVRLSUPPLYBLOCKSTATUS@ENDUSERTEXT.QUICKINFO}'
  @ObjectModel.upperCase : true
  SlsDocOvrlSupplyBlockStatus : String(128);
  @EndUserText.label : 'Your Reference'
  @EndUserText.heading : 'Ship-to Char'
  @EndUserText.quickInfo : 'Ship-to Party Character'
  CorrespncExtRefByShipToParty : String(12);
  @EndUserText.label : 'Supplement'
  @EndUserText.heading : 'Supp.'
  @EndUserText.quickInfo : 'Purchase order number supplement'
  CustomerPurchaseOrderSuplmnt : String(4);
  @EndUserText.label : 'Overall Header'
  @EndUserText.heading : 'OH'
  @EndUserText.quickInfo : 'Incompletion Status (Header)'
  HdrGeneralIncompletionStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Maximum Value'
  @EndUserText.heading : 'MAVO'
  @EndUserText.quickInfo : 'Status of Credit Check Against Maximum Document Value'
  MaxDocValueCreditCheckStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    D = 'D';
  };
  @EndUserText.label : 'OmniChnl Sls Pro Sts'
  @EndUserText.heading : 'Omnichannel Sales Promotion Status'
  @EndUserText.quickInfo : 'Omnichannel Sales Promotion Status (Header)'
  OmniChnlSalesPromotionStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
  };
  @EndUserText.label : 'Safety Data Sheet Status'
  @EndUserText.heading : ''
  @EndUserText.quickInfo : 'Safety Data Sheet Status (All Items)'
  OverallSafetyDataSheetStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    H = 'H';
  };
  @EndUserText.label : 'Legal Control Status'
  @EndUserText.heading : 'Legal Control Status'
  @EndUserText.quickInfo : 'Legal Control Status'
  OvrlTrdCmplncLegalCtrlChkSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
  };
  @EndUserText.label : 'Pur. Order Ext. Ref.'
  @EndUserText.heading : 'Purchase Order External Reference'
  @EndUserText.quickInfo : 'Purchase Order Correspondence External Reference'
  POCorrespncExternalReference : String(12);
  @EndUserText.label : 'Terms of Payment'
  @EndUserText.heading : 'TPAY'
  @EndUserText.quickInfo : 'Status of Credit Check Against Terms of Payment'
  PaymentTermCreditCheckStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    D = 'D';
  };
  @EndUserText.label : 'Customer Group 6'
  @EndUserText.heading : 'Grp6'
  @EndUserText.quickInfo : 'Customer Group 6'
  RetailAdditionalCustomerGrp6 : String(3);
  @EndUserText.label : 'Customer Group 7'
  @EndUserText.heading : 'Grp7'
  @EndUserText.quickInfo : 'Customer Group 7'
  RetailAdditionalCustomerGrp7 : String(3);
  @EndUserText.label : 'Customer Group 8'
  @EndUserText.heading : 'Grp8'
  @EndUserText.quickInfo : 'Customer Group 8'
  RetailAdditionalCustomerGrp8 : String(3);
  @EndUserText.label : 'Customer Group 9'
  @EndUserText.heading : 'Grp9'
  @EndUserText.quickInfo : 'Customer Group 9'
  RetailAdditionalCustomerGrp9 : String(3);
  @EndUserText.label : 'External Revision'
  @EndUserText.heading : 'Ext.Rev.'
  @EndUserText.quickInfo : 'Timestamp for Revision of External Calls'
  ExternalDocLastChangeDateTime : Timestamp;
  @EndUserText.label : 'Billing â Header'
  @EndUserText.heading : 'BIS'
  @EndUserText.quickInfo : 'Billing Incompletion Status (Header)'
  HeaderBillgIncompletionStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Delivery â Header'
  @EndUserText.heading : 'DIH'
  @EndUserText.quickInfo : 'Delivery Incompletion Status (Header)'
  HeaderDelivIncompletionStatus : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Pricing â All Items'
  @EndUserText.heading : 'PI'
  @EndUserText.quickInfo : 'Pricing Incompletion Status (All Items)'
  OverallPricingIncompletionSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Rejection Status'
  @EndUserText.heading : 'Rj'
  @EndUserText.quickInfo : 'Rejection Status (All Items)'
  OverallSDDocumentRejectionSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Billing â All Items'
  @EndUserText.heading : 'BI'
  @EndUserText.quickInfo : 'Billing Incompletion Status (All Items)'
  OvrlItmBillingIncompletionSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'All Items'
  @EndUserText.heading : 'AI'
  @EndUserText.quickInfo : 'Incompletion Status (All Items)'
  OvrlItmGeneralIncompletionSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
  };
  @EndUserText.label : 'Screening Status'
  @EndUserText.heading : 'Screening Sts'
  @EndUserText.quickInfo : 'Screening Status (All Items)'
  OvrlTrdCmplncSnctndListChkSts : String(1) enum {
    ![ ] = '';
    A = 'A';
    B = 'B';
    C = 'C';
    D = 'D';
    E = 'E';
    F = 'F';
  };
  @EndUserText.label : 'Customer Group 10'
  @EndUserText.heading : 'Grp10'
  @EndUserText.quickInfo : 'Customer Group 10'
  RetailAdditionalCustomerGrp10 : String(3);
  @EndUserText.label : 'Contract Autom. Asmt'
  @EndUserText.heading : 'Sales Contract for Automatic Assignments'
  @EndUserText.quickInfo : 'Sales Contract for Automatic Assignments'
  SlsContrAutoAssgmtIDForSlsOrd : String(10);
  @EndUserText.label : 'Reference'
  @EndUserText.heading : 'Reference'
  @EndUserText.quickInfo : 'Reference Document Number'
  AccountingDocExternalReference : String(16);
  @EndUserText.label : 'Account Assignment Group for Customer'
  @EndUserText.heading : 'Account Assignment Group for Customer'
  @EndUserText.quickInfo : 'Account Assignment Group for Customer'
  CustomerAccountAssignmentGroup : String(2);
  @EndUserText.label : 'Name of Last Contact'
  @EndUserText.heading : 'Name of Last Contact f. Sold-to Party in Sales Document'
  @EndUserText.quickInfo : 'Name of Last Contact Person for Sold-to Party in Sales Doc.'
  SlsDocSo2PLastContactPersnName : String(35);
  @EndUserText.label : 'Tel. No. Last Cntct'
  @EndUserText.heading : 'Tel. No. of Last Contact f. Sold-to Party in Sales Doc.'
  @EndUserText.quickInfo : 'Tel. No. of Last Contact Person f. Sold-to Party in Sls Doc.'
  SlsDocSo2PLstCntctPersnTelNmbr : String(16);
};



// ============================================================
// ORDER-TO-CASH FOUNDATION â ANALYTICAL CUBE
// Finance Operations: Overdue Invoice Detection by Customer Segment
// Combines SalesOrder + BillingDocument for real-time O2C analytics
// ============================================================

@ObjectModel.modelingPattern        : #ANALYTICAL_CUBE
@ObjectModel.supportedCapabilities  : [ #ANALYTICAL_CUBE ]
@EndUserText.label                   : 'Order-to-Cash Foundation Cube'

define view OrderToCashFoundationCube as select from ![s4com:apiResource:BillingDocument:v1].BillingDocumentItem as BDI
  left outer join ![s4com:apiResource:BillingDocument:v1].BillingDocument as BD
    on BDI.BillingDocument = BD.BillingDocument
  left outer join ![s4com:apiResource:SalesOrder:v1].SalesOrderItem as SOI
    on  BDI.SalesDocument     = SOI.SalesOrder
    and BDI.SalesDocumentItem = SOI.SalesOrderItem
{
  // ââ Dimensions ââââââââââââââââââââââââââââââââââââââââââââ
  key BDI.BillingDocument                         as BillingDocument,
  key BDI.BillingDocumentItem                     as BillingDocumentItem,
      BDI.SalesDocument                           as SalesOrder,
      BDI.SalesDocumentItem                       as SalesOrderItem,

  // Customer & Segment
      BD.SoldToParty                              as SoldToParty,
      BD.CustomerGroup                            as CustomerGroup,
      BDI.AdditionalCustomerGroup1                as CustomerSegment1,
      BDI.AdditionalCustomerGroup2                as CustomerSegment2,

  // Sales Dimensions
      BDI.SalesOrganization                       as SalesOrganization,
      BDI.DistributionChannel                     as DistributionChannel,
      BDI.Material                                as Material,
      BDI.Plant                                   as Plant,
      BDI.ProfitCenter                            as ProfitCenter,
      BDI.BillingDocumentType                     as BillingDocumentType,

  // Dates
      BD.BillingDocumentDate                      as BillingDate,
      BD.CreationDate                             as BillingCreationDate,
      SOI.RequestedDeliveryDate                   as RequestedDeliveryDate,
      SOI.CreationDate                            as OrderCreationDate,

  // Payment Behaviour
      BD.CustomerPaymentTerms                     as PaymentTerms,
      BD.DunningKey                               as DunningKey,
      BD.DunningArea                              as DunningArea,
      BD.DunningBlockingReason                    as DunningBlock,

  // Statuses
      BD.OverallBillingStatus                     as OverallBillingStatus,
      BD.InvoiceClearingStatus                    as InvoiceClearingStatus,
      BD.AccountingTransferStatus                 as AccountingTransferStatus,
      BD.AccountingPostingStatus                  as AccountingPostingStatus,
      SOI.BillingBlockStatus                      as OrderBillingBlockStatus,
      SOI.TotalDeliveryStatus                     as TotalDeliveryStatus,
      BD.BillingDocumentIsCancelled               as IsCancelled,

  // ââ Billing Status Classification ââââââââââââââââââââââââ
  // C = fully billed, B = partially billed, ' ' = unbilled
  case
    when BD.OverallBillingStatus = 'C' then 'Fully Billed'
    when BD.OverallBillingStatus = 'B' then 'Partially Billed'
    when BD.OverallBillingStatus = 'A' then 'Partially Billed'
    else 'Unbilled'
  end                                             as BillingCompletionStatus,

  // ââ Clearing / Payment Status ââââââââââââââââââââââââââ
  case
    when BD.InvoiceClearingStatus = 'C' then 'Cleared'
    when BD.InvoiceClearingStatus = 'B' then 'Partially Cleared'
    when BD.InvoiceClearingStatus = 'A' then 'Not Cleared'
    else 'Unknown'
  end                                             as PaymentClearingStatus,

  // ââ Measures âââââââââââââââââââââââââââââââââââââââââââââ
  // Billing amounts
  @Semantics.amount.currencyCode : 'BillingCurrency'
  BDI.NetAmount                                   as BilledNetAmount,
  @Semantics.amount.currencyCode : 'BillingCurrency'
  BDI.TaxAmount                                   as BilledTaxAmount,
  @Semantics.amount.currencyCode : 'BillingCurrency'
  BDI.GrossAmount                                 as BilledGrossAmount,
  @Semantics.currencyCode : true
  BDI.TransactionCurrency                         as BillingCurrency,

  // Order amounts
  @Semantics.amount.currencyCode : 'OrderCurrency'
  SOI.NetAmount                                   as OrderNetAmount,
  @Semantics.currencyCode : true
  SOI.TransactionCurrency                         as OrderCurrency,

  // Quantities
  @Semantics.quantity.unitOfMeasure : 'BillingQuantityUnit'
  BDI.BillingQuantity                             as BilledQuantity,
  @Semantics.unitOfMeasure : true
  BDI.BillingQuantityUnit                         as BillingQuantityUnit,
  @Semantics.quantity.unitOfMeasure : 'OrderQuantityUnit'
  SOI.OrderQuantity                               as OrderedQuantity,
  @Semantics.unitOfMeasure : true
  SOI.OrderQuantityUnit                           as OrderQuantityUnit,

  // FX Mismatch indicator
  case
    when BDI.TransactionCurrency <> SOI.TransactionCurrency then 'FX Mismatch'
    else 'Same Currency'
  end                                             as CurrencyMismatchFlag
}
where BD.BillingDocumentIsCancelled = false

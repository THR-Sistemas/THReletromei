unit udmRelFollowUp;

interface

uses
  System.SysUtils, System.Classes, frxClass, frxExportPDF, frxDBSet,
  Data.FMTBcd, Data.DB, Data.SqlExpr;

type
  TdmRelFollowUp = class(TDataModule)
    frxRelFollowUp: TfrxReport;
    frxPDFExport1: TfrxPDFExport;
    dbRelFollowUp: TfrxDBDataset;
    qRelFollowUp: TSQLQuery;
    dsRelFollowUp: TDataSource;
    qRelFollowUpCODCOLCFO: TSmallintField;
    qRelFollowUpCODCFO: TStringField;
    qRelFollowUpIDFOLLOWUP: TIntegerField;
    qRelFollowUpATIVOPASSIVO: TSmallintField;
    qRelFollowUpCONTATO: TStringField;
    qRelFollowUpDESCRICAO: TMemoField;
    qRelFollowUpDATA: TSQLTimeStampField;
    qRelFollowUpCODCOLIGADA: TSmallintField;
    qRelFollowUpIDMOVPEDIDO: TIntegerField;
    qRelFollowUpCODUSUARIO: TStringField;
    qRelFollowUpNOME: TStringField;
    sqlColigada: TSQLQuery;
    dtsColigada: TDataSource;
    dbColigada: TfrxDBDataset;
    sqlColigadaCODCOLIGADA: TSmallintField;
    sqlColigadaNOMEFANTASIA: TStringField;
    sqlColigadaCGC: TStringField;
    sqlColigadaNOME: TStringField;
    sqlColigadaINSCRICAOESTADUAL: TStringField;
    sqlColigadaTELEFONE: TStringField;
    sqlColigadaFAX: TStringField;
    sqlColigadaEMAIL: TStringField;
    sqlColigadaRUA: TStringField;
    sqlColigadaNUMERO: TStringField;
    sqlColigadaCOMPLEMENTO: TStringField;
    sqlColigadaBAIRRO: TStringField;
    sqlColigadaCIDADE: TStringField;
    sqlColigadaESTADO: TStringField;
    sqlColigadaPAIS: TStringField;
    sqlColigadaCEP: TStringField;
    sqlColigadaATIVO: TStringField;
    qRelFollowUpDESCRICAOATIVOPASSIVO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmRelFollowUp: TdmRelFollowUp;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.

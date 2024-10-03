unit udmTelaGeralModalCadContaContabil;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmTelaGeralModalCadContaContabil = class(TDataModule)
    sqlContaContabil: TSQLDataSet;
    dspContaContabil: TDataSetProvider;
    cdsContaContabil: TClientDataSet;
    dtsContaContabil: TDataSource;
    cdsContaContabilCODCOLIGADA: TSmallintField;
    cdsContaContabilCODCONTA: TStringField;
    cdsContaContabilREDUZIDO: TStringField;
    cdsContaContabilDESCRICAO: TStringField;
    cdsContaContabilANALITICA: TSmallintField;
    cdsContaContabilRATEIO: TSmallintField;
    cdsContaContabilNATUREZA: TSmallintField;
    cdsContaContabilTIPOCORRECAO: TSmallintField;
    cdsContaContabilTIPOCONTA: TSmallintField;
    cdsContaContabilCONTA8200: TStringField;
    cdsContaContabilBITMAP: TSmallintField;
    cdsContaContabilHISTLCTATIVO: TStringField;
    cdsContaContabilOPCIONAL: TSmallintField;
    cdsContaContabilCODHISTP: TStringField;
    cdsContaContabilCODCOLHISTP: TSmallintField;
    cdsContaContabilMOEDAVENDA: TStringField;
    cdsContaContabilMOEDACOMPRA: TStringField;
    cdsContaContabilINATIVA: TSmallintField;
    cdsContaContabilDATAINATIVA: TSQLTimeStampField;
    cdsContaContabilUSUARIOINCLU: TStringField;
    cdsContaContabilDATAINCLU: TSQLTimeStampField;
    cdsContaContabilUSUARIOALTER: TStringField;
    cdsContaContabilDATAALTER: TSQLTimeStampField;
    cdsContaContabilCODCOLCONTAESTORNO: TSmallintField;
    cdsContaContabilCONTAESTORNO: TStringField;
    cdsContaContabilNATSPED: TStringField;
    sqlUltimas: TSQLDataSet;
    dspUltimas: TDataSetProvider;
    cdsUltimas: TClientDataSet;
    dtsUltimas: TDataSource;
    cdsUltimasCODCOLIGADA: TSmallintField;
    cdsUltimasCODCONTA: TStringField;
    cdsUltimasREDUZIDO: TStringField;
    cdsUltimasDESCRICAO: TStringField;
    sqlContaContabilCODCOLIGADA: TSmallintField;
    sqlContaContabilCODCONTA: TStringField;
    sqlContaContabilREDUZIDO: TStringField;
    sqlContaContabilDESCRICAO: TStringField;
    sqlContaContabilANALITICA: TSmallintField;
    sqlContaContabilRATEIO: TSmallintField;
    sqlContaContabilNATUREZA: TSmallintField;
    sqlContaContabilTIPOCORRECAO: TSmallintField;
    sqlContaContabilTIPOCONTA: TSmallintField;
    sqlContaContabilCONTA8200: TStringField;
    sqlContaContabilBITMAP: TSmallintField;
    sqlContaContabilHISTLCTATIVO: TStringField;
    sqlContaContabilOPCIONAL: TSmallintField;
    sqlContaContabilCODHISTP: TStringField;
    sqlContaContabilCODCOLHISTP: TSmallintField;
    sqlContaContabilMOEDAVENDA: TStringField;
    sqlContaContabilMOEDACOMPRA: TStringField;
    sqlContaContabilINATIVA: TSmallintField;
    sqlContaContabilDATAINATIVA: TSQLTimeStampField;
    sqlContaContabilUSUARIOINCLU: TStringField;
    sqlContaContabilDATAINCLU: TSQLTimeStampField;
    sqlContaContabilUSUARIOALTER: TStringField;
    sqlContaContabilDATAALTER: TSQLTimeStampField;
    sqlContaContabilCODCOLCONTAESTORNO: TSmallintField;
    sqlContaContabilCONTAESTORNO: TStringField;
    sqlContaContabilNATSPED: TStringField;
    procedure cdsContaContabilAfterPost(DataSet: TDataSet);
    procedure cdsContaContabilAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTelaGeralModalCadContaContabil: TdmTelaGeralModalCadContaContabil;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmTelaGeralModalCadContaContabil.cdsContaContabilAfterInsert(
  DataSet: TDataSet);
begin
  cdsContaContabilCODCOLIGADA.AsInteger := 0;
  cdsContaContabilANALITICA.AsInteger := 0;
end;

procedure TdmTelaGeralModalCadContaContabil.cdsContaContabilAfterPost(
  DataSet: TDataSet);
begin
  cdsContaContabil.ApplyUpdates(0);
end;

end.

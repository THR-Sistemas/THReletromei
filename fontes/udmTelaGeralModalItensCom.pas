unit udmTelaGeralModalItensCom;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmTelaGeralModalItensCom = class(TDataModule)
    sqlItem: TSQLDataSet;
    dspItem: TDataSetProvider;
    cdsItem: TClientDataSet;
    dsItem: TDataSource;
    sqlItemCODCOLIGADA: TSmallintField;
    sqlItemIDITENSCOM: TIntegerField;
    sqlItemIDPRD: TIntegerField;
    sqlItemQTDE: TFMTBCDField;
    sqlItemOBS: TStringField;
    sqlItemCODIGOAUXILIAR: TStringField;
    sqlItemNOMEFANTASIA: TStringField;
    sqlItemCODIGOPRD: TStringField;
    sqlItemDESCRICAO: TStringField;
    sqlItemCODUND: TStringField;
    sqlItemCODGRUPO: TStringField;
    sqlItemCODSUBGRUPO: TStringField;
    sqlItemPESOLIQUIDO: TFMTBCDField;
    sqlItemVALORUNITARIO: TFMTBCDField;
    cdsItemCODCOLIGADA: TSmallintField;
    cdsItemIDITENSCOM: TIntegerField;
    cdsItemIDPRD: TIntegerField;
    cdsItemQTDE: TFMTBCDField;
    cdsItemOBS: TStringField;
    cdsItemCODIGOAUXILIAR: TStringField;
    cdsItemNOMEFANTASIA: TStringField;
    cdsItemCODIGOPRD: TStringField;
    cdsItemDESCRICAO: TStringField;
    cdsItemCODUND: TStringField;
    cdsItemCODGRUPO: TStringField;
    cdsItemCODSUBGRUPO: TStringField;
    cdsItemPESOLIQUIDO: TFMTBCDField;
    cdsItemVALORUNITARIO: TFMTBCDField;
    cdsItemVALORTOTAL: TFMTBCDField;
    sqlItemIDPRDITEM: TIntegerField;
    cdsItemIDPRDITEM: TIntegerField;
    sqlItemDATACRIACAO: TSQLTimeStampField;
    sqlItemUSUARIOCRIACAO: TStringField;
    sqlItemDATAALTERACAO: TSQLTimeStampField;
    sqlItemUSUARIOALTERACAO: TStringField;
    cdsItemDATACRIACAO: TSQLTimeStampField;
    cdsItemDATAALTERACAO: TSQLTimeStampField;
    cdsItemUSUARIOCRIACAO: TStringField;
    cdsItemUSUARIOALTERACAO: TStringField;
    procedure cdsItemCalcFields(DataSet: TDataSet);
    procedure cdsItemNewRecord(DataSet: TDataSet);
    procedure cdsItemAfterPost(DataSet: TDataSet);
    procedure cdsItemBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    Idprd :Integer;
  end;

var
  dmTelaGeralModalItensCom: TdmTelaGeralModalItensCom;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes;

{$R *.dfm}

procedure TdmTelaGeralModalItensCom.cdsItemAfterPost(DataSet: TDataSet);
begin
  cdsItem.ApplyUpdates(0);
end;

procedure TdmTelaGeralModalItensCom.cdsItemBeforePost(DataSet: TDataSet);
begin
  cdsItemDATAALTERACAO.AsDateTime := Now;
  cdsItemUSUARIOALTERACAO.AsString := fGetNomeUsuario;
end;

procedure TdmTelaGeralModalItensCom.cdsItemCalcFields(DataSet: TDataSet);
begin
  cdsItemVALORTOTAL.AsFloat := cdsItemQTDE.AsFloat * cdsItemVALORUNITARIO.AsFloat;
end;

procedure TdmTelaGeralModalItensCom.cdsItemNewRecord(DataSet: TDataSet);
begin
  cdsItemCODCOLIGADA.AsInteger := fgetColigada;
  cdsItemIDPRD.AsInteger  := Idprd;
  cdsItemDATACRIACAO.AsDateTime := Now;
  cdsItemUSUARIOCRIACAO.AsString := fGetNomeUsuario;
end;

end.

unit udmFeriado;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmFeriado = class(TDataModule)
    sqlFeriado: TSQLDataSet;
    dspFeriado: TDataSetProvider;
    cdsFeriado: TClientDataSet;
    dsFeriado: TDataSource;
    sqlFeriadoCODCOLIGADA: TIntegerField;
    sqlFeriadoDATA: TDateField;
    sqlFeriadoNOME: TStringField;
    sqlFeriadoFLAGANUAL: TIntegerField;
    sqlFeriadoDATACRIACAO: TSQLTimeStampField;
    sqlFeriadoUSUARIOCRIACAO: TStringField;
    sqlFeriadoDATAALTERACAO: TSQLTimeStampField;
    sqlFeriadoUSUARIOALTERACAO: TStringField;
    cdsFeriadoCODCOLIGADA: TIntegerField;
    cdsFeriadoDATA: TDateField;
    cdsFeriadoNOME: TStringField;
    cdsFeriadoFLAGANUAL: TIntegerField;
    cdsFeriadoDATACRIACAO: TSQLTimeStampField;
    cdsFeriadoUSUARIOCRIACAO: TStringField;
    cdsFeriadoDATAALTERACAO: TSQLTimeStampField;
    cdsFeriadoUSUARIOALTERACAO: TStringField;
    procedure cdsFeriadoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsFeriadoAfterInsert(DataSet: TDataSet);
    procedure dsFeriadoStateChange(Sender: TObject);
    procedure cdsFeriadoBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmFeriado: TdmFeriado;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadFeriado, untFuncoes;

{$R *.dfm}

procedure TdmFeriado.cdsFeriadoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadFeriado <> NIl then
    frmCadFeriado.pRefresh;
end;

procedure TdmFeriado.cdsFeriadoAfterInsert(DataSet: TDataSet);
begin
  cdsFeriadoCODCOLIGADA.AsInteger := fGetColigada;
  cdsFeriadoFLAGANUAL.AsInteger := 0;
  cdsFeriadoDATACRIACAO.AsDateTime := Now;
  cdsFeriadoUSUARIOCRIACAO.AsString := fGetUsuario;end;

procedure TdmFeriado.cdsFeriadoBeforePost(DataSet: TDataSet);
begin
  cdsFeriadoDATAALTERACAO.AsDateTime := Now;
  cdsFeriadoUSUARIOALTERACAO.AsString := fGetUsuario;
end;

procedure TdmFeriado.dsFeriadoStateChange(Sender: TObject);
begin
  if dsFeriado.State = dsEdit then
    if (frmCadFeriado <> nil) then
      frmCadFeriado.PageControl1.ActivePageIndex := 1;
end;

end.

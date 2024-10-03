unit udmMotivos;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmMotivos = class(TDataModule)
    sqlMotivos: TSQLDataSet;
    dspMotivos: TDataSetProvider;
    cdsMotivos: TClientDataSet;
    dtsMotivos: TDataSource;
    sqlMotivosCODCOLIGADA: TSmallintField;
    sqlMotivosIDMOTIVO: TIntegerField;
    sqlMotivosDESCRICAO: TStringField;
    sqlMotivosTIPO: TStringField;
    cdsMotivosCODCOLIGADA: TSmallintField;
    cdsMotivosIDMOTIVO: TIntegerField;
    cdsMotivosDESCRICAO: TStringField;
    cdsMotivosTIPO: TStringField;
    procedure cdsMotivosAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsMotivosAfterInsert(DataSet: TDataSet);
    procedure cdsMotivosBeforePost(DataSet: TDataSet);
    procedure dtsMotivosStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMotivos: TdmMotivos;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadMotivos, untFuncoes;

{$R *.dfm}

procedure TdmMotivos.cdsMotivosAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadMotivos <> NIl then
    frmCadMotivos.pRefresh;
end;

procedure TdmMotivos.cdsMotivosAfterInsert(DataSet: TDataSet);
begin
  cdsMotivosCODCOLIGADA.AsInteger := fGetColigada;
  cdsMotivosTIPO.Value := 'P';
end;

procedure TdmMotivos.cdsMotivosBeforePost(DataSet: TDataSet);
begin
  if cdsMotivosIDMOTIVO.IsNull then
    cdsMotivosIDMOTIVO.AsInteger := GeraCodigo( 'IDMOTIVO', 'C' );
end;

procedure TdmMotivos.dtsMotivosStateChange(Sender: TObject);
begin
  if dtsMotivos.State = dsEdit then
    if (frmCadMotivos <> nil) then
      frmCadMotivos.PageControl1.ActivePageIndex := 1;
end;

end.

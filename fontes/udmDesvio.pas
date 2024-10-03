unit udmDesvio;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmDesvio = class(TDataModule)
    sqlDesvio: TSQLDataSet;
    sqlDesvioCODCOLIGADA: TSmallintField;
    sqlDesvioIDMOVPEDIDO: TIntegerField;
    sqlDesvioIDDESVIO: TIntegerField;
    sqlDesvioDESCRICAO: TMemoField;
    sqlDesvioDATA: TSQLTimeStampField;
    sqlDesvioCODUSUARIO: TStringField;
    dspDesvio: TDataSetProvider;
    cdsDesvio: TClientDataSet;
    cdsDesvioCODCOLIGADA: TSmallintField;
    cdsDesvioIDMOVPEDIDO: TIntegerField;
    cdsDesvioIDDESVIO: TIntegerField;
    cdsDesvioDESCRICAO: TMemoField;
    cdsDesvioDATA: TSQLTimeStampField;
    cdsDesvioCODUSUARIO: TStringField;
    dtsDesvio: TDataSource;
    procedure cdsDesvioAfterPost(DataSet: TDataSet);
    procedure cdsDesvioBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure dtsDesvioStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDesvio: TdmDesvio;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal, untCadDesvio;

{$R *.dfm}

procedure TdmDesvio.cdsDesvioAfterPost(DataSet: TDataSet);
begin
  cdsDesvio.ApplyUpdates(0);
end;

procedure TdmDesvio.cdsDesvioBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmPrincipal.Conn.CloseDataSets;
end;

procedure TdmDesvio.dtsDesvioStateChange(Sender: TObject);
begin
  if frmCadDesvio <> nil then
  begin
    frmCadDesvio.TabFollowUp.TabVisible := dtsDesvio.State = dsBrowse;
    frmCadDesvio.TabDados.TabVisible := dtsDesvio.State in [dsInsert,dsEdit];
    frmCadDesvio.pnlInclusao.Visible := not (cdsDesvio.State in [dsEdit,dsInsert]);
    frmCadDesvio.pnlEdicao.Visible := (cdsDesvio.State in [dsEdit,dsInsert]);
  end;
end;

end.

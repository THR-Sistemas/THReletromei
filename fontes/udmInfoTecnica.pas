unit udmInfoTecnica;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmInfoTecnica = class(TDataModule)
    sqlInfoTecnica: TSQLDataSet;
    dspInfoTecnica: TDataSetProvider;
    cdsInfoTecnica: TClientDataSet;
    dtsInfoTecnica: TDataSource;
    sqlInfoTecnicaCODCOLIGADA: TSmallintField;
    sqlInfoTecnicaIDMOVPEDIDO: TIntegerField;
    sqlInfoTecnicaIDINFOTECNICA: TIntegerField;
    sqlInfoTecnicaDESCRICAO: TMemoField;
    sqlInfoTecnicaDATA: TSQLTimeStampField;
    sqlInfoTecnicaCODUSUARIO: TStringField;
    cdsInfoTecnicaCODCOLIGADA: TSmallintField;
    cdsInfoTecnicaIDMOVPEDIDO: TIntegerField;
    cdsInfoTecnicaIDINFOTECNICA: TIntegerField;
    cdsInfoTecnicaDESCRICAO: TMemoField;
    cdsInfoTecnicaDATA: TSQLTimeStampField;
    cdsInfoTecnicaCODUSUARIO: TStringField;
    procedure cdsInfoTecnicaAfterPost(DataSet: TDataSet);
    procedure cdsInfoTecnicaBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure dtsInfoTecnicaStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmInfoTecnica: TdmInfoTecnica;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal, untCadInfoTecnica;

{$R *.dfm}

procedure TdmInfoTecnica.cdsInfoTecnicaAfterPost(DataSet: TDataSet);
begin
  cdsInfoTecnica.ApplyUpdates(0);
end;

procedure TdmInfoTecnica.cdsInfoTecnicaBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmPrincipal.Conn.CloseDataSets;
end;

procedure TdmInfoTecnica.dtsInfoTecnicaStateChange(Sender: TObject);
begin
  if frmCadInfoTecnica <> nil then
  begin
    frmCadInfoTecnica.TabFollowUp.TabVisible := dtsInfoTecnica.State = dsBrowse;
    frmCadInfoTecnica.TabDados.TabVisible := dtsInfoTecnica.State in [dsInsert,dsEdit];
    frmCadInfoTecnica.pnlInclusao.Visible := not (cdsInfoTecnica.State in [dsEdit,dsInsert]);
    frmCadInfoTecnica.pnlEdicao.Visible := (cdsInfoTecnica.State in [dsEdit,dsInsert]);
  end;
end;

end.

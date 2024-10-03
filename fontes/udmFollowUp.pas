unit udmFollowUp;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmFollowUp = class(TDataModule)
    sqlFollowUp: TSQLDataSet;
    dspFollowUp: TDataSetProvider;
    cdsFollowUp: TClientDataSet;
    dtsFollowUp: TDataSource;
    cdsFollowUpCODCOLCFO: TSmallintField;
    cdsFollowUpCODCFO: TStringField;
    cdsFollowUpIDFOLLOWUP: TIntegerField;
    cdsFollowUpATIVOPASSIVO: TSmallintField;
    cdsFollowUpCONTATO: TStringField;
    cdsFollowUpDESCRICAO: TMemoField;
    cdsFollowUpDATA: TSQLTimeStampField;
    cdsFollowUpCODCOLIGADA: TSmallintField;
    cdsFollowUpIDMOVPEDIDO: TIntegerField;
    cdsFollowUpCODUSUARIO: TStringField;
    procedure cdsFollowUpAfterPost(DataSet: TDataSet);
    procedure cdsFollowUpBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure dtsFollowUpStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmFollowUp: TdmFollowUp;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal,untCadFollowUp;

{$R *.dfm}

procedure TdmFollowUp.cdsFollowUpAfterPost(DataSet: TDataSet);
begin
  cdsFollowUp.ApplyUpdates(0);
end;

procedure TdmFollowUp.cdsFollowUpBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmPrincipal.Conn.CloseDataSets;
end;

procedure TdmFollowUp.dtsFollowUpStateChange(Sender: TObject);
begin
  if frmCadfollowUp <> nil then
  begin
    frmCadFollowUp.TabFollowUp.TabVisible := dtsFollowUp.State = dsBrowse;
    frmCadFollowUp.TabDados.TabVisible := dtsFollowUp.State in [dsInsert,dsEdit];
    frmCadFollowUp.pnlInclusao.Visible := not (dmFollowUp.cdsFollowUp.State in [dsEdit,dsInsert]);
    frmCadFollowUp.pnlEdicao.Visible := (dmFollowUp.cdsFollowUp.State in [dsEdit,dsInsert]);
  end;
end;

end.

unit udmMensagem;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmMensagem = class(TDataModule)
    sqlMensagem: TSQLDataSet;
    dspMensagem: TDataSetProvider;
    cdsMensagem: TClientDataSet;
    dtsMensagem: TDataSource;
    cdsMensagemCODCOLIGADA: TSmallintField;
    cdsMensagemCODMEN: TStringField;
    cdsMensagemDESCRICAO: TStringField;
    cdsMensagemDESCRICAOMEMO: TMemoField;
    sqlMensagemCODCOLIGADA: TSmallintField;
    sqlMensagemCODMEN: TStringField;
    sqlMensagemDESCRICAO: TStringField;
    sqlMensagemDESCRICAOMEMO: TMemoField;
    procedure cdsMensagemAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsMensagemAfterInsert(DataSet: TDataSet);
    procedure dtsMensagemStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMensagem: TdmMensagem;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadMensagem, untFuncoes;

{$R *.dfm}

procedure TdmMensagem.cdsMensagemAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadMensagem <> NIl then
    frmCadMensagem.pRefresh;
end;

procedure TdmMensagem.cdsMensagemAfterInsert(DataSet: TDataSet);
begin
  cdsMensagemCODCOLIGADA.Value := fGetColigada;
end;

procedure TdmMensagem.dtsMensagemStateChange(Sender: TObject);
begin
  if dtsMensagem.State = dsEdit then
    if (frmCadMensagem <> nil) then
      frmCadMensagem.PageControl1.ActivePageIndex := 1;
end;

end.

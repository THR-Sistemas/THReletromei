unit udmRevisaoOrcamento;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmRevisaoOrcamento = class(TDataModule)
    sqlRevisaoOrcamento: TSQLDataSet;
    dspRevisaoOrcamento: TDataSetProvider;
    cdsRevisaoOrcamento: TClientDataSet;
    dtsRevisaoOrcamento: TDataSource;
    cdsRevisaoOrcamentoCODCOLIGADA: TSmallintField;
    cdsRevisaoOrcamentoIDREVISAOORCAMENTO: TIntegerField;
    cdsRevisaoOrcamentoDESCRICAO: TStringField;
    sqlRevisaoOrcamentoCODCOLIGADA: TSmallintField;
    sqlRevisaoOrcamentoIDREVISAOORCAMENTO: TIntegerField;
    sqlRevisaoOrcamentoDESCRICAO: TStringField;
    procedure cdsRevisaoOrcamentoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsRevisaoOrcamentoAfterInsert(DataSet: TDataSet);
    procedure cdsRevisaoOrcamentoBeforePost(DataSet: TDataSet);
    procedure dtsRevisaoOrcamentoStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmRevisaoOrcamento: TdmRevisaoOrcamento;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadRevisaoOrcamento, untFuncoes;

{$R *.dfm}

procedure TdmRevisaoOrcamento.cdsRevisaoOrcamentoAfterApplyUpdates(
  Sender: TObject; var OwnerData: OleVariant);
begin
  if frmCadRevisaoOrcamento <> NIl then
    frmCadRevisaoOrcamento.pRefresh;
end;

procedure TdmRevisaoOrcamento.cdsRevisaoOrcamentoAfterInsert(DataSet: TDataSet);
begin
  cdsRevisaoOrcamentoCODCOLIGADA.AsInteger := fGetColigada;
end;

procedure TdmRevisaoOrcamento.cdsRevisaoOrcamentoBeforePost(DataSet: TDataSet);
begin
  if cdsRevisaoOrcamentoIDREVISAOORCAMENTO.IsNull then
    cdsRevisaoOrcamentoIDREVISAOORCAMENTO.AsInteger := GeraCodigo( 'IDREVISAOORCAMENTO', 'C' );
end;

procedure TdmRevisaoOrcamento.dtsRevisaoOrcamentoStateChange(Sender: TObject);
begin
  if dtsRevisaoOrcamento.State = dsEdit then
    if (frmCadRevisaoOrcamento <> nil) then
      frmCadRevisaoOrcamento.PageControl1.ActivePageIndex := 1;
end;

end.

unit udmTipoAcao;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.Provider,
  Data.SqlExpr, Datasnap.DBClient, SimpleDS, Data.DBXMSSQL;

type
  TDmTipoAcao = class(TDataModule)
    DsTipoAcao: TDataSource;
    cdsTipoAcao: TClientDataSet;
    sqlTipoAcao: TSQLDataSet;
    dspMaster: TDataSetProvider;
    dsResulTipoAcao: TDataSource;
    cdsResulTipoAcao: TClientDataSet;
    SqlResulTipoAcao: TSQLDataSet;
    DSMAsterDetail: TDataSource;
    cdsTipoAcaoIDTIPOACAO: TIntegerField;
    cdsTipoAcaoDESCRICAO: TStringField;
    cdsTipoAcaoCODCOLIGADA: TIntegerField;
    cdsTipoAcaoIDSCRIPTTM: TIntegerField;
    cdsTipoAcaoSCRIPTTM: TStringField;
    cdsTipoAcaoSqlResulTipoAcao: TDataSetField;
    cdsResulTipoAcaoIDTIPOACAO: TIntegerField;
    cdsResulTipoAcaoNSEQ: TIntegerField;
    cdsResulTipoAcaoCODCOLIGADA: TIntegerField;
    cdsResulTipoAcaoDESCRICAO: TStringField;
    sqlTipoAcaoIDTIPOACAO: TIntegerField;
    sqlTipoAcaoDESCRICAO: TStringField;
    sqlTipoAcaoCODCOLIGADA: TIntegerField;
    sqlTipoAcaoIDSCRIPTTM: TIntegerField;
    sqlTipoAcaoSCRIPTTM: TStringField;
    SdsScriptTM: TSimpleDataSet;
    DsScriptTm: TDataSource;
    SdsScriptTMTITULO: TStringField;
    SdsScriptTMIDSCRIPTTM: TIntegerField;
    procedure cdsTipoAcaoBeforePost(DataSet: TDataSet);
    procedure cdsTipoAcaoNewRecord(DataSet: TDataSet);
    procedure DsTipoAcaoStateChange(Sender: TObject);
    procedure cdsResulTipoAcaoNewRecord(DataSet: TDataSet);
    procedure cdsResulTipoAcaoBeforeInsert(DataSet: TDataSet);
    procedure cdsTipoAcaoAfterCancel(DataSet: TDataSet);
    procedure cdsTipoAcaoBeforeDelete(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    Seq :Integer;
  public
    { Public declarations }
    function GeraSeq :Integer;
  end;

var
  DmTipoAcao: TDmTipoAcao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadTipoAcao,untFuncoes,udmPrincipal;

{$R *.dfm}

procedure TDmTipoAcao.cdsResulTipoAcaoBeforeInsert(DataSet: TDataSet);
begin
  Seq := GeraSeq;
end;

procedure TDmTipoAcao.cdsResulTipoAcaoNewRecord(DataSet: TDataSet);
begin
  cdsResulTipoAcao.FieldByName('CODCOLIGADA').AsInteger := fgetColigada;
  cdsResulTipoAcao.FieldByName('NSEQ').AsInteger := Seq;
end;

procedure TDmTipoAcao.cdsTipoAcaoAfterCancel(DataSet: TDataSet);
begin
  cdsResulTipoAcao.CancelUpdates;
end;

procedure TDmTipoAcao.cdsTipoAcaoBeforeDelete(DataSet: TDataSet);
begin
  cdsResulTipoAcao.DisableControls;
  cdsResulTipoAcao.First;
  while not cdsResulTipoAcao.Eof do
  begin
    cdsResulTipoAcao.Delete;
  end;
  cdsResulTipoAcao.EnableControls;
end;

procedure TDMTipoAcao.cdsTipoAcaoBeforePost(DataSet: TDataSet);
begin
   if (cdsTipoAcao.FieldByName('IDTipoAcao').IsNull) then
    cdsTipoAcao.FieldByName('IDTipoAcao').AsInteger := GeraCodigo('IDTipoAcao','C');
end;

procedure TDMTipoAcao.cdsTipoAcaoNewRecord(DataSet: TDataSet);
begin
   cdsTipoAcao.FieldByName('CODCOLIGADA').AsInteger := fGetColigada;
end;

procedure TDmTipoAcao.DataModuleCreate(Sender: TObject);
begin
   sdsScriptTM.Close;
   sdsScriptTM.DataSet.Params[0].Value := fGetColigada;
   sdsScriptTM.Open;
end;

procedure TDMTipoAcao.DsTipoAcaoStateChange(Sender: TObject);
begin
  if dsTipoAcao.State = dsEdit then
    if (frmCadTipoAcao <> nil) then
      frmCadTipoAcao.PageControl1.ActivePageIndex := 1;
end;

function TDmTipoAcao.GeraSeq: Integer;
begin
  if cdsResulTipoAcao.RecordCount = 0 then
    Result := 1
  else
  begin
    cdsResulTipoAcao.DisableControls;
    cdsResulTipoAcao.Last;
    Result := cdsResulTipoAcaoNSEQ.Value + 1;
    cdsResulTipoAcao.First;
    cdsResulTipoAcao.EnableControls
  end;
end;

end.

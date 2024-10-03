unit udmUsuarios;

interface

uses
  SysUtils, Classes, FMTBcd, DB, SqlExpr, DBClient, Provider, SimpleDS,Dialogs;

type
  TdmUsuarios = class(TDataModule)
    dspUsu: TDataSetProvider;
    cdsUsu: TClientDataSet;
    sqlUsu: TSQLDataSet;
    dtsUsu: TDataSource;
    cdsUsuCODUSUARIO: TStringField;
    cdsUsuNOME: TStringField;
    cdsUsuSENHA: TStringField;
    cdsUsuEMAIL: TStringField;
    cdsUsuCODRPR: TStringField;
    cdsUsuAPMENU: TSmallintField;
    cdsUsuAPSTATUS: TSmallintField;
    cdsUsuESCONDEMENU: TSmallintField;
    cdsUsuALTERALIMITE: TIntegerField;
    sqlUsuCODUSUARIO: TStringField;
    sqlUsuNOME: TStringField;
    sqlUsuSENHA: TStringField;
    sqlUsuEMAIL: TStringField;
    sqlUsuCODRPR: TStringField;
    sqlUsuAPMENU: TSmallintField;
    sqlUsuAPSTATUS: TSmallintField;
    sqlUsuESCONDEMENU: TSmallintField;
    sqlUsuALTERALIMITE: TIntegerField;
    sqlUsuID_CRMUSUARIO: TIntegerField;
    sqlUsuSENHANFE: TStringField;
    sqlUsuATIVONFE: TSmallintField;
    sqlUsuUSERNAME: TStringField;
    sqlUsuMASTERUSER: TStringField;
    sqlUsuTEMPOESPERA: TIntegerField;
    sqlUsuUSUARIORM: TStringField;
    sqlUsuSENHARM: TStringField;
    sqlUsuATIVO: TIntegerField;
    cdsUsuATIVO: TIntegerField;
    sqlRegiao: TSQLDataSet;
    dspRegiao: TDataSetProvider;
    cdsRegiao: TClientDataSet;
    dsRegiao: TDataSource;
    sqlRegiaoIDREGIAO: TIntegerField;
    sqlRegiaoCODREGIAO: TStringField;
    sqlRegiaoDESCRICAO: TStringField;
    cdsRegiaoIDREGIAO: TIntegerField;
    cdsRegiaoCODREGIAO: TStringField;
    cdsRegiaoDESCRICAO: TStringField;
    cdsRegiaoUsu: TClientDataSet;
    cdsRegiaoUsuSEL: TIntegerField;
    cdsRegiaoUsuCODIGO: TStringField;
    cdsRegiaoUsuDESCRICAO: TStringField;
    dsRegiaoUsu: TDataSource;
    cdsRegiaoUsuIDREGIAO: TIntegerField;
    cdsUsuID_CRMUSUARIO: TIntegerField;
    sqlUsuORCAMENTISTA: TSmallintField;
    sqlUsuVENDEDOR: TSmallintField;
    cdsUsuORCAMENTISTA: TSmallintField;
    cdsUsuVENDEDOR: TSmallintField;
    procedure cdsUsuAfterScroll(DataSet: TDataSet);
    procedure cdsUsuBeforePost(DataSet: TDataSet);
    procedure dtsUsuStateChange(Sender: TObject);
    procedure cdsUsuReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsRegiaoUsuAfterPost(DataSet: TDataSet);
    procedure cdsRegiaoUsuBeforePost(DataSet: TDataSet);
  private
    procedure CarregaRegioes();
  public
    { Public declarations }
  end;

var
  dmUsuarios: TdmUsuarios;

implementation

uses udmPrincipal, untCadUsuarios, untFuncoes;

{$R *.dfm}

procedure TdmUsuarios.CarregaRegioes;
var qAux :TSQLQuery;
begin
  CriaQuery(qAux);

  qAux.SQL.Text := ' SELECT * FROM CRMREGIAO (NOLOCK) ';
  qAux.Open;

  cdsRegiaoUsu.EmptyDataSet;

  cdsRegiao.Close;
  sqlRegiao.ParamByName('IDUSUARIO').AsInteger := cdsUsuID_CRMUSUARIO.AsInteger;
  cdsRegiao.Open;

  while not qAux.Eof do
  begin
    cdsRegiaoUsu.Append;

    if cdsRegiao.Locate('IDREGIAO',qAux.FieldByName('IDREGIAO').AsInteger,[]) then
      cdsRegiaoUsuSEL.AsInteger := 1
    else
      cdsRegiaoUsuSEL.AsInteger := 0;

    cdsRegiaoUsuIDREGIAO.AsInteger := qAux.FieldByName('IDREGIAO').AsInteger;
    cdsRegiaoUsuCODIGO.AsString := qAux.FieldByName('CODREGIAO').AsString;
    cdsRegiaoUsuDESCRICAO.AsString := qAux.FieldByName('DESCRICAO').AsString;
    cdsRegiaoUsu.Post;
    qAux.Next;
  end;

  FreeAndNil(qAux);
end;

procedure TdmUsuarios.cdsRegiaoUsuAfterPost(DataSet: TDataSet);
var idregiao,idusuario :Integer;
begin
  
end;

procedure TdmUsuarios.cdsRegiaoUsuBeforePost(DataSet: TDataSet);
var idregiao,idusuario :Integer;
begin

  if cdsRegiaoUsu.State = dsEdit then
  begin
    idregiao := dmUsuarios.cdsRegiaoUsuIDREGIAO.AsInteger;
    idusuario := dmUsuarios.cdsUsuID_CRMUSUARIO.AsInteger;

    if dmUsuarios.cdsRegiaoUsuSEL.Value = 1 then
    begin
      SQLExecute('INSERT INTO CRMREGIAOUSUARIO (IDREGIAO,ID_CRMUSUARIO) '  +
                 ' VALUES (' + IntToStr(idregiao) + ',' + IntToStr(idusuario) + ')');
    end
    else
    begin
      SQLExecute(' DELETE FROM CRMREGIAOUSUARIO '  +
                 ' WHERE IDREGIAO = ' + IntToStr(idregiao) +
                 ' AND ID_CRMUSUARIO = ' + IntToStr(idusuario) );
    end;
  end;
end;

procedure TdmUsuarios.cdsUsuAfterScroll(DataSet: TDataSet);
begin
  if (frmCadUsuarios <> nil) then
    if (cdsUsu.FieldByName('CODUSUARIO').AsString <> '') then
    begin
      frmcadUsuarios.meSenha2.Text := frmCadUsuarios.meSenha1.Text;
      frmCadUsuarios.meSenha1.Enabled := false;
      frmCadUsuarios.meSenha2.Enabled := false;
    end
    else
    begin
      frmCadUsuarios.meSenha1.Enabled := true;
      frmCadUsuarios.meSenha2.Enabled := true;
    end;

  cdsRegiao.Close;
  sqlRegiao.ParamByName('IDUSUARIO').AsInteger := cdsUsuID_CRMUSUARIO.AsInteger;
  cdsRegiao.Open;

  CarregaRegioes();
end;

procedure TdmUsuarios.cdsUsuBeforePost(DataSet: TDataSet);
begin
  if (cdsUsu.State = dsInsert) then
    cdsUsu.FieldByName('SENHA').AsString := Cripto(frmCadUsuarios.meSenha1.Text);

   if (cdsUsu.FieldByName('ID_CRMUSUARIO').IsNull) then
    cdsUsu.FieldByName('ID_CRMUSUARIO').AsInteger := GeraCodigo('ID_CRMUSUARIO','C');
end;

procedure TdmUsuarios.cdsUsuReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmUsuarios.DataModuleCreate(Sender: TObject);
begin
  cdsRegiaoUsu.CreateDataSet;
end;

procedure TdmUsuarios.dtsUsuStateChange(Sender: TObject);
begin
  if dtsUsu.State = dsEdit then
    if (frmCadUsuarios <> nil) then
      frmCadUsuarios.PageControl1.ActivePageIndex := 1;
end;

end.

unit udmAcessos;

interface

uses
  SysUtils, Classes, FMTBcd, DB, SqlExpr, DBClient, Provider;

type
  TdmAcessos = class(TDataModule)
    dspAcessos: TDataSetProvider;
    cdsAcessos: TClientDataSet;
    sqlAcessos: TSQLDataSet;
    dtsAcessos: TDataSource;
    dspUsu: TDataSetProvider;
    cdsUsu: TClientDataSet;
    sqlUsu: TSQLDataSet;
    dtsUsu: TDataSource;
    dspAcess: TDataSetProvider;
    cdsAcess: TClientDataSet;
    sqlAcess: TSQLDataSet;
    dtsAcess: TDataSource;
    sqlAcessosCOLIG: TIntegerField;
    sqlAcessosPERF: TStringField;
    sqlAcessosNOME: TStringField;
    sqlAcessosCODUSUARIO: TStringField;
    sqlAcessosCODCOLIGADA: TIntegerField;
    sqlAcessosCODPERFIL: TStringField;
    sqlAcessosAPLICACAO: TStringField;
    sqlAcessosNOMEUSU: TStringField;
    cdsAcessosCOLIG: TIntegerField;
    cdsAcessosPERF: TStringField;
    cdsAcessosNOME: TStringField;
    cdsAcessosCODUSUARIO: TStringField;
    cdsAcessosCODCOLIGADA: TIntegerField;
    cdsAcessosCODPERFIL: TStringField;
    cdsAcessosAPLICACAO: TStringField;
    cdsAcessosNOMEUSU: TStringField;
    sqlUsuCODUSUARIO: TStringField;
    sqlUsuNOME: TStringField;
    sqlUsuSENHA: TStringField;
    cdsUsuCODUSUARIO: TStringField;
    cdsUsuNOME: TStringField;
    cdsUsuSENHA: TStringField;
    sqlAcessCODCOLIGADA: TIntegerField;
    sqlAcessCODPERFIL: TStringField;
    sqlAcessNOME: TStringField;
    sqlAcessSELECIONADO: TStringField;
    cdsAcessCODCOLIGADA: TIntegerField;
    cdsAcessCODPERFIL: TStringField;
    cdsAcessNOME: TStringField;
    cdsAcessSELECIONADO: TStringField;
    procedure cdsAcessNewRecord(DataSet: TDataSet);
    procedure cdsUsuAfterScroll(DataSet: TDataSet);
    procedure cdsAcessBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmAcessos: TdmAcessos;

implementation

uses udmPrincipal, untFuncoes,untCadAcessos;

{$R *.dfm}

procedure TdmAcessos.cdsAcessBeforePost(DataSet: TDataSet);
var
  txt :string;
begin
  Try
    if cdsAcessSELECIONADO.AsString = 'S' then
      txt := 'insert into CRMACESSO(CODCOLIGADA, '+
                                  'CODUSUARIO, '+
                                  'CODPERFIL, ' +
                                  'APLICACAO) '+
                         'values('+inttostr(fGetColigada)+','+
                                   QuotedStr(dmAcessos.cdsUsu.FieldByName('CODUSUARIO').AsString)+','+
                                   QuotedStr(dmAcessos.cdsAcessCODPERFIL.AsString)+','+
                                   QuotedStr('R')+')'
    else
      txt := 'delete '+
               'from CRMACESSO '+
              'where CODCOLIGADA = '+inttostr(fGetColigada)+' '+
                'and CODUSUARIO = '+QuotedStr(dmAcessos.cdsUsu.FieldByName('CODUSUARIO').AsString)+' '+
                'and CODPERFIL = '+QuotedStr(dmAcessos.cdsAcessCODPERFIL.AsString)+' ' +
                'and APLICACAO = '+QuotedStr('R');
    //
    pExec(txt);
  Except
  End;
end;

procedure TdmAcessos.cdsAcessNewRecord(DataSet: TDataSet);
begin
  cdsAcess.FieldByName('CODCOLIGADA').AsInteger := fGetColigada;
  //cdsAcess.FieldByName('IDCRMUSUARIO').AsInteger := fGetUsuario;
end;

procedure TdmAcessos.cdsUsuAfterScroll(DataSet: TDataSet);
begin
  cdsAcess.Close;
  cdsAcess.Params.ParamByName('PCOLIG').AsInteger := dmprincipal.cdsEmpresa.FieldByName('CODCOLIGADA').AsInteger;
  cdsAcess.Params.ParamByName('PUSU').AsString := dmAcessos.cdsUsu.FieldByName('CODUSUARIO').AsString;
  cdsAcess.Open;
end;

end.

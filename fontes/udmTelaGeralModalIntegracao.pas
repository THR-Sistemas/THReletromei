unit udmTelaGeralModalIntegracao;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmTelaGeralModalIntegracao = class(TDataModule)
    sqlCliente: TSQLDataSet;
    dspCliente: TDataSetProvider;
    cdsCliente: TClientDataSet;
    dtsCliente: TDataSource;
    cdsClienteCODCOLIGADA: TSmallintField;
    cdsClienteCODCFO: TStringField;
    cdsClienteNOME: TStringField;
    cdsClienteNOMEFANTASIA: TStringField;
    cdsClienteCIDADE: TStringField;
    cdsClienteCGCCFO: TStringField;
    cdsClienteTELEFONE: TStringField;
    cdsClientePESSOAFISOUJUR: TStringField;
    cdsClienteCODETD: TStringField;
    cdsClienteATIVO: TSmallintField;
    cdsClienteCODRPR: TStringField;
    cdsClienteNOMEREPRESENTANTE: TStringField;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlPadraoCliente: string;
  end;

var
  dmTelaGeralModalIntegracao: TdmTelaGeralModalIntegracao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmTelaGeralModalIntegracao.DataModuleCreate(Sender: TObject);
begin
  sqlPadraoCliente := ' SELECT DISTINCT FCFO.CODCOLIGADA, FCFO.CODCFO, FCFO.NOME, FCFO.NOMEFANTASIA, FCFO.CIDADE, FCFO.CGCCFO, FCFO.TELEFONE, FCFO.PESSOAFISOUJUR, FCFO.CODETD,ATIVO, ' +
                      ' TRPR.CODRPR,TRPR.NOME NOMEREPRESENTANTE ' +
                      ' FROM FCFO ' +
                      ' LEFT OUTER JOIN FCFODEF ON (FCFO.CODCOLIGADA = FCFODEF.CODCOLCFO AND FCFO.CODCFO = FCFODEF.CODCFO) ' +
                      ' LEFT OUTER JOIN TRPR ON (TRPR.CODCOLIGADA = FCFODEF.CODCOLIGADA AND TRPR.CODRPR = FCFODEF.CODRPR AND TRPR.INATIVO = 0) ' +
                      ' WHERE (FCFO.CODCOLIGADA = 0 OR FCFO.CODCOLIGADA =:P_CODCOLIGADA) ' +
                      '   AND FCFO.PAGREC IN (1,3) ';
end;

end.

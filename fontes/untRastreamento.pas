unit untRastreamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,Data.SqlExpr, Vcl.ComCtrls;

type
  TfrmRastreamento = class(TForm)
    TV: TTreeView;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure ProcuraMov( nIdMov : Integer; n : TTreeNode );
  public
    { Public declarations }
    IdOrcamento :Integer;
    numeromov :String;
  end;

var
  frmRastreamento: TfrmRastreamento;

implementation
uses untfuncoes;

{$R *.dfm}

procedure TfrmRastreamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  action := cafree;
  frmRastreamento := nil;
end;

procedure TfrmRastreamento.FormShow(Sender: TObject);
var qSelect: TSQLquery;
    n,n2,n3,n4:TTreeNode;
    idmov : integer;
    sAux,sDesc : String;
begin
  CriaQuery(qSelect);

  // movimento gerado direto pelo módulo de vendas
  qSelect.Close;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT TOP 1 M.STATUS, M.IDMOV,M.NUMEROMOV,M.USUARIOALTERACAO,M.DATAALTERACAO ' );
  qSelect.SQL.Add( ' FROM CRMMOVIMENTO M (NOLOCK) ' );
  qSelect.SQL.Add( ' WHERE M.NUMEROMOV = '  + QuotedStr(numeromov));
  qSelect.SQL.Add( ' ORDER BY IDMOV ');
  qSelect.Open;

  if not qSelect.eof then
  begin

    n3 := TV.Items.AddChild(nil, 'MOVIMENTOS' ) ;

   // while not qSelect.Eof do
  //  begin

      sDesc := 'Id: ' + qSelect.FieldByName('IDMOV').AsString+ ' - ' +
               qSelect.FieldByName('STATUS').AsString + ' - ' +
               'N° Mov: ' + qSelect.FieldByName('NUMEROMOV').AsString;

       if (qSelect.FieldByName('USUARIOALTERACAO').AsString <> '') then
        sDesc := sDesc + ' - Usu.Alt: ' + qSelect.FieldByName('USUARIOALTERACAO').AsString + ' - ' +
                 ' Data.Alt: ' + FormatDateTime('DD/MM/YYYY',qSelect.FieldByName('DATAALTERACAO').AsDateTime);


      n4 := TV.Items.AddChild(n3,sDesc) ;

      ProcuraMov( qSelect.FieldByName('IDMOV').AsInteger, n4 );

   //   qSelect.Next;

  //  end;
  end;

  qSelect.Close;

  TV.FullExpand;
  FreeAndNil(qSelect);
end;

// função recursive para percorrer os movimentos gerados após o 2.1.30
procedure TfrmRastreamento.ProcuraMov( nIdMov : Integer; n : TTreeNode );
var qSelect : TSQLquery;
    nAux :  TTreeNode;
    sDesc :String;
begin
   CriaQuery(qSelect);

   qSelect.Close;
   qSelect.SQL.Clear;
   qSelect.SQL.Add( ' SELECT M.STATUS, M.NUMEROMOV,M.IDMOV,M.USUARIOALTERACAO,M.DATAALTERACAO  ' );
   qSelect.SQL.Add( ' FROM CRMMOVRELAC R(NOLOCK), CRMMOVIMENTO M(NOLOCK) ' );
   qSelect.SQL.Add( ' WHERE R.IDMOVORIGEM = '+IntToStr(nIdMov)+' AND R.CODCOLORIGEM = '+IntToStr( fgetcoligada ) );
   qSelect.SQL.Add( ' AND M.IDMOV = R.IDMOVDESTINO AND M.CODCOLIGADA = R.CODCOLDESTINO ');
   qSelect.SQL.Add( ' AND M.IDMOV <> R.IDMOVORIGEM ');  // ADICIONADO DEVIDO A PROBLEMA DE TRAVAMENTO E ERRO DURANTE PROCESSO DE RASTREAMENTO.
   qSelect.Open;

   while not qSelect.Eof do
   begin

      sDesc := 'Id: ' + qSelect.FieldByName('IDMOV').AsString+ ' - ' +
               qSelect.FieldByName('STATUS').AsString + ' - ' +
               'N° Mov: ' + qSelect.FieldByName('NUMEROMOV').AsString;

      if (qSelect.FieldByName('USUARIOALTERACAO').AsString <> '') then
        sDesc := sDesc + ' - Usu.Alt: ' + qSelect.FieldByName('USUARIOALTERACAO').AsString + ' - ' +
                 ' Data.Alt: ' + FormatDateTime('DD/MM/YYYY',qSelect.FieldByName('DATAALTERACAO').AsDateTime);


      nAux := TV.Items.AddChild(n,sDesc);


      ProcuraMov( qSelect.FieldByName('IDMOV').AsInteger, nAux );

      qSelect.Next;

   end;

   qSelect.Close;

   FreeAndNil(qSelect);
end;

end.

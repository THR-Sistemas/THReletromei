unit untCadPerfil;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, Mask, DBCtrls, JvExComCtrls,
  JvComCtrls;

type
  TfrmCadPerfil = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    Panel3: TPanel;
    btnColapse: TJvXPButton;
    btnExpand: TJvXPButton;
    chkExpandido: TCheckBox;
    edtIdentificador: TDBEdit;
    edtNome: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    treeAcoes: TJvTreeView;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure treeAcoesClick(Sender: TObject);
    procedure btnExpandClick(Sender: TObject);
    procedure btnColapseClick(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Function fValidaCampos :boolean; override;
    Function pGravar:Boolean; override;
    procedure pCancelar; override;
    //
    procedure pPopulaTree;
    procedure pGuardarDireitos;
  end;

var
  frmCadPerfil: TfrmCadPerfil;

implementation

uses udmPerfil, DB, untPrincipal, ActnList, ActnMan, untFuncoes, udmPrincipal;

{$R *.dfm}

{ TfrmCadPerfil }

procedure TfrmCadPerfil.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  PageControl2.TabIndex := 0;
  edtIdentificador.SetFocus;
end;

procedure TfrmCadPerfil.btnColapseClick(Sender: TObject);
begin
  inherited;
  pColapseTree(treeAcoes);
end;

procedure TfrmCadPerfil.btnExpandClick(Sender: TObject);
begin
  inherited;
  pExpandTree(treeAcoes);
end;

procedure TfrmCadPerfil.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadPerfil := nil;
end;

procedure TfrmCadPerfil.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmPerfil.cdsPerfil;
  pPopulaTree;
end;

procedure TfrmCadPerfil.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  PageControl2.TabIndex := 0;
  edtIdentificador.SetFocus;
end;

function TfrmCadPerfil.fValidaCampos: boolean;
var Erro: String;
begin
  result := true;
  Erro := '';

  if (edtIdentificador.Text = '') then
    erro := erro + 'Código' + #13;
  if (edtNome.Text = '') then
    erro := erro + 'Descrição' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end;
end;

procedure TfrmCadPerfil.pCancelar;
begin
  inherited;
  with dmPerfil.cdsPerfil do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadPerfil.pEditar;
begin
  inherited;
  with dmPerfil.cdsPerfil do
    if (FieldByName('CODPERFIL').AsString <> '') then
      Edit;
end;

procedure TfrmCadPerfil.pExcluir;
begin
  inherited;
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT * FROM CRMACESSO WHERE CODPERFIL = ' + QuotedStr(dmPerfil.cdsPerfilCODPERFIL.Value) +
                   ' AND CODCOLIGADA = ' + IntToStr( fGetColigada );
    Open;

    if not IsEmpty then
    begin
      Application.MessageBox('Aviso: Relacionamento Identificado !', 'CRMi', MB_ICONHAND or MB_OK);
      exit;
    end;
  end;

  with dmPerfil.cdsPerfil do
    if (FieldByName('CODPERFIL').AsString <> '') then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

procedure TfrmCadPerfil.pGuardarDireitos;
var
  I, posi :Integer;
  aux, cod :String;
begin
  aux := '';
  for I := 0 to treeAcoes.Items.Count - 1 do
  begin
    if treeAcoes.Checked[treeAcoes.Items.Item[i]] then
    begin
      cod := treeAcoes.Items.Item[i].Text;
      posi := pos('. ', cod);
      if (posi > 0) then
        cod := copy(cod,1,posi);

      aux := aux + cod;
    end;
  end;//for

  dmPerfil.cdsPerfil.FieldByName('MENUS').AsString := Trim(aux);
end;

function TfrmCadPerfil.pGravar: Boolean;
begin
  result := false;
  with dmPerfil.cdsPerfil do
  begin
    pGuardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadPerfil.pNovo;
begin
  inherited;
  with dmPerfil.cdsPerfil do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadPerfil.pPopulaTree;
var
  Component :TComponent;
  I, posi :integer;
  tn, n :TTreeNode;
  aux :string;
  cod: string;
begin
  with dmPerfil do
  begin
    if not(cdsAcoes.Active) then
      cdsAcoes.CreateDataSet
    else
      cdsAcoes.EmptyDataSet;

    Component := frmprincipal.actPrincipal;
    for I := 0 to TActionManager(Component).ActionCount - 1 do
    begin
      if TActionManager(Component).Actions[i] is TAction then
      begin
        If (TAction(TActionManager(Component).Actions[i]).Category <> 'Basico') then
        begin
          cdsAcoes.Append;
          cdsAcoesIndex.AsInteger := i+1;
          cdsAcoescodigo.AsString := TAction(TActionManager(Component).Actions[i]).Name;
          cdsAcoesTexto.AsString := TAction(TActionManager(Component).Actions[i]).Caption;
          cdsAcoes.Post;
        end;
      end;
    end;

    treeAcoes.Items.Clear;

    cdsAcoes.First;
    while not(cdsAcoes.Eof) do
    begin
      cod := cdsAcoescodigo.AsString;
      aux := cdsAcoesTexto.AsString;

      if (length(cod) = 5) then
      begin
        tn := treeAcoes.Items.Add(nil, cod+'. '+aux);
        n := tn;
      end
      else if (length(cod) = 7) then
      begin
        posi := pos('-',aux);
        if (posi > 0) then
          aux := Copy(aux,posi+2,length(aux)-posi+2);

        n := treeAcoes.Items.AddChild(tn, cod+'. '+aux);
      end;
      //
      if not(cdsPerfil.FieldByName('MENUS').IsNull) then
        if (pos(cod, cdsPerfil.FieldByName('MENUS').AsString) > 0) then
          treeAcoes.Checked[n] := true;

      cdsAcoes.Next;
    end;//while

  end;//with

  if (chkExpandido.Checked) then
    pExpandTree(treeAcoes);
end;

procedure TfrmCadPerfil.pRefresh;
var
  chv :string;
begin
  inherited;
  with dmPerfil.cdsPerfil do
  begin
    chv := FieldByName('CODPERFIL').AsString;
    Close;
    Open;
    Locate('CODPERFIL', chv, []);
  end;
end;

procedure TfrmCadPerfil.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A020201.Enabled;
  btnEditar.Enabled := frmprincipal.A020204.Enabled;
  dmPerfil.dtsPerfil.AutoEdit := frmprincipal.A020204.Enabled;
  btnExcluir.Enabled := frmprincipal.A020203.Enabled;
  btnConfirmar.Enabled := frmprincipal.A020202.Enabled;
  btnAtualizar.Enabled := frmprincipal.A020205.Enabled;
end;

procedure TfrmCadPerfil.treeAcoesClick(Sender: TObject);
begin
  inherited;
  if (dmPerfil.cdsPerfil.State = dsBrowse) and
     (dmPerfil.cdsPerfil.FieldByName('CODPERFIL').AsString <> '') then
    dmPerfil.cdsPerfil.Edit;
end;

end.

inherited frmVisaoClientesInativos: TfrmVisaoClientesInativos
  Caption = 'CRM - Vis'#227'o de Clientes Inativos'
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlBotoes: TPanel
    inherited Panel1: TPanel
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 288
        inherited Panel2: TPanel
          inherited btnAdicionar: TJvXPButton
            Left = 0
            Top = 157
            Visible = False
            ExplicitLeft = 0
            ExplicitTop = 157
          end
          inherited btnEditar: TJvXPButton
            Left = 0
            Top = 198
            Visible = False
            ExplicitLeft = 0
            ExplicitTop = 198
          end
          inherited btnExcluir: TJvXPButton
            Left = 0
            Top = 239
            Visible = False
            ExplicitLeft = 0
            ExplicitTop = 239
          end
          inherited btnAtualizar: TJvXPButton
            Left = 7
            Top = 21
            ExplicitLeft = 7
            ExplicitTop = 21
          end
          inherited btnFiltrar: TJvXPButton
            Left = 7
            Top = 62
            ExplicitLeft = 7
            ExplicitTop = 62
          end
          inherited JvXPButton1: TJvXPButton
            Left = 7
            Top = 103
            ExplicitLeft = 7
            ExplicitTop = 103
          end
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    inherited cxGrid1: TcxGrid
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmClientesInativos.dtsFCFO
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
        end
        object cxGrid1DBTableView1CODCFO: TcxGridDBColumn
          DataBinding.FieldName = 'CODCFO'
          Width = 106
        end
        object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
          DataBinding.FieldName = 'NOMEFANTASIA'
        end
        object cxGrid1DBTableView1NOME: TcxGridDBColumn
          DataBinding.FieldName = 'NOME'
        end
        object cxGrid1DBTableView1CGCCFO: TcxGridDBColumn
          DataBinding.FieldName = 'CGCCFO'
        end
        object cxGrid1DBTableView1INSCRESTADUAL: TcxGridDBColumn
          DataBinding.FieldName = 'INSCRESTADUAL'
        end
        object cxGrid1DBTableView1PAGREC: TcxGridDBColumn
          DataBinding.FieldName = 'PAGREC'
        end
        object cxGrid1DBTableView1RUA: TcxGridDBColumn
          DataBinding.FieldName = 'RUA'
        end
        object cxGrid1DBTableView1NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'NUMERO'
        end
        object cxGrid1DBTableView1COMPLEMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'COMPLEMENTO'
        end
        object cxGrid1DBTableView1BAIRRO: TcxGridDBColumn
          DataBinding.FieldName = 'BAIRRO'
        end
        object cxGrid1DBTableView1CIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'CIDADE'
        end
        object cxGrid1DBTableView1CODETD: TcxGridDBColumn
          DataBinding.FieldName = 'CODETD'
        end
        object cxGrid1DBTableView1CEP: TcxGridDBColumn
          DataBinding.FieldName = 'CEP'
        end
        object cxGrid1DBTableView1TELEFONE: TcxGridDBColumn
          DataBinding.FieldName = 'TELEFONE'
        end
        object cxGrid1DBTableView1RUAPGTO: TcxGridDBColumn
          DataBinding.FieldName = 'RUAPGTO'
          Width = 356
        end
        object cxGrid1DBTableView1NUMEROPGTO: TcxGridDBColumn
          DataBinding.FieldName = 'NUMEROPGTO'
          Width = 79
        end
        object cxGrid1DBTableView1COMPLEMENTOPGTO: TcxGridDBColumn
          DataBinding.FieldName = 'COMPLEMENTOPGTO'
        end
        object cxGrid1DBTableView1BAIRROPGTO: TcxGridDBColumn
          DataBinding.FieldName = 'BAIRROPGTO'
        end
        object cxGrid1DBTableView1CIDADEPGTO: TcxGridDBColumn
          DataBinding.FieldName = 'CIDADEPGTO'
        end
        object cxGrid1DBTableView1CODETDPGTO: TcxGridDBColumn
          DataBinding.FieldName = 'CODETDPGTO'
        end
        object cxGrid1DBTableView1CEPPGTO: TcxGridDBColumn
          DataBinding.FieldName = 'CEPPGTO'
        end
        object cxGrid1DBTableView1TELEFONEPGTO: TcxGridDBColumn
          DataBinding.FieldName = 'TELEFONEPGTO'
        end
        object cxGrid1DBTableView1RUAENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'RUAENTREGA'
        end
        object cxGrid1DBTableView1NUMEROENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'NUMEROENTREGA'
          Width = 91
        end
        object cxGrid1DBTableView1COMPLEMENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'COMPLEMENTREGA'
        end
        object cxGrid1DBTableView1BAIRROENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'BAIRROENTREGA'
        end
        object cxGrid1DBTableView1CIDADEENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'CIDADEENTREGA'
        end
        object cxGrid1DBTableView1CODETDENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'CODETDENTREGA'
        end
        object cxGrid1DBTableView1CEPENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'CEPENTREGA'
        end
        object cxGrid1DBTableView1TELEFONEENTREGA: TcxGridDBColumn
          DataBinding.FieldName = 'TELEFONEENTREGA'
        end
        object cxGrid1DBTableView1FAX: TcxGridDBColumn
          DataBinding.FieldName = 'FAX'
        end
        object cxGrid1DBTableView1TELEX: TcxGridDBColumn
          DataBinding.FieldName = 'TELEX'
        end
        object cxGrid1DBTableView1EMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'EMAIL'
        end
        object cxGrid1DBTableView1CONTATO: TcxGridDBColumn
          DataBinding.FieldName = 'CONTATO'
        end
        object cxGrid1DBTableView1CODTCF: TcxGridDBColumn
          DataBinding.FieldName = 'CODTCF'
        end
        object cxGrid1DBTableView1ATIVO: TcxGridDBColumn
          DataBinding.FieldName = 'ATIVO'
        end
        object cxGrid1DBTableView1LIMITECREDITO: TcxGridDBColumn
          DataBinding.FieldName = 'LIMITECREDITO'
        end
        object cxGrid1DBTableView1VALORULTIMOLAN: TcxGridDBColumn
          DataBinding.FieldName = 'VALORULTIMOLAN'
          Width = 138
        end
        object cxGrid1DBTableView1TIPOINSCRCNAB: TcxGridDBColumn
          DataBinding.FieldName = 'TIPOINSCRCNAB'
          Width = 96
        end
        object cxGrid1DBTableView1DATAULTALTERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATAULTALTERACAO'
        end
        object cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATACRIACAO'
        end
        object cxGrid1DBTableView1ULTIMOMOVIMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'ULTIMOMOVIMENTO'
        end
      end
    end
  end
end

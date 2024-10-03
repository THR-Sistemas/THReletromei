inherited frmCadOrcamento: TfrmCadOrcamento
  Caption = 'CRM - Cadastro de Or'#231'amento'
  ClientHeight = 685
  ClientWidth = 1213
  ExplicitWidth = 1219
  ExplicitHeight = 714
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 666
    Width = 1213
    ExplicitTop = 666
    ExplicitWidth = 1213
  end
  inherited pnlBotoes: TPanel
    Height = 666
    ExplicitHeight = 666
    inherited PageControl1: TPageControl
      Height = 637
      ExplicitHeight = 637
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 609
        inherited Panel1: TPanel
          Height = 609
          ExplicitHeight = 609
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 609
        inherited Panel2: TPanel
          Height = 609
          ExplicitHeight = 609
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 637
      ExplicitTop = 637
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 1097
    Height = 666
    ExplicitWidth = 1097
    ExplicitHeight = 666
    object JvNetscapeSplitter1: TJvNetscapeSplitter
      Left = 0
      Top = 294
      Width = 1097
      Height = 10
      Cursor = crVSplit
      Align = alBottom
      Maximized = False
      Minimized = False
      ButtonCursor = crDefault
      ExplicitTop = 420
    end
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 1097
      Height = 294
      ActivePage = tsIdentificacao
      Align = alClient
      TabOrder = 0
      OnChange = PageControl2Change
      object tsIdentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object pMovimento: TPanel
          Left = 0
          Top = 0
          Width = 1089
          Height = 266
          Align = alClient
          BevelInner = bvLowered
          TabOrder = 0
          object Label3: TLabel
            Left = 16
            Top = 8
            Width = 70
            Height = 13
            Caption = '&1. Identificador'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label4: TLabel
            Left = 399
            Top = 8
            Width = 92
            Height = 13
            Caption = '&4. Data de Emiss'#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label5: TLabel
            Left = 654
            Top = 8
            Width = 90
            Height = 13
            Caption = '&6. Data de Entrega'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label6: TLabel
            Left = 119
            Top = 8
            Width = 42
            Height = 13
            Caption = '&2. Status'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label7: TLabel
            Left = 336
            Top = 384
            Width = 84
            Height = 13
            Caption = '&3. Tipo de Pedido'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
            Visible = False
          end
          object Label8: TLabel
            Left = 526
            Top = 8
            Width = 94
            Height = 13
            Caption = '&5. Prazo de Entrega'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label9: TLabel
            Left = 16
            Top = 51
            Width = 32
            Height = 13
            Caption = '&8. Filial'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label10: TLabel
            Left = 147
            Top = 381
            Width = 95
            Height = 13
            Caption = '&9. Local de Estoque'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
            Visible = False
          end
          object Label11: TLabel
            Left = 16
            Top = 94
            Width = 50
            Height = 13
            Caption = '&10. Cliente'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label12: TLabel
            Left = 16
            Top = 137
            Width = 61
            Height = 13
            Caption = '&11. Natureza'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label13: TLabel
            Left = 448
            Top = 137
            Width = 135
            Height = 13
            Caption = '&12. Condi'#231#227'o de Pagamento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label14: TLabel
            Left = 780
            Top = 8
            Width = 95
            Height = 13
            Caption = '&7. N'#186' Pedido Cliente'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label15: TLabel
            Left = 16
            Top = 177
            Width = 88
            Height = 13
            Caption = '&13. Representante'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label16: TLabel
            Left = 16
            Top = 217
            Width = 127
            Height = 13
            Caption = '&15. Revis'#227'o de Or'#231'amento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label17: TLabel
            Left = 448
            Top = 217
            Width = 125
            Height = 13
            Caption = '&16. Contato do Or'#231'amento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label18: TLabel
            Left = 448
            Top = 177
            Width = 80
            Height = 13
            Caption = '&14. Comiss'#227'o (%)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label19: TLabel
            Left = 616
            Top = 94
            Width = 52
            Height = 13
            Caption = 'CNPJ/CPF'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object lblMotivo: TLabel
            Left = 346
            Top = 381
            Width = 87
            Height = 13
            Caption = 'Motivo Or'#231'amento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
            Visible = False
          end
          object Label21: TLabel
            Left = 192
            Top = 384
            Width = 169
            Height = 13
            Caption = '&17. Tipo de Movimento (Integra'#231#227'o)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
            Visible = False
          end
          object Label22: TLabel
            Left = 624
            Top = 384
            Width = 102
            Height = 13
            Caption = '&18. S'#233'rie (Integra'#231#227'o)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
            Visible = False
          end
          object Label24: TLabel
            Left = 764
            Top = 217
            Width = 81
            Height = 13
            Caption = '&19. Desconto (%)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label25: TLabel
            Left = 764
            Top = 177
            Width = 77
            Height = 13
            Caption = 'Pr'#243'ximo Contato'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label20: TLabel
            Left = 615
            Top = 51
            Width = 85
            Height = 13
            Caption = '&20. N'#176' Movimento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label45: TLabel
            Left = 577
            Top = 177
            Width = 85
            Height = 13
            Caption = 'Data Fechamento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object dbIdentificador: TDBEdit
            Left = 16
            Top = 24
            Width = 97
            Height = 21
            Hint = 'Identificador'
            TabStop = False
            Color = clBtnFace
            DataField = 'IDMOV'
            DataSource = dmOrcamento.dtsOrcamento
            ReadOnly = True
            TabOrder = 0
          end
          object dbDataEmissao: TJvDBDateEdit
            Left = 399
            Top = 24
            Width = 121
            Height = 21
            DataField = 'DATAEMISSAO'
            DataSource = dmOrcamento.dtsOrcamento
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 4
          end
          object dbDataEntrega: TJvDBDateEdit
            Left = 653
            Top = 24
            Width = 121
            Height = 21
            TabStop = False
            DataField = 'DATAENTREGA'
            DataSource = dmOrcamento.dtsOrcamento
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 6
            OnExit = dbDataEntregaExit
            DisabledColor = clInfoBk
          end
          object dbStatus: TJvDBComboBox
            Left = 119
            Top = 24
            Width = 265
            Height = 21
            Color = clInfoBk
            DataField = 'STATUS'
            DataSource = dmOrcamento.dtsOrcamento
            Items.Strings = (
              'Or'#231'amento'
              'Or'#231'amento Perdido'
              'Cancelado')
            TabOrder = 1
            Values.Strings = (
              'Or'#231'amento'
              'Or'#231'amento Perdido'
              'Or'#231'amento/Compra'
              'Cancelado')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
            ListSettings.OutfilteredValueFont.Style = []
            OnClick = dbStatusClick
          end
          object dbPrazoEntrega: TDBEdit
            Left = 526
            Top = 24
            Width = 121
            Height = 21
            Color = clInfoBk
            DataField = 'PRAZOENTREGA'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 5
            OnExit = dbPrazoEntregaExit
          end
          object dbPedidoCliente: TDBEdit
            Left = 780
            Top = 24
            Width = 105
            Height = 21
            Color = clInfoBk
            DataField = 'NUMPEDIDO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 7
          end
          object dbContato: TDBEdit
            Left = 448
            Top = 233
            Width = 306
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CONTATOORCAMENTO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 29
          end
          object dbComissao: TDBEdit
            Left = 448
            Top = 193
            Width = 113
            Height = 21
            Color = clInfoBk
            DataField = 'COMISSAO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 26
          end
          object GroupBox1: TGroupBox
            Left = 891
            Top = 8
            Width = 190
            Height = 246
            TabOrder = 35
            object Label23: TLabel
              Left = 16
              Top = 11
              Width = 91
              Height = 13
              Caption = 'Usu'#225'rio Cria'#231#227'o'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBText1: TDBText
              Left = 17
              Top = 24
              Width = 164
              Height = 17
              DataField = 'USUARIOCRIACAO'
              DataSource = dmOrcamento.dtsOrcamento
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label26: TLabel
              Left = 16
              Top = 45
              Width = 75
              Height = 13
              Caption = 'Data Cria'#231#227'o'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBText2: TDBText
              Left = 17
              Top = 63
              Width = 164
              Height = 17
              DataField = 'DATACRIACAO'
              DataSource = dmOrcamento.dtsOrcamento
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label27: TLabel
              Left = 16
              Top = 83
              Width = 102
              Height = 13
              Caption = 'Usu'#225'rio Altera'#231#227'o'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBText3: TDBText
              Left = 17
              Top = 101
              Width = 164
              Height = 17
              DataField = 'USUARIOALTERACAO'
              DataSource = dmOrcamento.dtsOrcamento
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label28: TLabel
              Left = 16
              Top = 117
              Width = 86
              Height = 13
              Caption = 'Data Altera'#231#227'o'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBText4: TDBText
              Left = 17
              Top = 135
              Width = 164
              Height = 17
              DataField = 'DATAALTERACAO'
              DataSource = dmOrcamento.dtsOrcamento
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object dbDesconto: TDBEdit
            Left = 764
            Top = 233
            Width = 121
            Height = 21
            Color = clInfoBk
            DataField = 'DESCONTO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 33
            OnExit = dbDescontoExit
          end
          object dbproximocontato: TJvDBDateEdit
            Left = 764
            Top = 193
            Width = 121
            Height = 21
            DataField = 'DATAFOLLOWUP'
            DataSource = dmOrcamento.dtsOrcamento
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 34
          end
          object dbe_IDTIPOPEDIDO: TDBEdit
            Left = 336
            Top = 400
            Width = 113
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'IDTIPOPEDIDO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 2
            Visible = False
            OnExit = dbe_IDTIPOPEDIDOExit
          end
          object dbeTipoPedido_DESCRICAO: TDBEdit
            Left = 456
            Top = 402
            Width = 321
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'DESCRICAOTIPOPEDIDO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 3
            Visible = False
            OnExit = dbe_IDTIPOPEDIDOExit
          end
          object dbe_IDMOTIVO: TDBEdit
            Left = 346
            Top = 397
            Width = 50
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'IDMOTIVO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 8
            Visible = False
            OnExit = dbe_IDMOTIVOExit
          end
          object dbeMotivo_DESCRICAO: TDBEdit
            Left = 399
            Top = 397
            Width = 256
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'DESCRICAOMOTIVO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 9
            Visible = False
            OnExit = dbe_IDMOTIVOExit
          end
          object dbe_CODFILIAL: TDBEdit
            Left = 16
            Top = 67
            Width = 113
            Height = 21
            TabStop = False
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'CODFILIAL'
            DataSource = dmOrcamento.dtsOrcamento
            ReadOnly = True
            TabOrder = 12
          end
          object dbeFilial_NOMEFANTASIA: TDBEdit
            Left = 136
            Top = 67
            Width = 473
            Height = 21
            TabStop = False
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'NOMEFILIAL'
            DataSource = dmOrcamento.dtsOrcamento
            ReadOnly = True
            TabOrder = 13
          end
          object dbe_CODLOC: TDBEdit
            Left = 147
            Top = 397
            Width = 113
            Height = 21
            TabStop = False
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'CODLOC'
            DataSource = dmOrcamento.dtsOrcamento
            ReadOnly = True
            TabOrder = 14
            Visible = False
          end
          object dbeLocal_NOME: TDBEdit
            Left = 267
            Top = 397
            Width = 297
            Height = 21
            TabStop = False
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'NOMELOCALESTOQUE'
            DataSource = dmOrcamento.dtsOrcamento
            ReadOnly = True
            TabOrder = 15
            Visible = False
          end
          object dbe_CODCFO: TDBEdit
            Left = 16
            Top = 110
            Width = 113
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CODCFO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 16
            OnExit = dbe_CODCFOExit
          end
          object dbeCliente_NOME: TDBEdit
            Left = 136
            Top = 110
            Width = 474
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NOMECLIENTE'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 17
            OnExit = dbe_CODCFOExit
          end
          object dbe_CGCCFO: TDBEdit
            Left = 616
            Top = 110
            Width = 235
            Height = 21
            Color = clInfoBk
            DataField = 'CNPJCLIENTE'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 18
            OnExit = dbe_CODCFOExit
          end
          object dbe_CODNAT: TDBEdit
            Left = 16
            Top = 153
            Width = 113
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CODNATUREZA'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 20
            OnExit = dbe_CODNATExit
          end
          object dbeNatureza_NOME: TDBEdit
            Left = 136
            Top = 153
            Width = 297
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NOMENATUREZA'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 21
            OnExit = dbe_CODNATExit
          end
          object dbe_CODCPG: TDBEdit
            Left = 448
            Top = 153
            Width = 113
            Height = 21
            Color = clInfoBk
            DataField = 'CODCPG'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 22
            OnExit = dbe_CODCPGExit
          end
          object dbeCPG_NOME: TDBEdit
            Left = 567
            Top = 153
            Width = 318
            Height = 21
            Color = clInfoBk
            DataField = 'DESCRICAOCPG'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 23
            OnExit = dbe_CODCPGExit
          end
          object dbe_CODRPR: TDBEdit
            Left = 16
            Top = 193
            Width = 113
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CODRPR'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 24
            OnExit = dbe_CODRPRExit
          end
          object dbeRPR_NOME: TDBEdit
            Left = 136
            Top = 193
            Width = 297
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NOMEREPRESENTANTE'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 25
            OnExit = dbe_CODRPRExit
          end
          object dbe_IDREVISAOORCAMENTO: TDBEdit
            Left = 16
            Top = 233
            Width = 113
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'IDREVISAOORCAMENTO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 27
            OnExit = dbe_IDREVISAOORCAMENTOExit
          end
          object dbeRevisao_DESCRICAO: TDBEdit
            Left = 136
            Top = 233
            Width = 297
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'DESCRICAOREVISAO'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 28
            OnExit = dbe_IDREVISAOORCAMENTOExit
          end
          object dbe_CODTMV: TDBEdit
            Left = 192
            Top = 400
            Width = 113
            Height = 21
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'CODTMV'
            DataSource = dmOrcamento.dtsOrcamento
            ReadOnly = True
            TabOrder = 30
            Visible = False
            OnExit = dbe_CODTMVExit
          end
          object dbeMov_NOME: TDBEdit
            Left = 312
            Top = 400
            Width = 297
            Height = 21
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'NOMETIPOMOVIMENTO'
            DataSource = dmOrcamento.dtsOrcamento
            ReadOnly = True
            TabOrder = 31
            Visible = False
            OnExit = dbe_CODTMVExit
          end
          object btnIntegracao: TJvXPButton
            Left = 857
            Top = 107
            Width = 28
            Height = 24
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 19
            TabStop = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
              00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
              72650041646F62652046697265776F726B734FB31F4E0000034F49444154384F
              AD937F4CD4651CC71FE064387488C4A260387744A9D4DA44384EB7422CD952B4
              AEE64C24FA4296B3661336217F444C6F10E0E105C23A019B6C35148A92B68EC1
              1D6B878C511087AC947E2C322F68B83B36F081B957CFB1C5E1F2AFEA8FD7F779
              3EEF3DCFEBF9EC79F615C0FFC27DC37FC37DC3A58832111156BC625FC4D1C8EC
              55C551D911C7A272C34E86AFFBC7BA7B0A712F0B5966F0962BBF7C393B3CE59E
              754D5C9DFD64FCF29DA76DCF9E5EBA6F61DDC247C42F7BA1C06DB65EF28CD6B7
              79DCE72E7BDCD6168FBBE6D2D460BEF5E31F7FF25DC777779AEF7C23B4DF6EE5
              A5F3E6C9C35553C3A9F96EB3106B960544895F99BE1E966A0A737761FA0E4CF8
              E08FDB70C1E5C435D1CBC8F428ED9E0E2CBF9563BA6061E73188DA2BD119ECA6
              8028AD27BF7754CA5B6AE3E8380CDC809E11E81A8492D62EAEDCFA02FB6437B5
              3FDB3879F36DA20BCB1146D0BD382757ECE8C90F88521DDAA72E2907C6A07308
              3EEB83660734DAE16043374DBF36D238DE4CE90F65645E7B0A5DC15182B74364
              DE9C8CD9EBD09674E4D0EA3AA46CBB0A0D9D50FD399C6E81772F82A9D245D90D
              33E56316B6F63E877005238A4A09DF0D6B0A91FA37BA02A220253A7151CA33ED
              70A2190A1A40AB9D24EBD41049850D147F5FC4F6BE2C44473862288E90926256
              EFBB4E42E998DCF056FFAB0191D1A169D5521EB6419E15769F52A7696EB6B5EE
              E1F8580139DF1E20B86315C2A947F4A720BED984E8D5B3B6A245261FFC33200A
              56A21DEF4999711CE2722164A70A9F5163E620A6EE1C92079211F61844DF46C4
              60AAEA2A91B8AA8F48AB4026153903A2E5E90E2D3A5B4AB14B154A12F4BC92A8
              470D51B56ED700616DF1AA93B5AA13C38224B6C286F17D30D4CDCB0D47BA0377
              14BACDA12D7F59CA081545BE06AB0FC003AFC3836F42EC218839D44F90330971
              2D9E584B1D9B95C4F8A112D54A255AF26AD17B9C9AFE9D791E2B8575EA7ED6AB
              1F20C90C4F94C393559052098F56F6105F5FCB1655FB2569F54A746E9EF5479C
              798BA2A88CAA871F2FF9DDBEA97AC6EB27C5CFD9196FAA1FABA266C66B3C8B77
              F319BC869A59AF4165860F667C1BCB6E763E9465895D14F9090D152B13729BB6
              26E4D8D213158FF8D96F4BF7D77A35EA73CEA7EB5F5164ABB99FFD4D1942E856
              FEBD7F51F4DF40FC05569E40F11E3913680000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnIntegracaoClick
          end
          object btnComentario: TJvXPButton
            Left = 857
            Top = 64
            Width = 28
            Height = 24
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 11
            TabStop = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000016
              000000160806000000C4B46C3B000000206348524D00007A25000080830000F9
              FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
              7300000B0C00000B0C013F4022C8000002A549444154484BD5D3CB4F13411C07
              F04531C4C7D17FC0BB3713A3473DA83C05914443D42008881830F25034123011
              8528C62081A810831A343E8211DA745B5E4201115A28ACBBBCBA5468694B0BD8
              D4EBD7DF6C6B8D4176C3D1493E99DD9DEF7C677A28F7FF0F79A81C0B967B58B4
              D662D1560FE7E433B88416B8C456F23A34D33BFBCED6598EE50553FE9B70C5BF
              877FAA013F175A374D30E5A917FBA47A04BFBF52ACDAE9A602BBB13A96154C39
              1AC5621D828E178A85F146F47DBAAD8965053E5BABF81182F3CF153FE69AB12C
              3DD1C4B2029FA5512C3C40D04E3F6F93043E43BD7879B21A81B9468547A883D8
              7F37AC4A611FAEA1B58648E637C17056A3D85685C0CC63856BFC3EACC6724D81
              997A8886748DE2F14A04A61F86484CAD8A708E88FA53EAC5DEB15B58136B2256
              BF556F80AD85B09CA84FD3281E2DC39A508555E10E1CF42F1C6C2BD8D0D0C742
              05CB8BFA93EAC59E9162AC4C5460C55681A5AF3721755D554C99FE087D2B22C5
              8A95894A48BA14F562F7972BF08FDD80DF5A06BFE53A7C966BF08D96929230F6
              5CAAACF92D94B152768C2ED09EA4513C980FFF68317C2345700D1662B6FB2266
              3B73FFD645BAF330DB730972EF65CA975071BC46B13907DEE1027887F2316DC8
              04DF7C42E1E8CA84A7FF02C986C74C0672E11DC853722C2FB5C7AA164739FB32
              944D6E7316A675E9E86C4A84A92901C6A7F1244E99977ACEC0DD7B0EEEBEF374
              081D4679A9FD886A71B4936DFA9C0137CDAECED37019D3E0E453B1684889701A
              53617B771CE696040CBC4C86870E10DA0EBFA5FD51A19AF52346E693E0302663
              9E4F84AC8F87AC8B85DC710CF68EA311EC5DD6C5615E9F4039964FC1C48743EF
              69FFD650CDFA11BD8BE3766FE3B8BDD11CB79F1CD47080B2FB62386E0FEDDD41
              36BC315BA03CB79DEC24748E265648DDDC16121E1CF70BA6C055AAFFD71BE500
              00000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnComentarioClick
          end
          object btnFollowUp: TJvXPButton
            Left = 826
            Top = 64
            Width = 28
            Height = 24
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 10
            TabStop = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C8000001D449444154384F85934D4B
              E3501486B373100419F0578808FE0A1783A4495AC7714414D134B9C58F9DD5D5
              AC3B9BA9C808AED4E5A0526B2A55EB479A4644847ED86A4570577776ACC228D4
              3327C9CD8C49537CE1E5C2E13CE79E7B3897714BCE085D242D2C10952F12D5FF
              6458D2F80B59E3A392CA77D2B4460D1F0C7F201ABF88C02BD1FCE0652C50C7F3
              4748E96DA1982503963521E5069A593E104E4637FBDA288E6DA7FD3FBD12A7F5
              4198D2BF3862F29100E2960FA41D366BC2440D747BB53D73F215AEAA0528DD67
              6132F3D9820F2D588CA1F1247B1CCB98EF6E02D75FEB90B9DB87901670C2B613
              BE1C83D3BD74C0BA01E7DF870DC7D9670627FBECB8F9DE82F5BB1444B261889C
              87BD61C3187714502BC97F377FCFCDC1E39F1AFCAE3DC0A432E05D00CD48697F
              D92E307B3A062BD75188E4C226FC50ABC17A61C51334BD8D4F20697EC92E60FB
              B67A43E1556F903AA870795CDD40CF5B189704E6F72620AA7F838DFC1AFCCA35
              EF20B8CBF59BBB80BBBE6CC012C2F6C042DBFD50AE94E0AA5204120F34C209DF
              85091B1A3FFBD42AA67C057792B4C5A3B1A82B1E8CB3D5E91DE123C52D8D1CF7
              76880A5B7627BB3D91E08AF877DA29D62829C90D0515B624C6D897FF20FB62B4
              2C25F9019A46C5307F01FEAA35ABBA93394B0000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnFollowUpClick
          end
          object dbe_SERIE: TDBEdit
            Left = 624
            Top = 403
            Width = 113
            Height = 21
            Color = clBtnFace
            DataField = 'SERIE'
            DataSource = dmOrcamento.dtsOrcamento
            ReadOnly = True
            TabOrder = 32
            Visible = False
            OnKeyDown = dbe_SERIEKeyDown
          end
          object DBEdit1: TDBEdit
            Left = 615
            Top = 67
            Width = 205
            Height = 21
            Color = clBtnFace
            DataField = 'NUMEROMOV'
            DataSource = dmOrcamento.dtsOrcamento
            ReadOnly = True
            TabOrder = 36
          end
          object DBEdit2: TDBEdit
            Left = 573
            Top = 193
            Width = 181
            Height = 21
            Color = clBtnFace
            DataField = 'DATAFECHAMENTO'
            DataSource = dmOrcamento.dtsOrcamento
            ReadOnly = True
            TabOrder = 37
          end
        end
      end
      object tsFrete: TTabSheet
        Caption = 'Frete'
        ImageIndex = 1
        object Label31: TLabel
          Left = 8
          Top = 56
          Width = 88
          Height = 13
          Caption = '&1. Transportadora'
        end
        object Label41: TLabel
          Left = 8
          Top = 125
          Width = 54
          Height = 13
          Caption = 'Embalagem'
        end
        object Label42: TLabel
          Left = 128
          Top = 125
          Width = 34
          Height = 13
          Caption = 'Volume'
        end
        object Label43: TLabel
          Left = 259
          Top = 125
          Width = 59
          Height = 13
          Caption = 'Peso L'#237'quido'
        end
        object Label44: TLabel
          Left = 389
          Top = 125
          Width = 52
          Height = 13
          Caption = 'Peso Bruto'
        end
        object rgFrete: TDBRadioGroup
          Left = 8
          Top = 8
          Width = 473
          Height = 40
          Caption = '&1. Tipo de Frete'
          Columns = 4
          DataField = 'TIPOFRETE'
          DataSource = dmOrcamento.dtsOrcamento
          Items.Strings = (
            'Terceiros'
            'CIF'
            'FOB'
            'CIF At'#233' SP')
          TabOrder = 0
          TabStop = True
          Values.Strings = (
            '0'
            '1'
            '2'
            '9')
        end
        object dbe_CODTRA: TDBEdit
          Left = 8
          Top = 74
          Width = 105
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'CODTRA'
          DataSource = dmOrcamento.dtsOrcamento
          TabOrder = 1
          OnExit = dbe_CODTRAExit
        end
        object dbeTransp_NOME: TDBEdit
          Left = 118
          Top = 74
          Width = 363
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NOMETRANSP'
          DataSource = dmOrcamento.dtsOrcamento
          TabOrder = 2
          OnExit = dbe_CODTRAExit
        end
        object dbembalagem: TDBEdit
          Left = 8
          Top = 142
          Width = 110
          Height = 21
          DataField = 'EMBALAGEM'
          DataSource = dmOrcamento.dtsOrcamento
          TabOrder = 3
        end
        object dbpesoliquido: TDBEdit
          Left = 258
          Top = 142
          Width = 121
          Height = 21
          DataField = 'PESOLIQUIDO'
          DataSource = dmOrcamento.dtsOrcamento
          TabOrder = 5
        end
        object dbvolume: TDBEdit
          Left = 128
          Top = 142
          Width = 121
          Height = 21
          DataField = 'VOLUME'
          DataSource = dmOrcamento.dtsOrcamento
          TabOrder = 4
        end
        object dbpesobruto: TDBEdit
          Left = 389
          Top = 142
          Width = 121
          Height = 21
          DataField = 'PESOBRUTO'
          DataSource = dmOrcamento.dtsOrcamento
          TabOrder = 6
        end
      end
      object tsObs: TTabSheet
        Caption = 'Observa'#231#245'es'
        ImageIndex = 2
        object pObs: TPanel
          Left = 0
          Top = 0
          Width = 1089
          Height = 266
          Align = alClient
          TabOrder = 0
          object Panel3: TPanel
            Left = 1
            Top = 1
            Width = 1087
            Height = 45
            Align = alTop
            TabOrder = 0
            Visible = False
            object Label36: TLabel
              Left = 2
              Top = 13
              Width = 49
              Height = 16
              Caption = 'Pintura'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              Transparent = True
            end
            object btnMensagem1: TJvXPButton
              Left = 146
              Top = 6
              Width = 33
              Height = 33
              CustomHint = dmPrincipal.BalloonHint1
              Enabled = False
              TabOrder = 0
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
                000000190806000000C4E985630000000467414D410000B18F0BFC6105000000
                097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
                72650041646F62652046697265776F726B734FB31F4E0000056F49444154484B
                B5546B4C936714FED039D1CDCBBC0C754E9D738966CBCC327FB82C2E71FA6366
                CE096CA0D3808B732A46C7B65F1B2ED9BCE06DD12C6E4611E5AE8272A7D802A5
                94425B5A5A5A6DB9140A6D6969E98D52A094023E3B1F4687B44BF663FE78F27D
                E779CF39CF7BCE7BDE9701F0DC1192FCBF11920C05FF08A685E2FF0B429253E1
                723956BBFBBC356E7BD7695B4DD237A68CB075A1FCFE0D21C9A9703A1DE70383
                6EF8BD6EF4BB8C70B6173A2CC2A403A17C4321243919FA92A80F07DD165B4573
                3F54C67E20308CB1611F3C0E135C4E47A9CBDDB795FC664E8D9B8C90E413D878
                915FFBCCC51EB5AE07F38E5563CD290D8E97DBA1307811F079313ED48781FE3E
                D8ED76614141F18650395884242F2D63C23DCD492903E63BF0B87AD166ECC5AE
                8B5CCCDC770BCC9E122CF949816FF37A50D1E24120308236ED43EC8B8BA9DCCF
                3021872388E8C858F1CEA0E5CF7AA7FA0A5A6E27C1DCE3404B5B2BBC2E2B1EB4
                1B7034A51A1187EE80D99D8FB93F88B13BD78D4B698548888F82AC646FF1D09D
                992BA7E67CC630F1B6C60D5A6F3A8C8264541F5C8A56411E8C3637F822090AB9
                7C74E9DBE94CBCD01B4C38774F8CB77FBC4B6205589C5084C3C7FF80807B0DA3
                B6BF0CFAE24D5193F33EFDB1577DBCC36BCE803A2B019C5D3350FBEB56182D76
                B4E83A5029AC03872F448352057BAF0D036E07C6065C70F45A917A5F8E0F7E29
                83403F047DD9152852E2E0355F87EDFE47EC403C2BD2DF7C7E7FA03901B589B3
                5010BB088DA529D0997AC11388D0A068825CA90697FECBAB6BD1D96580D96C86
                D562C188D7091F8DB6ABCF87AA9FB74399C460BCED205CEAB3B1412236D9C5B8
                71D53604B80C5497DF85426584A449078148848A9ABA0988A472C8944D30180C
                E8B19861341A0846583D80AEBE0C1DA92F010D0CC6D491308B2F3C6DD953118B
                F4427C401909D492D9340FCEA603A812CA71EFBE0C150221446229AA456214F1
                F813D569B45A12E846876108D64E3EFCCAF5807A2E206630AA8E4177FDB9E820
                1193E41C89EC0404644A5F01E4D3E1916D80809F4E424A1455D4A3522483A6B9
                1375321572CBA5A8113F445FC7593C522FA58D2DA098E5407D184648C4203A13
                2C62A89F2CB288022200D57CF815CB20AF3D867C4E3938B7D220BD7B1972A108
                5D9D22F469A9239A25C08315807215C5901889F8555F422F4C0E16D1D79E89F7
                37EE00AAC994D0AE648B01C5EB40CB0A8C352D46D3ED586AC15EF8DAB640C73B
                82AEB2CD402B256DA6B752F526F952158D64D73118567E8176C1E960119D3039
                7E58FED963917AB65DAFD20E17C059B9126D05D1F06B3F01F46F016D6F001D6B
                D12B894247E1360C49A90AED6B244290518C88814F118D56FEA96091D69AD371
                C30DDB013E99E239D4B259E8295A0B033716632DF42CA9A9322555A6A40B4D2D
                84260283AA2DA00714AE0A6A95723E89509B8524228F82B6EA64F0746905C9FB
                7D5212A1330954BD0853FE46F40AC956D30E1B68342594803D2BE9C2C75F097D
                E5B331A65A8BEECA48F494ACC7B8287C623A87649178587922264844C34DDCE9
                977F8AE19297612ADE824131ED5E329D825E20CC22B0092683E558D09B289D0D
                B76833BA8B36D13D9B81E1C6CFA12E3DFACF8DCFCACA6232B37323326E5CDEA4
                C98F725A4ADE87AF6639C67934EFDC6918E54DC7186F1AD961416079767D942E
                F0A34A0683356B602EDA006D61744FEA8DB48D99D9B723D8FCACC834424C7A66
                5ECACDD4AB1C4EE6110D2F7D8F8E9376C8CC493F6CE5A41FB294A527D8CBD28F
                7882916067D727FCD20E9A79195FE94A3313353753AF956664E75E67F3B2F927
                CAC9CACA0CCBCBBE187E35B77DCE77395898988388DF72B0EA640ED69CC8C1EA
                B33943EB7ECFB1BE37152CCFAEB37EAC3F1BF73DC55FCB55CFCDCDBC14CEE69D
                68D793BE3D3F80F91B3CF21F2554C80C430000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              Visible = False
              OnClick = btnMensagem1Click
            end
          end
          object Panel4: TPanel
            Left = 1
            Top = 46
            Width = 1087
            Height = 219
            Align = alClient
            BevelInner = bvLowered
            Color = clWhite
            TabOrder = 1
            object dbOBS: TDBMemo
              Left = 2
              Top = 2
              Width = 1083
              Height = 119
              Align = alTop
              Color = clBtnFace
              DataField = 'HISTORICO'
              DataSource = dmOrcamento.dtsOrcamento
              Enabled = False
              ReadOnly = True
              TabOrder = 0
            end
            object dbObservacoes: TDBMemo
              Left = 2
              Top = 166
              Width = 1083
              Height = 51
              Align = alClient
              Color = clWhite
              DataField = 'OBS'
              DataSource = dmOrcamento.dtsOrcamento
              MaxLength = 60
              TabOrder = 1
            end
            object Panel7: TPanel
              Left = 2
              Top = 121
              Width = 1083
              Height = 45
              Align = alTop
              TabOrder = 2
              object Label37: TLabel
                Left = 60
                Top = 16
                Width = 94
                Height = 16
                Caption = 'Observa'#231#245'es'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentFont = False
                Transparent = True
                Visible = False
              end
              object btnMensagem3: TJvXPButton
                Left = 2
                Top = 5
                Width = 33
                Height = 33
                CustomHint = dmPrincipal.BalloonHint1
                TabOrder = 0
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
                  000000190806000000C4E985630000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
                  72650041646F62652046697265776F726B734FB31F4E0000056F49444154484B
                  B5546B4C936714FED039D1CDCBBC0C754E9D738966CBCC327FB82C2E71FA6366
                  CE096CA0D3808B732A46C7B65F1B2ED9BCE06DD12C6E4611E5AE8272A7D802A5
                  94425B5A5A5A6DB9140A6D6969E98D52A094023E3B1F4687B44BF663FE78F27D
                  E779CF39CF7BCE7BDE9701F0DC1192FCBF11920C05FF08A685E2FF0B429253E1
                  723956BBFBBC356E7BD7695B4DD237A68CB075A1FCFE0D21C9A9703A1DE70383
                  6EF8BD6EF4BB8C70B6173A2CC2A403A17C4321243919FA92A80F07DD165B4573
                  3F54C67E20308CB1611F3C0E135C4E47A9CBDDB795FC664E8D9B8C90E413D878
                  915FFBCCC51EB5AE07F38E5563CD290D8E97DBA1307811F079313ED48781FE3E
                  D8ED76614141F18650395884242F2D63C23DCD492903E63BF0B87AD166ECC5AE
                  8B5CCCDC770BCC9E122CF949816FF37A50D1E24120308236ED43EC8B8BA9DCCF
                  3021872388E8C858F1CEA0E5CF7AA7FA0A5A6E27C1DCE3404B5B2BBC2E2B1EB4
                  1B7034A51A1187EE80D99D8FB93F88B13BD78D4B698548888F82AC646FF1D09D
                  992BA7E67CC630F1B6C60D5A6F3A8C8264541F5C8A56411E8C3637F822090AB9
                  7C74E9DBE94CBCD01B4C38774F8CB77FBC4B6205589C5084C3C7FF80807B0DA3
                  B6BF0CFAE24D5193F33EFDB1577DBCC36BCE803A2B019C5D3350FBEB56182D76
                  B4E83A5029AC03872F448352057BAF0D036E07C6065C70F45A917A5F8E0F7E29
                  83403F047DD9152852E2E0355F87EDFE47EC403C2BD2DF7C7E7FA03901B589B3
                  5010BB088DA529D0997AC11388D0A068825CA90697FECBAB6BD1D96580D96C86
                  D562C188D7091F8DB6ABCF87AA9FB74399C460BCED205CEAB3B1412236D9C5B8
                  71D53604B80C5497DF85426584A449078148848A9ABA0988A472C8944D30180C
                  E8B19861341A0846583D80AEBE0C1DA92F010D0CC6D491308B2F3C6DD953118B
                  F4427C401909D492D9340FCEA603A812CA71EFBE0C150221446229AA456214F1
                  F813D569B45A12E846876108D64E3EFCCAF5807A2E206630AA8E4177FDB9E820
                  1193E41C89EC0404644A5F01E4D3E1916D80809F4E424A1455D4A3522483A6B9
                  1375321572CBA5A8113F445FC7593C522FA58D2DA098E5407D184648C4203A13
                  2C62A89F2CB288022200D57CF815CB20AF3D867C4E3938B7D220BD7B1972A108
                  5D9D22F469A9239A25C08315807215C5901889F8555F422F4C0E16D1D79E89F7
                  37EE00AAC994D0AE648B01C5EB40CB0A8C352D46D3ED586AC15EF8DAB640C73B
                  82AEB2CD402B256DA6B752F526F952158D64D73118567E8176C1E960119D3039
                  7E58FED963917AB65DAFD20E17C059B9126D05D1F06B3F01F46F016D6F001D6B
                  D12B894247E1360C49A90AED6B244290518C88814F118D56FEA96091D69AD371
                  C30DDB013E99E239D4B259E8295A0B033716632DF42CA9A9322555A6A40B4D2D
                  84260283AA2DA00714AE0A6A95723E89509B8524228F82B6EA64F0746905C9FB
                  7D5212A1330954BD0853FE46F40AC956D30E1B68342594803D2BE9C2C75F097D
                  E5B331A65A8BEECA48F494ACC7B8287C623A87649178587922264844C34DDCE9
                  977F8AE19297612ADE824131ED5E329D825E20CC22B0092683E558D09B289D0D
                  B76833BA8B36D13D9B81E1C6CFA12E3DFACF8DCFCACA6232B37323326E5CDEA4
                  C98F725A4ADE87AF6639C67934EFDC6918E54DC7186F1AD961416079767D942E
                  F0A34A0683356B602EDA006D61744FEA8DB48D99D9B723D8FCACC834424C7A66
                  5ECACDD4AB1C4EE6110D2F7D8F8E9376C8CC493F6CE5A41FB294A527D8CBD28F
                  7882916067D727FCD20E9A79195FE94A3313353753AF956664E75E67F3B2F927
                  CAC9CACA0CCBCBBE187E35B77DCE77395898988388DF72B0EA640ED69CC8C1EA
                  B33943EB7ECFB1BE37152CCFAEB37EAC3F1BF73DC55FCB55CFCDCDBC14CEE69D
                  68D793BE3D3F80F91B3CF21F2554C80C430000000049454E44AE426082}
                ParentShowHint = False
                ShowHint = True
                OnClick = btnMensagem3Click
              end
            end
          end
        end
      end
      object tsPintura: TTabSheet
        Caption = 'Pintura'
        ImageIndex = 3
        object cxDBRadioGroup3: TcxDBRadioGroup
          Left = 670
          Top = 7
          Caption = 'Base Soleira (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'BASESOLEIRA'
          DataBinding.DataSource = dmOrcamento.dtsOrcamento
          Properties.ClearKey = 16449
          Properties.Items = <
            item
              Caption = 'PRETO W 70730'
              Value = 'PRETO W 70730'
            end
            item
              Caption = 'RAL 7032'
              Value = 'RAL 7032'
            end
            item
              Caption = 'MUNSELL N6,5'
              Value = 'MUNSELL N6,5'
            end
            item
              Caption = 'RAL 7035'
              Value = 'RAL 7035'
            end
            item
              Caption = 'ESPECIAL'
              Value = 'ESPECIAL'
            end>
          TabOrder = 7
          Height = 190
          Width = 315
        end
        object cxDBRadioGroup2: TcxDBRadioGroup
          Left = 342
          Top = 7
          Caption = 'Placa de Montagem (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'PLACAMONTAGEM'
          DataBinding.DataSource = dmOrcamento.dtsOrcamento
          Properties.ClearKey = 16449
          Properties.Items = <
            item
              Caption = 'LARANJA MUNSELL 2,5 YR 6/14'
              Value = 'LARANJA MUNSELL 2,5 YR 6/14'
            end
            item
              Caption = 'RAL 7032'
              Value = 'RAL 7032'
            end
            item
              Caption = 'MUNSELL N6,5'
              Value = 'MUNSELL N6,5'
            end
            item
              Caption = 'RAL 7035'
              Value = 'RAL 7035'
            end
            item
              Caption = 'ESPECIAL'
              Value = 'ESPECIAL'
            end>
          TabOrder = 5
          Height = 190
          Width = 312
          object DBEdit4: TDBEdit
            Left = 85
            Top = 132
            Width = 217
            Height = 21
            TabOrder = 0
          end
        end
        object cxDBRadioGroup1: TcxDBRadioGroup
          Left = 3
          Top = 7
          Caption = 'Pintura Externa e Interna (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'PINTURAEXTINT'
          DataBinding.DataSource = dmOrcamento.dtsOrcamento
          Properties.ClearKey = 16449
          Properties.Items = <
            item
              Value = '  '
            end
            item
              Caption = 'RAL 7032'
              Value = 'RAL 7032'
            end
            item
              Caption = 'MUNSELL N6,5'
              Value = 'MUNSELL N6,5'
            end
            item
              Caption = 'RAL 7035'
              Value = 'RAL 7035'
            end
            item
              Caption = 'ESPECIAL'
              Value = 'ESPECIAL'
            end
            item
              Value = '   '
            end>
          TabOrder = 6
          Height = 190
          Width = 323
        end
        object DBEdit6: TDBEdit
          Left = 94
          Top = 139
          Width = 210
          Height = 21
          DataField = 'ESPECIALPINTURAEXTINT'
          DataSource = dmOrcamento.dtsOrcamento
          TabOrder = 0
        end
        object DBEdit8: TDBEdit
          Left = 753
          Top = 167
          Width = 210
          Height = 21
          DataField = 'ESPECIALBASESOLEIRA'
          DataSource = dmOrcamento.dtsOrcamento
          TabOrder = 1
        end
        object pnloculta: TPanel
          Left = 12
          Top = 166
          Width = 304
          Height = 25
          BevelOuter = bvNone
          ParentBackground = False
          TabOrder = 2
          object DBEdit3: TDBEdit
            Left = 82
            Top = 0
            Width = 210
            Height = 21
            DataField = 'ESPECIALPINTURAEXTINT2'
            DataSource = dmOrcamento.dtsOrcamento
            TabOrder = 0
          end
        end
        object pnloculta2: TPanel
          Left = 12
          Top = 32
          Width = 304
          Height = 25
          BevelOuter = bvNone
          ParentBackground = False
          TabOrder = 3
          object cxDBCheckBox1: TcxDBCheckBox
            Left = 0
            Top = 4
            Caption = 'FUNDO PRIMER POLITHERM 25 N6,5'
            DataBinding.DataField = 'FUNDOPRIMER'
            DataBinding.DataSource = dmOrcamento.dtsOrcamento
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 0
            Transparent = True
          end
        end
        object DBEdit7: TDBEdit
          Left = 425
          Top = 167
          Width = 210
          Height = 21
          DataField = 'ESPECIALPLACAMONTAGEM'
          DataSource = dmOrcamento.dtsOrcamento
          TabOrder = 4
        end
        object cxGroupBox1: TcxGroupBox
          Left = 3
          Top = 206
          Caption = 'Camada M'#233'dia de Pintura'
          TabOrder = 8
          Height = 137
          Width = 323
          object dbradioAbrigado: TcxDBRadioGroup
            Left = 226
            Top = 21
            Caption = 'Espessura (Ctrl + A para desmarcar)'
            DataBinding.DataField = 'CAMADAMEDIAABRIGADO'
            DataBinding.DataSource = dmOrcamento.dtsOrcamento
            Properties.ClearKey = 16449
            Properties.Items = <
              item
                Caption = '70 '#181'm'
                Value = '70 '#181'm'
              end
              item
                Caption = '80 '#181'm'
                Value = '80 '#181'm'
              end
              item
                Caption = '120 '#181'm'
                Value = '120 '#181'm'
              end>
            TabOrder = 1
            Visible = False
            Height = 102
            Width = 87
          end
          object dbradioTempo: TcxDBRadioGroup
            Left = 226
            Top = 21
            Caption = 'Espessura (Ctrl + A para desmarcar)'
            DataBinding.DataField = 'CAMADAMEDIATEMPO'
            DataBinding.DataSource = dmOrcamento.dtsOrcamento
            Properties.ClearKey = 16449
            Properties.Items = <
              item
                Caption = '120 '#181'm'
                Value = '120 '#181'm'
              end
              item
                Caption = '140 '#181'm'
                Value = '140 '#181'm'
              end>
            TabOrder = 2
            Visible = False
            Height = 102
            Width = 87
          end
          object dbradioTipo: TcxDBRadioGroup
            Left = 136
            Top = 21
            Caption = 'Instala'#231#227'o (Ctrl + A para desmarcar)'
            DataBinding.DataField = 'CAMADAMEDIA'
            DataBinding.DataSource = dmOrcamento.dtsOrcamento
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = 'Abrigado'
                Value = 'A'
              end
              item
                Caption = 'Ao Tempo'
                Value = 'T'
              end>
            Properties.OnChange = dbradioTipoPropertiesChange
            TabOrder = 0
            Height = 102
            Width = 84
          end
          object cxGroupBox3: TcxGroupBox
            Left = 8
            Top = 21
            Caption = 'Camada Encontrada (Ctrl + A para desmarcar)'
            TabOrder = 3
            Height = 102
            Width = 122
            object dbcamadaencontrada1: TDBEdit
              Left = 16
              Top = 27
              Width = 90
              Height = 21
              DataField = 'CAMADAENCONTRADA1'
              DataSource = dmOrcamento.dtsOrcamento
              TabOrder = 0
            end
            object dbcamadaencontrada2: TDBEdit
              Left = 16
              Top = 62
              Width = 90
              Height = 21
              DataField = 'CAMADAENCONTRADA2'
              DataSource = dmOrcamento.dtsOrcamento
              TabOrder = 1
            end
          end
        end
        object cxDBRadioGroup5: TcxDBRadioGroup
          Left = 670
          Top = 203
          Caption = 'Forma Construtiva / Execu'#231#227'o (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'FORMACONSTRUTIVA'
          DataBinding.DataSource = dmOrcamento.dtsOrcamento
          Properties.ClearKey = 16449
          Properties.Columns = 2
          Properties.ImmediatePost = True
          Properties.Items = <
            item
              Caption = '1 Fixa'
              Value = '1 Fixa'
            end
            item
              Caption = '2B Fixa'
              Value = '2B Fixa'
            end
            item
              Caption = '3A Fixa'
              Value = '3A Fixa'
            end
            item
              Caption = '3B Fixa'
              Value = '3B Fixa'
            end
            item
              Caption = '4A Fixa'
              Value = '4A Fixa'
            end
            item
              Caption = '4B Extra'#237'vel'
              Value = '4B Extra'#237'vel'
            end
            item
              Caption = '4B Fixa / Extra'#237'vel'
              Value = '4B Fixa / Extra'#237'vel'
            end>
          TabOrder = 9
          Height = 137
          Width = 315
        end
        object cxDBRadioGroup4: TcxDBRadioGroup
          Left = 342
          Top = 203
          Caption = 'Grau de Prote'#231#227'o (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'GRAUPROTECAO'
          DataBinding.DataSource = dmOrcamento.dtsOrcamento
          Properties.ClearKey = 16449
          Properties.ImmediatePost = True
          Properties.Items = <
            item
              Caption = 'IP 42'
              Value = 'IP 42'
            end
            item
              Caption = 'IP 44'
              Value = 'IP 44'
            end
            item
              Caption = 'IP 54'
              Value = 'IP 54'
            end
            item
              Caption = 'IP 66'
              Value = 'IP 66'
            end>
          TabOrder = 10
          Height = 137
          Width = 312
        end
      end
    end
    object pgMOV: TPageControl
      Left = 0
      Top = 304
      Width = 1097
      Height = 362
      ActivePage = tsProdutos
      Align = alBottom
      TabOrder = 1
      TabStop = False
      object tsProdutos: TTabSheet
        Caption = 'Itens'
        object JvNetscapeSplitter2: TJvNetscapeSplitter
          Left = 912
          Top = 45
          Width = 9
          Height = 289
          Align = alRight
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
          ExplicitLeft = 929
          ExplicitHeight = 169
        end
        object pSpBotoes: TPanel
          Left = 0
          Top = 0
          Width = 1089
          Height = 45
          Align = alTop
          TabOrder = 0
          object btEditarItem: TJvXPButton
            Left = 39
            Top = 9
            Width = 28
            Height = 28
            Hint = 'CRMi|Editar Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 0
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF4000000206348524D00007A25000080830000F9
              FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
              7300000B0C00000B0C013F4022C8000001A0494441545847C5D2B16A5A511CC7
              F194746F87DEBAA8E8031807A7BC426E8B8383431C2C38483088AFD03181AC3E
              400D66CBAB94DBFB14DAA943B859FCE77BC2B920F2D35C359C0A1FBC7EE5F03B
              822766F65FC918928C21C918928C21C918928CC79A4C269FF0417DB749C66330
              1C21C1B4C825643CD4783CFE82DF306F8A9D9790F150A3D1E8122BD89A29B65E
              42C67D0D87C30863FF7C8D156CCD8FCD3339198B1A0C069F112181E1C6F72BAC
              7C9BE174F36C4EC6A2FAFD7E84047F7107C3EB2578BFC22F6C1D77642CA2D7EB
              4548B044136D9877ABCE2832BEA5DBED4648B0441317C860DE0376FEF29C8CBB
              743A9D087FB0441331329837C747755691719B76BBFD15299668224606F3E628
              3CEEC8A8C4715C428A05CEE05E19CC9B63AF7147C64DAD56AB84140B34102383
              7973EC3DEEC8B8AE5EAF9790628106BE218379F728F4875364CCD56AB553A478
              4203DFF10CF3EE71F0B82363AE5AAD9EC3F0841B3CFBCFCE0C478D3B32E62A95
              CA4F9830C3D1E38E8C3946D405DE6DDC91715DB95CFEE73D6280771B77640C49
              C690640C49C690640C49C690640CC74E5E00167D0673DB624922000000004945
              4E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btEditarItemClick
          end
          object btExcluirItem: TJvXPButton
            Left = 70
            Top = 9
            Width = 28
            Height = 28
            Hint = 'CRMi|Excluir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 1
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
              67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
              01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
              A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
              40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
              BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
              A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
              1AB30000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btExcluirItemClick
          end
          object btInserirItem: TJvXPButton
            Left = 8
            Top = 9
            Width = 28
            Height = 28
            Hint = 'CRMi|Inserir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 2
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
              8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
              314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
              0049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btInserirItemClick
          end
          object Panel8: TPanel
            Left = 105
            Top = 9
            Width = 116
            Height = 28
            ParentColor = True
            TabOrder = 3
            object JvLabel1: TJvLabel
              Left = 1
              Top = 1
              Width = 13
              Height = 26
              Align = alLeft
              Caption = 'GRID'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -8
              Font.Name = 'Verdana'
              Font.Style = [fsBold, fsUnderline]
              ParentFont = False
              Transparent = True
              Angle = 90
              HotTrackFont.Charset = ANSI_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -8
              HotTrackFont.Name = 'Verdana'
              HotTrackFont.Style = []
              ExplicitHeight = 24
            end
            object btnSalvarGridItem: TJvXPButton
              Tag = 1
              Left = 42
              Top = 3
              Width = 20
              Hint = 'CRMi|Salvar configura'#231#227'o atual do grid|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 0
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
                206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
                980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
                014649444154384FD5D3BD4AC3500086E1DE41EC62965E80603B7414A786166D
                9A16743093E0E4EC24E8A0A0223AB54108E2208837D082166909A1050B36C125
                1EF24312A283823790F13327A06049A8E8E4F066FACEC321703200FE54FC999B
                DFDF8C42188653A33BBA9F0420D494C40393D11DDDA702AAAAA6F623605AFFE0
                06D34A051616AFB1BED1C1D1F1084D49434BD2D16CE93839D5A21E209D699065
                3D1D585E5251A9DC41107A1045056B621F8D4617D5EA0D565695E8601F1C770B
                9E5793019E1FA2546AC3F7DFE1796F204F1E8861C236091CCBC4FD700C96DD43
                B178990E705C1BAEFB0A7676278E1804CFBE85C0A3C0080CB3857C5E4E066A11
                502E7760DB2F5F8063D91160C3B50D0C9401B2D96D140AE7C940BD3E8EFE4137
                BEFA2710042E7CC784491EA1F414303314B84804E2C7443B3CB84A2D97DB8D37
                74FF0DF87DC87C009109E1A4CC0C074A0000000049454E44AE426082}
              Layout = blGlyphTop
              ParentShowHint = False
              ShowHint = True
              OnClick = btnSalvarGridItemClick
            end
            object btnCarregarGridItem: TJvXPButton
              Tag = 1
              Left = 66
              Top = 3
              Width = 20
              Hint = 'CRMi|Carregar configura'#231#227'o salva do grid|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 1
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
                206348524D0000870F00008C0F0000FD520000814000007D790000E98B00003C
                E5000019CC733C857700000A396943435050686F746F73686F70204943432070
                726F66696C65000048C79D96775454D71687CFBD777AA1CD30025286DEBBC000
                D27B935E456198196028030E3334B121A2021145449A224850C480D150245644
                B1101454B007240828311845542C6F46D68BAEACBCF7F2F2FBE3AC6FEDB3F7B9
                FBECBDCF5A170092A72F9797064B0190CA13F0833C9CE911915174EC0080011E
                608029004C5646BA5FB07B0810C9CBCD859E2172025F0401F07A58BC0270D3D0
                33804E07FF9FA459E97C81E89800119BB339192C11178838254B902EB6CF8A98
                1A972C66182566BE284111CB893961910D3EFB2CB2A398D9A93CB688C539A7B3
                53D962EE15F1B64C2147C488AF880B33B99C2C11DF12B1468A30952BE237E2D8
                540E33030014496C1770588922361131891F12E422E2E500E048095F71DC572C
                E0640BC49772494BCFE173131205741D962EDDD4DA9A41F7E464A5700402C300
                262B99C967D35DD252D399BC1C0016EFFC5932E2DAD24545B634B5B6B4343433
                32FDAA50FF75F36F4ADCDB457A19F8B96710ADFF8BEDAFFCD21A0060CC896AB3
                F38B2DAE0A80CE2D00C8DDFB62D3380080A4A86F1DD7BFBA0F4D3C2F890241BA
                8DB1715656961197C3321217F40FFD4F87BFA1AFBE67243EEE8FF2D05D39F14C
                618A802EAE1B2B2D254DC8A767A433591CBAE19F87F81F07FE751E06419C780E
                9FC313458489A68CCB4B10B59BC7E60AB8693C3A97F79F9AF80FC3FEA4C5B916
                89D2F81150638C80D4752A407EED07280A1120D1FBC55DFFA36FBEF830207E79
                E12A938B73FFEF37FD67C1A5E225839BF039CE252884CE12F23317F7C4CF12A0
                010148022A9007CA401DE800436006AC802D70046EC01BF88310100956031648
                04A9800FB2401ED8040A4131D809F6806A50071A41336805C741273805CE834B
                E01AB8016E83FB60144C80676016BC060B10046121324481E421154813D287CC
                2006640FB941BE50101409C54209100F124279D066A8182A83AAA17AA819FA1E
                3A099D87AE4083D05D680C9A867E87DEC1084C82A9B012AC051BC30CD809F681
                43E0557002BC06CE850BE01D7025DC001F853BE0F3F035F8363C0A3F83E71080
                10111AA28A18220CC405F147A29078848FAC478A900AA4016945BA913EE42632
                8ACC206F51181405454719A26C519EA850140BB506B51E5582AA461D4675A07A
                51375163A859D4473419AD88D647DBA0BDD011E8047416BA105D816E42B7A32F
                A26FA327D0AF31180C0DA38DB1C2786222314998B59812CC3E4C1BE61C661033
                8E99C362B1F2587DAC1DD61FCBC40AB085D82AEC51EC59EC107602FB0647C4A9
                E0CC70EEB8281C0F978FABC01DC19DC10DE126710B7829BC26DE06EF8F67E373
                F0A5F8467C37FE3A7E02BF4090266813EC08218424C2264225A1957091F080F0
                924824AA11AD8981442E7123B192788C789938467C4B9221E9915C48D1242169
                07E910E91CE92EE925994CD6223B92A3C802F20E7233F902F911F98D0445C248
                C24B822DB141A246A2436248E2B9245E5253D24972B564AE6485E409C9EB9233
                5278292D291729A6D47AA91AA99352235273D2146953697FE954E912E923D257
                A4A764B0325A326E326C99029983321764C62908459DE242615136531A291729
                13540C559BEA454DA21653BFA30E506765656497C986C966CBD6C89E961DA521
                342D9A172D85564A3B4E1BA6BD5BA2B4C4690967C9F625AD4B8696CCCB2D9573
                94E3C815C9B5C9DD967B274F9777934F96DF25DF29FF5001A5A0A710A890A5B0
                5FE1A2C2CC52EA52DBA5ACA5454B8F2FBDA7082BEA290629AE553CA8D8AF38A7
                A4ACE4A194AE54A57441694699A6ECA89CA45CAE7C46795A85A262AFC2552957
                39ABF2942E4B77A2A7D02BE9BDF4595545554F55A16ABDEA80EA829AB65AA85A
                BE5A9BDA4375823A433D5EBD5CBD477D564345C34F234FA345E39E265E93A199
                A8B957B34F735E4B5B2B5C6BAB56A7D694B69CB69776AE768BF6031DB28E83CE
                1A9D069D5BBA185D866EB2EE3EDD1B7AB09E855EA25E8DDE757D58DF529FABBF
                4F7FD0006D606DC0336830183124193A19661AB6188E19D18C7C8DF28D3A8D9E
                1B6B184719EF32EE33FE6862619262D26872DF54C6D4DB34DFB4DBF477333D33
                96598DD92D73B2B9BBF906F32EF317CBF4977196ED5F76C78262E167B1D5A2C7
                E283A59525DFB2D572DA4AC32AD6AAD66A84416504304A1897ADD1D6CED61BAC
                4F59BFB5B1B411D81CB7F9CDD6D036D9F688EDD472EDE59CE58DCBC7EDD4EC98
                76F576A3F674FB58FB03F6A30EAA0E4C870687C78EEA8E6CC726C749275DA724
                A7A34ECF9D4D9CF9CEEDCEF32E362EEB5CCEB922AE1EAE45AE036E326EA16ED5
                6E8FDCD5DC13DC5BDC673D2C3CD67A9CF3447BFA78EEF21CF152F26279357BCD
                7A5B79AFF3EEF521F904FB54FB3CF6D5F3E5FB76FBC17EDE7EBBFD1EACD05CC1
                5BD1E90FFCBDFC77FB3F0CD00E5813F06320263020B026F0499069505E505F30
                253826F848F0EB10E790D290FBA13AA1C2D09E30C9B0E8B0E6B0F970D7F0B2F0
                D108E3887511D7221522B9915D51D8A8B0A8A6A8B9956E2BF7AC9C88B6882E8C
                1E5EA5BD2A7BD595D50AAB53569F8E918C61C69C8845C786C71E897DCFF46736
                30E7E2BCE26AE366592EACBDAC676C4776397B9A63C729E34CC6DBC597C54F25
                D825EC4E984E7448AC489CE1BA70ABB92F923C93EA92E693FD930F257F4A094F
                694BC5A5C6A69EE4C9F09279BD69CA69D96983E9FAE985E9A36B6CD6EC5933CB
                F7E137654019AB32BA0454D1CF54BF5047B8453896699F5993F9262B2CEB44B6
                74362FBB3F472F677BCE64AE7BEEB76B516B596B7BF254F336E58DAD735A57BF
                1E5A1FB7BE6783FA86820D131B3D361EDE44D894BCE9A77C93FCB2FC579BC337
                771728156C2C18DFE2B1A5A550A2905F38B2D5766BDD36D436EEB681EDE6DBAB
                B67F2C62175D2D3629AE287E5FC22AB9FA8DE93795DF7CDA11BF63A0D4B274FF
                4ECC4EDECEE15D0EBB0E974997E5968DEFF6DBDD514E2F2F2A7FB52766CF958A
                6515757B097B857B472B7D2BBBAA34AA7656BDAF4EACBE5DE35CD356AB58BBBD
                767E1F7BDFD07EC7FDAD754A75C575EF0E700FDCA9F7A8EF68D06AA838883998
                79F049635863DFB78C6F9B9B149A8A9B3E1CE21D1A3D1C74B8B7D9AAB9F988E2
                91D216B845D8327D34FAE88DEF5CBFEB6A356CAD6FA3B5151F03C784C79E7E1F
                FBFDF0719FE33D2718275A7FD0FCA1B69DD25ED40175E474CC7626768E764576
                0D9EF43ED9D36DDBDDFEA3D18F874EA99EAA392D7BBAF40CE14CC1994F6773CF
                CE9D4B3F37733EE1FC784F4CCFFD0B11176EF506F60E5CF4B978F992FBA50B7D
                4E7D672FDB5D3E75C5E6CAC9AB8CAB9DD72CAF75F45BF4B7FF64F153FB80E540
                C775ABEB5D37AC6F740F2E1F3C33E43074FEA6EBCD4BB7BC6E5DBBBDE2F6E070
                E8F09D91E891D13BEC3B537753EEBEB897796FE1FEC607E807450FA51E563C52
                7CD4F0B3EECF6DA396A3A7C75CC7FA1F073FBE3FCE1A7FF64BC62FEF270A9E90
                9F544CAA4C364F994D9D9A769FBEF174E5D38967E9CF16660A7F95FEB5F6B9CE
                F31F7E73FCAD7F366276E205FFC5A7DF4B5ECABF3CF46AD9AB9EB980B947AF53
                5F2FCC17BD917F73F82DE36DDFBBF077930B59EFB1EF2B3FE87EE8FEE8F3F1C1
                A7D44F9FFE050398F3FCBAC4E8D3000000097048597300000B0C00000B0C013F
                4022C80000033849444154384F6D536D48935118BD6E4E0DB512BFF663EEB56C
                B1C01146D2875156DB344932715196389A1194F6432BA9480822DB8CB2420C31
                FBA153D264662962C9DCE88348D2B2306395335474EAC40D5D3A76BAEFCD3EA0
                0E9C97E7E53ECF39CF7DEEBDC42FE5F1125B899FCA44FC92EBE5C29DB5864095
                B137485DEF0848AE99142596F58728CE5444C87509E2B88324864B2752691AE3
                6F01A27A28A40265E2BCE7AEE4AB36E4378C43FF641A97DA1C48BF69C38A435D
                106C2CFF1E199753CD49F704FF1148E58B5B85FE7BDB9B934ABFA0F68D07AE05
                3038DC5E8CCF7A59EC9CF7E184711442E50344ACCEB6C44AD4213F05D4AC7D43
                52E9105E8FF85872EB870568EBA6905C360CC58541C88BDF23BFCECED6EA7A5C
                105011319751C7C5A41242769B64E263AFE68DD49987F1AD0FB90D7350DE9A40
                63AF1B959669846A7BE0976145C2B93E9653649A803041EFE324AA242250355F
                DBA1FF8C05DAE9E301EA7C7F0E9A7B4EDCE876B1641EDA1A3B04FBAD203B3B70
                A062107C9F2BB3BB10C5653612D19E9677A71AC759A2CE3805D5ED09EAE064FF
                7F4351DCC704020E58E059F421B37208416B4EDA48405ACB64B9799A0D6C4BA9
                1D9AAAB1A5927F21D6BD00D9DD89975F5C307439E11F7F61920895F7A70C4F1C
                189D59C4DAE28FC8ADF9865B66070C1D13B8DC36869296119C6D1C4671931D9B
                4ADEB22EAC9F6671BD9B17B838450449550359159F9983EC743F0AEA4758FC3F
                64577E8228AB1BB3F35E64DF1D46E0DA82AF2460A3BE32EC48371B229FB0EFFA
                0073FA1FF9353E874794D682704EF38884269C5F4F36572D16368DB20559610F
                C8B676BAD70E1065E74FEEA2F1D63644E7BD80DBE3C5D5A74E0812CBC149D4A9
                244C5148421545D502750B9AFADCF0D233E29D96D156899A165306669AA1BCF2
                1E2E5ADC65F34094DE4E8F30AB9D8B4921247CDD711225CF0B5EBE2EDFE29F62
                C2B9870E78A8889B7E9ED1615907673133E7057FA14B3BA711488BC3E2B4FDB1
                125534BBCA91F2A3943A225E7328247A95A6D67F83DE1779C40CCD1D3B3BAA6B
                E6191CA603131FB54248DBA6CE8F7E152F09E818A36539EC99D2EBB93D529AD9
                10243B39288ABFE810294A26E9B46D746026BAE7344E92F2FB294BA569E40748
                445ACE93F4C1220000000049454E44AE426082}
              Layout = blGlyphTop
              ParentShowHint = False
              ShowHint = True
              OnClick = btnCarregarGridItemClick
            end
            object btnGridPadraoItem: TJvXPButton
              Tag = 1
              Left = 90
              Top = 3
              Width = 20
              Hint = 'CRMi|Carregar configura'#231#227'o padr'#227'o do grid|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 2
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
                206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
                980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
                023C49444154384F6D93E14B1A611CC7FD13FC13F6B61791BD880A842446311A
                380846395F88364BD791EC86A5E1A64E0A9CB06A5039186DAC318C8D2C74494C
                84231848DC21DBD81CB281C2608A182A080A7EF73CA79E5EF5851FC7DDF37C3E
                BFDF03F72800287A3334A457AAD5F3879393CE045D23EF20552275A3BD459E5E
                410B360B4EC717783CBF118F032BCBFFC0305FA944D3DE26CF25C19E6BF50C81
                404E12783DC0C2BC00B57A894EE16E6FEDA623A0B0DD1EC5EE6E5E126C6EFE05
                CB66313B13C5F0B0098383D374128194528468DAE7DC73B962D8DFBF900996ED
                3F61349C6264C444402DB45A23FAFBA7A8E40F299524D0E9FC08876B5704566B
                02A3A32D98E7BFA1D96CC2EBDD405FDF4D2AA147D2888281016D8961DEC904AE
                D5EF049E93C18D4603E57299343B814A758BACE9200A9EFAD630363683890916
                7EFF0FACAFFFC2F8387B05AE542AC8E7F3C866B3482438C2DC162441A9740187
                E39968D56816C5313B702E57C0CB5731385CAFC19DF148A7D348A552B8A7D777
                27E8241C3E85CFB7459E31A93385A7EEB8C53A8E70229C4C26AF17F486C2D56A
                153BC1A824F870F85984398E930B789E6F51EDD0EE142E140A78B17D2409DE87
                3E89709CFC659280E689DB83F3F3AE84762F168BE4FC396C6C7D94046FDE1EE1
                2416433018940B68A8E438121105F57A5D8433990C02CF0FA09D7E8CBBB32B60
                1F3971DF6C168CA63983C16854CA043454120A1DA056AB411004327208F4DB22
                C30816EB03DB82C522BF9597053414E894ED216B5BB2D9AEBFCA0A85E23FF3A9
                43CDCF71BE430000000049454E44AE426082}
              Layout = blGlyphTop
              ParentShowHint = False
              ShowHint = True
              OnClick = btnGridPadraoItemClick
            end
            object btnColunasItem: TJvXPButton
              Tag = 1
              Left = 18
              Top = 3
              Width = 20
              Height = 22
              Hint = 'CRMi|Configurar Colunas|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 3
              Glyph.Data = {
                07544269746D617036050000424D360500000000000036040000280000001000
                0000100000000100080000000000000100000000000000000000000100000001
                0000000000000101010002020200030303000404040005050500060606000707
                070008080800090909000A0A0A000B0B0B000C0C0C000D0D0D000E0E0E000F0F
                0F00101010001111110012121200131313001414140015151500161616001717
                17001E181600251916002C1A1500371B1300411C110045200F0048230C004826
                0A0048280900472B0700462D0600442E05003E32040037350300323702002D3A
                0200283B0100233E01001E3F01001B4906001A500A001A560D0017580E001758
                0E0017580E0019560D0017500900144A05001942010020400100313B00003D37
                000052300000622A00006F270000772500007D23000081210000832400008626
                00008B290000932F00009C350000A73C0000AC3F0000B0420000AF410000AF41
                0000AF410000AF410000AF410000AF410000B0420000B1430000B3440000B646
                0000B8480000BA490000BB4A0000BC4B0000BC4B0000BC4B0000BC4B0000BC4B
                0000BC4B0000BC4A0100BB4A0200BB490300BA470500B9460700B9430C00B841
                1100B73F1600B63C1D00B43A2600B2373100AF353E00AB364A00A63857009F3E
                600097456A008E4F6D00845A700078636D006C6C6C006D6D6D006E6E6E006F6F
                6F00707070007171710072727200737373007474740075757500767676007777
                770078787800797979007A7A7A007B7B7B007C7C7C007D7D7D007E7E7E007F7F
                7F00808080008181810082828200838383008484840085858500868686008787
                870088888800898989008A8A8A008B8B8B008C8C8C008D8D8D008E8E8E008F8F
                8F00909090009191910092929200939393009494940095959500969696009797
                970098989800999999009A9A9A009B9B9B009C9C9C009D9D9D009E9E9E009F9F
                9F00A0A0A000A1A1A100A2A2A200A3A3A300A4A4A400A5A5A500A6A6A600A7A7
                A700A8A8A800A9A9A900AAAAAA00ABABAB00ACACAC00ADADAD00AEAEAE00AFAF
                AF00B0B0B000B1B1B100B6A6B600C781C700E440E400F31CF300FB09FB00FD02
                FD00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                FE00FE0FFE00FE1DFD00FE2BFC00FE37FC00FE4DFA00FE72F800FE97F600FEB2
                F400FEC8F300FED6F200FEE1F200FEEBF200FEF2F300FEF6F300FEF9F500FEF9
                F400FEF9F400FEF9F300FEF8F200FEF7EF00FEF5EB00FEF2E500FEEFDF00FEED
                D800FEEBD600FEEAD300FEE9D200FEE8D000FEE7CD00FEE6CC00FEE6CA00FEE4
                C700CBCBCBCBCB3DFFFFFF3DCBCBCBCBCBCBCBCBCBCBCB3DFFFEFA3DCBCBCBCB
                CBCBCBCBCBCBCB3DF9F7F63DCBCBCBCBCBCBCBCBCBCBCB3DF6F5F43DCBCBCBCB
                CBCBCBCBCBCBCB3DF3F1EE3DCBCBCBCBCBCBCBCBCBCBCB5757575757CBCBCBCB
                CBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCB3333333333CBCBCBCB
                CBCBCBCBCBCBCBCB336C33CBCBCBCBCBCBCB5757575757CBCB33CBCB57575757
                57CB57FFFFFF3DCBCBCBCBCB3DFFFFFF57CB57FFFEFA3DCBCBCBCBCB3DFFFEFA
                57CB57F9F7F63DCBCBCBCBCB3DF9F7F657CB57F6F5F43DCBCBCBCBCB3DF6F5F4
                57CB57F3F1EE3DCBCBCBCBCB3DF3F1EE57CB57EEEEEE3DCBCBCBCBCB3DEEEEEE
                57CB}
              Layout = blGlyphTop
              ParentShowHint = False
              ShowHint = True
              OnClick = btnColunasItemClick
            end
          end
          object btnRecalculo: TJvXPButton
            Left = 232
            Top = 9
            Width = 28
            Height = 28
            Hint = 'CRMi|Rec'#225'lculo'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 4
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D494844520000001C
              0000001C0806000000720DDF940000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
              72650041646F62652046697265776F726B734FB31F4E0000072249444154484B
              BD55694C5CD715C6A18B2AA5769BFEA89448AD95D6B15A3969E5E0609C0163C0
              0C1802661986611B08663133300BB3BFD97706CC00060CC16133E0C4B2D28460
              B0AB564DE23A552BA50A13EAD67BA9DDDA56EB316E70E6E7D7732F565C97E54F
              AB8EF4E9BE7BEFBCF39DF39DE5C5017802F1DF7C66EB73CF6F4B7FF6F96D7BFF
              1B3CF7836DE9F19BBFB3F53FED3FB1D9B13321FB407EFEF59232D95281A4289A
              5F54183D585CC4915754102D2E9546E98E50FA042484C252D9972890CAA21259
              D9D281FCBCEBCCE6BF733C7EA05F4676F62735B572945796C12298E0F1BA20D8
              2CB03B6DF007BCA8A9AD46714911A4A5922F514290C92468A92B82A6A1106A82
              B6B11087E44590BF5E8D7471D627CCF65A844F897373174AA452E4E715C32638
              D1D5D903B7CB8780AF0DFDBD83A82897233D3D136271CE6364E620273B07CD15
              6268AA56A09367A2B22013851229F6671F5860B6D722DC94B6FFC0BCAC4602ED
              A96418CF88D03A9D04EDFB091C9AF75E86613609E6B32298CEBE4A10F167F3D9
              640EC32C430ACCB31910CE896138BD1F528A726F9A789ED95E8BF029517266A4
              5A5B8891FBF918FBE7414CDCADC6CC5F3D98B9BD8233B7BD041FC7EC6DFF2304
              307B8756C2DC9D204E451B31F9B90C934B65906B0A91B42723C26CAF227CF67B
              DF7F7A8F286351AE2EC63B7FD7E29DFB2AFCEC861357977E8B6B0F2FE0F2F287
              B8F4F907845F715CA6E72BCBE7716DF963DC78F83BDCFCE253FC2D76111F2DF5
              E3BD7B064CDF33A1AAB9188949FB16B7FEF085A757116E7FF1A52DBBF7ECBB55
              A12CC4D4DD5AF4DFDD8FBE8B12CC4767B0F0F07D7CB63CBD0A9147F86C790617
              1F9EC5952F3EC4DC3D0FA6A346FCF2410895CA62242426DF7A2961D79655843F
              7D65D796C4DDFB6EE554A6227467073AA23B10BE938413F7A5987820C5890725
              1B62FC81845609BAFF9188707427DE8CBE867CB9183B1344B7129345AB097FF2
              F2CECD4929FB6EA66565A2CC968C9A500AAA82AFA23CF0CA0AFC0CBB1EEF1F9D
              55D05A1148E46067F2A008AFB7A7A0D49E84547106768BF6DE4CD89DB87915E1
              57E2E3E3952D8A85AEEE30741A132C4607EC821B469D8056B591F636386D5E08
              263B3FB35BDDF0B983705ABDB09A9DF0BA8208053AE9AC0D1E871F1E570023A3
              C7A1D6AA1636C5C5C5AF2264A52B584DF346B309A515E528AFAAA4A637C34A08
              B6F960168C70B8ACB0D9691FF2F33B5FC005BB43405B7B00368785563F5F036D
              5EFAAF0D3DBD611A1AD6F5DB4267D0466A1BEAA1522B919D9B83AA9A2ABC7DEA
              24AEDEB88CAE9E23A89497E1E45B9358BC7983F69DA86F3C8489A971FCF92FD7
              D0D1D90665CB61F4F6F7607C6214C7067AE174DB99A36BB7053B345B0C119556
              8DD48C7464E7BDC6A3B2588D0884BC30097A581D66DA9B7824ECCEED7550A42B
              7BFE3F8A4CAB53A355AF81A2F930DA8FB451C4C2C68481500012990C8A16258E
              8443D0B4AA7058510FBAC3D1BE2EE88D5A28C99895A41D78A317268B1ECD6A05
              8FE6CD9137180139638091CEC72686372634987491FAA6C3248D02F4A540A3A2
              0143C70771E137E7296F3E226E20927E5CF8F8239E47E6CCB1C13EFC9AF6BE80
              0706B38E9C6CE7C572B4AF1BFEA08739B63EA1C9AC8F1C6A6C404E5E2E52D2D2
              A05429D17D348CB99F9F81C7EFE4390A771F59D9FB5CD01934E8EC6AC7DCB933
              14A10D66929545E8F63A6134EBB9E41B4668A1048748F7FCE2223451944C42AD
              5E8586A63A9EABC1E3FD30985A79A4769780E1D12122317047DC3E274E4C8D72
              A999232C8F9327C7E1705B37C8A16088E84D06D41CAA4545B59C5E16E0F37BB8
              6CACCCDD5E3B49E7C600ED5D1E072F123F49C96466D1748483F40DA5CF1A55B4
              871CE8E9ED62ADB43EA1D1ACE3923636D523333B0B758D75983A39813F5DB9C8
              A5ABADABE66D70ED3AB54977079A554D181D1FC6A5AB7FA48A0C4247053530D8
              CF1DEAA51CB23C5BED96F509A9C92382DD8A8CAC2C94C8A4BCA159C5D99C0297
              AAB32BC4DBC241F9620D7EB42FCC0780D363838B2264041D9412D626FEA09B2B
              408DBF2EE1267A79BE23DC81CA9A6AA85B35E83BD6CD278D895AC2E5B1636878
              800C08BC15BC7E1745779C9F336758844C0526291B024C62AFDFCD245D77D26C
              A2669E6F542AD0A26A466EC14128540A8C8E0DE3FC850FB8414573232FF9F9C8
              EFC968087A2AA04E72F0C4E418774A2062966B46CCC8181E45B826E1D729C24B
              4D2DCD10A5A6105269BA18F94BAC3AD99461F2B276189B18E19232195B751A1A
              06AD68523620D8EEE36BAB5E8D26AA642631C97F956C7F6B2DC2AF2A5B9A3E1D
              A12270FBDCE8A60A7BFBF414FA067A78D53139DF9D3ECDC9D9506672CECCBDCB
              5B6370A81F936F8DE3DC2F6629DA510C8F0DF1FBB97333A496F20F64FBBB6B11
              C6ED78F1C7328D4EBD48D32246DEC5283ABE86DA03B1365AFD416F2CD4118CB5
              7786F84A5F9118491BEBECEA88D1188C5191F1671AEC311AE2316AFEC5EDDB5F
              A827D36B46C87EDF206C25FCE87F0466EBDB84AFAD22FCFF0071FF0235CA13D3
              F05850EE0000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnRecalculoClick
          end
          object btnConsProd: TJvXPButton
            Left = 269
            Top = 9
            Width = 33
            Height = 28
            Hint = 'CRMi|Consulta Produto'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 5
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D494844520000001E
              0000001A0806000000A0A1ECB40000000467414D410000B18F0BFC6105000000
              206348524D00007A26000080840000FA00000080E8000075300000EA6000003A
              98000017709CBA513C000000097048597300000EBC00000EBC0195BC72490000
              072249444154484BBD96FB4FE26716C6E72FEAFCB649B3E9ECB6693B57B5B3CE
              7674521D7506AF78574044142F808A0A5E40AEDE506E22288A0A721144BC313A
              3A766CA769D3FEB67FC5B30FB489369926BB99EDBEC9C997AF927CCE73CE73CE
              CBAD0F3D6F5E05F1DBC7FFCFD972F4C0656C846F46849DE5019C840C7F4E0227
              5E1D8EBD1A846DED700C3F8345F1105AD127186338344588D95BB1E79422EE1A
              F8F004A20133C22B5388393508E82530C94BA116DE85AAEE338CB6F029BC8309
              F103E8A5797C3E82ADA7083E4313D666A408CEF520EA1AFECF92781B2164B10B
              498F0AC96535D6CD222A2B81B23E0F5D95F72013DC456FCD43BEE7330A3020CC
              C7B8A418D3B2E7307496304A3121FB1A63D247981F2A41D0D088DD5931D20B92
              F727B06A94617BBA15EBFA5A3886CAD1557507F54F3E4243E147687B7A1B92D2
              BF42F6F273C8059FA3A7FA2ED44D79D0757C8D91964296FB0926A4459864E8C4
              848A1F634AFE185A491E54559F4259F909E6BB9FC0375A86D07CDBEF13581AAE
              C79E5D86BDF97666590B4DD33DC2FE0251D16D7414DF46E7F38FD15971077D35
              5F60B8250FA3ED5F61B0F12146DB0A30D25A40F83F30D5F9147A59314644F9E8
              13FE1DAA862F31D2781F46C95758192A43D4DA80035F1FD6E7BAAFE1ABE34D88
              9A1B109A12206A1122E3EFC39BE020F697A470298B31297A0045F5DFD055F131
              FAEB3E85A6F53E069BBE64DC83565C8029D913E808186C7A00357B3FD95D8839
              7529120B325C6D8EE1FBA006E76BFDC86CA8117129AFC1DED15A6C4F0AB03FD7
              8084AD1E9B862AEC581B71E4ECC099578EF3D57E24988457F712D35D8FA169FE
              02EAFACFA8F63ED53F6215EE33990730F53D43C0D282833535CEB6B4F8765387
              8BD5615CF895B8DC18C4F19A12BBDEC16BB04355865D4B2DE2E62AC41811731D
              22D67AECCE34626FA61E61530DF61645380FF4E17C7D00BBFCBC6EACA3A90AA0
              67224EED4B1C0554B88C4EE06247877D823281911CF8BBA00E57C1115CAE2B71
              E8EFA7E21BE3960527094B9A2B73F088B536078ECFF06FACC0C1520B92F6965C
              9FA2334D482D8971B4D28DD375152E4223380F8F31B4D85BEE43CA37806F6306
              5C454DF82162C4BBD024DE6E68F02690050F60C7D9770D5E52962269152261A5
              620BC1EC7384EF519B10BB36C2E784482FB6E2C42D45C6C3715B6843C85C8FD8
              82187B6E39E24E394E3686091FC74F87B37897B2E1BBB895FD9DC2E5DA285EFB
              9438A36F0E7C0A84967AAFC1765539122C6BC2564B7355713BB1BC96869CEA18
              C1092690ED7D72B689098871EA57E06A7B18415323521E055EB194FF7AEDC62F
              C78B39E8DBB8859530D0505A9CAD0CE2949578E5ED416A598EEDC59E6BF0BCB2
              0C89B9660E7B56690DB608DAB2D4E75445AC75883381FDD9661C2EB6E3C825C5
              A1BB1387AE2EA4DD0AA45CBDD859E8C4BBA40D3FECCFE32A61A5723D5E53ED79
              4047B5C304D3D1CBDD5C4C5D04CBAFC1B359C5F666C2692A8B0061C2C2345BF6
              B9C37EC7CCD5D8A5C1E2F4418AAA0F1D2CF94A2F62B3121C7A7941F8D4F8E560
              0E3F26B24AA790094EE02C30815342339E7E4E878C0977324919B6EC37C0B6C1
              322EF816A49768A4B96A2468B09CC32D350867CD66142069AA4292C9A4A93CBD
              20E2773B90B27750B99CFD1BC03B1AECA7E8242EE9E4CC9A1E19DF084E58E263
              56E8C4D98E6337BFEFEAE6F6BA612E8BAA040947B67F42CE721576A70588185E
              102CC845C454895856314B9E986D6165DA683031E2731226DC45C50378BBCD45
              C15D7FBE318A577EC68A8A66EC46C6C90970B6E2C02542D2C152CFF75F834D1C
              A784A3859BAA816096D3F2ABEA5D42A3C672848C95D83609597E9A8E1B2E6C6B
              623423646B459C8BE560A58F3D1DC5C5B6169955358DD497EB69C625C689A395
              656E23588C4456B1FDC602310D9673063BB1C7798D9AA8928AE3541937BF4078
              BA049BD32FB13E5DCB4BA41A1B86DF829F83668EDCBC08FB9E1E9C72C59E6E69
              38DF0A9C783A7F8552E911051D3ADB90F648B1EBEE4770E1C655A91FAC443AC0
              4CB94F534B120427AB10D03EC7C64429B6F4A5084C96616D4280C078395675CF
              B1AA2D816FEC19FFC72467B8FC5D1DB8E0467BCD257140C71F677B9A0552C801
              E1FB2E09474981B043C95F2D377675F66C397AE137B622C9CDF23D9D79E2E1BB
              B602CB9A62AC8E97C1A3F906EEA1A7581D29C6C65831FC438588E8CBD87B01D2
              F6469C7A652C6F27D20EF694A0634F07D24E11128B6D88D0843E531B56ACBDD8
              DB74FE1E7CF378C6A59C63962C3086240DE29FACC1B2B61C5E4D096FAB42B814
              F970F73EC2CEF837881B2A727D7CE3E70AE51A3DF2C891668F13DC6661DE4E31
              0ADA5F9BC4CFE75B7F0C7CDFF1DBE4CC568235533B02FC45B132F602AE817FC2
              DE958F6D963EC29B2CC50B3E4DC7A6E8F0A85D818055CE5F3063B8DA73FD77B0
              F79DA85F8F99D1565854022C69AAB0A4AEC0ACBC083B36095D3D84E04C0FBC46
              09426EDD87C3FEE844BD53F04C49A1EF7E019BBA016EA30289E0DC9F07FCDF9D
              5BB7FE0DA64F0873BAA3470E0000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnConsProdClick
          end
        end
        object Panel6: TPanel
          Left = 921
          Top = 45
          Width = 168
          Height = 289
          Align = alRight
          BevelInner = bvLowered
          Color = clWhite
          TabOrder = 1
          object Label32: TLabel
            Left = 8
            Top = 8
            Width = 64
            Height = 13
            Caption = 'Valor Bruto'
            Color = clWhite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label33: TLabel
            Left = 8
            Top = 110
            Width = 77
            Height = 13
            Caption = 'Valor L'#237'quido'
            Color = clWhite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label34: TLabel
            Left = 8
            Top = 42
            Width = 50
            Height = 13
            Caption = 'Valor IPI'
            Color = clWhite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label35: TLabel
            Left = 8
            Top = 76
            Width = 50
            Height = 13
            Caption = 'Valor ST'
            Color = clWhite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object dbValorBruto: TDBEdit
            Left = 8
            Top = 21
            Width = 145
            Height = 20
            Hint = '% de Desconto da Condi'#231#227'o de Pagamento'
            TabStop = False
            BorderStyle = bsNone
            Color = clWhite
            DataField = 'VALORBRUTO'
            DataSource = dmOrcamento.dtsOrcamento
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            ReadOnly = True
            TabOrder = 0
          end
          object dbValorLiquido: TDBEdit
            Left = 8
            Top = 123
            Width = 145
            Height = 20
            Hint = '% de Desconto da Condi'#231#227'o de Pagamento'
            TabStop = False
            BorderStyle = bsNone
            Color = clWhite
            DataField = 'VALORLIQUIDO'
            DataSource = dmOrcamento.dtsOrcamento
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            ReadOnly = True
            TabOrder = 1
          end
          object dbValorIPI: TDBEdit
            Left = 8
            Top = 55
            Width = 145
            Height = 20
            Hint = '% de Desconto da Condi'#231#227'o de Pagamento'
            TabStop = False
            BorderStyle = bsNone
            Color = clWhite
            DataField = 'VALORIPI'
            DataSource = dmOrcamento.dtsOrcamento
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            ReadOnly = True
            TabOrder = 2
          end
          object dbValorST: TDBEdit
            Left = 8
            Top = 89
            Width = 145
            Height = 20
            Hint = '% de Desconto da Condi'#231#227'o de Pagamento'
            TabStop = False
            BorderStyle = bsNone
            Color = clWhite
            DataField = 'VALORST'
            DataSource = dmOrcamento.dtsOrcamento
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            ReadOnly = True
            TabOrder = 3
          end
        end
        object cxGrid1: TcxGrid
          Left = 0
          Top = 45
          Width = 912
          Height = 289
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          object cxGrid1DBTableView1: TcxGridDBTableView
            PopupMenu = PopupMenu1
            OnDblClick = cxGrid1DBTableView1DblClick
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.PriorPage.Enabled = False
            Navigator.Buttons.PriorPage.Visible = False
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.NextPage.Enabled = False
            Navigator.Buttons.NextPage.Visible = False
            Navigator.Buttons.Insert.Enabled = False
            Navigator.Buttons.Insert.Visible = False
            Navigator.Buttons.Append.Enabled = False
            Navigator.Buttons.Delete.Enabled = False
            Navigator.Buttons.Delete.Visible = False
            Navigator.Buttons.Edit.Enabled = False
            Navigator.Buttons.Edit.Visible = False
            Navigator.Buttons.Post.Enabled = False
            Navigator.Buttons.Post.Visible = False
            Navigator.Buttons.Cancel.Enabled = False
            Navigator.Buttons.Cancel.Visible = False
            Navigator.Buttons.Refresh.Enabled = False
            Navigator.Buttons.Refresh.Visible = False
            Navigator.Buttons.SaveBookmark.Enabled = False
            Navigator.Buttons.SaveBookmark.Visible = False
            Navigator.Buttons.GotoBookmark.Enabled = False
            Navigator.Buttons.GotoBookmark.Visible = False
            Navigator.Buttons.Filter.Enabled = False
            Navigator.Buttons.Filter.Visible = False
            FilterBox.CustomizeDialog = False
            DataController.DataSource = dmOrcamento.dtsItemOrcamento
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            DateTimeHandling.IgnoreTimeForFiltering = True
            DateTimeHandling.DateFormat = 'DD/MM/YYYY'
            DateTimeHandling.Grouping = dtgByDate
            DateTimeHandling.HourFormat = 'HH:NN:SS'
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.Indicator = True
            object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
              DataBinding.FieldName = 'CODCOLIGADA'
            end
            object cxGrid1DBTableView1IDMOV: TcxGridDBColumn
              DataBinding.FieldName = 'IDMOV'
              Width = 78
            end
            object cxGrid1DBTableView1NSEQITEM: TcxGridDBColumn
              DataBinding.FieldName = 'NSEQITEM'
            end
            object cxGrid1DBTableView1IDPRD: TcxGridDBColumn
              DataBinding.FieldName = 'IDPRD'
            end
            object cxGrid1DBTableView1CODUND: TcxGridDBColumn
              DataBinding.FieldName = 'CODUND'
            end
            object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAO'
            end
            object cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn
              DataBinding.FieldName = 'QUANTIDADE'
            end
            object cxGrid1DBTableView1SELECAOPRECO: TcxGridDBColumn
              DataBinding.FieldName = 'SELECAOPRECO'
            end
            object cxGrid1DBTableView1VALORUNITARIO: TcxGridDBColumn
              DataBinding.FieldName = 'VALORUNITARIO'
            end
            object cxGrid1DBTableView1VALORTOTAL: TcxGridDBColumn
              DataBinding.FieldName = 'VALORTOTAL'
            end
            object cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn
              DataBinding.FieldName = 'DATAENTREGA'
            end
            object cxGrid1DBTableView1PERCENTUALDESCONTO: TcxGridDBColumn
              DataBinding.FieldName = 'PERCENTUALDESCONTO'
            end
            object cxGrid1DBTableView1VALORDESCONTO: TcxGridDBColumn
              DataBinding.FieldName = 'VALORDESCONTO'
            end
            object cxGrid1DBTableView1DESENHO: TcxGridDBColumn
              DataBinding.FieldName = 'DESENHO'
            end
            object cxGrid1DBTableView1HISTORICO: TcxGridDBColumn
              DataBinding.FieldName = 'HISTORICO'
            end
            object cxGrid1DBTableView1BASEICMS: TcxGridDBColumn
              DataBinding.FieldName = 'BASEICMS'
            end
            object cxGrid1DBTableView1ALIQUOTAICMS: TcxGridDBColumn
              DataBinding.FieldName = 'ALIQUOTAICMS'
            end
            object cxGrid1DBTableView1VALORICMS: TcxGridDBColumn
              DataBinding.FieldName = 'VALORICMS'
            end
            object cxGrid1DBTableView1BASEIPI: TcxGridDBColumn
              DataBinding.FieldName = 'BASEIPI'
            end
            object cxGrid1DBTableView1ALIQUOTAIPI: TcxGridDBColumn
              DataBinding.FieldName = 'ALIQUOTAIPI'
            end
            object cxGrid1DBTableView1VALORIPI: TcxGridDBColumn
              DataBinding.FieldName = 'VALORIPI'
            end
            object cxGrid1DBTableView1BASEST: TcxGridDBColumn
              DataBinding.FieldName = 'BASEST'
            end
            object cxGrid1DBTableView1ALIQUOTAST: TcxGridDBColumn
              DataBinding.FieldName = 'ALIQUOTAST'
            end
            object cxGrid1DBTableView1VALORST: TcxGridDBColumn
              DataBinding.FieldName = 'VALORST'
            end
            object cxGrid1DBTableView1CODGRUPO: TcxGridDBColumn
              DataBinding.FieldName = 'CODGRUPO'
            end
            object cxGrid1DBTableView1CODSUBGRUPO: TcxGridDBColumn
              DataBinding.FieldName = 'CODSUBGRUPO'
            end
            object cxGrid1DBTableView1VALORQUILO: TcxGridDBColumn
              DataBinding.FieldName = 'VALORQUILO'
            end
            object cxGrid1DBTableView1VALORUNITORIGINAL: TcxGridDBColumn
              DataBinding.FieldName = 'VALORUNITORIGINAL'
            end
            object cxGrid1DBTableView1MEDIDAS: TcxGridDBColumn
              DataBinding.FieldName = 'MEDIDAS'
            end
            object cxGrid1DBTableView1valormanual: TcxGridDBColumn
              DataBinding.FieldName = 'valormanual'
            end
            object cxGrid1DBTableView1obsOPC: TcxGridDBColumn
              DataBinding.FieldName = 'obsOPC'
            end
            object cxGrid1DBTableView1obsDigitada: TcxGridDBColumn
              DataBinding.FieldName = 'obsDigitada'
            end
            object cxGrid1DBTableView1PESOLIQUIDO: TcxGridDBColumn
              DataBinding.FieldName = 'PESOLIQUIDO'
            end
            object cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn
              DataBinding.FieldName = 'CODIGOPRD'
            end
            object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
              DataBinding.FieldName = 'NOMEFANTASIA'
            end
            object cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn
              DataBinding.FieldName = 'CODIGOAUXILIAR'
            end
            object cxGrid1DBTableView1DESCRICAOGRUPO: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAOGRUPO'
            end
            object cxGrid1DBTableView1DESCRICAOSUBGRUPO: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAOSUBGRUPO'
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
      end
      object tabFicha: TTabSheet
        Caption = 'Ficha T'#233'cnica'
        ImageIndex = 2
        TabVisible = False
        object Panel13: TPanel
          Left = 0
          Top = 0
          Width = 1089
          Height = 45
          Align = alTop
          TabOrder = 0
          object JvXPButton5: TJvXPButton
            Left = 39
            Top = 9
            Width = 28
            Height = 28
            Hint = 'CRMi|Editar Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 0
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF4000000206348524D00007A25000080830000F9
              FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
              7300000B0C00000B0C013F4022C8000001A0494441545847C5D2B16A5A511CC7
              F194746F87DEBAA8E8031807A7BC426E8B8383431C2C38483088AFD03181AC3E
              400D66CBAB94DBFB14DAA943B859FCE77BC2B920F2D35C359C0A1FBC7EE5F03B
              822766F65FC918928C21C918928C21C918928CC79A4C269FF0417DB749C66330
              1C21C1B4C825643CD4783CFE82DF306F8A9D9790F150A3D1E8122BD89A29B65E
              42C67D0D87C30863FF7C8D156CCD8FCD3339198B1A0C069F112181E1C6F72BAC
              7C9BE174F36C4EC6A2FAFD7E84047F7107C3EB2578BFC22F6C1D77642CA2D7EB
              4548B044136D9877ABCE2832BEA5DBED4648B0441317C860DE0376FEF29C8CBB
              743A9D087FB0441331329837C747755691719B76BBFD15299668224606F3E628
              3CEEC8A8C4715C428A05CEE05E19CC9B63AF7147C64DAD56AB84140B34102383
              7973EC3DEEC8B8AE5EAF9790628106BE218379F728F4875364CCD56AB553A478
              4203DFF10CF3EE71F0B82363AE5AAD9EC3F0841B3CFBCFCE0C478D3B32E62A95
              CA4F9830C3D1E38E8C3946D405DE6DDC91715DB95CFEE73D6280771B77640C49
              C690640C49C690640C49C690640CC74E5E00167D0673DB624922000000004945
              4E44AE426082}
            ParentShowHint = False
            ShowHint = True
          end
          object JvXPButton6: TJvXPButton
            Left = 70
            Top = 9
            Width = 28
            Height = 28
            Hint = 'CRMi|Excluir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 1
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
              67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
              01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
              A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
              40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
              BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
              A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
              1AB30000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
          end
          object JvXPButton7: TJvXPButton
            Left = 8
            Top = 9
            Width = 28
            Height = 28
            Hint = 'CRMi|Inserir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 2
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
              8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
              314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
              0049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
          end
        end
        object cxGrid9: TcxGrid
          Left = 0
          Top = 45
          Width = 1089
          Height = 289
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object cxGridDBTableView6: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.PriorPage.Enabled = False
            Navigator.Buttons.PriorPage.Visible = False
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.NextPage.Enabled = False
            Navigator.Buttons.NextPage.Visible = False
            Navigator.Buttons.Insert.Enabled = False
            Navigator.Buttons.Insert.Visible = False
            Navigator.Buttons.Append.Enabled = False
            Navigator.Buttons.Delete.Enabled = False
            Navigator.Buttons.Delete.Visible = False
            Navigator.Buttons.Edit.Enabled = False
            Navigator.Buttons.Edit.Visible = False
            Navigator.Buttons.Post.Enabled = False
            Navigator.Buttons.Post.Visible = False
            Navigator.Buttons.Cancel.Enabled = False
            Navigator.Buttons.Cancel.Visible = False
            Navigator.Buttons.Refresh.Enabled = False
            Navigator.Buttons.Refresh.Visible = False
            Navigator.Buttons.SaveBookmark.Enabled = False
            Navigator.Buttons.SaveBookmark.Visible = False
            Navigator.Buttons.GotoBookmark.Enabled = False
            Navigator.Buttons.GotoBookmark.Visible = False
            Navigator.Buttons.Filter.Enabled = False
            Navigator.Buttons.Filter.Visible = False
            FilterBox.CustomizeDialog = False
            DataController.DataSource = dmPedido.dsItemFicha
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            DateTimeHandling.IgnoreTimeForFiltering = True
            DateTimeHandling.DateFormat = 'DD/MM/YYYY'
            DateTimeHandling.Grouping = dtgByDate
            DateTimeHandling.HourFormat = 'HH:NN:SS'
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.Indicator = True
            object cxGridDBTableView6FICHA: TcxGridDBColumn
              DataBinding.FieldName = 'FICHA'
              Width = 483
            end
            object cxGridDBTableView6QTDE: TcxGridDBColumn
              DataBinding.FieldName = 'QTDE'
            end
            object cxGridDBTableView6DESENHO: TcxGridDBColumn
              DataBinding.FieldName = 'DESENHO'
              Width = 257
            end
            object cxGridDBTableView6CHAPA: TcxGridDBColumn
              DataBinding.FieldName = 'CHAPA'
              Width = 130
            end
            object cxGridDBTableView6IDITEM: TcxGridDBColumn
              DataBinding.FieldName = 'IDITEM'
              Visible = False
            end
          end
          object cxGridLevel6: TcxGridLevel
            GridView = cxGridDBTableView6
          end
        end
      end
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmPrincipal.imgList
    OnPopup = PopupMenu1Popup
    Left = 44
    Top = 464
    object menucopiaritem: TMenuItem
      Caption = 'Copiar Item'
      ImageIndex = 6
      OnClick = menucopiaritemClick
    end
  end
end

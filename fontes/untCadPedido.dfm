inherited frmCadPedido: TfrmCadPedido
  ActiveControl = PageControl1
  Caption = 'Cadastro de Pedido'
  ClientHeight = 744
  ClientWidth = 1267
  ExplicitWidth = 1273
  ExplicitHeight = 773
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 725
    Width = 1267
    ExplicitTop = 725
    ExplicitWidth = 1267
  end
  inherited pnlBotoes: TPanel
    Height = 725
    ExplicitHeight = 725
    inherited PageControl1: TPageControl
      Height = 696
      ExplicitHeight = 696
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 668
        inherited Panel1: TPanel
          Height = 668
          ExplicitHeight = 668
          inherited btnAtualizar: TJvXPButton
            Top = 280
            Enabled = False
            Visible = False
            ExplicitTop = 280
          end
          inherited btSair: TJvXPButton
            Top = 144
            ExplicitTop = 144
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 668
        inherited Panel2: TPanel
          Height = 668
          ExplicitHeight = 668
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 696
      ExplicitTop = 696
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 1151
    Height = 725
    ExplicitWidth = 1151
    ExplicitHeight = 725
    object JvNetscapeSplitter1: TJvNetscapeSplitter
      Left = 0
      Top = 399
      Width = 1151
      Height = 10
      Cursor = crVSplit
      Align = alBottom
      Maximized = False
      Minimized = False
      ButtonCursor = crDefault
      ExplicitTop = 391
      ExplicitWidth = 1107
    end
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 1151
      Height = 399
      ActivePage = tsIdentificacao
      Align = alClient
      TabOrder = 0
      OnChange = PageControl2Change
      object tsIdentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object pMovimento: TPanel
          Left = 0
          Top = 0
          Width = 1143
          Height = 371
          Align = alClient
          BevelInner = bvLowered
          TabOrder = 0
          object Label24: TLabel
            Left = 536
            Top = 180
            Width = 81
            Height = 13
            Caption = '&15. Desconto (%)'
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
          object Label3: TLabel
            Left = 16
            Top = 8
            Width = 23
            Height = 13
            Caption = '&1. ID'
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
            Left = 213
            Top = 7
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
            Left = 433
            Top = 7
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
            Left = 83
            Top = 7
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
            Left = 17
            Top = 313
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
            Left = 332
            Top = 7
            Width = 66
            Height = 13
            Caption = '&5. Prazo DDU'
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
            Left = 15
            Top = 316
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
            Top = 134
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
            Visible = False
          end
          object Label13: TLabel
            Left = 15
            Top = 180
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
            Left = 679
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
            Top = 223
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
            Visible = False
          end
          object Label16: TLabel
            Left = 245
            Top = 180
            Width = 57
            Height = 13
            Caption = '&13. Revis'#227'o'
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
            Left = 321
            Top = 180
            Width = 125
            Height = 13
            Caption = '&14. Contato do Or'#231'amento'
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
            Top = 223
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
            Visible = False
          end
          object Label19: TLabel
            Left = 647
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
            Left = 474
            Top = 313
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
            Left = 16
            Top = 316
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
            Left = 470
            Top = 316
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
          object Label25: TLabel
            Left = 858
            Top = 180
            Width = 91
            Height = 13
            Caption = '&18. Data Follow-Up'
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
            Left = 647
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
            Left = 724
            Top = 180
            Width = 103
            Height = 13
            Caption = '&17. Data Fechamento'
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
          object Label_46: TLabel
            Left = 628
            Top = 180
            Width = 55
            Height = 13
            Caption = '&16. Pipeline'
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
          object lbClienteFinal: TLabel
            Left = 367
            Top = 223
            Width = 75
            Height = 13
            Caption = '&20. Cliente Final'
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
          object Label_47: TLabel
            Left = 16
            Top = 223
            Width = 106
            Height = 13
            Caption = '&19. Obra de Aplica'#231#227'o'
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
          object lbReprogramacao: TLabel
            Left = 559
            Top = 7
            Width = 102
            Height = 13
            Caption = 'Data Reprograma'#231#227'o'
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
            Width = 61
            Height = 21
            Hint = 'Identificador'
            TabStop = False
            Color = clBtnFace
            DataField = 'IDMOV'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 0
          end
          object dbDataEmissao: TJvDBDateEdit
            Left = 213
            Top = 23
            Width = 113
            Height = 21
            DataField = 'DATAEMISSAO'
            DataSource = dmPedido.dtsPedido
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 4
          end
          object dbDataEntrega: TJvDBDateEdit
            Left = 432
            Top = 23
            Width = 121
            Height = 21
            TabStop = False
            DataField = 'DATAENTREGA'
            DataSource = dmPedido.dtsPedido
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 6
            OnExit = dbDataEntregaExit
            DisabledColor = clInfoBk
          end
          object dbStatus: TJvDBComboBox
            Left = 83
            Top = 23
            Width = 124
            Height = 21
            Color = clInfoBk
            DataField = 'STATUS'
            DataSource = dmPedido.dtsPedido
            Items.Strings = (
              'Pedido de Venda'
              'Reposi'#231#227'o de Estoque'
              'Cancelado'
              'Bloqueado'
              'Or'#231'amento'
              'Or'#231'amento Perdido'
              'Cancelado')
            TabOrder = 1
            Values.Strings = (
              'Pedido de Venda'
              'Reposi'#231#227'o de Estoque'
              'Cancelado'
              'Bloqueado')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbPrazoEntrega: TDBEdit
            Left = 332
            Top = 23
            Width = 94
            Height = 21
            Color = clInfoBk
            DataField = 'PRAZOENTREGA'
            DataSource = dmPedido.dtsPedido
            TabOrder = 5
            OnExit = dbPrazoEntregaExit
          end
          object dbPedidoCliente: TDBEdit
            Left = 679
            Top = 24
            Width = 118
            Height = 21
            Color = clInfoBk
            DataField = 'NUMPEDIDO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 7
          end
          object dbContato: TDBEdit
            Left = 321
            Top = 197
            Width = 209
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CONTATOORCAMENTO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 30
          end
          object dbComissao: TDBEdit
            Left = 448
            Top = 239
            Width = 113
            Height = 21
            Color = clInfoBk
            DataField = 'COMISSAO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 27
            Visible = False
          end
          object GroupBox1: TGroupBox
            Left = 911
            Top = 8
            Width = 218
            Height = 80
            TabOrder = 36
            object Label23: TLabel
              Left = 4
              Top = 4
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
              Left = 4
              Top = 18
              Width = 112
              Height = 17
              DataField = 'USUARIOCRIACAO'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label26: TLabel
              Left = 120
              Top = 4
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
              Left = 120
              Top = 18
              Width = 95
              Height = 17
              DataField = 'DATACRIACAO'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label27: TLabel
              Left = 4
              Top = 32
              Width = 67
              Height = 13
              Caption = 'Usu'#225'rio Alt.'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBText3: TDBText
              Left = 4
              Top = 45
              Width = 112
              Height = 17
              DataField = 'USUARIOALTERACAO'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label28: TLabel
              Left = 120
              Top = 32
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
              Left = 120
              Top = 45
              Width = 95
              Height = 17
              DataField = 'DATAALTERACAO'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label_40: TLabel
              Left = 4
              Top = 61
              Width = 80
              Height = 13
              Caption = 'Elaborado por'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DB_Text7: TDBText
              Left = 90
              Top = 61
              Width = 121
              Height = 17
              DataField = 'ORCAMENTOELABORADOPOR'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
          end
          object GroupBox2: TGroupBox
            Left = 911
            Top = 94
            Width = 218
            Height = 75
            TabOrder = 37
            object Label29: TLabel
              Left = 8
              Top = 41
              Width = 125
              Height = 13
              Caption = 'N'#176' Movimento Gerado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBText6: TDBText
              Left = 8
              Top = 54
              Width = 42
              Height = 13
              AutoSize = True
              DataField = 'NORDEMGERADO'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label30: TLabel
              Left = 8
              Top = 7
              Width = 126
              Height = 13
              Caption = 'Id. Movimento Gerado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBText5: TDBText
              Left = 8
              Top = 19
              Width = 42
              Height = 13
              AutoSize = True
              DataField = 'IDMOVGERADO'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
          end
          object dbDesconto: TDBEdit
            Left = 536
            Top = 197
            Width = 86
            Height = 21
            Color = clInfoBk
            DataField = 'DESCONTO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 34
          end
          object dtFollwup: TJvDBDateEdit
            Left = 858
            Top = 197
            Width = 121
            Height = 21
            DataField = 'DATAFOLLOWUP'
            DataSource = dmPedido.dtsPedido
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 39
          end
          object dbe_IDTIPOPEDIDO: TDBEdit
            Left = 17
            Top = 332
            Width = 113
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'IDTIPOPEDIDO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 2
            Visible = False
            OnExit = dbe_IDTIPOPEDIDOExit
          end
          object dbeTipoPedido_DESCRICAO: TDBEdit
            Left = 137
            Top = 332
            Width = 321
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'DESCRICAOTIPOPEDIDO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 3
            Visible = False
            OnExit = dbe_IDTIPOPEDIDOExit
          end
          object dbe_IDMOTIVO: TDBEdit
            Left = 474
            Top = 329
            Width = 50
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'IDMOTIVO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 8
            Visible = False
          end
          object dbeMotivo_DESCRICAO: TDBEdit
            Left = 527
            Top = 329
            Width = 256
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'DESCRICAOMOTIVO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 9
            Visible = False
          end
          object dbe_CODFILIAL: TDBEdit
            Left = 16
            Top = 67
            Width = 114
            Height = 21
            TabStop = False
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'CODFILIAL'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 12
          end
          object dbeFilial_NOMEFANTASIA: TDBEdit
            Left = 136
            Top = 67
            Width = 465
            Height = 21
            TabStop = False
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'NOMEFILIAL'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 13
          end
          object dbe_CODLOC: TDBEdit
            Left = 15
            Top = 332
            Width = 113
            Height = 21
            TabStop = False
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'CODLOC'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 15
            Visible = False
          end
          object dbeLocal_NOME: TDBEdit
            Left = 135
            Top = 332
            Width = 297
            Height = 21
            TabStop = False
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'NOMELOCALESTOQUE'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 16
            Visible = False
          end
          object dbe_CODCFO: TDBEdit
            Left = 16
            Top = 109
            Width = 114
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CODCFO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 17
            OnExit = dbe_CODCFOExit
          end
          object dbeCliente_NOME: TDBEdit
            Left = 136
            Top = 109
            Width = 465
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NOMECLIENTE'
            DataSource = dmPedido.dtsPedido
            TabOrder = 18
            OnExit = dbe_CODCFOExit
          end
          object dbe_CGCCFO: TDBEdit
            Left = 647
            Top = 109
            Width = 224
            Height = 21
            Color = clInfoBk
            DataField = 'CNPJCLIENTE'
            DataSource = dmPedido.dtsPedido
            TabOrder = 19
            OnExit = dbe_CODCFOExit
          end
          object dbe_CODNAT: TDBEdit
            Left = 16
            Top = 150
            Width = 114
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CODNATUREZA'
            DataSource = dmPedido.dtsPedido
            TabOrder = 21
            Visible = False
            OnExit = dbe_CODNATExit
          end
          object dbeNatureza_NOME: TDBEdit
            Left = 136
            Top = 150
            Width = 297
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NOMENATUREZA'
            DataSource = dmPedido.dtsPedido
            TabOrder = 22
            Visible = False
            OnExit = dbe_CODNATExit
          end
          object dbe_CODCPG: TDBEdit
            Left = 15
            Top = 197
            Width = 65
            Height = 21
            Color = clInfoBk
            DataField = 'CODCPG'
            DataSource = dmPedido.dtsPedido
            TabOrder = 23
            OnExit = dbe_CODCPGExit
          end
          object dbeCPG_NOME: TDBEdit
            Left = 86
            Top = 197
            Width = 152
            Height = 21
            Color = clInfoBk
            DataField = 'DESCRICAOCPG'
            DataSource = dmPedido.dtsPedido
            TabOrder = 24
            OnExit = dbe_CODCPGExit
          end
          object dbe_CODRPR: TDBEdit
            Left = 16
            Top = 239
            Width = 114
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CODRPR'
            DataSource = dmPedido.dtsPedido
            TabOrder = 25
            Visible = False
            OnExit = dbe_CODRPRExit
          end
          object dbeRPR_NOME: TDBEdit
            Left = 136
            Top = 239
            Width = 297
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NOMEREPRESENTANTE'
            DataSource = dmPedido.dtsPedido
            TabOrder = 26
            Visible = False
          end
          object dbe_IDREVISAOORCAMENTO: TDBEdit
            Left = 245
            Top = 197
            Width = 32
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'IDREVISAOORCAMENTO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 28
            OnExit = dbe_IDREVISAOORCAMENTOExit
          end
          object dbeRevisao_DESCRICAO: TDBEdit
            Left = 283
            Top = 197
            Width = 32
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'DESCRICAOREVISAO'
            DataSource = dmPedido.dtsPedido
            TabOrder = 29
            OnExit = dbe_IDREVISAOORCAMENTOExit
          end
          object dbe_CODTMV: TDBEdit
            Left = 16
            Top = 332
            Width = 113
            Height = 21
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'CODTMV'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 31
            Visible = False
            OnExit = dbe_CODTMVExit
          end
          object dbeMov_NOME: TDBEdit
            Left = 136
            Top = 332
            Width = 297
            Height = 21
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'NOMETIPOMOVIMENTO'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 32
            Visible = False
            OnExit = dbe_CODTMVExit
          end
          object btnIntegracao: TJvXPButton
            Left = 877
            Top = 107
            Width = 28
            Height = 24
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 20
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
            Left = 877
            Top = 63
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
            Visible = False
            OnClick = btnComentarioClick
          end
          object btnFollowUp: TJvXPButton
            Left = 843
            Top = 63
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
            Left = 470
            Top = 332
            Width = 113
            Height = 21
            Color = clBtnFace
            DataField = 'SERIE'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 33
            Visible = False
          end
          object DBEdit1: TDBEdit
            Left = 647
            Top = 67
            Width = 190
            Height = 21
            Color = clBtnFace
            DataField = 'NUMEROMOV'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 14
          end
          object DBEdit2: TDBEdit
            Left = 724
            Top = 197
            Width = 128
            Height = 21
            Color = clBtnFace
            DataField = 'DATAFECHAMENTO'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 38
          end
          object GroupBox3: TGroupBox
            Left = 15
            Top = 269
            Width = 218
            Height = 76
            TabOrder = 42
            object Label466: TLabel
              Left = 8
              Top = 40
              Width = 97
              Height = 13
              Caption = 'Data Aprova'#231#227'o:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBText777: TDBText
              Left = 8
              Top = 55
              Width = 76
              Height = 16
              AutoSize = True
              DataField = 'DATAPVAPROVADO'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label477: TLabel
              Left = 8
              Top = 9
              Width = 101
              Height = 13
              Caption = 'PV Aprovado por:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBText888: TDBText
              Left = 8
              Top = 23
              Width = 76
              Height = 16
              AutoSize = True
              DataField = 'USUARIOPVAPROVADO'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object dbAtividade: TJvDBComboBox
            Left = 628
            Top = 197
            Width = 90
            Height = 21
            Color = clInfoBk
            DataField = 'ATIVIDADE'
            DataSource = dmPedido.dtsPedido
            Items.Strings = (
              'Or'#231'amento'
              'Negocia'#231#227'o'
              'Forecast'
              'Fechamento')
            TabOrder = 35
            Values.Strings = (
              'O'
              'N'
              'F'
              'C')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
            ListSettings.OutfilteredValueFont.Style = []
            OnChange = dbAtividadeChange
          end
          object DBCheckBox1: TDBCheckBox
            Left = 803
            Top = 13
            Width = 66
            Height = 44
            Caption = 'Pedido Copiado'
            DataField = 'PEDIDOCOPIADO'
            DataSource = dmPedido.dtsPedido
            ReadOnly = True
            TabOrder = 43
            ValueChecked = '1'
            ValueUnchecked = '0'
            WordWrap = True
          end
          object gbValidador: TGroupBox
            Left = 239
            Top = 269
            Width = 285
            Height = 76
            TabOrder = 44
            object lbUsuValidador: TLabel
              Left = 8
              Top = 9
              Width = 70
              Height = 13
              Caption = 'Usu'#225'rio Val.'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbtUsuarioValidador: TDBText
              Left = 3
              Top = 56
              Width = 104
              Height = 17
              DataField = 'USUARIOVALIDADORALT'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbDataValidador: TLabel
              Left = 131
              Top = 9
              Width = 54
              Height = 13
              Caption = 'Data Val.'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbtDataValidador: TDBText
              Left = 131
              Top = 23
              Width = 143
              Height = 17
              DataField = 'DATAVALIDADOR'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbUsuarioValidadorAlt: TLabel
              Left = 8
              Top = 40
              Width = 93
              Height = 13
              Caption = 'Usu'#225'rio Val. Alt.'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbtUsuarioValidadorAlt: TDBText
              Left = 9
              Top = 23
              Width = 104
              Height = 17
              DataField = 'USUARIOVALIDADOR'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbDataValidadorAlt: TLabel
              Left = 131
              Top = 40
              Width = 77
              Height = 13
              Caption = 'Data Val. Alt.'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbtDataValidadorAlt: TDBText
              Left = 131
              Top = 55
              Width = 143
              Height = 17
              DataField = 'DATAVALIDADORALT'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object dbClienteFinal: TDBEdit
            Left = 367
            Top = 239
            Width = 497
            Height = 21
            CharCase = ecUpperCase
            DataField = 'CLIENTEFINAL'
            DataSource = dmPedido.dtsPedido
            TabOrder = 41
          end
          object dbPrazo: TDBEdit
            Left = 16
            Top = 239
            Width = 345
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'VALIDADEATIVIDADE'
            DataSource = dmPedido.dtsPedido
            TabOrder = 40
          end
          object dbDateReprogramacao: TJvDBDateEdit
            Left = 559
            Top = 23
            Width = 114
            Height = 21
            TabStop = False
            DataField = 'DATAREPROGRAMACAO'
            DataSource = dmPedido.dtsPedido
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 45
            OnExit = dbDataEntregaExit
            DisabledColor = clInfoBk
          end
          object dbrFinalidade: TDBRadioGroup
            Left = 15
            Top = 134
            Width = 890
            Height = 40
            Caption = '&11. Finalidade'
            Columns = 7
            DataField = 'FINALIDADE'
            DataSource = dmPedido.dtsPedido
            Items.Strings = (
              'Industrializa'#231#227'o'
              'Uso e Consumo'
              'Revenda'
              'Servi'#231'o'
              'Outra')
            TabOrder = 46
            TabStop = True
            Values.Strings = (
              'I'
              'U'
              'R'
              'S'
              '9')
            OnChange = dbrFinalidadeChange
          end
          object pNatureza: TJvPanel
            Left = 647
            Top = 133
            Width = 258
            Height = 41
            Transparent = True
            BevelOuter = bvNone
            TabOrder = 47
            object cxLabel1: TcxLabel
              Left = -1
              Top = -3
              Caption = ' Natureza '
              ParentColor = False
              Style.Color = clWindow
            end
            object dbeNatureza2_NOME: TDBEdit
              Left = 73
              Top = 16
              Width = 152
              Height = 21
              Color = clInfoBk
              DataField = 'NOMENATUREZA'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              TabOrder = 0
              OnExit = dbe2_CODNATExit
            end
            object dbe2_CODNAT: TDBEdit
              Left = 2
              Top = 16
              Width = 65
              Height = 21
              Color = clInfoBk
              DataField = 'CODNATUREZA'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              TabOrder = 1
              OnExit = dbe2_CODNATExit
            end
          end
        end
      end
      object tsFrete: TTabSheet
        Caption = 'Frete'
        ImageIndex = 1
        object Label31: TLabel
          Left = 583
          Top = 208
          Width = 88
          Height = 13
          Caption = '&1. Transportadora'
          Visible = False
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
        object LabelCliTri: TLabel
          Left = 11
          Top = 57
          Width = 82
          Height = 13
          Caption = 'Cliente Montador'
        end
        object rgFrete: TDBRadioGroup
          Left = 195
          Top = 8
          Width = 401
          Height = 40
          Caption = 'Tipo de Frete'
          Columns = 4
          DataField = 'TIPOFRETE'
          DataSource = dmPedido.dtsPedido
          Items.Strings = (
            'CIF'
            'FOB'
            'CIF At'#233' SP')
          TabOrder = 0
          TabStop = True
          Values.Strings = (
            '1'
            '2'
            '9')
        end
        object dbe_CODTRA: TDBEdit
          Left = 583
          Top = 227
          Width = 105
          Height = 21
          CharCase = ecUpperCase
          DataField = 'CODTRA'
          DataSource = dmPedido.dtsPedido
          TabOrder = 1
          Visible = False
          OnExit = dbe_CODTRAExit
        end
        object dbeTransp_NOME: TDBEdit
          Left = 694
          Top = 226
          Width = 363
          Height = 21
          CharCase = ecUpperCase
          DataField = 'NOMETRANSP'
          DataSource = dmPedido.dtsPedido
          TabOrder = 2
          Visible = False
          OnExit = dbe_CODTRAExit
        end
        object dbembalagem: TDBEdit
          Left = 8
          Top = 142
          Width = 110
          Height = 21
          DataField = 'EMBALAGEM'
          DataSource = dmPedido.dtsPedido
          TabOrder = 3
        end
        object dbpesoliquido: TDBEdit
          Left = 258
          Top = 142
          Width = 121
          Height = 21
          DataField = 'PESOLIQUIDO'
          DataSource = dmPedido.dtsPedido
          TabOrder = 5
        end
        object dbvolume: TDBEdit
          Left = 128
          Top = 142
          Width = 121
          Height = 21
          DataField = 'VOLUME'
          DataSource = dmPedido.dtsPedido
          TabOrder = 4
        end
        object dbpesobruto: TDBEdit
          Left = 389
          Top = 142
          Width = 121
          Height = 21
          DataField = 'PESOBRUTO'
          DataSource = dmPedido.dtsPedido
          TabOrder = 6
        end
        object cxDBCOperacaoTriangular: TcxDBCheckBox
          Left = 11
          Top = 20
          Caption = 'Opera'#231#227'o Triangular Montador'
          DataBinding.DataField = 'FLAGOPERACAOTRIANGULAR'
          DataBinding.DataSource = dmPedido.dtsPedido
          Enabled = False
          Properties.Alignment = taLeftJustify
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          TabOrder = 7
          Transparent = True
          OnClick = cxDBCOperacaoTriangularClick
        end
        object dbeTri_CODCFO: TDBEdit
          Left = 11
          Top = 76
          Width = 114
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'CODCFOTRIANGULAR'
          DataSource = dmPedido.dtsPedido
          Enabled = False
          TabOrder = 8
          OnExit = dbeTri_CODCFOExit
        end
        object dbeTriCliente_NOME: TDBEdit
          Left = 131
          Top = 76
          Width = 465
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NOMECLIENTETRIANGULAR'
          DataSource = dmPedido.dtsPedido
          Enabled = False
          TabOrder = 9
          OnExit = dbeTri_CODCFOExit
        end
      end
      object tsObs: TTabSheet
        Caption = 'Desmembramento'
        ImageIndex = 2
        object pObs: TPanel
          Left = 0
          Top = 0
          Width = 1143
          Height = 371
          Align = alClient
          TabOrder = 0
          object Panel3: TPanel
            Left = 1
            Top = 1
            Width = 1141
            Height = 45
            Align = alTop
            TabOrder = 0
            Visible = False
            object Label36: TLabel
              Left = 1
              Top = 14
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
              Left = 135
              Top = -1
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
            Width = 1141
            Height = 324
            Align = alClient
            BevelInner = bvLowered
            Color = clWhite
            TabOrder = 1
            object dbOBS: TDBMemo
              Left = 2
              Top = 2
              Width = 1137
              Height = 119
              Align = alTop
              Color = clBtnFace
              DataField = 'HISTORICO'
              DataSource = dmPedido.dtsPedido
              Enabled = False
              ReadOnly = True
              TabOrder = 0
            end
            object dbObservacoes: TDBMemo
              Left = 2
              Top = 166
              Width = 1137
              Height = 156
              Align = alClient
              Color = clWhite
              DataField = 'OBS'
              DataSource = dmPedido.dtsPedido
              MaxLength = 60
              TabOrder = 1
            end
            object Panel7: TPanel
              Left = 2
              Top = 121
              Width = 1137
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
                Visible = False
                OnClick = btnMensagem3Click
              end
            end
          end
        end
      end
      object TabMaquinas: TTabSheet
        Caption = 'Hora/M'#225'quinas'
        ImageIndex = 3
        object PageControl3: TPageControl
          Left = 0
          Top = 0
          Width = 1143
          Height = 371
          ActivePage = TabHoraMaquinas
          Align = alClient
          TabOrder = 0
          TabPosition = tpBottom
          object TabHoraMaquinas: TTabSheet
            Caption = 'Hora/M'#225'quina'
            object pnlEditaMaquina: TPanel
              Left = 0
              Top = 27
              Width = 1135
              Height = 32
              Align = alTop
              TabOrder = 0
              Visible = False
              object Label58: TLabel
                Left = 7
                Top = 8
                Width = 44
                Height = 13
                Caption = 'M'#225'quina:'
              end
              object lblhora: TLabel
                Left = 230
                Top = 8
                Width = 27
                Height = 13
                Caption = 'Hora:'
              end
              object db_maquina: TDBComboBox
                Left = 56
                Top = 5
                Width = 145
                Height = 21
                Color = clInfoBk
                DataField = 'MAQUINA'
                DataSource = dmPedido.dsMaquinas
                Items.Strings = (
                  'T200'
                  'T3000'
                  'Laser')
                TabOrder = 0
              end
              object db_HoraMaquina: TcxDBTimeEdit
                Left = 263
                Top = 5
                DataBinding.DataField = 'HORA'
                DataBinding.DataSource = dmPedido.dsMaquinas
                Properties.TimeFormat = tfHourMin
                Style.Color = clInfoBk
                TabOrder = 1
                Width = 103
              end
              object btSalvaMaquina: TJvXPButton
                Left = 379
                Top = 3
                Width = 72
                Height = 24
                Hint = 'CRMi|Salvar Item|0'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Salvar'
                TabOrder = 2
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
                  1974455874536F6674776172650041646F626520496D616765526561647971C9
                  653C0000029649444154384F8D925B4F13411886FB97802E9E127F85D7865381
                  523080889C349A78A1469068344211B41028208A6201BB80064528542C184C39
                  14DA2294023D4377D9B6FBFACD54B922848B27936EE77DBE777746936D18AB20
                  9A093B1124946C83A812C82E4973A1740C97AE8DE3629988F3063174B95C9C13
                  F4C357006898C0B8E08E63C12D414EA89088F8510AE1C32476C30A02D104FF2D
                  2929EC4512D8F0CBEAB8633F71F5816D5FD05BF299C0B9B011C79D3E3FE20A85
                  6963C1A319046309EC52201A4F72718456EFFE11567D32AC8E2048026A223341
                  D84182DBE61DBE89C104FE8882E041824F660D76A88D6B47C6EAB684BA4E0FBE
                  2E8520E847542650ECAE4312F8F8264661A30D7E5A63720A32B50A1D24A93A9B
                  2E61794B428DC98DDE491F84E2619040546D6B07B8D5E383872A32360347343D
                  C9A7C7A414B602CA71D8B915C7CD57EBE89AF8036DD1472EC0F43209BAB77975
                  1D4D2F6AB2A1F4C91CCA087DF32C74F49CFDF79FAAB61574583DD0160E91808E
                  69CA19457DD726BD1B416B7D9717F59D0C0F6A4D1E9AB881EA8E7554B5BB50D9
                  B68AAA976B68B5B8A0D5BD4F0B2697A2E930910E122461E19AD76E5EF9463B09
                  2878DDB8422CE3D9E00AB20ADEA505138B610A7BFFE1399ECEC334B9BAC3C5C3
                  9514AC6871A2BCE5379AFA9790953FC00456888E10EA4C5E7EDE67A1ECF92F3C
                  EC5944665E3F347435313A1FE275253AB2FB5FF24E85DD8992A73F71AF731E99
                  B97D242815316C0F5283B46072EDF3A9304171F30FDC6DB793C00CCD3983551D
                  9A0D90C07DE606BAC65934186DC8C8E951354289757DE0FB1E06A6764F7CDF93
                  68689D41ED8B692608B08FF858D07FB208FAD1A0503C42D7D3C26F98B6F003B2
                  748374546F9199FF863E581F55EEA590994FCEC8E98E64E49ABFFD059BCC14ED
                  F64310C30000000049454E44AE426082}
                ParentShowHint = False
                ShowHint = True
              end
              object btCancelaMaquina: TJvXPButton
                Left = 457
                Top = 3
                Width = 74
                Height = 24
                Hint = 'CRMi|Cancelar Item|0'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Cancelar'
                TabOrder = 3
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000002
                  9849444154384F6D535B4B1B6110CD937774BD26D9241B34C11BA85150A3C10B
                  225E10343F40744151F441577CF1C187FE937D6D359A68D55A9A74D5C4D894B6
                  D2586F20D6B6D0A79685FE81D399755B48DA0303DF86393367CE4C2CD9D8B15A
                  050A85221CB1D93433F8AD846D36C14CFB3F9878585FAFA7676771B5BA8A6B0E
                  45C1A7C5459CCB325E3434E861BB5D31D3334164F5747818B76B6B484D4C2039
                  3888E39E1E1C050248F4F6E294DEE9E96968F4BD6DB7AB26ED11DC99C917D4E9
                  8C885A6727762449DD75BB95E7D5D54A84DE874D4D88D3EF89AE2E44DC6E6C8B
                  E2A312220B2CFB92A43239D9DF8F84DF8FA824C946820922F85E0502FA5B6A14
                  ADAB434814F52D5114B880FC617212A9F171BC6E6B33C8DC254EEF98D3995164
                  CBE1F0A5A6A6906A6F47C4E5027DCBC6ECE98505636696CD9D4F5A5A70E4F120
                  5A5E8E6841414691838E0EF56330883D4140C8E1502DBCA6AB95159C90746D68
                  E88991949323BFCCCB43B4B0105A7131E2A5A57F8B84BD5EE5767919B1B23284
                  9C4ECD2870B9B46418A78D8C18051844964D32DE5456E29DDD6E14E102F7EBEB
                  4858ADD8340BA8BCE37D4ACC5E0F7766F27B51449A9CBFF678E43DBF5F7D989F
                  C72979B0E9721923C8C9D151EC1715215251C1EBF1997C03DC99C9375E2FEE1B
                  1B7147DBFA323080982461C3E592B98070505BAB9FF87CD8CBCFC7AEC773CE6E
                  9B7C03DC99C9DF5B5BF1736C0CDF9A9BB12549FA86243D9E369FA7D6DD8D4332
                  46ABA9419C92D86D322948730659F60DC9FE4146FFA24B8C919A67929479D23C
                  7FA8AA0ABBB9B9382683D2B4AA0B3ADDABB9397C9E99C1435F1FBED23532F9A9
                  DB9D79CA7FC0E7B969B5EAA192121C5068A42869B3E18C0C3BA299B749F63F9D
                  B3C1E7491E28742461DE33AF8ADC0E93610A45D6DFD962F90D33B767CF090609
                  A40000000049454E44AE426082}
                ParentShowHint = False
                ShowHint = True
              end
            end
            object pnlIncluiMaquina: TPanel
              Left = 0
              Top = 0
              Width = 1135
              Height = 27
              Align = alTop
              TabOrder = 1
              object btnovamaquina: TJvXPButton
                Left = 1
                Top = 2
                Width = 60
                Height = 20
                Hint = 'CRMi|Novo Item|0'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Novo'
                TabOrder = 0
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                  0970485973000001BA000001BA01E8AB01060000001974455874536F66747761
                  7265007777772E696E6B73636170652E6F72679BEE3C1A000001D44944415438
                  4F85933D4B235114860FCA22A65A2C8514C12A96EB26A08DFF43DB45FD038258
                  88928DD8592C538928082282B8A82C16828221DB0453D9B96C580B9DC9C7E4FB
                  7BE6F59CEBCC3889AE1E78192E779EE7DC738721AECF9CA90FB3481BE183F0C3
                  ECF56C6BFC70FC1FEDD00200DEE24DC330F0A8EB30B259E4F279E40B05144C13
                  66B18862A984CDF426A297512CDD2E31032CF3337215B1689BE695E0517F5F10
                  DA0F21F82B88E9B3B012CC5C84317111046DD19D12647339480476C11283E572
                  19954A05C3DAB002FB8B7E505D09A463DE81A5A302AB55D46A35D4EB7584CE42
                  18DC257CE5487DFB49F8724CA003E704027A3077AC322C60A3D140B3D984F647
                  C3C0D10046F79E0551160C1E91452734A704027AB0D355C056AB8576BBADA2FD
                  D530961843E038003AA57B3AA73976094F53726489DB596017EC743A2ADD6ED7
                  8B30027B029957E287FB41CBB2BCBC124867B93099D9DFD90FDAB6EDE5B5C099
                  DB9DD90FBB90AC65CF348B3633911E41CDB9F1FFC1994C06C9641237E934BEAF
                  6FFC66E6538FA07F76BF40D6894442AD57E3F15B7E3FE0C22F02E77BBF2590FB
                  49A5525889C5041EF1C3AE609205B6CC2FB05F20A5EB86BDB2B626C7EEE9EC46
                  6A48249CB77F63BE308E37736F404F182DDD4CE12F8C260000000049454E44AE
                  426082}
                ParentShowHint = False
                ShowHint = True
              end
              object btexcluirmaquina: TJvXPButton
                Left = 67
                Top = 2
                Width = 62
                Height = 20
                Hint = 'CRMi|Excluir Item|0'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Excluir'
                TabOrder = 1
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  000000110806000000D4AF2CC40000000467414D410000B18E7CFB5193000000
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
                  4022C80000034349444154384F75926B48536118C74F50561F024B85AE946549
                  5149544441D20DAA0FDDA88408FA1244949561657D286A9B5BDACC72E5A69B33
                  6F339D6DD3CDD636DB229D6EBAD46DA633CDD28A6E9A9A79E942FF9EF7945141
                  077E9CF3BEEFF3FFBDB7C39D525770F6A6AE20623B914E78880102FF3044B031
                  15B18B086259169E5AE1EF44616533D24C1E088BAA90906347BCD282930A13E2
                  6E1AF8F7992C2B3F76DD58070DD5B20C651731C1A50C4B03C8F617FF0A58FBCF
                  7159B9870964FC0AACDEE750D9BC106B9D3897EBF8AFE02CAD2C916A94B64658
                  1A9FC1E86A59C99FC11595FE9BB2DC0D7D4D0BAC34405218DC4FA077B5425713
                  E0DFACCF4613195C01A8EED642AAD2B389385E7039A364409C638620CF0AD16D
                  07927555C8AEF04157DD0693AB032555AD909BEB91A47342A4B1439C6B0165BE
                  F00232731245711B75409A6BC6B53B0F71C3E8829A0425CE3694D574A0B8EA09
                  B2E89C64062752F2EFB130240AED2B96FD2990172709945A08B20C4856972159
                  A9C3658516526AA7104914A06D429A6D449AC60241A616627951E66F01151F4D
                  54DD191216D82033D522CFEE87C9DD8E070DCFD0F7AE1BED5DEF681B0114387C
                  18EAE9C17B6F039B208117D007639B5859D227D458E99EDD38AEB4F182FEF73D
                  18D46BE1DBB01C9EF86318EEEDC3C75B2AD44586C1353F648065470551920C6D
                  9F8804A9A535382237F38240FB2BD4AF98876EC945F8A39722B0650D6AE705E3
                  5376261A56460C548772EB4705A1C4B0A89009AA49709717E456F861DF1F83C6
                  E573D19F9A84F63D9B31A84C87373A0A9511A1792C3B2A607C156AEEE1AADE89
                  A3E9265E50E8788C91DE5E746E5D0DFFAA05E83F7782A72E62325A0FC63CFD2D
                  A0670C5DE56B617E39A4748DB1E9465ED01CE8444F811AAEE94178B36D2D1AA3
                  66A169D91CBCDDB10EBE25333EBBA78D2B65E1B144B04096DF2C2E28C7B55227
                  64656E5E607DF41C4D870FC0BF20049EF92130EDDD09E3BEDD70CF9EF4BD7EE6
                  847E67D81839134C2422E32EA458C48AE291349DE37B8EDD8BD2471DB0FA5EE0
                  7ED34B546E898695C269DAFB5F69A59F05B1A7DD6553B8BC5F596E3C3187D818
                  B97859DCA1F84BE6F329EAA7F4730D8D22BA59F8214122F7EF3F145F141EB130
                  966A3711E11CC78DFF01B600CD5CCD3AD0060000000049454E44AE426082}
                ParentShowHint = False
                ShowHint = True
              end
            end
            object cxGrid7: TcxGrid
              Left = 0
              Top = 59
              Width = 1135
              Height = 286
              Align = alClient
              TabOrder = 2
              object cxGrid7DBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = dmPedido.dsMaquinas
                DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsView.GroupByBox = False
                object cxGrid7DBTableView1MAQUINA: TcxGridDBColumn
                  DataBinding.FieldName = 'MAQUINA'
                  Options.Editing = False
                end
                object cxGrid7DBTableView1HORA: TcxGridDBColumn
                  DataBinding.FieldName = 'HORA'
                  Options.Editing = False
                  Width = 92
                end
                object cxGrid7DBTableView1STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'STATUS'
                  PropertiesClassName = 'TcxComboBoxProperties'
                  Properties.Items.Strings = (
                    'Corte'
                    'Dobra')
                  Width = 71
                end
              end
              object cxGrid7Level1: TcxGridLevel
                GridView = cxGrid7DBTableView1
              end
            end
          end
          object TabSheet3: TTabSheet
            Caption = 'Chapas'
            ImageIndex = 1
            object pnlEditaChapa: TPanel
              Left = 0
              Top = 27
              Width = 1135
              Height = 57
              Align = alTop
              TabOrder = 0
              Visible = False
              object Label59: TLabel
                Left = 8
                Top = 8
                Width = 31
                Height = 13
                Caption = 'Chapa'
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
              object Label60: TLabel
                Left = 589
                Top = 8
                Width = 55
                Height = 13
                Caption = 'Quantidade'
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
              object db_codigoprd: TDBEdit
                Left = 8
                Top = 24
                Width = 97
                Height = 21
                Hint = 'C'#243'digo Auxiliar'
                CharCase = ecUpperCase
                Color = clInfoBk
                DataField = 'CODIGOPRD'
                DataSource = dmPedido.dsChapas
                TabOrder = 0
              end
              object db_nomefantasia: TDBEdit
                Left = 111
                Top = 24
                Width = 466
                Height = 21
                CharCase = ecUpperCase
                Color = clInfoBk
                DataField = 'DESCRICAO'
                DataSource = dmPedido.dsChapas
                TabOrder = 1
              end
              object db_quantidade: TDBEdit
                Left = 589
                Top = 24
                Width = 92
                Height = 21
                Hint = 'Quantidade'
                Color = clInfoBk
                DataField = 'QTDE'
                DataSource = dmPedido.dsChapas
                TabOrder = 2
              end
              object btSalvaChapa: TJvXPButton
                Left = 695
                Top = 22
                Width = 72
                Height = 24
                Hint = 'CRMi|Salvar Item|0'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Salvar'
                TabOrder = 3
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
                  1974455874536F6674776172650041646F626520496D616765526561647971C9
                  653C0000029649444154384F8D925B4F13411886FB97802E9E127F85D7865381
                  523080889C349A78A1469068344211B41028208A6201BB80064528542C184C39
                  14DA2294023D4377D9B6FBFACD54B922848B27936EE77DBE777746936D18AB20
                  9A093B1124946C83A812C82E4973A1740C97AE8DE3629988F3063174B95C9C13
                  F4C357006898C0B8E08E63C12D414EA89088F8510AE1C32476C30A02D104FF2D
                  2929EC4512D8F0CBEAB8633F71F5816D5FD05BF299C0B9B011C79D3E3FE20A85
                  6963C1A319046309EC52201A4F72718456EFFE11567D32AC8E2048026A223341
                  D84182DBE61DBE89C104FE8882E041824F660D76A88D6B47C6EAB684BA4E0FBE
                  2E8520E847542650ECAE4312F8F8264661A30D7E5A63720A32B50A1D24A93A9B
                  2E61794B428DC98DDE491F84E2619040546D6B07B8D5E383872A32360347343D
                  C9A7C7A414B602CA71D8B915C7CD57EBE89AF8036DD1472EC0F43209BAB77975
                  1D4D2F6AB2A1F4C91CCA087DF32C74F49CFDF79FAAB61574583DD0160E91808E
                  69CA19457DD726BD1B416B7D9717F59D0C0F6A4D1E9AB881EA8E7554B5BB50D9
                  B68AAA976B68B5B8A0D5BD4F0B2697A2E930910E122461E19AD76E5EF9463B09
                  2878DDB8422CE3D9E00AB20ADEA505138B610A7BFFE1399ECEC334B9BAC3C5C3
                  9514AC6871A2BCE5379AFA9790953FC00456888E10EA4C5E7EDE67A1ECF92F3C
                  EC5944665E3F347435313A1FE275253AB2FB5FF24E85DD8992A73F71AF731E99
                  B97D242815316C0F5283B46072EDF3A9304171F30FDC6DB793C00CCD3983551D
                  9A0D90C07DE606BAC65934186DC8C8E951354289757DE0FB1E06A6764F7CDF93
                  68689D41ED8B692608B08FF858D07FB208FAD1A0503C42D7D3C26F98B6F003B2
                  748374546F9199FF863E581F55EEA590994FCEC8E98E64E49ABFFD059BCC14ED
                  F64310C30000000049454E44AE426082}
                ParentShowHint = False
                ShowHint = True
              end
              object btCancelaChapa: TJvXPButton
                Left = 773
                Top = 22
                Width = 74
                Height = 24
                Hint = 'CRMi|Cancelar Item|0'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Cancelar'
                TabOrder = 4
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000002
                  9849444154384F6D535B4B1B6110CD937774BD26D9241B34C11BA85150A3C10B
                  225E10343F40744151F441577CF1C187FE937D6D359A68D55A9A74D5C4D894B6
                  D2586F20D6B6D0A79685FE81D399755B48DA0303DF86393367CE4C2CD9D8B15A
                  050A85221CB1D93433F8AD846D36C14CFB3F9878585FAFA7676771B5BA8A6B0E
                  45C1A7C5459CCB325E3434E861BB5D31D3334164F5747818B76B6B484D4C2039
                  3888E39E1E1C050248F4F6E294DEE9E96968F4BD6DB7AB26ED11DC99C917D4E9
                  8C885A6727762449DD75BB95E7D5D54A84DE874D4D88D3EF89AE2E44DC6E6C8B
                  E2A312220B2CFB92A43239D9DF8F84DF8FA824C946820922F85E0502FA5B6A14
                  ADAB434814F52D5114B880FC617212A9F171BC6E6B33C8DC254EEF98D3995164
                  CBE1F0A5A6A6906A6F47C4E5027DCBC6ECE98505636696CD9D4F5A5A70E4F120
                  5A5E8E6841414691838E0EF56330883D4140C8E1502DBCA6AB95159C90746D68
                  E88991949323BFCCCB43B4B0105A7131E2A5A57F8B84BD5EE5767919B1B23284
                  9C4ECD2870B9B46418A78D8C18051844964D32DE5456E29DDD6E14E102F7EBEB
                  4858ADD8340BA8BCE37D4ACC5E0F7766F27B51449A9CBFF678E43DBF5F7D989F
                  C72979B0E9721923C8C9D151EC1715215251C1EBF1997C03DC99C9375E2FEE1B
                  1B7147DBFA323080982461C3E592B98070505BAB9FF87CD8CBCFC7AEC773CE6E
                  9B7C03DC99C9DF5B5BF1736C0CDF9A9BB12549FA86243D9E369FA7D6DD8D4332
                  46ABA9419C92D86D322948730659F60DC9FE4146FFA24B8C919A67929479D23C
                  7FA8AA0ABBB9B9382683D2B4AA0B3ADDABB9397C9E99C1435F1FBED23532F9A9
                  DB9D79CA7FC0E7B969B5EAA192121C5068A42869B3E18C0C3BA299B749F63F9D
                  B3C1E7491E28742461DE33AF8ADC0E93610A45D6DFD962F90D33B767CF090609
                  A40000000049454E44AE426082}
                ParentShowHint = False
                ShowHint = True
              end
            end
            object pnlIncluiChapa: TPanel
              Left = 0
              Top = 0
              Width = 1135
              Height = 27
              Align = alTop
              TabOrder = 1
              object btNovaChapa: TJvXPButton
                Left = 1
                Top = 2
                Width = 60
                Height = 20
                Hint = 'CRMi|Novo Item|0'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Novo'
                TabOrder = 0
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                  0970485973000001BA000001BA01E8AB01060000001974455874536F66747761
                  7265007777772E696E6B73636170652E6F72679BEE3C1A000001D44944415438
                  4F85933D4B235114860FCA22A65A2C8514C12A96EB26A08DFF43DB45FD038258
                  88928DD8592C538928082282B8A82C16828221DB0453D9B96C580B9DC9C7E4FB
                  7BE6F59CEBCC3889AE1E78192E779EE7DC738721AECF9CA90FB3481BE183F0C3
                  ECF56C6BFC70FC1FEDD00200DEE24DC330F0A8EB30B259E4F279E40B05144C13
                  66B18862A984CDF426A297512CDD2E31032CF3337215B1689BE695E0517F5F10
                  DA0F21F82B88E9B3B012CC5C84317111046DD19D12647339480476C11283E572
                  19954A05C3DAB002FB8B7E505D09A463DE81A5A302AB55D46A35D4EB7584CE42
                  18DC257CE5487DFB49F8724CA003E704027A3077AC322C60A3D140B3D984F647
                  C3C0D10046F79E0551160C1E91452734A704027AB0D355C056AB8576BBADA2FD
                  D530961843E038003AA57B3AA73976094F53726489DB596017EC743A2ADD6ED7
                  8B30027B029957E287FB41CBB2BCBC124867B93099D9DFD90FDAB6EDE5B5C099
                  DB9DD90FBB90AC65CF348B3633911E41CDB9F1FFC1994C06C9641237E934BEAF
                  6FFC66E6538FA07F76BF40D6894442AD57E3F15B7E3FE0C22F02E77BBF2590FB
                  49A5525889C5041EF1C3AE609205B6CC2FB05F20A5EB86BDB2B626C7EEE9EC46
                  6A48249CB77F63BE308E37736F404F182DDD4CE12F8C260000000049454E44AE
                  426082}
                ParentShowHint = False
                ShowHint = True
              end
              object btExcluirChapa: TJvXPButton
                Left = 70
                Top = 2
                Width = 62
                Height = 20
                Hint = 'CRMi|Excluir Item|0'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Excluir'
                TabOrder = 1
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  000000110806000000D4AF2CC40000000467414D410000B18E7CFB5193000000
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
                  4022C80000034349444154384F75926B48536118C74F50561F024B85AE946549
                  5149544441D20DAA0FDDA88408FA1244949561657D286A9B5BDACC72E5A69B33
                  6F339D6DD3CDD636DB229D6EBAD46DA633CDD28A6E9A9A79E942FF9EF7945141
                  077E9CF3BEEFF3FFBDB7C39D525770F6A6AE20623B914E78880102FF3044B031
                  15B18B086259169E5AE1EF44616533D24C1E088BAA90906347BCD282930A13E2
                  6E1AF8F7992C2B3F76DD58070DD5B20C651731C1A50C4B03C8F617FF0A58FBCF
                  7159B9870964FC0AACDEE750D9BC106B9D3897EBF8AFE02CAD2C916A94B64658
                  1A9FC1E86A59C99FC11595FE9BB2DC0D7D4D0BAC34405218DC4FA077B5425713
                  E0DFACCF4613195C01A8EED642AAD2B389385E7039A364409C638620CF0AD16D
                  07927555C8AEF04157DD0693AB032555AD909BEB91A47342A4B1439C6B0165BE
                  F00232731245711B75409A6BC6B53B0F71C3E8829A0425CE3694D574A0B8EA09
                  B2E89C64062752F2EFB130240AED2B96FD2990172709945A08B20C4856972159
                  A9C3658516526AA7104914A06D429A6D449AC60241A616627951E66F01151F4D
                  54DD191216D82033D522CFEE87C9DD8E070DCFD0F7AE1BED5DEF681B0114387C
                  18EAE9C17B6F039B208117D007639B5859D227D458E99EDD38AEB4F182FEF73D
                  18D46BE1DBB01C9EF86318EEEDC3C75B2AD44586C1353F648065470551920C6D
                  9F8804A9A535382237F38240FB2BD4AF98876EC945F8A39722B0650D6AE705E3
                  5376261A56460C548772EB4705A1C4B0A89009AA49709717E456F861DF1F83C6
                  E573D19F9A84F63D9B31A84C87373A0A9511A1792C3B2A607C156AEEE1AADE89
                  A3E9265E50E8788C91DE5E746E5D0DFFAA05E83F7782A72E62325A0FC63CFD2D
                  A0670C5DE56B617E39A4748DB1E9465ED01CE8444F811AAEE94178B36D2D1AA3
                  66A169D91CBCDDB10EBE25333EBBA78D2B65E1B144B04096DF2C2E28C7B55227
                  64656E5E607DF41C4D870FC0BF20049EF92130EDDD09E3BEDD70CF9EF4BD7EE6
                  847E67D81839134C2422E32EA458C48AE291349DE37B8EDD8BD2471DB0FA5EE0
                  7ED34B546E898695C269DAFB5F69A59F05B1A7DD6553B8BC5F596E3C3187D818
                  B97859DCA1F84BE6F329EAA7F4730D8D22BA59F8214122F7EF3F145F141EB130
                  966A3711E11CC78DFF01B600CD5CCD3AD0060000000049454E44AE426082}
                ParentShowHint = False
                ShowHint = True
              end
            end
            object cxGrid6: TcxGrid
              Left = 0
              Top = 84
              Width = 1135
              Height = 261
              Align = alClient
              TabOrder = 2
              object cxGrid6DBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = dmPedido.dsChapas
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsView.GroupByBox = False
                object cxGrid6DBTableView1CODIGOPRD: TcxGridDBColumn
                  DataBinding.FieldName = 'CODIGOPRD'
                  Width = 105
                end
                object cxGrid6DBTableView1DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'DESCRICAO'
                  Width = 368
                end
                object cxGrid6DBTableView1QTDE: TcxGridDBColumn
                  DataBinding.FieldName = 'QTDE'
                end
              end
              object cxGrid6Level1: TcxGridLevel
                GridView = cxGrid6DBTableView1
              end
            end
          end
        end
      end
      object tsPintura: TTabSheet
        Caption = 'Pintura'
        ImageIndex = 4
        object cxGroupBox2: TcxGroupBox
          Left = 347
          Top = 207
          Caption = 'Lotes de Cores'
          TabOrder = 9
          Height = 137
          Width = 567
          object lblral32: TLabel
            Left = 31
            Top = 28
            Width = 46
            Height = 13
            Caption = 'RAL 7032'
          end
          object lblmunsell: TLabel
            Left = 31
            Top = 82
            Width = 70
            Height = 13
            Caption = 'MUNSELL N6,5'
          end
          object lblral7035: TLabel
            Left = 212
            Top = 28
            Width = 46
            Height = 13
            Caption = 'RAL 7035'
          end
          object lbllaranja: TLabel
            Left = 212
            Top = 82
            Width = 152
            Height = 13
            Caption = 'LARANJA MUNSELL 2,5 YR 6/14'
          end
          object lblpretoral: TLabel
            Left = 394
            Top = 28
            Width = 79
            Height = 13
            Caption = 'PRETO W 70730'
          end
          object lblEspecialLote: TLabel
            Left = 396
            Top = 82
            Width = 47
            Height = 13
            Caption = 'ESPECIAL'
          end
          object DBEdit5: TDBEdit
            Left = 31
            Top = 44
            Width = 161
            Height = 21
            DataField = 'LOTERAL7032'
            DataSource = dmPedido.dtsPedido
            TabOrder = 0
          end
          object DBEdit9: TDBEdit
            Left = 31
            Top = 98
            Width = 161
            Height = 21
            DataField = 'LOTEMUNSELLN65'
            DataSource = dmPedido.dtsPedido
            TabOrder = 1
          end
          object DBEdit10: TDBEdit
            Left = 212
            Top = 44
            Width = 161
            Height = 21
            DataField = 'LOTERAL7035'
            DataSource = dmPedido.dtsPedido
            TabOrder = 2
          end
          object DBEdit11: TDBEdit
            Left = 212
            Top = 98
            Width = 161
            Height = 21
            DataField = 'LOTELARANJAMUNSELL25'
            DataSource = dmPedido.dtsPedido
            TabOrder = 3
          end
          object DBEdit12: TDBEdit
            Left = 394
            Top = 44
            Width = 161
            Height = 21
            DataField = 'LOTEPRETORAL9011'
            DataSource = dmPedido.dtsPedido
            TabOrder = 4
          end
          object dbEspecialLote: TDBEdit
            Left = 396
            Top = 98
            Width = 161
            Height = 21
            DataField = 'ESPECIALLOTE'
            DataSource = dmPedido.dtsPedido
            TabOrder = 5
          end
        end
        object cxDBRadioGroup1: TcxDBRadioGroup
          Left = 18
          Top = 12
          Caption = 'Pintura Externa e Interna (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'PINTURAEXTINT'
          DataBinding.DataSource = dmPedido.dtsPedido
          Properties.ClearKey = 16449
          Properties.ImmediatePost = True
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
          TabOrder = 0
          Height = 190
          Width = 323
        end
        object cxDBRadioGroup2: TcxDBRadioGroup
          Left = 347
          Top = 11
          Caption = 'Placa de Montagem (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'PLACAMONTAGEM'
          DataBinding.DataSource = dmPedido.dtsPedido
          Properties.ClearKey = 16449
          Properties.ImmediatePost = True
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
              Caption = 'GALVANIZADA'
              Value = 'GALVANIZADA'
            end
            item
              Caption = 'ESPECIAL'
              Value = 'ESPECIAL'
            end>
          TabOrder = 1
          Height = 190
          Width = 370
          object DBEdit4: TDBEdit
            Left = 85
            Top = 132
            Width = 217
            Height = 21
            TabOrder = 0
          end
        end
        object cxDBRadioGroup3: TcxDBRadioGroup
          Left = 723
          Top = 11
          Caption = 'Base Soleira (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'BASESOLEIRA'
          DataBinding.DataSource = dmPedido.dtsPedido
          Properties.ClearKey = 16449
          Properties.ImmediatePost = True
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
          TabOrder = 2
          Height = 190
          Width = 350
        end
        object cxGroupBox1: TcxGroupBox
          Left = 18
          Top = 207
          Caption = 'Camada M'#233'dia de Pintura'
          TabOrder = 3
          Height = 137
          Width = 323
          object dbradioAbrigado: TcxDBRadioGroup
            Left = 226
            Top = 21
            Caption = 'Espessura (Ctrl + A para desmarcar)'
            DataBinding.DataField = 'CAMADAMEDIAABRIGADO'
            DataBinding.DataSource = dmPedido.dtsPedido
            Properties.ClearKey = 16449
            Properties.ImmediatePost = True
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
              end
              item
                Caption = '140 '#181'm'
                Value = '140 '#181'm'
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
            DataBinding.DataSource = dmPedido.dtsPedido
            Properties.ClearKey = 16449
            Properties.ImmediatePost = True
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
            DataBinding.DataSource = dmPedido.dtsPedido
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
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 0
            Height = 102
            Width = 84
          end
          object cxGroupBox3: TcxGroupBox
            Left = 8
            Top = 21
            Caption = 'Camada Encontrada'
            TabOrder = 3
            Height = 102
            Width = 122
            object dbcamadaencontrada1: TDBEdit
              Left = 16
              Top = 27
              Width = 90
              Height = 21
              DataField = 'CAMADAENCONTRADA1'
              DataSource = dmPedido.dtsPedido
              TabOrder = 0
            end
            object dbcamadaencontrada2: TDBEdit
              Left = 16
              Top = 62
              Width = 90
              Height = 21
              DataField = 'CAMADAENCONTRADA2'
              DataSource = dmPedido.dtsPedido
              TabOrder = 1
            end
          end
        end
        object DBEdit7: TDBEdit
          Left = 435
          Top = 171
          Width = 254
          Height = 21
          DataField = 'ESPECIALPLACAMONTAGEM'
          DataSource = dmPedido.dtsPedido
          TabOrder = 4
        end
        object DBEdit8: TDBEdit
          Left = 792
          Top = 170
          Width = 273
          Height = 21
          DataField = 'ESPECIALBASESOLEIRA'
          DataSource = dmPedido.dtsPedido
          TabOrder = 5
        end
        object DBEdit6: TDBEdit
          Left = 105
          Top = 143
          Width = 221
          Height = 21
          DataField = 'ESPECIALPINTURAEXTINT'
          DataSource = dmPedido.dtsPedido
          TabOrder = 6
        end
        object pnloculta2: TPanel
          Left = 26
          Top = 38
          Width = 300
          Height = 26
          BevelOuter = bvNone
          ParentBackground = False
          TabOrder = 7
          object cxDBCheckBox1: TcxDBCheckBox
            Left = 3
            Top = 4
            Caption = 'FUNDO PRIMER POLITHERM 25 N6,5 60'#181'm'
            DataBinding.DataField = 'FUNDOPRIMER'
            DataBinding.DataSource = dmPedido.dtsPedido
            Properties.Alignment = taLeftJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 0
            Transparent = True
          end
        end
        object pnloculta: TPanel
          Left = 22
          Top = 167
          Width = 304
          Height = 25
          BevelOuter = bvNone
          ParentBackground = False
          TabOrder = 8
          object DBEdit3: TDBEdit
            Left = 83
            Top = 0
            Width = 221
            Height = 21
            DataField = 'ESPECIALPINTURAEXTINT2'
            DataSource = dmPedido.dtsPedido
            TabOrder = 0
          end
        end
        object cxDBRadioGroup4: TcxDBRadioGroup
          Left = 347
          Top = 207
          Caption = 'Grau de Prote'#231#227'o (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'GRAUPROTECAO'
          DataBinding.DataSource = dmPedido.dtsPedido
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
          Visible = False
          Height = 137
          Width = 350
        end
        object cxDBRadioGroup5: TcxDBRadioGroup
          Left = 703
          Top = 207
          Caption = 'Forma Construtiva / Execu'#231#227'o (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'FORMACONSTRUTIVA'
          DataBinding.DataSource = dmPedido.dtsPedido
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
              Caption = '4B Fixa'
              Value = '4B Fixa / Extra'#237'vel'
            end>
          TabOrder = 11
          Visible = False
          Height = 58
          Width = 370
        end
        object cxDBRadioGroup7: TcxDBRadioGroup
          Left = 543
          Top = 207
          Caption = 'Ter'#225' Acesso Traseiro? (Ctrl + A para desmarcar)'
          DataBinding.DataField = 'ACESSOPINTURA'
          DataBinding.DataSource = dmPedido.dtsPedido
          Properties.ClearKey = 16449
          Properties.ImmediatePost = True
          Properties.Items = <
            item
              Caption = 'Sim'
              Value = 'Sim'
            end
            item
              Caption = 'N'#227'o'
              Value = 'N'#227'o'
            end>
          TabOrder = 12
          Visible = False
          Height = 137
          Width = 154
        end
        object cxDBInspecaoFinal: TcxDBRadioGroup
          Left = 920
          Top = 207
          Caption = 'Inspe'#231#227'o Final?'
          DataBinding.DataField = 'INSPECAOFINAL'
          DataBinding.DataSource = dmPedido.dtsPedido
          Properties.ClearKey = 16449
          Properties.ImmediatePost = True
          Properties.Items = <
            item
              Caption = 'Sim'
              Value = '1'
            end>
          TabOrder = 13
          Height = 137
          Width = 154
        end
      end
      object tsConstrucao: TTabSheet
        Caption = 'Constru'#231#227'o'
        ImageIndex = 9
        object cxGroupBox4: TcxGroupBox
          Left = 3
          Top = 3
          Caption = 'Detalhes Construtivos'
          TabOrder = 0
          Height = 137
          Width = 710
          object cxDBRadioGroup8: TcxDBRadioGroup
            Left = 5
            Top = 18
            Caption = 'Acesso Traseiro'
            DataBinding.DataField = 'TIPOACESSOTRASEIRO'
            DataBinding.DataSource = dmPedido.dtsPedido
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.Columns = 2
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = 'Livre'
                Value = 'Livre'
              end
              item
                Caption = 'Bloqueado'
                Value = 'Bloqueado'
              end>
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 0
            Height = 47
            Width = 201
          end
          object cxDBRadioGroup6: TcxDBRadioGroup
            Left = 5
            Top = 71
            Caption = 'Tipo de Acesso Entrada'
            DataBinding.DataField = 'ACESSOMANUTENCAOSAIDA'
            DataBinding.DataSource = dmPedido.dtsPedido
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.Columns = 2
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = 'Frontal - TC Entrada'
                Value = 'FrontalTCS'
              end
              item
                Caption = 'Traseira - TC Sa'#237'da'
                Value = 'TraseiraTCS'
              end>
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 1
            Height = 52
            Width = 308
          end
          object cxDBRadioGroupSaidaCampo: TcxDBRadioGroup
            Left = 319
            Top = 71
            Caption = 'Sa'#237'da (Campo)'
            DataBinding.DataField = 'SAIDACAMPO'
            DataBinding.DataSource = dmPedido.dtsPedido
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.Columns = 2
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = 'Inferior'
                Value = 'Inferior'
              end
              item
                Caption = 'Superior'
                Value = 'Superior'
              end>
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 2
            Height = 52
            Width = 159
          end
          object cxDBRadioGroupEntradaCampo: TcxDBRadioGroup
            Left = 212
            Top = 18
            Caption = 'Entrada (Campo)'
            DataBinding.DataField = 'ENTRADACAMPO'
            DataBinding.DataSource = dmPedido.dtsPedido
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.Columns = 4
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = 'Inferior - Cabos'
                Value = 'InferiorC'
              end
              item
                Caption = 'Superior - Cabos'
                Value = 'SuperiorC'
              end
              item
                Caption = 'Superior - Busway'
                Value = 'SuperiorB'
              end
              item
                Caption = 'Lateral - Busway'
                Value = 'LateralB'
              end>
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 3
            Height = 47
            Width = 493
          end
          object cxDBRadioGroupColunaEntrada: TcxDBRadioGroup
            Left = 483
            Top = 71
            Caption = 'Acesso Sa'#237'da Alim/Part'
            DataBinding.DataField = 'ACESSOMANUTENCAOENTRADA'
            DataBinding.DataSource = dmPedido.dtsPedido
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.Columns = 3
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = 'Parte Frontal'
                Value = 'Parte Frontal'
              end
              item
                Caption = 'Parte Traseira'
                Value = 'Parte Traseira'
              end>
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 4
            Height = 53
            Width = 222
          end
        end
        object cxGBCaracteristicaEletrica: TcxGroupBox
          Left = 2
          Top = 146
          Caption = 'Caracter'#237'sticas El'#233'tricas'
          TabOrder = 1
          Height = 222
          Width = 711
          object cxGBCorrenteNominal: TcxGroupBox
            Left = 5
            Top = 18
            Caption = 'Corrente Nominal (in)'
            TabOrder = 0
            Height = 74
            Width = 170
            object dbCorrenteNominal: TDBMemo
              Left = 8
              Top = 16
              Width = 154
              Height = 46
              DataField = 'CORRENTENOMINAL'
              DataSource = dmPedido.dtsPedido
              MaxLength = 50
              TabOrder = 0
            end
          end
          object cxGBCorrenteCurtoCircuito: TcxGroupBox
            Left = 181
            Top = 18
            Caption = 'Corrente Curto Circuito (icc|icw)'
            TabOrder = 1
            Height = 74
            Width = 176
            object dbCorrenteCurtoCircuito: TDBMemo
              Left = 8
              Top = 16
              Width = 162
              Height = 46
              DataField = 'CORRENTECC'
              DataSource = dmPedido.dtsPedido
              MaxLength = 50
              TabOrder = 0
            end
          end
          object cxGBDisjuntor: TcxGroupBox
            Left = 364
            Top = 18
            Caption = 'Modelo TC Disjuntor Principal'
            TabOrder = 2
            Height = 74
            Width = 167
            object dbDisjuntor: TDBMemo
              Left = 8
              Top = 16
              Width = 151
              Height = 46
              DataField = 'MODELODISJUNTOR'
              DataSource = dmPedido.dtsPedido
              MaxLength = 50
              TabOrder = 0
            end
          end
          object cxDBTensaoNominal: TcxDBRadioGroup
            Left = 181
            Top = 98
            Caption = 'Tens'#227'o Nominal de Opera'#231#227'o'
            DataBinding.DataField = 'TENSAONOMINAL'
            DataBinding.DataSource = dmPedido.dtsPedido
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.Columns = 5
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = '480V'
                Value = '480V'
              end
              item
                Caption = '690V'
                Value = '690V'
              end
              item
                Caption = '4.16KV'
                Value = '4.16KV'
              end
              item
                Caption = '13.8KV'
                Value = '13.8KV'
              end
              item
                Caption = '17.5KV'
                Value = '17.5KV'
              end>
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 3
            Height = 55
            Width = 525
          end
          object cxGDisjEntrada: TcxGroupBox
            Left = 539
            Top = 18
            Caption = 'Disjuntor Entrada'
            TabOrder = 4
            Height = 74
            Width = 167
            object dbDisjEntrada: TDBMemo
              Left = 8
              Top = 16
              Width = 151
              Height = 46
              DataField = 'DISJUNTORENTRADA'
              DataSource = dmPedido.dtsPedido
              MaxLength = 50
              TabOrder = 0
            end
          end
          object cxGLatPersonalizada: TcxGroupBox
            Left = 5
            Top = 98
            Caption = 'Lateral Personalizada'
            TabOrder = 5
            Height = 55
            Width = 170
            object dbLatPersonalizada: TDBEdit
              Left = 8
              Top = 19
              Width = 154
              Height = 21
              DataField = 'LATERALPERSONALIZADA'
              DataSource = dmPedido.dtsPedido
              TabOrder = 0
            end
          end
          object cxDBRPoloDisjEntrada: TcxDBRadioGroup
            Left = 5
            Top = 157
            Caption = 'Terminal Disj. Entrada CX AB'
            DataBinding.DataField = 'POLODISJUNTORENTRADA'
            DataBinding.DataSource = dmPedido.dtsPedido
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.Columns = 2
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = 'Horizontal'
                Value = 'Horizontal'
              end
              item
                Caption = 'Vertical'
                Value = 'Vertical'
              end>
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 6
            Height = 55
            Width = 170
          end
          object cxDBRPoloDisjAlimentador: TcxDBRadioGroup
            Left = 364
            Top = 157
            Caption = 'Terminal Alimentador CX AB'
            DataBinding.DataField = 'POLODISJUNTORALIMENTADOR'
            DataBinding.DataSource = dmPedido.dtsPedido
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.Columns = 2
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = 'Vertical'
                Value = 'Vertical'
              end>
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 7
            Height = 55
            Width = 167
          end
          object cxDBRadioGroupTerminalEntradaCXMO: TcxDBRadioGroup
            Left = 181
            Top = 157
            Caption = 'Terminal Disj. Entrada CX MO'
            DataBinding.DataField = 'TERMINALDISJUNTORENTRADA'
            DataBinding.DataSource = dmPedido.dtsPedido
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.Columns = 2
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = 'Frontal'
                Value = 'Frontal'
              end>
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 8
            Height = 55
            Width = 176
          end
          object cxDBRadioGroupTerminalAlimentadorCXMO: TcxDBRadioGroup
            Left = 539
            Top = 157
            Caption = 'Terminal Alimentador CX MO'
            DataBinding.DataField = 'TERMINALALIMENTADORRENTRADA'
            DataBinding.DataSource = dmPedido.dtsPedido
            ParentBackground = False
            Properties.ClearKey = 16449
            Properties.Columns = 2
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Caption = 'Frontal'
                Value = 'Frontal'
              end>
            Properties.OnChange = cxDBRadioGroup6PropertiesChange
            TabOrder = 9
            Height = 55
            Width = 167
          end
        end
      end
      object TabSheet2: TTabSheet
        Caption = 'Follow-Ups'
        ImageIndex = 6
        object cxGrid555: TcxGrid
          Left = 0
          Top = 0
          Width = 1143
          Height = 174
          Align = alTop
          TabOrder = 0
          object cxGridDBTableView44: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dtsFollowUp
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Editing = False
            OptionsView.GroupByBox = False
            object cxGrid1DBTableView11DATA: TcxGridDBColumn
              DataBinding.FieldName = 'DATA'
              Width = 134
            end
            object cxGrid1DBTableView11CONTATO: TcxGridDBColumn
              DataBinding.FieldName = 'CONTATO'
              Width = 290
            end
            object cxGrid1DBTableView11CODUSUARIO: TcxGridDBColumn
              DataBinding.FieldName = 'CODUSUARIO'
            end
          end
          object cxGridLevel44: TcxGridLevel
            GridView = cxGridDBTableView44
          end
        end
        object cxDBMemo1: TcxDBMemo
          Left = 0
          Top = 174
          Align = alClient
          DataBinding.DataField = 'DESCRICAO'
          DataBinding.DataSource = dtsFollowUp
          Properties.ReadOnly = True
          TabOrder = 1
          Height = 197
          Width = 1143
        end
      end
      object TabSheetDesvio: TTabSheet
        Caption = 'Desvios'
        ImageIndex = 7
        object cxGridDesvio: TcxGrid
          Left = 0
          Top = 0
          Width = 1143
          Height = 174
          Align = alTop
          TabOrder = 0
          object cxGridDBTableViewDesvio: TcxGridDBTableView
            PopupMenu = popDesvio
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dtsDesvio
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Editing = False
            OptionsView.GroupByBox = False
            object cxGridDBColumn4: TcxGridDBColumn
              DataBinding.FieldName = 'DATA'
              Width = 134
            end
            object cxGridDBColumn6: TcxGridDBColumn
              DataBinding.FieldName = 'CODUSUARIO'
            end
          end
          object cxGridLevelDesvio: TcxGridLevel
            GridView = cxGridDBTableViewDesvio
          end
        end
        object cxDBMemoDesvio: TcxDBMemo
          Left = 0
          Top = 174
          Align = alClient
          DataBinding.DataField = 'DESCRICAO'
          DataBinding.DataSource = dtsDesvio
          Properties.ReadOnly = True
          TabOrder = 1
          Height = 197
          Width = 1143
        end
      end
      object TabSheetInfoTecnica: TTabSheet
        Caption = 'Observa'#231#245'es'
        ImageIndex = 8
        object cxGridInfo: TcxGrid
          Left = 0
          Top = 0
          Width = 1143
          Height = 174
          Align = alTop
          TabOrder = 0
          object cxGridDBTableViewInfo: TcxGridDBTableView
            PopupMenu = popInfo
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dtsInfoTecnica
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Editing = False
            OptionsView.GroupByBox = False
            object cxGridDBColumn5: TcxGridDBColumn
              DataBinding.FieldName = 'DATA'
              Width = 134
            end
            object cxGridDBColumn7: TcxGridDBColumn
              DataBinding.FieldName = 'CODUSUARIO'
            end
          end
          object cxGridLevel45: TcxGridLevel
            GridView = cxGridDBTableViewInfo
          end
        end
        object cxDBMemoInfo: TcxDBMemo
          Left = 0
          Top = 174
          Align = alClient
          DataBinding.DataField = 'DESCRICAO'
          DataBinding.DataSource = dtsInfoTecnica
          Properties.ReadOnly = True
          TabOrder = 1
          Height = 197
          Width = 1143
        end
      end
      object TabSheet1: TTabSheet
        Caption = 'Hist'#243'rico Revis'#227'o'
        ImageIndex = 6
        object cxDBMemo2: TcxDBMemo
          Left = 0
          Top = 174
          Align = alClient
          DataBinding.DataField = 'DESCRICAO'
          DataBinding.DataSource = dmPedido.dtsRevisao
          Properties.ReadOnly = True
          TabOrder = 0
          Height = 197
          Width = 1143
        end
        object cxGridRevisao: TcxGrid
          Left = 0
          Top = 0
          Width = 1143
          Height = 174
          Align = alTop
          TabOrder = 1
          object cxGridDBTableViewRevisao: TcxGridDBTableView
            PopupMenu = PopupMenu2
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dmPedido.dtsRevisao
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Editing = False
            OptionsView.GroupByBox = False
            object cxGridDBColumn1: TcxGridDBColumn
              DataBinding.FieldName = 'DATA'
              Width = 134
            end
            object cxGridDBColumn2: TcxGridDBColumn
              DataBinding.FieldName = 'USUARIO'
              Width = 290
            end
            object cxGridDBColumn3: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAOREVISAO'
              Width = 51
            end
            object cxGridDBTableViewRevisaoColumn1: TcxGridDBColumn
              DataBinding.FieldName = 'DATAALTERACAO'
            end
            object cxGridDBTableViewRevisaoColumn2: TcxGridDBColumn
              DataBinding.FieldName = 'USUARIOALTERACAO'
            end
          end
          object cxGridLevel4_: TcxGridLevel
            GridView = cxGridDBTableViewRevisao
          end
        end
      end
    end
    object pgMOV: TPageControl
      Left = 0
      Top = 409
      Width = 1151
      Height = 316
      ActivePage = tsProdutos
      Align = alBottom
      TabOrder = 1
      TabStop = False
      object tsProdutos: TTabSheet
        Caption = 'Itens'
        object JvNetscapeSplitter2: TJvNetscapeSplitter
          Left = 966
          Top = 45
          Width = 9
          Height = 243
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
          Width = 1143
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
          object btnConsProd: TJvXPButton
            Left = 269
            Top = 9
            Width = 33
            Height = 28
            Hint = 'CRMi|Consulta Produto'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 4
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
          object btnAdiantar: TJvXPButton
            Left = 308
            Top = 9
            Width = 33
            Height = 28
            Hint = 'CRMi|Adiantar Acess'#243'rio'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 5
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              BC49444154384FAD8E4D0EC22010467B28CFC1154C34EACA780C2CE002EBDE2D
              2BAD89916D17AE0D37F02863A68284D20AFE7CC94B807CF398E25D166404296C
              B53F58B89B066E7A1F71553C4F80E5F37619716493EF0597DD0A6A311B14BC1E
              B180AB1ED6E3809A4FE1B499070277088C584861ABED6030FC699CE027496EFE
              F29917104220455BF471772F30C680D63A4229D51574654F0196A594116559F6
              6D10664850551570CEF304B82AA53480310642883C410A5BED49513C00B4A611
              6A9787FFAE0000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnAdiantarClick
          end
          object btnDesmembrar: TJvXPButton
            Left = 347
            Top = 9
            Width = 33
            Height = 28
            Hint = 'CRMi|Desmembrar Pedido'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 6
            AutoGray = False
            Glyph.Data = {
              07544269746D617036040000424D360400000000000036000000280000001000
              0000100000000100200000000000000400000000000000000000000000000000
              0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF00FF00FF00FF00FF00DCDCDD00AEAEAE00ACADAE00AAABAB00A9ABAB00AAAB
              AB00AAABAB00AAABAB00AAABAB00AAAAAB00A5A6A600C5C5C500FF00FF00FF00
              FF00FF00FF00FF00FF009C9C9B0097989B0095A5C900B3B3B700B8B6B400B7B6
              B400B7B6B400B7B6B400B7B6B400BAB9B800B1B0AF0089888800DADADA00FF00
              FF00FF00FF00FF00FF009F9F9D00BABCC100B6CDFF00F8F5F500FDF5F100FCF6
              F100FCF6F100FCF6F100FCF6F100FFF9F400FCF4F100A4A1A000D0CFD000FF00
              FF00FF00FF00FF00FF00A0A0A000C0C1C600B1C8FA00F1EFF300F8F4F000F8F3
              F000F8F3F000F8F3F000F8F3F000FAF5F200F6F1EF00A3A1A000D2D3D200FF00
              FF00FF00FF00FF00FF00A1A1A000B7B9BE00B0C6F900EFECEC00F5EEE900F3ED
              EA00F3EDEA00F3EDEA00F3EDEA00F6F0EC00F3ECE800A3A2A000D3D3D300FF00
              FF00FF00FF00FF00FF009F9F9F00C0C1C500B1C7FA00F1EEF200F7F2EF00F7F2
              F000F7F2F000F7F2F000F7F2F000F9F4F100F4F0ED00A2A0A000D2D2D200FF00
              FF00FF00FF00FF00FF00A2A2A100B3B5B900AFC5F800EEEAE900F3EBE600F1EA
              E700F1EAE700F1EAE700F1EAE700F5EDE900F1EAE500A5A2A200D2D2D200FF00
              FF00FF00FF00FF00FF00A0A09F00BBBDC100B0C7FB00EFEDF000F7F1EC00F5F0
              ED00F5F0ED00F5F0ED00F5F0ED00F9F4F100F4EEEC00A3A1A000D2D2D200FF00
              FF00FF00FF00FF00FF00A1A1A000BCBDC100B0C7F800EFEDED00F5EFEA00F4EF
              EB00F4EFEB00F4EFEB00F4EFEB00F6F1ED00F2EDE900A3A1A000D3D3D300FF00
              FF00FF00FF00FF00FF00A2A2A100CECBCD00B3C9FC00EFECED00F5EFEA00F4EE
              EB00F4EEEB00F4EEEB00F4EEEB00F7F1ED00F3EDE900A3A1A000D3D3D300FF00
              FF00FF00FF00FF00FF00A2A1A000CDCDD000B2CAFD00F1F1F500FAF7F300F9F6
              F300F9F6F300F9F6F300F9F6F300FAF7F500F7F3F000A09F9F00D2D2D200FF00
              FF00FF00FF00FF00FF00A6A5A500D5D7DB00B2CBFF00F7FBFF00FF00FF00FF00
              FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF009E9E9E00D0D0D000FF00
              FF00FF00FF00FF00FF009B9B9A00ADAEB100A8BBE200CACDD200D1D0CF00D0D0
              D000D0D0D000D0D0D000D0D0D000D2D2D200C9C9C9008B8B8B00D7D7D700FF00
              FF00FF00FF00FF00FF00D9D9D8009E9E9E009B9B9C009B9B9B009B9A9A009A9A
              9A009A9A9A009A9A9A009A9A9A009A9A9A0095959500BCBCBC00FF00FF00FF00
              FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF00}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnDesmembrarClick
          end
        end
        object Panel6: TPanel
          Left = 975
          Top = 45
          Width = 168
          Height = 243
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
            Transparent = True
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
            Transparent = True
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
            Transparent = True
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
            Transparent = True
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
            DataSource = dmPedido.dtsPedido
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
            DataSource = dmPedido.dtsPedido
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
            Left = 6
            Top = 50
            Width = 145
            Height = 20
            Hint = '% de Desconto da Condi'#231#227'o de Pagamento'
            TabStop = False
            BorderStyle = bsNone
            Color = clWhite
            DataField = 'VALORIPI'
            DataSource = dmPedido.dtsPedido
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
            DataSource = dmPedido.dtsPedido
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
          Width = 966
          Height = 243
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
            DataController.DataSource = dmPedido.dtsItemPedido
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
      object TabAdiantamento: TTabSheet
        Caption = 'Adiantamento'
        ImageIndex = 1
        object panelbotoes: TPanel
          Left = 0
          Top = 243
          Width = 1143
          Height = 45
          Align = alBottom
          TabOrder = 0
          object lblStatus: TJvLabel
            Left = 798
            Top = 4
            Width = 105
            Height = 13
            CustomHint = dmPrincipal.BalloonHint1
            Alignment = taCenter
            Caption = 'Desmembrar para:'
            Color = clSilver
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = True
            Visible = False
            WordWrap = True
            HotTrackFont.Charset = DEFAULT_CHARSET
            HotTrackFont.Color = clWindowText
            HotTrackFont.Height = -11
            HotTrackFont.Name = 'MS Sans Serif'
            HotTrackFont.Style = []
          end
          object Label40: TLabel
            Left = 2
            Top = 1
            Width = 68
            Height = 13
            Caption = 'Data Entrega:'
          end
          object btdesmembrar: TJvXPButton
            Left = 748
            Top = 5
            Width = 44
            Height = 37
            Hint = 'Desmembrar'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 0
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              BC49444154384FAD8E4D0EC22010467B28CFC1154C34EACA780C2CE002EBDE2D
              2BAD89916D17AE0D37F02863A68284D20AFE7CC94B807CF398E25D166404296C
              B53F58B89B066E7A1F71553C4F80E5F37619716493EF0597DD0A6A311B14BC1E
              B180AB1ED6E3809A4FE1B499070277088C584861ABED6030FC699CE027496EFE
              F29917104220455BF471772F30C680D63A4229D51574654F0196A594116559F6
              6D10664850551570CEF304B82AA53480310642883C410A5BED49513C00B4A611
              6A9787FFAE0000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            Visible = False
          end
          object cbStatus: TJvComboBox
            Left = 798
            Top = 20
            Width = 194
            Height = 21
            Style = csDropDownList
            TabOrder = 1
            Text = ''
            Visible = False
          end
          object btcanceladesm: TJvXPButton
            Left = 1043
            Top = 9
            Width = 40
            Height = 32
            Hint = 'Cancelar'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 2
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C000001E549444154384FA5925B4B1B411886F75614142D5A2A52E9D1B44A
              4212698CD14262D99884D6A60783564A6D4B0FFFD30B0FE0DF28664349C26677
              B33BF3746663D2DDA637A5172FC30CF3BCDFBCDF3706F05F1A3F340C2B3CBE96
              88CBFAF37E6CA3B64D1E3F806FEFE0EB21F2CB01F27303F9F12DF2C36B828777
              F00DA31365C6E1EF47609690D92C329D46A45288B53582428EE0E805FDFBB771
              F4DD9841143E6CC0E525B25E47249388D555826A157971815F2BE3EFEFE2DD5D
              C2BE36191A0C9EAC2A6B986E175A2D825A8DA052014B45EF74906767F4938FE8
              BF2CD20DD1884198379341ECED85F0D024948695497F7B1B776101EFF953DA51
              03DD61F969FF775EF5E421184AC1DED616EEFC3CCEDC1C6EB5F01783E33783BC
              890441B91C33D0D5BD7C1E677696DEF4346E39376E20DED7095656084C739459
              AF1AA6DD465E5DE1A8C9D89393B8CFD6F9193550B345A811F94FD2C8F3F341D5
              66136F731377632384A532112727F4966EE2943271034FFD303D5FBF51C1378B
              88D3D310D6797B333338BAB90A76D653383B593A8B376819C68F918196FA1C96
              9E6FFFD50E5EE2DE28AF3D35853D3181BDA81AA82AB72370CC404B7D0ECB5EBE
              85572BE0EEE671CD5C98D72965718AE931582B66A0A5BA6BE90E0FA5B36A2950
              4B8D267E3FB6F97761FC02E795B883B1BD37350000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            Visible = False
          end
          object btconfirmadesm: TJvXPButton
            Left = 998
            Top = 9
            Width = 39
            Height = 32
            Hint = 'Confirmar'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 3
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
              0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
              72650041646F62652046697265776F726B734FB31F4E000002EC49444154384F
              AD935D48537114C08FCEED6D1826A8F30B1F52105BF621A10F411896B027A174
              62A815D3A27A705031B5B24C4B2DFB323FA366339D1B2E2CB3C4088DA2462F69
              1F04CD1E4452902D92C2C03C9D736F77DEB9DB4BF4871FF7FECFFEE7C739E7FE
              0788F85F510CCA197D37BAD6FCCABCA9EC65D956D3B86943FBF376ADD23909C5
              2053FDBA7A87E199E1A17E44FF3DE14102EA0675A873E930C995E44B1B48B367
              39B2B628E5050598A217456DA923A9A819D020D801A197E821EE1056C0306B18
              46582330B62BB66A756EC086C91BCFB3470D4521F4533223096D040B6F12D788
              66C0D09650D45CD4D4CBF30364854F0B0FC70DC7892207219775135D80192D19
              58D15F81169705E33BE2111A286E819D41C2C6BE466DFAE3741F38E980928C5A
              555D50A1C7E3A1E388733FE650DBAC45A8A7DF4EC204D0628F5F987B3FB72072
              3032B84D96DD22A8CDD2EE527609CBE03220D450BC8EA8264A6023855784FA7B
              FA36FF47E823EE123C3396D1DC34751A9CFA3CC52E1C9B1E43384BF15AE20C51
              4598E0107BFCC24467A253E5500995A96FAB11AED2A1CB44ABF82CB795B30B97
              7F2D63667726B729CA4E119584096AD9E317EAFA74FD2A3B09A9AAE49E6474BF
              75A3FB831BB31DD94205531EB13AFB845D9471BBFCE4762DC43EA8618F5F18DE
              11DEA4EA25210D1F3A018D6346CE47AFCF8B9D8F3A71F1DB227AE7BD98D29A22
              4A58C6ADF2FB716237F0805784EA4A754E8835449C1909F99EE50FE5E3D2D725
              5C985F40DF8C0F1B9E3488ED493286DF8FC2326C867501425A6134B7F7C2C5E5
              B95D27CE53A54E23CE7E9CC5C9379318D314230A2599D46E210CFB3DD28BB0D9
              0F3970850EDC20F8833411F4358B6DC558622B1193E532AECE043F613DA4290A
              85C041300B97F512C1FF82737F12E595F19E8565C4362808C8976FFCC13D5004
              C7E00B9CA604BE1AFC6409C34233B1173E4106EC0ACA5D1D90A08946431E9C80
              5218A74A66081F1C806930C2286C872334F370C53CA5E06A68AD21A2FF2691A3
              18FC77107E034364849AF19183EB0000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            Visible = False
          end
          object JvXPButton2: TJvXPButton
            Left = 212
            Top = 7
            Width = 76
            Height = 32
            Hint = 'Cancelar'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Cancelar'
            TabOrder = 4
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C000001E549444154384FA5925B4B1B411886F75614142D5A2A52E9D1B44A
              4212698CD14262D99884D6A60783564A6D4B0FFFD30B0FE0DF28664349C26677
              B33BF3746663D2DDA637A5172FC30CF3BCDFBCDF3706F05F1A3F340C2B3CBE96
              88CBFAF37E6CA3B64D1E3F806FEFE0EB21F2CB01F27303F9F12DF2C36B828777
              F00DA31365C6E1EF47609690D92C329D46A45288B53582428EE0E805FDFBB771
              F4DD9841143E6CC0E525B25E47249388D555826A157971815F2BE3EFEFE2DD5D
              C2BE36191A0C9EAC2A6B986E175A2D825A8DA052014B45EF74906767F4938FE8
              BF2CD20DD1884198379341ECED85F0D024948695497F7B1B776101EFF953DA51
              03DD61F969FF775EF5E421184AC1DED616EEFC3CCEDC1C6EB5F01783E33783BC
              890441B91C33D0D5BD7C1E677696DEF4346E39376E20DED7095656084C739459
              AF1AA6DD465E5DE1A8C9D89393B8CFD6F9193550B345A811F94FD2C8F3F341D5
              66136F731377632384A532112727F4966EE2943271034FFD303D5FBF51C1378B
              88D3D310D6797B333338BAB90A76D653383B593A8B376819C68F918196FA1C96
              9E6FFFD50E5EE2DE28AF3D35853D3181BDA81AA82AB72370CC404B7D0ECB5EBE
              85572BE0EEE671CD5C98D72965718AE931582B66A0A5BA6BE90E0FA5B36A2950
              4B8D267E3FB6F97761FC02E795B883B1BD37350000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = JvXPButton2Click
          end
          object JvXPButton3: TJvXPButton
            Left = 129
            Top = 7
            Width = 77
            Height = 32
            Hint = 'Confirmar'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Confirmar'
            TabOrder = 5
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
              0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
              72650041646F62652046697265776F726B734FB31F4E000002EC49444154384F
              AD935D48537114C08FCEED6D1826A8F30B1F52105BF621A10F411896B027A174
              62A815D3A27A705031B5B24C4B2DFB323FA366339D1B2E2CB3C4088DA2462F69
              1F04CD1E4452902D92C2C03C9D736F77DEB9DB4BF4871FF7FECFFEE7C739E7FE
              0788F85F510CCA197D37BAD6FCCABCA9EC65D956D3B86943FBF376ADD23909C5
              2053FDBA7A87E199E1A17E44FF3DE14102EA0675A873E930C995E44B1B48B367
              39B2B628E5050598A217456DA923A9A819D020D801A197E821EE1056C0306B18
              46582330B62BB66A756EC086C91BCFB3470D4521F4533223096D040B6F12D788
              66C0D09650D45CD4D4CBF30364854F0B0FC70DC7892207219775135D80192D19
              58D15F81169705E33BE2111A286E819D41C2C6BE466DFAE3741F38E980928C5A
              555D50A1C7E3A1E388733FE650DBAC45A8A7DF4EC204D0628F5F987B3FB72072
              3032B84D96DD22A8CDD2EE527609CBE03220D450BC8EA8264A6023855784FA7B
              FA36FF47E823EE123C3396D1DC34751A9CFA3CC52E1C9B1E43384BF15AE20C51
              4598E0107BFCC24467A253E5500995A96FAB11AED2A1CB44ABF82CB795B30B97
              7F2D63667726B729CA4E119584096AD9E317EAFA74FD2A3B09A9AAE49E6474BF
              75A3FB831BB31DD94205531EB13AFB845D9471BBFCE4762DC43EA8618F5F18DE
              11DEA4EA25210D1F3A018D6346CE47AFCF8B9D8F3A71F1DB227AE7BD98D29A22
              4A58C6ADF2FB716237F0805784EA4A754E8835449C1909F99EE50FE5E3D2D725
              5C985F40DF8C0F1B9E3488ED493286DF8FC2326C867501425A6134B7F7C2C5E5
              B95D27CE53A54E23CE7E9CC5C9379318D314230A2599D46E210CFB3DD28BB0D9
              0F3970850EDC20F8833411F4358B6DC558622B1193E532AECE043F613DA4290A
              85C041300B97F512C1FF82737F12E595F19E8565C4362808C8976FFCC13D5004
              C7E00B9CA604BE1AFC6409C34233B1173E4106EC0ACA5D1D90A08946431E9C80
              5218A74A66081F1C806930C2286C872334F370C53CA5E06A68AD21A2FF2691A3
              18FC77107E034364849AF19183EB0000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = JvXPButton3Click
          end
          object dtEntrega: TJvDateEdit
            Left = 2
            Top = 16
            Width = 121
            Height = 21
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 6
          end
        end
        object Panel9: TPanel
          Left = 0
          Top = 0
          Width = 1143
          Height = 243
          Align = alClient
          BevelOuter = bvNone
          Caption = 'Panel9'
          TabOrder = 1
          object pnlPadrao: TPanel
            Left = 403
            Top = 0
            Width = 370
            Height = 243
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 0
            object Label38: TLabel
              Left = 0
              Top = 0
              Width = 370
              Height = 13
              CustomHint = dmPrincipal.BalloonHint1
              Align = alTop
              Caption = ' Acess'#243'rios Padr'#245'es'
              Color = clBlack
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWhite
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = True
              ExplicitWidth = 116
            end
            object cxGrid2: TcxGrid
              Left = 0
              Top = 13
              Width = 370
              Height = 230
              CustomHint = dmPrincipal.BalloonHint1
              Align = alClient
              TabOrder = 0
              object cxGridDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = dmPedido.dsPadraoParcial
                DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsData.Deleting = False
                OptionsData.Inserting = False
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                object cxGridDBTableView1SEL: TcxGridDBColumn
                  DataBinding.FieldName = 'SEL'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.ImmediatePost = True
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = '1'
                  Properties.ValueUnchecked = '0'
                  Width = 20
                end
                object cxGridDBTableView1DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'DESCRICAO'
                  Options.Editing = False
                  Width = 260
                end
                object cxGridDBTableView1QTDE: TcxGridDBColumn
                  DataBinding.FieldName = 'QTDE'
                  Options.Editing = False
                  Width = 40
                end
                object cxGridDBTableView1VALOR: TcxGridDBColumn
                  DataBinding.FieldName = 'VALOR'
                  Width = 80
                end
              end
              object cxGridLevel1: TcxGridLevel
                GridView = cxGridDBTableView1
              end
            end
          end
          object cxGrid4: TcxGrid
            Left = 0
            Top = 0
            Width = 403
            Height = 243
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxGridDBTableView3: TcxGridDBTableView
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
              DataController.DataSource = dmPedido.dtsItemPedido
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
              OptionsData.Inserting = False
              OptionsSelection.MultiSelect = True
              OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object cxGridDBTableView3SEL: TcxGridDBColumn
                DataBinding.FieldName = 'SEL'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = '1'
                Properties.ValueUnchecked = '0'
                Width = 20
              end
              object cxGridDBTableView3DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'DESCRICAO'
                Options.Editing = False
                Width = 280
              end
              object cxGridDBTableView3QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'QUANTIDADE'
                Options.Editing = False
                Width = 40
              end
              object cxGridDBTableView3VALORUNITARIO: TcxGridDBColumn
                DataBinding.FieldName = 'VALORUNITARIO'
              end
              object cxGridDBTableView3VALORTOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'VALORTOTAL'
              end
            end
            object cxGridLevel3: TcxGridLevel
              GridView = cxGridDBTableView3
            end
          end
          object pnlExtra: TPanel
            Left = 773
            Top = 0
            Width = 370
            Height = 243
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 2
            object Label39: TLabel
              Left = 0
              Top = 0
              Width = 370
              Height = 13
              Align = alTop
              Caption = ' Acess'#243'rios Extras'
              Color = clBlack
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWhite
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = True
              ExplicitWidth = 105
            end
            object cxGrid3: TcxGrid
              Left = 0
              Top = 13
              Width = 370
              Height = 230
              Align = alClient
              TabOrder = 0
              object cxGridDBTableView2: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = dmPedido.dsExtraParcial
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsData.Deleting = False
                OptionsData.Inserting = False
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                object cxGridDBTableView2SEL: TcxGridDBColumn
                  DataBinding.FieldName = 'SEL'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.ImmediatePost = True
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = '1'
                  Properties.ValueUnchecked = '0'
                  Width = 20
                end
                object cxGridDBTableView2descricao: TcxGridDBColumn
                  DataBinding.FieldName = 'descricao'
                  Options.Editing = False
                  Width = 260
                end
                object cxGridDBTableView2qtde: TcxGridDBColumn
                  DataBinding.FieldName = 'qtde'
                  Options.Editing = False
                  Width = 40
                end
                object cxGridDBTableView2valor: TcxGridDBColumn
                  DataBinding.FieldName = 'valor'
                  Width = 80
                end
              end
              object cxGridLevel2: TcxGridLevel
                GridView = cxGridDBTableView2
              end
            end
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
          Width = 1143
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
            OnClick = JvXPButton5Click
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
            OnClick = JvXPButton6Click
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
            OnClick = JvXPButton7Click
          end
        end
        object cxGrid9: TcxGrid
          Left = 0
          Top = 45
          Width = 1143
          Height = 243
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object cxGridDBTableView6: TcxGridDBTableView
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
  object ImageList1: TImageList
    Left = 48
    Top = 305
    Bitmap = {
      494C010109000E00780510001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000003000000001002000000000000030
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000042424200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400424242000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484004242
      4200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004242420084848400000084000000840000005A0000005A00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084848400000084000000FF00000084000000840000005A00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000084000000FF000000FF000000FF000000840000008400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00004242FF000000FF000000FF000000FF000000840000008400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00C6C6FF004242FF00000084000000FF000000840000005A000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF004242FF0000008400FFFFFF000000FF000000FF00000084000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000008400000084000000840000008400FFFFFF000000FF00424242000000
      840000005A0000005A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000840000008400000084000000
      FF000000840000005A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000084004242FF000000
      FF00000084000000840084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000008400FFFFFF004242
      FF00000084008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000084000000
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000067B06002398230000000000000000000000
      000000000000000000000000000000000000FFFFFF0052ADFF0018529400185A
      9C00185A9C00185A9C00185AA500185AA500185A9C00185A9C00185294001852
      940018528C00184A84004AADFF00FFFFFF000000000000000000B5A5A5008463
      6300845A6300845A6300845A6300845A6300845A6300845A6300845A6300845A
      6300845A6300845A63008C5A5A0000000000FFFFFF0052ADFF0018529400185A
      9C00185A9C00185A9C00185AA500185AA500185A9C00185A9C00185294001852
      940018528C00184A84004AADFF00FFFFFF000000000000000000000000000000
      00000000000000000000000000000098000011730B0023982300000000000000
      000000000000000000000000000000000000FFFFFF00185AA500186BBD001873
      CE001873CE001873CE001873CE001873CE001873CE001873CE001873CE00186B
      C600186BBD00185AA500104A7B00FFFFFF000000000008CEE70000B5DE0000BD
      E70000BDE70000BDE70000C6EF0008B5DE0010B5DE0000BDEF0000BDE70000BD
      E70000BDE70000BDE700298C9C008C524A00FFFFFF00185AA500186BBD001873
      CE001873CE001873CE001873CE001873CE001873CE001873CE001873CE00186B
      C600186BBD00185AA500104A7B00FFFFFF000000000000000000000000000000
      00000000000000000000000000000084000011840B000B6A0B00239823000000
      000000000000000000000000000000000000FFFFFF001863AD001873CE00187B
      DE00187BDE00187BE7001884E700188CF700188CF700188CF700188CF700187B
      DE00186BC6001863AD0018528C00FFFFFF000000000063E7EF0000C6EF0000D6
      FF0000CEF70000CEF70000CEEF0010424A001042420018C6E70000CEF70000CE
      F70000D6FF0000CEF70021ADAD00AD848400FFFFFF001863AD001873CE00187B
      DE00187BDE00187BE7001884E700188CF700188CF700188CF700188CF700187B
      DE00186BC6001863AD0018528C00FFFFFF000000000000000000000000000000
      00000000000000000000000000000084000003730000036A0000037306002398
      230000000000000000000000000000000000FFFFFF00186BC600187BDE001884
      EF00FFFFFF0084C6FF00188CF700188CF700188CF700188CF70084C6FF00FFFF
      FF001873CE00186BBD0018529400FFFFFF00000000000000000008CEE70008DE
      FF0000D6FF0000D6FF0000D6EF000842520018394A0008CEE70000D6FF0000D6
      FF0010EFFF0000CEF7006B5A5A0000000000FFFFFF00186BC600187BDE001884
      EF001884EF001884EF0084C6FF00188CF700188CF700188CF700188CF7001884
      E7001873CE00186BBD0018529400FFFFFF000098000050D4500038E038002AD4
      2A000BB60B0000A1030000A100000373030000730000117B1100489848000660
      060023982300000000000000000000000000FFFFFF001873CE001884E700188C
      F700188CFF00FFFFFF0084C6FF00188CF700188CF70084C6FF00FFFFFF001884
      E7001873D600186BC600185A9C00FFFFFF00000000000000000063E7EF0000CE
      EF0000DEFF0000D6FF0000DEFF0000E7F70000E7F70000DEFF0000D6FF0000DE
      FF0008DEFF0008C6E7008C6B6B0000000000FFFFFF001873CE001884E700188C
      F700188CFF0084C6FF00FFFFFF0084C6FF00188CF700188CF700188CF7001884
      E7001873D600186BC600185A9C00FFFFFF000084030048E048000BCA0B0003B6
      000000AB000000A10000008F00000073000000730300006A000011730B004898
      48000B600B00239823000000000000000000FFFFFF00187BDE00188CF700188C
      FF00188CF700188CF700FFFFFF0084C6FF0084C6FF00FFFFFF00188CF7001884
      E7001873D6001873CE00185AA500FFFFFF0000000000000000000000000008CE
      E70010EFFF0000DEFF0000DEFF0008BDC60008BDD60000E7FF0000DEFF0018F7
      FF0000D6EF006B5A5A000000000000000000FFFFFF00187BDE00188CF700188C
      FF0084C6FF00FFFFFF0084C6FF00FFFFFF0084C6FF00188CF700188CF7001884
      E7001873D6001873CE00185AA500FFFFFF00067B030048E0480000C0000000B6
      000000AB000000A10000009800000084000000730300006A0000006000000B60
      1100489848000B600B002398230000000000FFFFFF001884E700188CFF00188C
      F700188CF700188CF700188CF700FFFFFF0084C6FF00188CF7001884EF00187B
      DE001873CE001873CE001863AD00FFFFFF0000000000000000000000000063E7
      EF0008DEFF0008E7FF0000E7FF00086B7300396B7B0000EFFF0010EFFF0010EF
      FF0008C6E7008C6B6B000000000000000000FFFFFF001884E700188CFF0084C6
      FF00FFFFFF0084C6FF00188CF700188CF700FFFFFF0084C6FF001884EF00187B
      DE001873CE001873CE001863AD00FFFFFF00008F000048E0500000C0000003B6
      000000AB000000A1000000980000007B000000730300006A0000006A00000060
      000016731C00489848000B60110023982300FFFFFF001884EF00188CFF00188C
      FF00188CF700188CF70084C6FF00FFFFFF00FFFFFF0084C6FF001884E7001873
      D6001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      000008CEE70008EFFF0000EFF700086B7300396B7B0000EFF70018F7FF0000E7
      FF006B5A5A00000000000000000000000000FFFFFF001884EF00188CFF00188C
      FF0084C6FF00188CF700188CF700188CF700188CF700FFFFFF0084C6FF001873
      D6001873CE001873CE001863AD00FFFFFF000384000050E0500000C0000003B6
      000000AB000000A1000000980000007B030000730300006A0000006000000058
      000023731C00489848000B58160023982300FFFFFF00188CFF002194FF002194
      FF00188CFF0084C6FF00FFFFFF001884F7001884EF00FFFFFF0084C6FF001873
      CE001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      000063E7EF0000E7F70000E7EF0010424A003110180000D6E70010EFFF0008C6
      E7008C6B6B00000000000000000000000000FFFFFF00188CFF002194FF002194
      FF00188CFF00188CFF00188CF7001884F7001884EF001884EF00FFFFFF0084C6
      FF001873CE001873CE001863AD00FFFFFF000084000048E0480000C0000003B6
      000000AB000000A10000008F0000007B0000007B0000006A000003600300166A
      0B00489848000B6011002398230000000000FFFFFF00188CFF0039A5FF0039A5
      FF0084C6FF00FFFFFF00188CFF00188CFF001884EF001884E700FFFFFF0084C6
      FF001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      00000000000008CEE70008DEDE00080000003110180021B5BD0008DEEF006B5A
      5A0000000000000000000000000000000000FFFFFF00188CFF0039A5FF0039A5
      FF002194FF001894FF00188CFF00188CFF001884EF001884E700187BDE00FFFF
      FF0084C6FF001873CE001863AD00FFFFFF00007B030050EA48000BCA0B0003B6
      000000AB000000A1000000980300037B000000730000006A000006730B004898
      480006600B00239823000000000000000000FFFFFF002194FF0052ADFF004AAD
      FF00FFFFFF002194FF002194FF001894FF00188CF7001884EF001884E700FFFF
      FF001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      00000000000063E7EF0008E7EF00085252001042420018E7E70008C6E7008C6B
      6B0000000000000000000000000000000000FFFFFF002194FF0052ADFF004AAD
      FF00299CFF002194FF002194FF001894FF00188CF7001884EF001884E700187B
      DE00FFFFFF001873CE001863AD00FFFFFF000098000060D4600040E040002AD4
      2A000BB60B0000A1030000980000007B0000007B00000B7B1100489848000660
      060023982300000000000000000000000000FFFFFF0039A5FF006BBDFF0052AD
      FF0039A5FF00319CFF00299CFF00299CFF002194FF00188CFF001884F7001884
      EF00187BDE001873CE001863AD00FFFFFF000000000000000000000000000000
      0000000000000000000063E7EF0008F7FF0018FFFF0000F7FF006B5A5A000000
      000000000000000000000000000000000000FFFFFF0039A5FF006BBDFF0052AD
      FF0039A5FF00319CFF00299CFF00299CFF002194FF00188CFF001884F7001884
      EF00187BDE001873CE001863AD00FFFFFF000000000000000000000000000000
      00000000000000000000000000000084000000730000036A0000037306002398
      230000000000000000000000000000000000FFFFFF004AADFF0084C6FF006BBD
      FF0052ADFF004AADFF0039A5FF00319CFF00299CFF002194FF001894FF00188C
      F7001884EF001873CE00185A9C00FFFFFF000000000000000000000000000000
      0000000000000000000063E7EF0008F7F70010FFFF0008C6E7008C6B6B000000
      000000000000000000000000000000000000FFFFFF004AADFF0084C6FF006BBD
      FF0052ADFF004AADFF0039A5FF00319CFF00299CFF002194FF001894FF00188C
      F7001884EF001873CE00185A9C00FFFFFF000000000000000000000000000000
      0000000000000000000000000000067B03000B7B0B000B730B00239823000000
      000000000000000000000000000000000000FFFFFF00ADDEFF004AADFF00319C
      FF002194FF00188CFF00188CFF00188CF700188CF7001884EF001884E700187B
      DE001873CE00186BBD0063B5FF00FFFFFF000000000000000000000000000000
      000000000000000000000000000008CEE70010F7F7007BB5B500000000000000
      000000000000000000000000000000000000FFFFFF00ADDEFF004AADFF00319C
      FF002194FF00188CFF00188CFF00188CF700188CF7001884EF001884E700187B
      DE001873CE00186BBD0063B5FF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000008400000B7B0B0023982300000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      000000000000000000000000000063DEEF0063DEEF0000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000117B11002398230000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000073849C0000428C000000
      000000000000000000000000000000000000FFFFFF0052ADFF0018529400185A
      9C00185A9C00185A9C00185AA500185AA500185A9C00185A9C00185294001852
      940018528C00184A84004AADFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000FF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002173AD001873AD0029528400297BB50029A5D600295A
      8C00005294000863A5000000000000000000FFFFFF00185AA500186BBD001873
      CE001873CE001873CE001873CE001873CE001873CE001873CE001873CE00186B
      C600186BBD00185AA500104A7B00FFFFFF000000000000000000000000000000
      0000008000008000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000FF000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000004AADDE0042B5E7000863A5002994CE0031ADDE00086B
      AD001094C6001094CE000000000000000000FFFFFF001863AD001873CE00187B
      DE00187BDE00187BE700187BE700188CFF00188CFF00188CFF00188CFF00187B
      DE00186BC6001863AD0018528C00FFFFFF000000000000000000000000000080
      0000008000000080000080000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF000000FF000000FF000000FF000000FF000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000021529400298CC6004ABDEF0042BDEF0042B5E70031ADDE0029A5
      DE0018A5D6001094C60000428C0052638400FFFFFF00186BC600187BDE001884
      EF001884EF00FFFFFF00188CFF00ADDEFF00ADDEFF00ADDEFF00188CFF001884
      EF001873CE00186BBD0018529400FFFFFF000000000000000000008000000080
      0000008000000080000000800000800000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000214A940042ADE70052C6F7004ABDEF0063BDE7004A849C001873
      A5001094CE001094C600006BA50021639400FFFFFF001873CE00187BE700188C
      FF00188CFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ADDEFF001884
      EF001873D600186BC600185A9C00FFFFFF000000000000800000008000000080
      000000FF000000FF000000800000008000008000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF0000000000000000000000FF000000FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000006BC6E70052C6EF004ABDEF006BC6EF00DEDEDE006B6B6B00295A
      73001094C6000894CE00109CCE0063ADBD00FFFFFF00187BDE00188CFF00188C
      FF00188CFF00FFFFFF00FFFFFF00188CFF00188CFF00188CFF00FFFFFF00187B
      E7001873D6001873CE00185AA500FFFFFF0000000000008000000080000000FF
      0000000000000000000000FF0000008000000080000080000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF00000000000000000000000000000000000000FF000000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      000000000000218C390039A5B5004ABDEF006BC6EF00DEDEDE006B6B6B00316B
      7B0018A5D600189CCE00189CCE0000000000FFFFFF00187BE700188CFF00188C
      FF00188CFF00FFFFFF00FFFFFF00FFFFFF00188CFF00188CFF001884EF00187B
      DE001873CE001873CE001863AD00FFFFFF000000000000FF000000FF00000000
      000000000000000000000000000000FF00000080000000800000008000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF000000FF00
      0000FF000000FF00000000000000000000000000000063A55A00088C1000007B
      00003994290039CE520031AD9C0042B5DE0063C6D600D6D6D60063636300426B
      7B0029A5D60029A5D6000000000000000000FFFFFF001884EF00188CFF00188C
      FF00188CFF00188CFF00188CFF00188CFF00188CFF001884EF00187BE7001873
      D6001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      00000000000000000000000000000000000000FF000000800000008000000080
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF000000FF0000000000000000000000299C29004ADE6B0021B5
      310018AD290039CE520018A5390018A55A0042B54200C6B59C00525252008C73
      630042A5C600189CCE000000000000000000FFFFFF00188CFF002194FF002194
      FF00188CFF00188CFF00188CFF001884F700FFFFFF00FFFFFF00FFFFFF001873
      CE001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000FF0000008000000080
      0000008000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF000000FF000000FF000000FF00000000000000318C18004ADE6B004AE7
      730039D65A0039CE520029C6420021BD310018A51800219418006B8442000000
      000000000000000000000000000000000000FFFFFF00188CFF0039A5FF0039A5
      FF002194FF00FFFFFF00188CFF00188CFF001884EF00FFFFFF00FFFFFF001873
      D6001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FF00000080
      0000008000000080000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000FF0000000000000039A5390021B531004AE773004AE7
      730073D6840073B584001894210010A5180010A51800089C0800529429000000
      000000000000000000000000000000000000FFFFFF002194FF0052ADFF004AAD
      FF00299CFF00ADDEFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00187B
      DE001873CE001873CE001863AD00FFFFFF000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000094E7A5006BF7940052EF7B004ADE
      6B00D6D6D600A5A5A500217B29000894080008A5100010A5180073C663000000
      000000000000000000000000000000000000FFFFFF0039A5FF006BBDFF0052AD
      FF0039A5FF00319CFF00ADDEFF00ADDEFF00ADDEFF00188CFF00FFFFFF001884
      EF00187BDE001873CE001863AD00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000042D663004ADE6B004ADE
      6B00D6D6D600A5A5A500399C420021BD310018A518004AA52900000000000000
      000000000000000000000000000000000000FFFFFF004AADFF0084C6FF006BBD
      FF0052ADFF004AADFF0039A5FF00319CFF00299CFF002194FF001894FF00188C
      FF001884EF001873CE00185A9C00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000005AE77B004ADE
      6B00CECECE008C8C8C005A944A0052BD4A0063C6630000000000000000000000
      000000000000000000000000000000000000FFFFFF00ADDEFF004AADFF00319C
      FF002194FF00188CFF00188CFF00188CFF00188CFF001884EF00187BE700187B
      DE001873CE00186BBD0063B5FF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000042D6
      6300B5A58C00736B63008CB54A0021B529000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000424D3E000000000000003E000000
      2800000040000000300000000100010000000000800100000000000000000000
      000000000000000000000000FFFFFF00FFFF000000000000BFFF000000000000
      9FFF000000000000CFFF000000000000F01F000000000000F01F000000000000
      F01F000000000000F01F000000000000F00F000000000000F003000000000000
      F001000000000000FF01000000000000FF81000000000000FF83000000000000
      FFC7000000000000FFFF0000000000008001FFFF8001FE7F0000C0010000FE3F
      000080000000FE1F000080000000FE0F0000C001000000070000C00100000003
      0000E003000000010000E003000000000000F007000000000000F00700000001
      0000F80F000000030000F80F000000070000FC1F0000FE0F0000FC1F0000FE1F
      0000FE3F0000FE3F8001FE7F8001FE7FFFFFFFFFFFFF8001FFFFFFFFFF9F0000
      FFFFFCFFFC030000F3FFF87FFC030000E1FFF03FF8000000C0FFE00FF8000000
      807FE30FF80000008C3FE787F80100009E1FFFC380030000FF0FFFE180030000
      FF87FFF0801F0000FFC3FFF9001F0000FFEFFFFF001F0000FFFFFFFF803F0000
      FFFFFFFFC07F0000FFFFFFFFE0FF800100000000000000000000000000000000
      000000000000}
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
  object sqlFollowUp: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT * FROM CRMFOLLOWUP '#13#10'WHERE CODCOLCFO = :CODCOLCFO '#13#10'AND C' +
      'ODCFO = :CODCFO'#13#10'AND IDMOVPEDIDO = :IDMOVPEDIDO'#13#10'ORDER BY DATA D' +
      'ESC'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOVPEDIDO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 571
    Top = 406
  end
  object dspFollowUp: TDataSetProvider
    DataSet = sqlFollowUp
    Left = 638
    Top = 406
  end
  object cdsFollowUp: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'cdsFollowUpIndex1'
        DescFields = 'DATA'
        Fields = 'DATA'
        Options = [ixDescending]
      end>
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOVPEDIDO'
        ParamType = ptInput
      end>
    ProviderName = 'dspFollowUp'
    StoreDefs = True
    Left = 715
    Top = 406
    object cdsFollowUpCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
      Required = True
    end
    object cdsFollowUpCODCFO: TStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsFollowUpIDFOLLOWUP: TIntegerField
      FieldName = 'IDFOLLOWUP'
      Required = True
    end
    object cdsFollowUpATIVOPASSIVO: TSmallintField
      FieldName = 'ATIVOPASSIVO'
    end
    object cdsFollowUpCONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'CONTATO'
      Size = 250
    end
    object cdsFollowUpDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsFollowUpDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsFollowUpCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object cdsFollowUpIDMOVPEDIDO: TIntegerField
      FieldName = 'IDMOVPEDIDO'
    end
    object cdsFollowUpCODUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dtsFollowUp: TDataSource
    DataSet = cdsFollowUp
    Left = 796
    Top = 406
  end
  object PopupMenu2: TPopupMenu
    Left = 360
    Top = 376
    object Editar1: TMenuItem
      Caption = 'Editar'
      OnClick = Editar1Click
    end
    object Excluir1: TMenuItem
      Caption = 'Excluir'
      OnClick = Excluir1Click
    end
  end
  object sqlDesvio: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT * FROM CRMDESVIO'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA'#13#10'AND I' +
      'DMOVPEDIDO = :IDMOVPEDIDO'#13#10'ORDER BY DATA DESC'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOVPEDIDO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 907
    Top = 406
    object sqlDesvioCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlDesvioIDMOVPEDIDO: TIntegerField
      FieldName = 'IDMOVPEDIDO'
      Required = True
    end
    object sqlDesvioIDDESVIO: TIntegerField
      FieldName = 'IDDESVIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlDesvioDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlDesvioDATA: TSQLTimeStampField
      FieldName = 'DATA'
    end
    object sqlDesvioCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dspDesvio: TDataSetProvider
    DataSet = sqlDesvio
    Left = 974
    Top = 406
  end
  object cdsDesvio: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'cdsFollowUpIndex1'
        DescFields = 'DATA'
        Fields = 'DATA'
        Options = [ixDescending]
      end>
    Params = <>
    ProviderName = 'dspDesvio'
    StoreDefs = True
    Left = 1051
    Top = 406
    object cdsDesvioCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsDesvioIDMOVPEDIDO: TIntegerField
      FieldName = 'IDMOVPEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsDesvioIDDESVIO: TIntegerField
      FieldName = 'IDDESVIO'
    end
    object cdsDesvioDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
    end
    object cdsDesvioDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsDesvioCODUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dtsDesvio: TDataSource
    DataSet = cdsDesvio
    Left = 1132
    Top = 406
  end
  object popDesvio: TPopupMenu
    Left = 464
    Top = 400
    object MenuItemEditarDesvio: TMenuItem
      Caption = 'Editar'
      OnClick = MenuItemEditarDesvioClick
    end
    object MenuItemExcluirDesvio: TMenuItem
      Caption = 'Excluir'
      OnClick = MenuItemExcluirDesvioClick
    end
  end
  object cdsInfoTecnica: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'cdsFollowUpIndex1'
        DescFields = 'DATA'
        Fields = 'DATA'
        Options = [ixDescending]
      end>
    Params = <>
    ProviderName = 'dspInfoTecnica'
    StoreDefs = True
    Left = 339
    Top = 406
    object cdsInfoTecnicaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object cdsInfoTecnicaIDMOVPEDIDO: TIntegerField
      FieldName = 'IDMOVPEDIDO'
    end
    object cdsInfoTecnicaIDINFOTECNICA: TIntegerField
      FieldName = 'IDINFOTECNICA'
    end
    object cdsInfoTecnicaDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
    end
    object cdsInfoTecnicaDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsInfoTecnicaCODUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dspInfoTecnica: TDataSetProvider
    DataSet = sqlInfoTecnica
    Left = 262
    Top = 406
  end
  object sqlInfoTecnica: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT * FROM CRMINFOTECNICA'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA'#13#10 +
      'AND IDMOVPEDIDO = :IDMOVPEDIDO'#13#10'ORDER BY DATA DESC'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOVPEDIDO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 195
    Top = 382
    object sqlInfoTecnicaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlInfoTecnicaIDMOVPEDIDO: TIntegerField
      FieldName = 'IDMOVPEDIDO'
      Required = True
    end
    object sqlInfoTecnicaIDINFOTECNICA: TIntegerField
      FieldName = 'IDINFOTECNICA'
      Required = True
    end
    object sqlInfoTecnicaDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlInfoTecnicaDATA: TSQLTimeStampField
      FieldName = 'DATA'
    end
    object sqlInfoTecnicaCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dtsInfoTecnica: TDataSource
    DataSet = cdsInfoTecnica
    Left = 420
    Top = 406
  end
  object popInfo: TPopupMenu
    Left = 536
    Top = 392
    object MenuEditarItemInfo: TMenuItem
      Caption = 'Editar'
      OnClick = MenuEditarItemInfoClick
    end
    object MenuExcluirItemInfo: TMenuItem
      Caption = 'Excluir'
      OnClick = MenuExcluirItemInfoClick
    end
  end
end

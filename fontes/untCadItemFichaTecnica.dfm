inherited frmCadItemFicha: TfrmCadItemFicha
  Caption = 'CRM - Cadastro de Ficha T'#233'cnica do Pedido'
  ClientHeight = 457
  ClientWidth = 881
  ExplicitWidth = 887
  ExplicitHeight = 486
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 438
    Width = 881
    ExplicitTop = 438
    ExplicitWidth = 881
  end
  inherited pnlBotoes: TPanel
    Height = 438
    ExplicitHeight = 438
    inherited PageControl1: TPageControl
      Height = 409
      ExplicitHeight = 409
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 381
        inherited Panel1: TPanel
          Height = 381
          ExplicitHeight = 381
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 381
        inherited Panel2: TPanel
          Height = 381
          ExplicitHeight = 381
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 409
      ExplicitTop = 409
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 765
    Height = 438
    ExplicitWidth = 765
    ExplicitHeight = 438
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 765
      Height = 438
      ActivePage = tsIdentificacao
      Align = alClient
      TabOrder = 0
      object tsIdentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object GroupBox4: TGroupBox
          Left = 0
          Top = 0
          Width = 757
          Height = 410
          Align = alClient
          TabOrder = 0
          object Label3: TLabel
            Left = 16
            Top = 40
            Width = 80
            Height = 13
            Caption = '&1. Ficha T'#233'cnica'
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
            Left = 477
            Top = 40
            Width = 55
            Height = 13
            Caption = '&2. Desenho'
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
            Left = 312
            Top = 104
            Width = 67
            Height = 13
            Caption = '&4. Quantidade'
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
          object Label22: TLabel
            Left = 768
            Top = 56
            Width = 81
            Height = 13
            Caption = '&9. Valor por Quilo'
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
          object Label12: TLabel
            Left = 824
            Top = 8
            Width = 73
            Height = 13
            Caption = '&8. Vl. Desconto'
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
          object Label35: TLabel
            Left = 760
            Top = 104
            Width = 138
            Height = 13
            Caption = '&7.1. Vl. Total Com Descontos'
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
          object Label4: TLabel
            Left = 16
            Top = 102
            Width = 43
            Height = 13
            Caption = '&3. Chapa'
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
          object dbQuantidade: TDBEdit
            Left = 312
            Top = 120
            Width = 92
            Height = 21
            Hint = 'Quantidade'
            Color = clInfoBk
            DataField = 'QTDE'
            DataSource = dmPedido.dsItemFicha
            TabOrder = 2
          end
          object dbValorQuilo: TDBEdit
            Left = 768
            Top = 72
            Width = 137
            Height = 21
            Hint = 'Valor por Quilo'
            Color = clInfoBk
            DataField = 'VALORQUILO'
            DataSource = dmPedido.dtsItemPedido
            TabOrder = 5
            Visible = False
          end
          object dbValorDesconto: TDBEdit
            Left = 802
            Top = 24
            Width = 129
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            DataField = 'VALORDESCONTO'
            DataSource = dmPedido.dtsItemPedido
            TabOrder = 4
            Visible = False
          end
          object txtVlrTotalDesc: TEdit
            Left = 760
            Top = 120
            Width = 121
            Height = 21
            Enabled = False
            TabOrder = 3
            Visible = False
          end
          object dbe_DESCRICAO: TDBEdit
            Left = 16
            Top = 56
            Width = 449
            Height = 21
            Hint = 'C'#243'digo Auxiliar'
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'FICHA'
            DataSource = dmPedido.dsItemFicha
            TabOrder = 0
            OnExit = dbe_DESCRICAOExit
          end
          object db_desenho: TDBEdit
            Left = 477
            Top = 56
            Width = 277
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            DataField = 'DESENHO'
            DataSource = dmPedido.dsItemFicha
            Enabled = False
            TabOrder = 1
          end
          object db_chapa: TDBEdit
            Left = 16
            Top = 120
            Width = 277
            Height = 21
            Hint = 'Pre'#231'o Unit'#225'rio'
            DataField = 'CHAPA'
            DataSource = dmPedido.dsItemFicha
            Enabled = False
            TabOrder = 6
          end
        end
      end
    end
  end
end

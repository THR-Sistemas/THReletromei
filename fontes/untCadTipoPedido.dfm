inherited frmCadTipoPedido: TfrmCadTipoPedido
  Caption = 'Cadastro de Tipo de Pedido'
  ClientHeight = 338
  ClientWidth = 779
  ExplicitWidth = 785
  ExplicitHeight = 366
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 319
    Width = 779
    ExplicitTop = 319
    ExplicitWidth = 779
  end
  inherited pnlBotoes: TPanel
    Height = 319
    ExplicitHeight = 319
    inherited PageControl1: TPageControl
      Height = 290
      ExplicitHeight = 290
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 262
        inherited Panel1: TPanel
          Height = 262
          ExplicitHeight = 262
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 262
        inherited Panel2: TPanel
          Height = 262
          ExplicitHeight = 262
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 290
      ExplicitTop = 290
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 663
    Height = 319
    ExplicitWidth = 663
    ExplicitHeight = 319
    object RxLabel3: TLabel
      Left = 12
      Top = 24
      Width = 44
      Height = 16
      Caption = 'C'#243'digo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object RxLabel1: TLabel
      Left = 12
      Top = 83
      Width = 62
      Height = 16
      Caption = 'Descri'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object dbCodigo: TDBEdit
      Left = 12
      Top = 43
      Width = 129
      Height = 21
      Color = clBtnFace
      DataField = 'IDTIPOPEDIDO'
      DataSource = dmTipoPedido.dtsTipoPedido
      ReadOnly = True
      TabOrder = 0
    end
    object dbDescricao: TDBEdit
      Left = 12
      Top = 102
      Width = 629
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmTipoPedido.dtsTipoPedido
      TabOrder = 1
    end
  end
end

inherited frmCadRevisaoOrcamento: TfrmCadRevisaoOrcamento
  Caption = 'Cadastro de Revis'#227'o de Or'#231'amento'
  ClientHeight = 321
  ClientWidth = 692
  ExplicitWidth = 698
  ExplicitHeight = 349
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 302
    Width = 692
    ExplicitTop = 302
    ExplicitWidth = 692
  end
  inherited pnlBotoes: TPanel
    Height = 302
    ExplicitHeight = 302
    inherited PageControl1: TPageControl
      Height = 273
      ExplicitHeight = 273
      inherited tbs1: TTabSheet
        ExplicitHeight = 245
        inherited Panel1: TPanel
          Height = 245
          ExplicitHeight = 245
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 245
        inherited Panel2: TPanel
          Height = 245
          ExplicitHeight = 245
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 273
      ExplicitTop = 273
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 576
    Height = 302
    ExplicitWidth = 576
    ExplicitHeight = 302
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
      Top = 78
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
      DataField = 'IDREVISAOORCAMENTO'
      DataSource = dmRevisaoOrcamento.dtsRevisaoOrcamento
      ReadOnly = True
      TabOrder = 0
    end
    object dbDescricao: TDBEdit
      Left = 12
      Top = 97
      Width = 533
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmRevisaoOrcamento.dtsRevisaoOrcamento
      TabOrder = 1
    end
  end
end

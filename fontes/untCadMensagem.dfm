inherited frmCadMensagem: TfrmCadMensagem
  Caption = 'Cadastro de Mensagem'
  ClientHeight = 312
  ClientWidth = 697
  ExplicitWidth = 703
  ExplicitHeight = 340
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 293
    Width = 697
    ExplicitTop = 293
    ExplicitWidth = 697
  end
  inherited pnlBotoes: TPanel
    Height = 293
    ExplicitHeight = 293
    inherited PageControl1: TPageControl
      Height = 264
      ExplicitHeight = 264
      inherited tbs1: TTabSheet
        inherited Panel1: TPanel
          Height = 236
          ExplicitHeight = 236
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 369
        inherited Panel2: TPanel
          Height = 236
          ExplicitHeight = 236
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 264
      ExplicitTop = 264
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 581
    Height = 293
    ExplicitWidth = 581
    ExplicitHeight = 293
    object RxLabel3: TLabel
      Left = 12
      Top = 14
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
      Left = 156
      Top = 14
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
    object Label3: TLabel
      Left = 12
      Top = 70
      Width = 103
      Height = 16
      Caption = 'Descri'#231#227'o Longa'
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
      Top = 33
      Width = 129
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'CODMEN'
      DataSource = dmMensagem.dtsMensagem
      TabOrder = 0
    end
    object dbDescricao: TDBEdit
      Left = 156
      Top = 33
      Width = 405
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmMensagem.dtsMensagem
      TabOrder = 1
    end
    object dbDescricaoLonga: TDBMemo
      Left = 12
      Top = 88
      Width = 549
      Height = 169
      DataField = 'DESCRICAOMEMO'
      DataSource = dmMensagem.dtsMensagem
      TabOrder = 2
    end
  end
end

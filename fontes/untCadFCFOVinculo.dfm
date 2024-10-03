inherited frmCadFCFOVinculo: TfrmCadFCFOVinculo
  Caption = 'Cadastro de V'#237'nculo de Natureza de Opera'#231#227'o'
  ClientHeight = 307
  ClientWidth = 650
  ExplicitWidth = 656
  ExplicitHeight = 335
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 288
    Width = 650
    ExplicitTop = 288
    ExplicitWidth = 650
  end
  inherited pnlBotoes: TPanel
    Height = 288
    ExplicitHeight = 288
    inherited PageControl1: TPageControl
      Height = 259
      ExplicitHeight = 259
      inherited tbs1: TTabSheet
        ExplicitHeight = 231
        inherited Panel1: TPanel
          Height = 231
          ExplicitHeight = 231
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 231
        inherited Panel2: TPanel
          Height = 231
          ExplicitHeight = 231
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 259
      ExplicitTop = 259
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 534
    Height = 288
    ExplicitWidth = 534
    ExplicitHeight = 288
    object Label3: TLabel
      Left = 13
      Top = 24
      Width = 43
      Height = 13
      Caption = 'Natureza'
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
    object dbe_CODNAT: TDBEdit
      Left = 13
      Top = 39
      Width = 94
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'CODNAT'
      DataSource = dmFCFO.dtsFCFOVinculo
      TabOrder = 0
      OnExit = dbe_CODNATExit
    end
    object dbe_NOME: TDBEdit
      Left = 111
      Top = 39
      Width = 400
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'NOMENAT'
      DataSource = dmFCFO.dtsFCFOVinculo
      TabOrder = 1
      OnExit = dbe_CODNATExit
    end
  end
end

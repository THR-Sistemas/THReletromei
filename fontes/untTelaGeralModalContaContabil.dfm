inherited frmTelaGeralModalContaContabil: TfrmTelaGeralModalContaContabil
  Caption = 'Consulta de Conta Cont'#225'bil'
  ClientHeight = 192
  ClientWidth = 606
  OnShow = FormShow
  ExplicitWidth = 612
  ExplicitHeight = 220
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 173
    Width = 606
    ExplicitTop = 173
    ExplicitWidth = 606
  end
  inherited pnlBotoes: TPanel
    Top = 132
    Width = 606
    ExplicitTop = 132
    ExplicitWidth = 606
    inherited btOK: TJvXPButton
      OnClick = btOKClick
    end
  end
  inherited pnlPrincipal: TPanel
    Width = 606
    Height = 132
    ExplicitWidth = 606
    ExplicitHeight = 132
    object Label1: TLabel
      Left = 23
      Top = 76
      Width = 55
      Height = 13
      Caption = '&4. Natureza'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 264
      Top = 28
      Width = 60
      Height = 13
      Caption = '&3. Descri'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 116
      Top = 28
      Width = 81
      Height = 13
      Caption = '&2. Conta Cont'#225'bil'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 127
      Top = 76
      Width = 63
      Height = 13
      Caption = '&5. Percentual'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 23
      Top = 28
      Width = 57
      Height = 13
      Caption = '&1. Reduzido'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object dbPerc: TJvValidateEdit
      Left = 123
      Top = 95
      Width = 113
      Height = 21
      CriticalPoints.MaxValueIncluded = False
      CriticalPoints.MinValueIncluded = False
      DisplayFormat = dfFloat
      DecimalPlaces = 2
      TabOrder = 3
    end
    object edtNatureza: TEdit
      Left = 20
      Top = 95
      Width = 99
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 4
    end
    object dbe_DESCRICAO: TDBEdit
      Left = 264
      Top = 47
      Width = 321
      Height = 21
      Color = clInfoBk
      DataField = 'DESCRICAOCONTA'
      DataSource = dmTelaGeralModalContaContabil.dtsConta
      TabOrder = 2
      OnExit = dbe_REDUZIDOExit
    end
    object dbe_CODCONTA: TDBEdit
      Left = 116
      Top = 47
      Width = 146
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'CODCONTA'
      DataSource = dmTelaGeralModalContaContabil.dtsConta
      TabOrder = 1
      OnExit = dbe_REDUZIDOExit
    end
    object dbe_REDUZIDO: TDBEdit
      Left = 20
      Top = 47
      Width = 89
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'REDUZIDO'
      DataSource = dmTelaGeralModalContaContabil.dtsConta
      TabOrder = 0
      OnExit = dbe_REDUZIDOExit
    end
  end
end

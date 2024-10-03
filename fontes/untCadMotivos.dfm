inherited frmCadMotivos: TfrmCadMotivos
  Caption = 'Cadastro de Motivos'
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlBotoes: TPanel
    inherited PageControl1: TPageControl
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 369
      end
    end
  end
  inherited pnlTrabalho: TPanel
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
      Top = 79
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
      Top = 135
      Width = 28
      Height = 16
      Caption = 'Tipo'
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
      DataField = 'IDMOTIVO'
      DataSource = dmMotivos.dtsMotivos
      ReadOnly = True
      TabOrder = 0
    end
    object dbDescricao: TDBEdit
      Left = 12
      Top = 98
      Width = 661
      Height = 21
      CharCase = ecUpperCase
      DataField = 'DESCRICAO'
      DataSource = dmMotivos.dtsMotivos
      TabOrder = 1
    end
    object JvDBComboBox1: TJvDBComboBox
      Left = 12
      Top = 153
      Width = 205
      Height = 21
      DataField = 'TIPO'
      DataSource = dmMotivos.dtsMotivos
      Items.Strings = (
        'Or'#231'amento'
        'Or'#231'amento Perdido')
      TabOrder = 2
      Values.Strings = (
        'O'
        'P')
      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
      ListSettings.OutfilteredValueFont.Color = clRed
      ListSettings.OutfilteredValueFont.Height = -11
      ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
      ListSettings.OutfilteredValueFont.Style = []
    end
  end
end

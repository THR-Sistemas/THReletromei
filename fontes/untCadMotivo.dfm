inherited frmCadMotivo: TfrmCadMotivo
  Caption = 'CRM - Cadastro de Motivos'
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlBotoes: TPanel
    inherited PageControl1: TPageControl
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 369
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 369
      end
    end
  end
  inherited pnlTrabalho: TPanel
    object Label6: TLabel
      Left = 14
      Top = 19
      Width = 11
      Height = 13
      Caption = 'ID'
    end
    object Label7: TLabel
      Left = 14
      Top = 73
      Width = 46
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object Label8: TLabel
      Left = 14
      Top = 130
      Width = 70
      Height = 13
      Caption = 'Tipo de Motivo'
    end
    object DBEdit1: TDBEdit
      Left = 14
      Top = 33
      Width = 81
      Height = 21
      Color = clSilver
      DataField = 'IDMOTIVO'
      DataSource = DmMotivo.DsMotivo
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdtDescricao: TDBEdit
      Left = 14
      Top = 88
      Width = 449
      Height = 21
      CharCase = ecUpperCase
      DataField = 'DESCRICAO'
      DataSource = DmMotivo.DsMotivo
      TabOrder = 1
    end
    object DBCbTipoMotivo: TJvDBComboBox
      Left = 14
      Top = 145
      Width = 145
      Height = 21
      DataField = 'TIPOMOTIVO'
      DataSource = DmMotivo.DsMotivo
      Items.Strings = (
        'FALTA DE CONTATO'
        'REPASSE'
        'REAGENDAMENTO'
        'INATIVIDADE')
      TabOrder = 2
      Values.Strings = (
        'FC'
        'RP'
        'RG'
        'IN')
      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
      ListSettings.OutfilteredValueFont.Color = clRed
      ListSettings.OutfilteredValueFont.Height = -11
      ListSettings.OutfilteredValueFont.Name = 'Tahoma'
      ListSettings.OutfilteredValueFont.Style = []
    end
  end
end

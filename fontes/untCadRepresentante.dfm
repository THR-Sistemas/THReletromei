inherited frmCadRepresentante: TfrmCadRepresentante
  Caption = 'CRM - Cadastro de Representante'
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
    object DbEdtId: TDBEdit
      Left = 14
      Top = 33
      Width = 81
      Height = 21
      Color = clSilver
      DataField = 'IDREPRESENTANTE'
      DataSource = DMRepresentante.DsRepresentante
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
      DataSource = DMRepresentante.DsRepresentante
      TabOrder = 1
    end
  end
end

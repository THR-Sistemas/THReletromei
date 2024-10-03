inherited frmCadScriptTM: TfrmCadScriptTM
  Caption = 'CRM - Cadastro de Script de Telemarketing'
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
      Width = 26
      Height = 13
      Caption = 'T'#237'tulo'
    end
    object Label3: TLabel
      Left = 14
      Top = 128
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
      DataField = 'IDSCRIPTTM'
      DataSource = dmScriptTM.DsScriptTM
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdtTitulo: TDBEdit
      Left = 14
      Top = 88
      Width = 449
      Height = 21
      CharCase = ecUpperCase
      DataField = 'TITULO'
      DataSource = dmScriptTM.DsScriptTM
      TabOrder = 1
    end
    object cxDBMemo1: TcxDBMemo
      Left = 14
      Top = 144
      DataBinding.DataField = 'DESCRICAO'
      DataBinding.DataSource = dmScriptTM.DsScriptTM
      Style.BorderStyle = ebsUltraFlat
      TabOrder = 2
      Height = 249
      Width = 691
    end
  end
end

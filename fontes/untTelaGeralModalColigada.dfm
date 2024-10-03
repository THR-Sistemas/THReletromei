inherited frmTelaGeralModalColigada: TfrmTelaGeralModalColigada
  Caption = 'Selecione a Coligada...'
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlPrincipal: TPanel
    object Label1: TLabel
      Left = 16
      Top = 16
      Width = 91
      Height = 13
      Caption = 'Informe a Coligada'
    end
    object lcbNomeColigada: TJvDBLookupCombo
      Left = 120
      Top = 32
      Width = 385
      Height = 21
      DropDownWidth = 400
      Color = clInfoBk
      FieldsDelimiter = '|'
      LookupField = 'CODCOLIGADA'
      LookupDisplay = 'CODCOLIGADA;NOME'
      LookupDisplayIndex = 1
      TabOrder = 0
    end
    object lcbCodColigada: TJvDBLookupCombo
      Left = 16
      Top = 32
      Width = 97
      Height = 21
      DropDownWidth = 400
      Color = clInfoBk
      FieldsDelimiter = '|'
      LookupField = 'CODCOLIGADA'
      LookupDisplay = 'CODCOLIGADA;NOME'
      TabOrder = 1
    end
  end
end

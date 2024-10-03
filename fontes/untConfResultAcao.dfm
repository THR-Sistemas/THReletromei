inherited frmConfResultAcao: TfrmConfResultAcao
  Caption = 'CRM - Resultado do Tipo de A'#231#227'o'
  ClientHeight = 229
  ClientWidth = 522
  ExplicitWidth = 528
  ExplicitHeight = 257
  PixelsPerInch = 96
  TextHeight = 13
  object Label6: TLabel [0]
    Left = 122
    Top = 6
    Width = 11
    Height = 13
    Caption = 'ID'
  end
  object Label7: TLabel [1]
    Left = 122
    Top = 56
    Width = 46
    Height = 13
    Caption = 'Descri'#231#227'o'
  end
  inherited StatusBar1: TStatusBar
    Top = 210
    Width = 522
    ExplicitTop = 210
    ExplicitWidth = 522
  end
  inherited pnlBotoes: TPanel
    Height = 210
    ExplicitHeight = 210
    inherited PageControl1: TPageControl
      Height = 210
      ExplicitHeight = 210
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 108
        ExplicitHeight = 200
        inherited Panel2: TPanel
          Height = 200
          ExplicitHeight = 200
        end
      end
    end
  end
  object DbEdtId: TDBEdit
    Left = 122
    Top = 20
    Width = 81
    Height = 21
    Color = clSilver
    DataField = 'NSEQ'
    DataSource = DmTipoAcao.dsResulTipoAcao
    ReadOnly = True
    TabOrder = 2
  end
  object DBEdtDescricao: TDBEdit
    Left = 122
    Top = 75
    Width = 392
    Height = 21
    DataField = 'DESCRICAO'
    DataSource = DmTipoAcao.dsResulTipoAcao
    TabOrder = 3
  end
end

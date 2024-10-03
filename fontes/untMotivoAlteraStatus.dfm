inherited frmMotivoAlteraStatus: TfrmMotivoAlteraStatus
  Caption = 'CRM - Motivo da Altera'#231#227'o de Status'
  ClientHeight = 154
  ClientWidth = 417
  ExplicitWidth = 423
  ExplicitHeight = 183
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 135
    Width = 417
    ExplicitTop = 135
    ExplicitWidth = 417
  end
  inherited pnlBotoes: TPanel
    Height = 135
    ExplicitHeight = 135
    inherited PageControl1: TPageControl
      Height = 135
      ExplicitHeight = 135
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 108
        ExplicitHeight = 125
        inherited Panel2: TPanel
          Height = 125
          ExplicitHeight = 125
        end
      end
    end
  end
  object dbMotivo: TDBMemo
    Left = 116
    Top = 0
    Width = 301
    Height = 135
    Align = alClient
    DataField = 'MOTIVOPAUSA'
    DataSource = dmPedido.dtsPedido
    TabOrder = 2
  end
end

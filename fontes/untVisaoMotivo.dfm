inherited frmVisaoMotivo: TfrmVisaoMotivo
  Caption = 'CRM - Vis'#227'o do Motivo'
  ClientHeight = 400
  ClientWidth = 710
  ExplicitWidth = 726
  ExplicitHeight = 439
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 377
    Width = 710
    ExplicitTop = 377
    ExplicitWidth = 710
  end
  inherited pnlBotoes: TPanel
    Height = 377
    ExplicitHeight = 377
    inherited pnlMovimento: TPanel
      Top = 348
      ExplicitTop = 348
    end
    inherited Panel1: TPanel
      Top = 319
      ExplicitTop = 319
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 319
      ExplicitHeight = 319
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 291
        inherited Panel2: TPanel
          Height = 291
          ExplicitHeight = 291
          inherited btnFiltrar: TJvXPButton
            Top = 229
            ExplicitTop = 229
          end
          inherited JvXPButton1: TJvXPButton
            Top = 188
            ExplicitTop = 188
          end
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 594
    Height = 377
    ExplicitWidth = 594
    ExplicitHeight = 377
    inherited cxGrid1: TcxGrid
      Width = 594
      Height = 346
      ExplicitWidth = 594
      ExplicitHeight = 346
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = DmMotivo.DsMotivo
        object cxGrid1DBTableView1IDMOTIVO: TcxGridDBColumn
          DataBinding.FieldName = 'IDMOTIVO'
        end
        object cxGrid1DBTableView1TIPOMOTIVO: TcxGridDBColumn
          DataBinding.FieldName = 'TIPOMOTIVO'
          Width = 92
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
        end
      end
    end
    inherited Panel3: TPanel
      Width = 594
      ExplicitWidth = 594
    end
  end
end

inherited frmVisaoFeriado: TfrmVisaoFeriado
  Caption = 'Vis'#227'o de Feriado'
  ClientHeight = 404
  ClientWidth = 744
  ExplicitWidth = 760
  ExplicitHeight = 443
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 381
    Width = 744
    ExplicitTop = 381
    ExplicitWidth = 744
  end
  inherited pnlBotoes: TPanel
    Height = 381
    ExplicitHeight = 381
    inherited pnlMovimento: TPanel
      Top = 352
      ExplicitTop = 352
    end
    inherited Panel1: TPanel
      Top = 323
      ExplicitTop = 323
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 323
      ExplicitHeight = 323
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 295
        inherited Panel2: TPanel
          Height = 295
          ExplicitHeight = 295
          inherited btnAdicionar: TJvXPButton
            Top = 23
            ExplicitTop = 23
          end
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 628
    Height = 381
    ExplicitWidth = 628
    ExplicitHeight = 381
    inherited cxGrid1: TcxGrid
      Width = 628
      Height = 350
      ExplicitWidth = 628
      ExplicitHeight = 350
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmFeriado.dsFeriado
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'DATA'
        end
        object cxGrid1DBTableView1IDTIPOPEDIDO: TcxGridDBColumn
          DataBinding.FieldName = 'NOME'
        end
      end
    end
    inherited Panel3: TPanel
      Width = 628
      ExplicitWidth = 628
    end
  end
end

inherited frmVisaoMensagem: TfrmVisaoMensagem
  Caption = 'Vis'#227'o de Mensagem'
  ClientWidth = 716
  ExplicitWidth = 732
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Width = 716
    ExplicitTop = -23
    ExplicitWidth = 711
  end
  inherited pnlBotoes: TPanel
    inherited Panel1: TPanel
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 288
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 600
    ExplicitWidth = 595
    inherited cxGrid1: TcxGrid
      Width = 600
      ExplicitWidth = 595
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmMensagem.dtsMensagem
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
        end
        object cxGrid1DBTableView1CODMEN: TcxGridDBColumn
          DataBinding.FieldName = 'CODMEN'
          Width = 50
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
          Width = 352
        end
        object cxGrid1DBTableView1DESCRICAOMEMO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAOMEMO'
          Width = 548
        end
      end
    end
    inherited Panel3: TPanel
      Width = 600
      ExplicitWidth = 595
    end
  end
end

inherited frmVisaoRegiao: TfrmVisaoRegiao
  Caption = 'CRM - Vis'#227'o de Regi'#227'o'
  PixelsPerInch = 96
  TextHeight = 13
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
    inherited cxGrid1: TcxGrid
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmRegiao.dtsRegiao
        object cxGrid1DBTableView1CODREGIAO: TcxGridDBColumn
          DataBinding.FieldName = 'CODREGIAO'
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
        end
      end
    end
  end
end

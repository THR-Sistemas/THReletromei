inherited frmIntegraItensRM: TfrmIntegraItensRM
  Caption = 'CRM- Integra Itens RM'
  ClientHeight = 426
  ClientWidth = 635
  ExplicitWidth = 641
  ExplicitHeight = 455
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 407
    Width = 635
    ExplicitTop = 407
    ExplicitWidth = 635
  end
  inherited pnlBotoes: TPanel
    Top = 366
    Width = 635
    ExplicitTop = 366
    ExplicitWidth = 635
    inherited btOK: TJvXPButton
      OnClick = btOKClick
    end
    inherited btAtualizar: TJvXPButton
      Visible = False
    end
    inherited btAplicar: TJvXPButton
      Visible = False
    end
    inherited btPesquisar: TJvXPButton
      Visible = False
    end
  end
  inherited pnlPrincipal: TPanel
    Width = 635
    Height = 366
    ExplicitWidth = 635
    ExplicitHeight = 366
    object cxGrid1: TcxGrid
      Left = 1
      Top = 1
      Width = 633
      Height = 364
      Align = alClient
      TabOrder = 0
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dmPedido.dsItensRM
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.GroupByBox = False
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
          Options.Editing = False
          Width = 318
        end
        object cxGrid1DBTableView1CODUND: TcxGridDBColumn
          DataBinding.FieldName = 'CODUND'
          Options.Editing = False
          Width = 52
        end
        object cxGrid1DBTableView1QTDEBAIXAR: TcxGridDBColumn
          DataBinding.FieldName = 'QTDEBAIXAR'
        end
        object cxGrid1DBTableView1QTDETOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'QTDETOTAL'
          Options.Editing = False
        end
        object cxGrid1DBTableView1VALORUNITARIO: TcxGridDBColumn
          DataBinding.FieldName = 'VALORUNITARIO'
          Options.Editing = False
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
  end
end

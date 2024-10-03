inherited frmDefaultsContabeis: TfrmDefaultsContabeis
  Caption = 'Default Cont'#225'bil'
  ClientHeight = 556
  ClientWidth = 740
  FormStyle = fsNormal
  Position = poMainFormCenter
  Visible = False
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  ExplicitWidth = 746
  ExplicitHeight = 584
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 537
    Width = 740
    Visible = False
    ExplicitTop = 537
    ExplicitWidth = 740
  end
  object pDebito: TPanel
    Left = 0
    Top = 0
    Width = 740
    Height = 22
    Align = alTop
    Caption = 'D'#233'bito'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
  end
  object pbtDebito: TPanel
    Left = 0
    Top = 22
    Width = 740
    Height = 41
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object btEditarDebito: TJvXPButton
      Left = 34
      Top = 9
      Width = 22
      Height = 22
      Hint = 'CRMi|Editar D'#233'bito'
      CustomHint = dmPrincipal.BalloonHint1
      TabOrder = 0
      AutoGray = False
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF4000000206348524D00007A25000080830000F9
        FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
        7300000B0C00000B0C013F4022C800000197494441545847EDD4BF4EC25014C7
        710CEE3A585980C0036007265FC16A3A3030C880490742300DAFE088892B0F20
        A46EBE8AA97D0AEAE440CAC2F15B734D18F8734B4B7028C927A7344DCEEFDE7B
        DA8288148EE9A8CDE385E701F21D38C80E0C87C3339CE8BC5D9907A0B1011F63
        9D109906705DF7021F10654CDDBA139906180C06F75842568CB9DE18229300BD
        5ECF801B9F39F5114BC88A874DF3902A80E338E730E043308A1B51FB58AA7B13
        6AF12001BADDAE011F5F7881E03704B58F576C6C9EEA53DCE9740CF80861C286
        28CF3AAFE0DE01DAEDB6011F214CDC2082286FD4AD2BFF0B9878065AAD96814F
        8430612182281EF5F4203B60DBF625028430612182281E55BB79A223B02CAB84
        00335C21FE4510C5A3266AAE1DA0D96C96106086062C4410C5A3266EAE15A05E
        AF97106086066E11419429556BE0D6CDC5D621ACD56A450498A3813B2C20CA34
        7E4677E01207A856ABD710CC31C242FD8FEF4D90AAF9CE23A8542A4F903526DC
        4BDD7CDF009935DF19207EA05C2E7F2BEF540799AC7CEF2F619A814B3C845937
        CB03E43BF02F77E007167D06738ABF653D0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btEditarDebitoClick
    end
    object btInserirDebito: TJvXPButton
      Left = 8
      Top = 9
      Width = 22
      Height = 22
      Hint = 'CRMi|Inserir D'#233'bito'
      CustomHint = dmPrincipal.BalloonHint1
      TabOrder = 1
      AutoGray = False
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
        0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
        4F49444154384F6360C00DBE01A5FE43B10F1E7538A5609A4174E8A801F8C300
        39B491038E183638768851884B0D38762836C01168880B168C6C70130E35C2F8
        D2C76842428D1DB2321372ECE00C6D00BC0C598C345F41FC0000000049454E44
        AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btInserirDebitoClick
    end
    object btExcluirDebito: TJvXPButton
      Left = 60
      Top = 9
      Width = 22
      Height = 22
      Hint = 'CRMi|Excluir D'#233'bito'
      CustomHint = dmPrincipal.BalloonHint1
      TabOrder = 2
      AutoGray = False
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
        0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
        E149444154384FAD53CB0AC2400C2C627D1415FC7D3D8A57F12DF83A141F20FA
        4D3A035D99C6ACF6E04228D96426C9349B247F3A75F08C612B58FB0B6786D81A
        3684D5346F04E759D8364242F041F2064AB09700899848403816CC9CA512B0ED
        9D2139C3EFC1BAB09389CDE037ECA81D5CE426F106FF62EE5828AA93D749D086
        DFB957D9EBE46EAA12CC9154178B7BFB1CE5E1105CAB10F423E03006C5A4A8EE
        F144A4A89544E4EF628B2AD8047E5A8846F134F6D1C9D124705D9BD2A7B7480B
        9D4357798340CB1992245AA8B4CA7C4C249946C0818F242C4070E93145FFE9AF
        C00B063963A7675513000000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btExcluirDebitoClick
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 63
    Width = 740
    Height = 185
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnDblClick = cxGrid1DBTableView1DblClick
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.PriorPage.Enabled = False
      Navigator.Buttons.PriorPage.Visible = False
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.NextPage.Enabled = False
      Navigator.Buttons.NextPage.Visible = False
      Navigator.Buttons.Insert.Enabled = False
      Navigator.Buttons.Insert.Visible = False
      Navigator.Buttons.Append.Enabled = False
      Navigator.Buttons.Delete.Enabled = False
      Navigator.Buttons.Delete.Visible = False
      Navigator.Buttons.Edit.Enabled = False
      Navigator.Buttons.Edit.Visible = False
      Navigator.Buttons.Post.Enabled = False
      Navigator.Buttons.Post.Visible = False
      Navigator.Buttons.Cancel.Enabled = False
      Navigator.Buttons.Cancel.Visible = False
      Navigator.Buttons.Refresh.Enabled = False
      Navigator.Buttons.Refresh.Visible = False
      Navigator.Buttons.SaveBookmark.Enabled = False
      Navigator.Buttons.SaveBookmark.Visible = False
      Navigator.Buttons.GotoBookmark.Enabled = False
      Navigator.Buttons.GotoBookmark.Visible = False
      Navigator.Buttons.Filter.Enabled = False
      Navigator.Buttons.Filter.Visible = False
      FilterBox.CustomizeDialog = False
      DataController.DataSource = dmDefaultsContabeis.dtsDebito
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.DateFormat = 'DD/MM/YYYY'
      DateTimeHandling.Grouping = dtgByDate
      DateTimeHandling.HourFormat = 'HH:NN:SS'
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.InvertSelect = False
      OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
      OptionsView.Indicator = True
      object cxGrid1DBTableView1CODCONTA: TcxGridDBColumn
        DataBinding.FieldName = 'CODCONTA'
      end
      object cxGrid1DBTableView1REDUZIDO: TcxGridDBColumn
        DataBinding.FieldName = 'REDUZIDO'
      end
      object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
        DataBinding.FieldName = 'DESCRICAO'
      end
      object cxGrid1DBTableView1PERCENTUAL: TcxGridDBColumn
        DataBinding.FieldName = 'PERCENTUAL'
      end
      object cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn
        DataBinding.FieldName = 'CODFILIAL'
      end
      object cxGrid1DBTableView1CODHISTP: TcxGridDBColumn
        DataBinding.FieldName = 'CODHISTP'
        Width = 85
      end
      object cxGrid1DBTableView1CLASSCONTA: TcxGridDBColumn
        DataBinding.FieldName = 'CLASSCONTA'
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object pCredito: TPanel
    Left = 0
    Top = 248
    Width = 740
    Height = 25
    Align = alTop
    Caption = 'Cr'#233'dito'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
  end
  object pbtCredito: TPanel
    Left = 0
    Top = 273
    Width = 740
    Height = 41
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    object btEditarCredito: TJvXPButton
      Left = 34
      Top = 10
      Width = 22
      Height = 22
      Hint = 'CRMi|Editar Cr'#233'dito'
      CustomHint = dmPrincipal.BalloonHint1
      TabOrder = 0
      AutoGray = False
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF4000000206348524D00007A25000080830000F9
        FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
        7300000B0C00000B0C013F4022C800000197494441545847EDD4BF4EC25014C7
        710CEE3A585980C0036007265FC16A3A3030C880490742300DAFE088892B0F20
        A46EBE8AA97D0AEAE440CAC2F15B734D18F8734B4B7028C927A7344DCEEFDE7B
        DA8288148EE9A8CDE385E701F21D38C80E0C87C3339CE8BC5D9907A0B1011F63
        9D109906705DF7021F10654CDDBA139906180C06F75842568CB9DE18229300BD
        5ECF801B9F39F5114BC88A874DF3902A80E338E730E043308A1B51FB58AA7B13
        6AF12001BADDAE011F5F7881E03704B58F576C6C9EEA53DCE9740CF80861C286
        28CF3AAFE0DE01DAEDB6011F214CDC2082286FD4AD2BFF0B9878065AAD96814F
        8430612182281EF5F4203B60DBF625028430612182281E55BB79A223B02CAB84
        00335C21FE4510C5A3266AAE1DA0D96C96106086062C4410C5A3266EAE15A05E
        AF97106086066E11419429556BE0D6CDC5D621ACD56A450498A3813B2C20CA34
        7E4677E01207A856ABD710CC31C242FD8FEF4D90AAF9CE23A8542A4F903526DC
        4BDD7CDF009935DF19207EA05C2E7F2BEF540799AC7CEF2F619A814B3C845937
        CB03E43BF02F77E007167D06738ABF653D0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btEditarCreditoClick
    end
    object btInserirCredito: TJvXPButton
      Left = 8
      Top = 10
      Width = 22
      Height = 22
      Hint = 'CRMi|Inserir Cr'#233'dito'
      CustomHint = dmPrincipal.BalloonHint1
      TabOrder = 1
      AutoGray = False
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
        0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
        4F49444154384F6360C00DBE01A5FE43B10F1E7538A5609A4174E8A801F8C300
        39B491038E183638768851884B0D38762836C01168880B168C6C70130E35C2F8
        D2C76842428D1DB2321372ECE00C6D00BC0C598C345F41FC0000000049454E44
        AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btInserirCreditoClick
    end
    object btExcluirCredito: TJvXPButton
      Left = 60
      Top = 10
      Width = 22
      Height = 22
      Hint = 'CRMi|Excluir Cr'#233'dito'
      CustomHint = dmPrincipal.BalloonHint1
      TabOrder = 2
      AutoGray = False
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
        0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
        E149444154384FAD53CB0AC2400C2C627D1415FC7D3D8A57F12DF83A141F20FA
        4D3A035D99C6ACF6E04228D96426C9349B247F3A75F08C612B58FB0B6786D81A
        3684D5346F04E759D8364242F041F2064AB09700899848403816CC9CA512B0ED
        9D2139C3EFC1BAB09389CDE037ECA81D5CE426F106FF62EE5828AA93D749D086
        DFB957D9EBE46EAA12CC9154178B7BFB1CE5E1105CAB10F423E03006C5A4A8EE
        F144A4A89544E4EF628B2AD8047E5A8846F134F6D1C9D124705D9BD2A7B7480B
        9D4357798340CB1992245AA8B4CA7C4C249946C0818F242C4070E93145FFE9AF
        C00B063963A7675513000000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btExcluirCreditoClick
    end
  end
  object cxGrid2: TcxGrid
    Left = 0
    Top = 314
    Width = 740
    Height = 185
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    object cxGridDBTableView1: TcxGridDBTableView
      OnDblClick = cxGridDBTableView1DblClick
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.PriorPage.Enabled = False
      Navigator.Buttons.PriorPage.Visible = False
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.NextPage.Enabled = False
      Navigator.Buttons.NextPage.Visible = False
      Navigator.Buttons.Insert.Enabled = False
      Navigator.Buttons.Insert.Visible = False
      Navigator.Buttons.Append.Enabled = False
      Navigator.Buttons.Delete.Enabled = False
      Navigator.Buttons.Delete.Visible = False
      Navigator.Buttons.Edit.Enabled = False
      Navigator.Buttons.Edit.Visible = False
      Navigator.Buttons.Post.Enabled = False
      Navigator.Buttons.Post.Visible = False
      Navigator.Buttons.Cancel.Enabled = False
      Navigator.Buttons.Cancel.Visible = False
      Navigator.Buttons.Refresh.Enabled = False
      Navigator.Buttons.Refresh.Visible = False
      Navigator.Buttons.SaveBookmark.Enabled = False
      Navigator.Buttons.SaveBookmark.Visible = False
      Navigator.Buttons.GotoBookmark.Enabled = False
      Navigator.Buttons.GotoBookmark.Visible = False
      Navigator.Buttons.Filter.Enabled = False
      Navigator.Buttons.Filter.Visible = False
      FilterBox.CustomizeDialog = False
      DataController.DataSource = dmDefaultsContabeis.dtsCredito
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.DateFormat = 'DD/MM/YYYY'
      DateTimeHandling.Grouping = dtgByDate
      DateTimeHandling.HourFormat = 'HH:NN:SS'
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.InvertSelect = False
      OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
      OptionsView.Indicator = True
      object cxGridDBTableView1CODCONTA: TcxGridDBColumn
        DataBinding.FieldName = 'CODCONTA'
      end
      object cxGridDBTableView1REDUZIDO: TcxGridDBColumn
        DataBinding.FieldName = 'REDUZIDO'
      end
      object cxGridDBTableView1DESCRICAO: TcxGridDBColumn
        DataBinding.FieldName = 'DESCRICAO'
      end
      object cxGridDBTableView1PERCENTUAL: TcxGridDBColumn
        DataBinding.FieldName = 'PERCENTUAL'
      end
      object cxGridDBTableView1CODFILIAL: TcxGridDBColumn
        DataBinding.FieldName = 'CODFILIAL'
      end
      object cxGridDBTableView1CODHISTP: TcxGridDBColumn
        DataBinding.FieldName = 'CODHISTP'
        Width = 83
      end
      object cxGridDBTableView1CLASSCONTA: TcxGridDBColumn
        DataBinding.FieldName = 'CLASSCONTA'
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
  object pnlSair: TPanel
    Left = 0
    Top = 496
    Width = 740
    Height = 41
    Align = alBottom
    TabOrder = 7
    object btSair: TJvXPButton
      Left = 633
      Top = 4
      Width = 94
      Height = 36
      Hint = 'CRMi|Sair'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = '       Sair  '
      TabOrder = 0
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C000001FC494441545847ED974F6A22411487239364023981FFA330E400D6
        056629481046185CB810E2C24110C1030821841C208B2C07B2E8900B642BD905
        66E501C2AC269B241708BE7C156AC072DA7E5A0EB8C9E2A3B1EAFDDEFB2CBBA1
        DD1291AD4DB2D1E1F68B7F08A82730180CBEC1DD8AD496BDAF1205FAFDFE0F78
        05713C704DE2D9D51DAF25D0EBF552700A32C3ABD694DAA1AB0F17E876BB3BF0
        13640E5580FAA1CB8409743A9D7DB805894115203374B9308176BB6D4016A00A
        901BBA6C9840ABD53220F01B6EE6B8D6EE01EA3BF000DFB5DABFFBDE53D06C36
        0D085C2DDB60DD3A4FA0D1681810D88C40BD5E3720102C40F6709553F14EA056
        AB19100816201BC125EC2D23E20954AB550302C1026423D7E317D7B226E10994
        CB650302C1026423D7C3F67981A324094FA0542A19100816201BB91EB68F650A
        E7B01D27E209148B450302B102ACA761A430713D6C9F59C6363F2FE109140A05
        0302B102AC57DCBEAD09E191DCD759094F209FCF1B10881560BDE2F66D4D087F
        C82D16C8E57206046205584FC34861E27AD83EB38C6D3EF127D004B447CAEED3
        239A1B3CE5F319E83761369B352010FC14908D5C0FDBE709125FCFBC7BE03F0B
        DCD3EF403BB5450213C2272BF2C90E732770C1F5B336FC9FFF05994CC68004F2
        3E90EC976506C7BE0F10DE855C20A95506C70A84345837A3FE3159778096FF10
        7803130E1F84927F8BE00000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btSairClick
    end
  end
end

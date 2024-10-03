inherited frmVisaoFCFO: TfrmVisaoFCFO
  Caption = 'Vis'#227'o de Cliente / Fornecedor'
  ClientHeight = 542
  ClientWidth = 1063
  ExplicitWidth = 1079
  ExplicitHeight = 581
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 519
    Width = 1063
    ExplicitTop = 519
    ExplicitWidth = 1063
  end
  inherited pnlBotoes: TPanel
    Height = 519
    ExplicitHeight = 519
    inherited pnlMovimento: TPanel
      Top = 490
      ExplicitTop = 490
    end
    inherited Panel1: TPanel
      Top = 461
      ExplicitTop = 461
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 461
      ExplicitHeight = 461
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 433
        inherited Panel2: TPanel
          Height = 433
          ExplicitHeight = 433
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 947
    Height = 519
    ExplicitWidth = 947
    ExplicitHeight = 519
    inherited cxGrid1: TcxGrid
      Top = 44
      Width = 947
      Height = 475
      ExplicitLeft = 472
      ExplicitTop = 41
      ExplicitWidth = 947
      ExplicitHeight = 475
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        PopupMenu = pImprimeGrid
        DataController.DataSource = dmFCFO.dtsFCFO
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
        end
        object cxGrid1DBTableView1CODCFO: TcxGridDBColumn
          DataBinding.FieldName = 'CODCFO'
          Width = 90
        end
        object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
          DataBinding.FieldName = 'NOMEFANTASIA'
        end
        object cxGrid1DBTableView1NOME: TcxGridDBColumn
          DataBinding.FieldName = 'NOME'
        end
        object cxGrid1DBTableView1CGCCFO: TcxGridDBColumn
          DataBinding.FieldName = 'CGCCFO'
        end
        object cxGrid1DBTableView1CEI: TcxGridDBColumn
          DataBinding.FieldName = 'CEI'
        end
        object cxGrid1DBTableView1INSCRESTADUAL: TcxGridDBColumn
          DataBinding.FieldName = 'INSCRESTADUAL'
        end
        object cxGrid1DBTableView1INSCRMUNICIPAL: TcxGridDBColumn
          DataBinding.FieldName = 'INSCRMUNICIPAL'
        end
        object cxGrid1DBTableView1ATIVO: TcxGridDBColumn
          DataBinding.FieldName = 'ATIVO'
          Width = 33
        end
        object cxGrid1DBTableView1PAGREC: TcxGridDBColumn
          DataBinding.FieldName = 'PAGREC'
          Width = 84
        end
        object cxGrid1DBTableView1PESSOAFISOUJUR: TcxGridDBColumn
          DataBinding.FieldName = 'PESSOAFISOUJUR'
          Width = 117
        end
        object cxGrid1DBTableView1RUA: TcxGridDBColumn
          DataBinding.FieldName = 'RUA'
          Width = 348
        end
        object cxGrid1DBTableView1NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'NUMERO'
        end
        object cxGrid1DBTableView1BAIRRO: TcxGridDBColumn
          DataBinding.FieldName = 'BAIRRO'
          Width = 270
        end
        object cxGrid1DBTableView1CIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'CIDADE'
        end
        object cxGrid1DBTableView1CODETD: TcxGridDBColumn
          DataBinding.FieldName = 'CODETD'
        end
        object cxGrid1DBTableView1TELEFONE: TcxGridDBColumn
          DataBinding.FieldName = 'TELEFONE'
        end
        object cxGrid1DBTableView1FAX: TcxGridDBColumn
          DataBinding.FieldName = 'FAX'
        end
        object cxGrid1DBTableView1TELEX: TcxGridDBColumn
          DataBinding.FieldName = 'TELEX'
        end
        object cxGrid1DBTableView1EMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'EMAIL'
        end
        object cxGrid1DBTableView1CODTCF: TcxGridDBColumn
          DataBinding.FieldName = 'CODTCF'
          Width = 60
        end
        object cxGrid1DBTableView1CAMPOALFAOP1: TcxGridDBColumn
          DataBinding.FieldName = 'CAMPOALFAOP1'
        end
        object cxGrid1DBTableView1CAMPOALFAOP2: TcxGridDBColumn
          DataBinding.FieldName = 'CAMPOALFAOP2'
        end
        object cxGrid1DBTableView1CAMPOALFAOP3: TcxGridDBColumn
          DataBinding.FieldName = 'CAMPOALFAOP3'
        end
        object cxGrid1DBTableView1DATAOP1: TcxGridDBColumn
          DataBinding.FieldName = 'DATAOP1'
        end
        object cxGrid1DBTableView1DATAOP2: TcxGridDBColumn
          DataBinding.FieldName = 'DATAOP2'
        end
        object cxGrid1DBTableView1DATAOP3: TcxGridDBColumn
          DataBinding.FieldName = 'DATAOP3'
        end
        object cxGrid1DBTableView1VALOROP1: TcxGridDBColumn
          DataBinding.FieldName = 'VALOROP1'
        end
        object cxGrid1DBTableView1VALOROP2: TcxGridDBColumn
          DataBinding.FieldName = 'VALOROP2'
        end
        object cxGrid1DBTableView1VALOROP3: TcxGridDBColumn
          DataBinding.FieldName = 'VALOROP3'
        end
        object cxGrid1DBTableView1LIMITECREDITO: TcxGridDBColumn
          DataBinding.FieldName = 'LIMITECREDITO'
        end
        object cxGrid1DBTableView1IDCFO: TcxGridDBColumn
          DataBinding.FieldName = 'IDCFO'
          Width = 73
        end
        object cxGrid1DBTableView1USUARIOALTERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOALTERACAO'
        end
        object cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn
          DataBinding.FieldName = 'USUARIOCRIACAO'
        end
        object cxGrid1DBTableView1DATAULTALTERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATAULTALTERACAO'
          Width = 124
        end
        object cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DATACRIACAO'
          Width = 125
        end
        object cxGrid1DBTableView1CIDENTIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'CIDENTIDADE'
        end
      end
    end
    inherited Panel3: TPanel
      Width = 947
      Height = 44
      ExplicitWidth = 947
      ExplicitHeight = 44
      inherited edtPesquisa: TEdit
        Top = 20
        ExplicitTop = 20
      end
      inherited cbPesquisa: TComboBox
        Top = 20
        ExplicitTop = 20
      end
      inherited btnLocalizar: TJvXPButton
        Top = 18
        ExplicitTop = 18
      end
      inherited cbFiltro: TCheckBox
        Top = 23
        ExplicitTop = 23
      end
      object rgFiltro: TRadioGroup
        Left = 472
        Top = 7
        Width = 260
        Height = 33
        Columns = 3
        ItemIndex = 0
        Items.Strings = (
          'Ativos'
          'Inativos'
          'Todos')
        TabOrder = 4
        OnClick = rgFiltroClick
      end
      object rgFiltro2: TRadioGroup
        Left = 744
        Top = 7
        Width = 180
        Height = 33
        Items.Strings = (
          #218'ltimos 100 Cadastros')
        TabOrder = 5
        OnClick = rgFiltro2Click
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = relHorizontal
    Version = 0
    Left = 312
    Top = 224
    object relHorizontal: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 8307
      PrinterPage.GrayShading = True
      PrinterPage.Header = 8307
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 13200
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.LeftTitle.Strings = (
        '[Page #]')
      PrinterPage.PageFooter.RightTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.Caption = 'Horizontal'
      ReportDocument.CreationDate = 43171.451853796290000000
      ReportDocument.Creator = 'Paulo'
      ReportTitle.Font.Charset = DEFAULT_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -13
      ReportTitle.Font.Name = 'Times New Roman'
      ReportTitle.Font.Style = []
      ReportTitle.TextAlignX = taLeft
      ReportTitle.TextAlignY = taTop
      OptionsOnEveryPage.Caption = False
      OptionsOnEveryPage.FilterBar = False
      OptionsSize.AutoWidth = True
      OptionsView.Caption = False
      OptionsView.ExpandButtons = False
      OptionsView.FilterBar = False
      OptionsView.GroupFooters = False
      BuiltInReportLink = True
    end
    object relVertical: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 8307
      PrinterPage.GrayShading = True
      PrinterPage.Header = 8307
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.PageFooter.LeftTitle.Strings = (
        '[Page #]')
      PrinterPage.PageFooter.RightTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.Caption = 'Relat'#243'rio Vertical'
      ReportDocument.CreationDate = 43171.451853877310000000
      ReportDocument.Creator = 'Paulo'
      ReportTitle.Font.Charset = DEFAULT_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -13
      ReportTitle.Font.Name = 'Times New Roman'
      ReportTitle.Font.Style = []
      ReportTitle.TextAlignX = taLeft
      ReportTitle.TextAlignY = taTop
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      OptionsOnEveryPage.Caption = False
      OptionsOnEveryPage.FilterBar = False
      OptionsSize.AutoWidth = True
      OptionsView.Caption = False
      OptionsView.ExpandButtons = False
      OptionsView.FilterBar = False
      OptionsView.GroupFooters = False
      BuiltInReportLink = True
    end
  end
  object pImprimeGrid: TPopupMenu
    Left = 176
    Top = 224
    object Imprimir1: TMenuItem
      Caption = 'Imprimir'
      object Horizontal1: TMenuItem
        Caption = 'Horizontal'
        OnClick = Horizontal1Click
      end
      object Vertical1: TMenuItem
        Caption = 'Vertical'
        OnClick = Vertical1Click
      end
    end
    object Salvar1: TMenuItem
      Caption = 'Salvar Como...'
      OnClick = Salvar1Click
    end
  end
end

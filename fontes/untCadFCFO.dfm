inherited frmCadFCFO: TfrmCadFCFO
  Caption = 'Cadastro de Cliente / Fornecedor'
  ClientHeight = 465
  ExplicitHeight = 494
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 446
    ExplicitTop = 446
  end
  inherited pnlBotoes: TPanel
    Height = 446
    ExplicitHeight = 446
    inherited PageControl1: TPageControl
      Height = 417
      ExplicitHeight = 417
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 389
        inherited Panel1: TPanel
          Height = 389
          ExplicitHeight = 389
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 389
        inherited Panel2: TPanel
          Height = 389
          ExplicitHeight = 389
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 417
      ExplicitTop = 417
    end
  end
  inherited pnlTrabalho: TPanel
    Height = 446
    ExplicitHeight = 446
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 732
      Height = 446
      ActivePage = tsIdentificacao
      Align = alClient
      TabOrder = 0
      OnChange = PageControl2Change
      object tsIdentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 724
          Height = 418
          Align = alClient
          BevelOuter = bvNone
          ParentBackground = False
          ParentColor = True
          TabOrder = 0
          object Label3: TLabel
            Left = 8
            Top = 10
            Width = 45
            Height = 13
            Caption = '&1. C'#243'digo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object lbultimo: TLabel
            Left = 462
            Top = 8
            Width = 80
            Height = 13
            Alignment = taRightJustify
            Caption = #218'ltimo Cadastro:'
            Transparent = True
          end
          object lbcliente: TLabel
            Left = 473
            Top = 24
            Width = 69
            Height = 13
            Alignment = taRightJustify
            Caption = #218'ltimo Cliente:'
            Transparent = True
            Visible = False
          end
          object lbUltinCl: TLabel
            Left = 560
            Top = 24
            Width = 48
            Height = 13
            Caption = 'lbUltinCl'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
            Visible = False
          end
          object lbNumUltiF: TLabel
            Left = 560
            Top = 8
            Width = 62
            Height = 13
            Caption = 'lbNumUltiF'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
          end
          object Label5: TLabel
            Left = 8
            Top = 50
            Width = 83
            Height = 13
            Caption = '&3. Nome Fantasia'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label6: TLabel
            Left = 8
            Top = 90
            Width = 40
            Height = 13
            Caption = '&4. Nome'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label7: TLabel
            Left = 8
            Top = 250
            Width = 70
            Height = 13
            Caption = '&7. CPF / CNPJ'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label8: TLabel
            Left = 208
            Top = 250
            Width = 29
            Height = 13
            Caption = '&8. CEI'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label9: TLabel
            Left = 8
            Top = 290
            Width = 99
            Height = 13
            Caption = '&9. Inscri'#231#227'o Estadual'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label10: TLabel
            Left = 208
            Top = 290
            Width = 109
            Height = 13
            Caption = '&10. Inscri'#231#227'o Municipal'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label11: TLabel
            Left = 8
            Top = 330
            Width = 34
            Height = 13
            Caption = '&11. RG'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label4: TLabel
            Left = 8
            Top = 370
            Width = 154
            Height = 13
            Caption = '&12. Tipo de Cliente / Fornecedor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object dbIdentificador: TDBEdit
            Left = 8
            Top = 25
            Width = 97
            Height = 21
            Hint = 'C'#243'digo'
            TabStop = False
            Color = clSilver
            DataField = 'CODCFO'
            DataSource = dmFCFO.dtsFCFO
            MaxLength = 6
            ReadOnly = True
            TabOrder = 0
          end
          object dbNomeFantasia: TDBEdit
            Left = 8
            Top = 65
            Width = 468
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NOMEFANTASIA'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 2
            OnExit = dbNomeFantasiaExit
          end
          object dbNome: TDBEdit
            Left = 8
            Top = 105
            Width = 468
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NOME'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 3
          end
          object rgClassificacao: TDBRadioGroup
            Left = 8
            Top = 136
            Width = 193
            Height = 105
            Caption = ' &5. Classifica'#231#227'o'
            DataField = 'PAGREC'
            DataSource = dmFCFO.dtsFCFO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            Items.Strings = (
              'Cliente '
              'Fornecedor'
              'Ambos')
            ParentFont = False
            TabOrder = 4
            Values.Strings = (
              '1'
              '2'
              '3')
          end
          object rgCategoria: TDBRadioGroup
            Left = 208
            Top = 136
            Width = 193
            Height = 105
            Caption = ' &6. Categoria'
            DataField = 'PESSOAFISOUJUR'
            DataSource = dmFCFO.dtsFCFO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            Items.Strings = (
              'Pessoa F'#237'sica'
              'Pessoa Jur'#237'dica')
            ParentFont = False
            TabOrder = 5
            Values.Strings = (
              'F'
              'J')
            OnClick = rgCategoriaClick
          end
          object dbCPFCGC: TDBEdit
            Left = 8
            Top = 265
            Width = 193
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CGCCFO'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 6
          end
          object dbCEI: TDBEdit
            Left = 208
            Top = 265
            Width = 193
            Height = 21
            CharCase = ecUpperCase
            Color = clWhite
            DataField = 'CEI'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 7
          end
          object dbIE: TDBEdit
            Left = 8
            Top = 305
            Width = 193
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'INSCRESTADUAL'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 8
          end
          object dbIM: TDBEdit
            Left = 208
            Top = 305
            Width = 193
            Height = 21
            CharCase = ecUpperCase
            Color = clWhite
            DataField = 'INSCRMUNICIPAL'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 9
          end
          object dbRG: TDBEdit
            Left = 8
            Top = 345
            Width = 193
            Height = 21
            CharCase = ecUpperCase
            Color = clWhite
            DataField = 'CIDENTIDADE'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 10
          end
          object cbAtivo: TDBCheckBox
            Left = 232
            Top = 389
            Width = 67
            Height = 17
            Caption = '&13. Ativo'
            DataField = 'ATIVO'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 13
            ValueChecked = '1'
            ValueUnchecked = '0'
          end
          object cbBloqueado: TDBCheckBox
            Left = 304
            Top = 389
            Width = 89
            Height = 17
            Caption = '&14. Bloqueado'
            DataField = 'CFOIMOB'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 14
            ValueChecked = '1'
            ValueUnchecked = '0'
          end
          object dbe_CODTCF: TDBEdit
            Left = 8
            Top = 385
            Width = 45
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'CODTCF'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 11
            OnExit = dbe_CODTCFExit
          end
          object dbeTipo_DESCRICAO: TDBEdit
            Left = 55
            Top = 385
            Width = 171
            Height = 21
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'TIPOCLIENTE_FORNECEDOR'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 12
            OnExit = dbe_CODTCFExit
          end
          object cbGlobal: TCheckBox
            Left = 115
            Top = 25
            Width = 63
            Height = 17
            Caption = '&2. Global'
            TabOrder = 1
            OnClick = cbGlobalClick
          end
        end
      end
      object tsEndereco: TTabSheet
        Caption = 'Endere'#231'o'
        ImageIndex = 1
        object PageControl3: TPageControl
          Left = 0
          Top = 0
          Width = 724
          Height = 418
          ActivePage = TabSheet1
          Align = alClient
          TabOrder = 0
          TabPosition = tpBottom
          object TabSheet1: TTabSheet
            Caption = 'Principal'
            object Panel4: TPanel
              Left = 0
              Top = 0
              Width = 716
              Height = 392
              Align = alClient
              BevelOuter = bvNone
              ParentBackground = False
              ParentColor = True
              TabOrder = 0
              object Label12: TLabel
                Left = 5
                Top = 8
                Width = 33
                Height = 13
                Caption = '&1. CEP'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label13: TLabel
                Left = 195
                Top = 8
                Width = 32
                Height = 13
                Caption = '&3. Rua'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label14: TLabel
                Left = 539
                Top = 8
                Width = 49
                Height = 13
                Caption = '&4. N'#250'mero'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label18: TLabel
                Left = 5
                Top = 48
                Width = 76
                Height = 13
                Caption = '&5. Complemento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label19: TLabel
                Left = 195
                Top = 49
                Width = 63
                Height = 13
                Caption = '&6. Tipo Bairro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label20: TLabel
                Left = 291
                Top = 48
                Width = 39
                Height = 13
                Caption = '&7. Bairro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label22: TLabel
                Left = 491
                Top = 48
                Width = 34
                Height = 13
                Caption = '&8. Pa'#237's'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label15: TLabel
                Left = 5
                Top = 88
                Width = 45
                Height = 13
                Caption = '&9. Estado'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label16: TLabel
                Left = 195
                Top = 88
                Width = 90
                Height = 13
                Caption = '&10. C'#243'd. Munic'#237'pio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label17: TLabel
                Left = 389
                Top = 88
                Width = 76
                Height = 13
                Caption = '&11. Caixa Postal'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label21: TLabel
                Left = 477
                Top = 88
                Width = 82
                Height = 13
                Caption = '&12. Cep C. Postal'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label42: TLabel
                Left = 101
                Top = 9
                Width = 56
                Height = 13
                Caption = '&2. Tipo Rua'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object dbCEP: TDBEdit
                Left = 5
                Top = 23
                Width = 89
                Height = 21
                Hint = 'Observa'#231#227'o'
                TabStop = False
                CharCase = ecUpperCase
                Color = clInfoBk
                DataField = 'CEP'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 0
                OnExit = dbCEPExit
              end
              object lcbTipoRua: TJvDBLookupCombo
                Left = 101
                Top = 23
                Width = 89
                Height = 21
                DropDownWidth = 500
                Color = clInfoBk
                DataField = 'TIPORUA'
                DataSource = dmFCFO.dtsFCFO
                FieldsDelimiter = '|'
                LookupField = 'CODIGO'
                LookupDisplay = 'DESCRICAO'
                LookupSource = dmFCFO.dtsTipoRua
                TabOrder = 1
              end
              object dbRua: TDBEdit
                Left = 195
                Top = 23
                Width = 339
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clInfoBk
                DataField = 'RUA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 2
              end
              object dbNum: TDBEdit
                Left = 539
                Top = 23
                Width = 59
                Height = 21
                Hint = 'Observa'#231#227'o'
                Color = clInfoBk
                DataField = 'NUMERO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 3
              end
              object dbComplemento: TDBEdit
                Left = 5
                Top = 63
                Width = 185
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'COMPLEMENTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 4
              end
              object dbBairro: TDBEdit
                Left = 291
                Top = 63
                Width = 195
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clInfoBk
                DataField = 'BAIRRO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 6
              end
              object dbCP: TDBEdit
                Left = 389
                Top = 103
                Width = 81
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'CAIXAPOSTAL'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 13
              end
              object dbCEPCP: TDBEdit
                Left = 477
                Top = 103
                Width = 81
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'CEPCAIXAPOSTAL'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 14
              end
              object eletronico: TGroupBox
                Left = 349
                Top = 150
                Width = 337
                Height = 171
                TabOrder = 16
                object Label24: TLabel
                  Left = 8
                  Top = 24
                  Width = 134
                  Height = 13
                  Caption = '&5. E-mail para envio da NF-e'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object Label25: TLabel
                  Left = 8
                  Top = 72
                  Width = 49
                  Height = 13
                  Caption = '&6. Contato'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object dbEmail: TDBEdit
                  Left = 8
                  Top = 39
                  Width = 313
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  CharCase = ecLowerCase
                  Color = clInfoBk
                  DataField = 'EMAIL'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 0
                end
                object dbContato: TDBEdit
                  Left = 8
                  Top = 88
                  Width = 313
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  CharCase = ecUpperCase
                  Color = clWhite
                  DataField = 'CONTATO'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 1
                end
              end
              object Fones: TGroupBox
                Left = 5
                Top = 144
                Width = 337
                Height = 177
                Caption = ' &13. Telefones'
                TabOrder = 15
                object Label23: TLabel
                  Left = 8
                  Top = 24
                  Width = 54
                  Height = 13
                  Caption = '&1. Telefone'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object Label26: TLabel
                  Left = 152
                  Top = 24
                  Width = 44
                  Height = 13
                  Caption = '&2. Celular'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object Label27: TLabel
                  Left = 8
                  Top = 88
                  Width = 29
                  Height = 13
                  Caption = '&3. Fax'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object dbTelefone: TDBEdit
                  Left = 8
                  Top = 39
                  Width = 137
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  CharCase = ecUpperCase
                  Color = clInfoBk
                  DataField = 'TELEFONE'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 0
                end
                object dbCelular: TDBEdit
                  Left = 152
                  Top = 39
                  Width = 137
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  CharCase = ecUpperCase
                  Color = clWhite
                  DataField = 'TELEX'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 1
                end
                object bdFax: TDBEdit
                  Left = 8
                  Top = 103
                  Width = 137
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  CharCase = ecUpperCase
                  Color = clWhite
                  DataField = 'FAX'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 2
                end
                object DBCheckBox1: TDBCheckBox
                  Left = 151
                  Top = 104
                  Width = 97
                  Height = 17
                  Caption = '&4. Fax Dedicado'
                  DataField = 'FAXDEDICADO'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 3
                  ValueChecked = '1'
                  ValueUnchecked = '0'
                end
              end
              object lcbTipoBairro: TJvDBLookupCombo
                Left = 195
                Top = 63
                Width = 89
                Height = 21
                Hint = 'Transportadora'
                DropDownWidth = 500
                Color = clInfoBk
                DataField = 'TIPOBAIRRO'
                DataSource = dmFCFO.dtsFCFO
                FieldsDelimiter = '|'
                LookupField = 'CODIGO'
                LookupDisplay = 'DESCRICAO'
                LookupSource = dmFCFO.dtsTipoBairro
                TabOrder = 5
              end
              object dbe_IDPAIS: TDBEdit
                Left = 491
                Top = 63
                Width = 43
                Height = 21
                Color = clInfoBk
                DataField = 'IDPAIS'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 7
                OnExit = dbe_IDPAISExit
              end
              object dbePais_DESCRICAO: TDBEdit
                Left = 537
                Top = 63
                Width = 149
                Height = 21
                Color = clInfoBk
                DataField = 'PAIS'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 8
                OnExit = dbe_IDPAISExit
              end
              object dbe_CODETD: TDBEdit
                Left = 5
                Top = 103
                Width = 43
                Height = 21
                CharCase = ecUpperCase
                Color = clInfoBk
                DataField = 'CODETD'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 9
                OnExit = dbe_CODETDExit
              end
              object dbeEstado_NOME: TDBEdit
                Left = 51
                Top = 103
                Width = 137
                Height = 21
                CharCase = ecUpperCase
                Color = clInfoBk
                DataField = 'NOMEESTADO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 10
                OnExit = dbe_CODETDExit
              end
              object dbe_CODMUNICIPIO: TDBEdit
                Left = 195
                Top = 103
                Width = 43
                Height = 21
                CharCase = ecUpperCase
                Color = clInfoBk
                DataField = 'CODMUNICIPIO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 11
                OnExit = dbe_CODMUNICIPIOExit
              end
              object dbe_NOMEMUNICIPIO: TDBEdit
                Left = 242
                Top = 103
                Width = 137
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clInfoBk
                DataField = 'CIDADE'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 12
                OnExit = dbe_CODMUNICIPIOExit
              end
              object btCopia: TJvXPButton
                Left = 622
                Top = 22
                Width = 64
                Height = 22
                Hint = 'CRMi|Copiar os dados do Endere'#231'o principal para entrega e pagto'
                CustomHint = dmPrincipal.BalloonHint1
                Caption = 'Copiar'
                TabOrder = 17
                TabStop = False
                AutoGray = False
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
                  0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
                  206348524D00007A26000080840000FA00000080E8000075300000EA6000003A
                  98000017709CBA513C000000097048597300000EBC00000EBC0195BC72490000
                  021349444154384FED933B6B6251148505FF8A959D16F68A82044C10313E48D4
                  68F0515A9926882868B05289E23385828A08815429ACB4B0500BB5B05002A260
                  0AC1C24E7465F69E3B819971884C39CC0787FB3A7BB1CEDEEB8AFE231A0E8728
                  168B48A7D3482693787B7BC37EBFC77ABD86B0E57448CCE17040A954C26EB743
                  ABD542A7D3A1D7EB8110B69D4EA15060B146A381F97C8EF1780C894482878707
                  4C261374BB5D8C46A3D38533990C2C160B168B053B229ACD26140A053C1E0FAC
                  562B4C26131E1F1F71381CBE16CEE572B8B9B9C1D3D3130B5F5D5D211C0E43A5
                  52613A9DA2DD6E23954A412E97B3A850F66748D0ED76E3E5E5057EBF1FF1789C
                  8543A190E017787D7D252188C56254AB5516A5F774FD0D12F4F97C0804025C44
                  EBFCFC9C9F7F85FA2D954A3F458F4282369B0DB3D90C9BCD860B69DAD447FAF6
                  6DCBE78AC562B8BBBBE37851ED5168284EA713954A05068381DD526CA85FDBED
                  161A8D06C16010FD7E1FEFEFEF309BCDC866B32C48392558E807B55A8D634382
                  CBE512BBDD0E46A311F97C1E83C1809DC964322412098ED4F5F5357FFB5E7D04
                  8A4B2412C1C5C505F47A3DEEEFEF717676C6C722A2D1284AA5120FEBF9F99907
                  48A712CAD9A570FB33145E0A31B9F47ABDB8BCBCC46AB542B95CE67EB65A2DD4
                  EB756E010D4728FB1A7245FDA2DCD170C8D1EDED2D5C2E17D46A35FFA6F4BB0A
                  DB4FA7D3E9F0316900B4A805E4ECAFC4FE3544A20F7464C1C2F9FB5129000000
                  0049454E44AE426082}
                ParentShowHint = False
                ShowHint = True
                OnClick = btCopiaClick
              end
            end
          end
          object TabSheet7: TTabSheet
            Caption = 'Pagamento'
            ImageIndex = 1
            object Panel8: TPanel
              Left = 0
              Top = 0
              Width = 716
              Height = 392
              Align = alClient
              ParentBackground = False
              ParentColor = True
              TabOrder = 0
              object Label48: TLabel
                Left = 5
                Top = 8
                Width = 33
                Height = 13
                Caption = '&1. CEP'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label49: TLabel
                Left = 101
                Top = 9
                Width = 56
                Height = 13
                Caption = '&2. Tipo Rua'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label50: TLabel
                Left = 195
                Top = 8
                Width = 32
                Height = 13
                Caption = '&3. Rua'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label51: TLabel
                Left = 539
                Top = 8
                Width = 49
                Height = 13
                Caption = '&4. N'#250'mero'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label52: TLabel
                Left = 5
                Top = 48
                Width = 76
                Height = 13
                Caption = '&5. Complemento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label53: TLabel
                Left = 197
                Top = 49
                Width = 63
                Height = 13
                Caption = '&6. Tipo Bairro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label54: TLabel
                Left = 291
                Top = 48
                Width = 39
                Height = 13
                Caption = '&7. Bairro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label55: TLabel
                Left = 491
                Top = 48
                Width = 106
                Height = 13
                Caption = '&8. Pa'#237's de Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label56: TLabel
                Left = 6
                Top = 88
                Width = 45
                Height = 13
                Caption = '&9. Estado'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label57: TLabel
                Left = 198
                Top = 88
                Width = 90
                Height = 13
                Caption = '&10. C'#243'd. Munic'#237'pio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label58: TLabel
                Left = 389
                Top = 88
                Width = 76
                Height = 13
                Caption = '&11. Caixa Postal'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object GroupBox6: TGroupBox
                Left = 5
                Top = 144
                Width = 337
                Height = 177
                Caption = ' &12. Telefones'
                TabOrder = 14
                object Label44: TLabel
                  Left = 8
                  Top = 24
                  Width = 54
                  Height = 13
                  Caption = '&1. Telefone'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object Label45: TLabel
                  Left = 8
                  Top = 88
                  Width = 29
                  Height = 13
                  Caption = '&2. Fax'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object dbTelPag: TDBEdit
                  Left = 8
                  Top = 39
                  Width = 137
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  Color = clWhite
                  DataField = 'TELEFONEPGTO'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 0
                end
                object dbFaxPag: TDBEdit
                  Left = 8
                  Top = 103
                  Width = 137
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  Color = clWhite
                  DataField = 'FAXPGTO'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 1
                end
              end
              object GroupBox7: TGroupBox
                Left = 349
                Top = 149
                Width = 337
                Height = 172
                TabOrder = 15
                object Label46: TLabel
                  Left = 8
                  Top = 24
                  Width = 40
                  Height = 13
                  Caption = '&3. E-mail'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object Label47: TLabel
                  Left = 8
                  Top = 72
                  Width = 49
                  Height = 13
                  Caption = '&4. Contato'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object dbEmailPag: TDBEdit
                  Left = 8
                  Top = 39
                  Width = 313
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  CharCase = ecLowerCase
                  Color = clWhite
                  DataField = 'EMAILPGTO'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 0
                end
                object dbContatoPag: TDBEdit
                  Left = 8
                  Top = 87
                  Width = 313
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  CharCase = ecUpperCase
                  Color = clWhite
                  DataField = 'CONTATOPGTO'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 1
                end
              end
              object dbCepPag: TDBEdit
                Left = 5
                Top = 23
                Width = 89
                Height = 21
                Hint = 'Observa'#231#227'o'
                TabStop = False
                Color = clWhite
                DataField = 'CEPPGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 0
                OnExit = dbCepPagExit
              end
              object cbTipoRuaPag: TJvDBLookupCombo
                Left = 101
                Top = 23
                Width = 89
                Height = 21
                Hint = 'Transportadora'
                DropDownWidth = 500
                Color = clWhite
                DataField = 'TIPORUAPGTO'
                DataSource = dmFCFO.dtsFCFO
                FieldsDelimiter = '|'
                LookupField = 'CODIGO'
                LookupDisplay = 'DESCRICAO'
                LookupSource = dmFCFO.dtsTipoRua
                TabOrder = 1
              end
              object dbRuaPag: TDBEdit
                Left = 195
                Top = 23
                Width = 339
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'RUAPGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 2
              end
              object dbNumPag: TDBEdit
                Left = 539
                Top = 23
                Width = 59
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'NUMEROPGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 3
              end
              object dbComplPag: TDBEdit
                Left = 5
                Top = 63
                Width = 185
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'COMPLEMENTOPGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 4
              end
              object cbTipoBairPag: TJvDBLookupCombo
                Left = 197
                Top = 63
                Width = 89
                Height = 21
                Hint = 'Transportadora'
                DropDownWidth = 500
                Color = clWhite
                DataField = 'TIPOBAIRROPGTO'
                DataSource = dmFCFO.dtsFCFO
                FieldsDelimiter = '|'
                LookupField = 'CODIGO'
                LookupDisplay = 'DESCRICAO'
                LookupSource = dmFCFO.dtsTipoBairro
                TabOrder = 5
              end
              object dbBairroPag: TDBEdit
                Left = 291
                Top = 63
                Width = 195
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'BAIRROPGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 6
              end
              object dbePGTO_IDPAIS: TDBEdit
                Left = 491
                Top = 63
                Width = 43
                Height = 21
                Color = clWhite
                DataField = 'IDPAISPGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 7
                OnExit = dbePGTO_IDPAISExit
              end
              object dbePagto_CODETD: TDBEdit
                Left = 6
                Top = 103
                Width = 43
                Height = 21
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'CODETDPGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 9
                OnExit = dbePagto_CODETDExit
              end
              object dbePGTO_CODMUNICIPIO: TDBEdit
                Left = 198
                Top = 103
                Width = 43
                Height = 21
                Color = clWhite
                DataField = 'CODMUNICIPIOPGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 11
                OnExit = dbePGTO_CODMUNICIPIOExit
              end
              object dbCPPag: TDBEdit
                Left = 389
                Top = 103
                Width = 81
                Height = 21
                Hint = 'Observa'#231#227'o'
                Color = clWhite
                DataField = 'CAIXAPOSTALPAGAMENTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 13
              end
              object dbePaisPgto_DESCRICAO: TDBEdit
                Left = 536
                Top = 63
                Width = 137
                Height = 21
                Color = clWhite
                DataField = 'PAISPAGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 8
                OnExit = dbePGTO_IDPAISExit
              end
              object dbeEstadoPgto_NOME: TDBEdit
                Left = 51
                Top = 103
                Width = 139
                Height = 21
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'NOMEESTADOPGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 10
                OnExit = dbePagto_CODETDExit
              end
              object dbePgto_NOMEMUNICIPIO: TDBEdit
                Left = 242
                Top = 103
                Width = 137
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'CIDADEPGTO'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 12
                OnExit = dbePGTO_CODMUNICIPIOExit
              end
            end
          end
          object TabSheet8: TTabSheet
            Caption = 'Entrega'
            ImageIndex = 2
            object Panel9: TPanel
              Left = 0
              Top = 0
              Width = 716
              Height = 392
              Align = alClient
              ParentBackground = False
              ParentColor = True
              TabOrder = 0
              object Label59: TLabel
                Left = 10
                Top = 8
                Width = 33
                Height = 13
                Caption = '&1. CEP'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label60: TLabel
                Left = 199
                Top = 8
                Width = 32
                Height = 13
                Caption = '&3. Rua'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label61: TLabel
                Left = 543
                Top = 8
                Width = 49
                Height = 13
                Caption = '&4. N'#250'mero'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label62: TLabel
                Left = 10
                Top = 48
                Width = 76
                Height = 13
                Caption = '&5. Complemento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label63: TLabel
                Left = 201
                Top = 49
                Width = 63
                Height = 13
                Caption = '&6. Tipo Bairro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label64: TLabel
                Left = 295
                Top = 48
                Width = 39
                Height = 13
                Caption = '&7. Bairro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label65: TLabel
                Left = 495
                Top = 48
                Width = 89
                Height = 13
                Caption = '&8. Pa'#237's de Entrega'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label66: TLabel
                Left = 10
                Top = 88
                Width = 45
                Height = 13
                Caption = '&9. Estado'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label67: TLabel
                Left = 202
                Top = 88
                Width = 90
                Height = 13
                Caption = '&10. C'#243'd. Munic'#237'pio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label68: TLabel
                Left = 393
                Top = 88
                Width = 76
                Height = 13
                Caption = '&11. Caixa Postal'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object Label73: TLabel
                Left = 105
                Top = 8
                Width = 56
                Height = 13
                Caption = '&2. Tipo Rua'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object dbCepEntrega: TDBEdit
                Left = 9
                Top = 23
                Width = 89
                Height = 21
                Hint = 'Observa'#231#227'o'
                TabStop = False
                Color = clWhite
                DataField = 'CEPENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 0
                OnExit = dbCepEntregaExit
              end
              object cbTipoRuaEntrega: TJvDBLookupCombo
                Left = 105
                Top = 23
                Width = 89
                Height = 21
                Hint = 'Transportadora'
                DropDownWidth = 500
                Color = clWhite
                DataField = 'TIPORUAENTREGA'
                DataSource = dmFCFO.dtsFCFO
                FieldsDelimiter = '|'
                LookupField = 'CODIGO'
                LookupDisplay = 'DESCRICAO'
                LookupSource = dmFCFO.dtsTipoRua
                TabOrder = 1
              end
              object dbRuaentrega: TDBEdit
                Left = 199
                Top = 23
                Width = 339
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'RUAENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 2
              end
              object dbNumEntrega: TDBEdit
                Left = 543
                Top = 23
                Width = 59
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'NUMEROENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 3
              end
              object dbComplEntrega: TDBEdit
                Left = 9
                Top = 63
                Width = 185
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'COMPLEMENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 4
              end
              object cbTipoBairroEntrega: TJvDBLookupCombo
                Left = 201
                Top = 63
                Width = 89
                Height = 21
                Hint = 'Transportadora'
                DropDownWidth = 500
                Color = clWhite
                DataField = 'TIPOBAIRROENTREGA'
                DataSource = dmFCFO.dtsFCFO
                FieldsDelimiter = '|'
                LookupField = 'CODIGO'
                LookupDisplay = 'DESCRICAO'
                LookupSource = dmFCFO.dtsTipoBairro
                TabOrder = 5
              end
              object dbBairroEntrega: TDBEdit
                Left = 295
                Top = 63
                Width = 195
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'BAIRROENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 6
              end
              object dbeENTREGA_IDPAIS: TDBEdit
                Left = 495
                Top = 63
                Width = 43
                Height = 21
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'IDPAISENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 7
                OnExit = dbeENTREGA_IDPAISExit
              end
              object dbeENTREGA_CODETD: TDBEdit
                Left = 10
                Top = 103
                Width = 43
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'CODETDENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 9
                OnExit = dbeENTREGA_CODETDExit
              end
              object dbeENTREGA_CODMUNICIPIO: TDBEdit
                Left = 202
                Top = 103
                Width = 43
                Height = 21
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'CODMUNICIPIOENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 11
                OnExit = dbeENTREGA_CODMUNICIPIOExit
              end
              object dbCPEntrega: TDBEdit
                Left = 393
                Top = 103
                Width = 81
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'CAIXAPOSTALENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 13
              end
              object GroupBox8: TGroupBox
                Left = 9
                Top = 144
                Width = 337
                Height = 177
                Caption = ' &12. Telefones'
                TabOrder = 14
                object Label69: TLabel
                  Left = 8
                  Top = 24
                  Width = 54
                  Height = 13
                  Caption = '&1. Telefone'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object Label70: TLabel
                  Left = 8
                  Top = 88
                  Width = 29
                  Height = 13
                  Caption = '&2. Fax'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object dbFoneEntrega: TDBEdit
                  Left = 8
                  Top = 39
                  Width = 137
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  Color = clWhite
                  DataField = 'TELEFONEENTREGA'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 0
                end
                object dbFaxEntrega: TDBEdit
                  Left = 8
                  Top = 103
                  Width = 137
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  Color = clWhite
                  DataField = 'FAXENTREGA'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 1
                end
              end
              object GroupBox9: TGroupBox
                Left = 353
                Top = 150
                Width = 337
                Height = 171
                TabOrder = 15
                object Label71: TLabel
                  Left = 8
                  Top = 24
                  Width = 40
                  Height = 13
                  Caption = '&3. E-mail'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object Label72: TLabel
                  Left = 8
                  Top = 72
                  Width = 49
                  Height = 13
                  Caption = '&4. Contato'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  Transparent = True
                end
                object dbEmailEntrega: TDBEdit
                  Left = 8
                  Top = 39
                  Width = 313
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  Color = clWhite
                  DataField = 'EMAILENTREGA'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 0
                end
                object dbContadoEntrega: TDBEdit
                  Left = 8
                  Top = 87
                  Width = 313
                  Height = 21
                  Hint = 'Observa'#231#227'o'
                  CharCase = ecUpperCase
                  Color = clWhite
                  DataField = 'CONTATOENTREGA'
                  DataSource = dmFCFO.dtsFCFO
                  TabOrder = 1
                end
              end
              object dbeEstadoEntrega_NOME: TDBEdit
                Left = 55
                Top = 103
                Width = 139
                Height = 21
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'NOMEESTADOENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 10
                OnExit = dbeENTREGA_CODETDExit
              end
              object dbeEntrega_NOMEMUNICIPIO: TDBEdit
                Left = 247
                Top = 103
                Width = 137
                Height = 21
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'CIDADEENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 12
                OnExit = dbeENTREGA_CODMUNICIPIOExit
              end
              object dbePaisEntrega_DESCRICAO: TDBEdit
                Left = 543
                Top = 63
                Width = 137
                Height = 21
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'PAISENTREGA'
                DataSource = dmFCFO.dtsFCFO
                TabOrder = 8
                OnExit = dbeENTREGA_IDPAISExit
              end
            end
          end
        end
      end
      object tsDados: TTabSheet
        Caption = 'Dados Adicionais'
        ImageIndex = 2
        object Label39: TLabel
          Left = 352
          Top = 144
          Width = 75
          Height = 13
          Caption = '&4. C'#243'd. Receita'
        end
        object Label40: TLabel
          Left = 352
          Top = 216
          Width = 53
          Height = 13
          Caption = '&6. Suframa'
        end
        object GroupBox1: TGroupBox
          Left = 16
          Top = 16
          Width = 313
          Height = 177
          Caption = '  &1. Informa'#231#245'es'
          TabOrder = 0
          object Label28: TLabel
            Left = 8
            Top = 24
            Width = 71
            Height = 13
            Caption = '&1. Campo Livre'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label29: TLabel
            Left = 160
            Top = 24
            Width = 127
            Height = 13
            Caption = '&2. N'#250'mero de Funcion'#225'rios'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label30: TLabel
            Left = 8
            Top = 64
            Width = 78
            Height = 13
            Caption = '&3. Valor do Frete'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label31: TLabel
            Left = 160
            Top = 64
            Width = 61
            Height = 13
            Caption = '&4. Patrim'#244'nio'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label32: TLabel
            Left = 8
            Top = 104
            Width = 90
            Height = 13
            Caption = '&5. Limite de Cr'#233'dito'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object lblTexto: TLabel
            Left = 152
            Top = 118
            Width = 46
            Height = 13
            Caption = 'lblTexto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblVlrAberto: TLabel
            Left = 233
            Top = 118
            Width = 55
            Height = 13
            Caption = 'lblVlrAberto'
          end
          object dbCampoLivre: TDBEdit
            Left = 8
            Top = 39
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'CAMPOLIVRE'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 0
          end
          object dbFunc: TDBEdit
            Left = 160
            Top = 39
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'NUMFUNCIONARIOS'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 1
          end
          object dbValorFrete: TDBEdit
            Left = 8
            Top = 79
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'VALFRETE'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 2
          end
          object dbPatrimonio: TDBEdit
            Left = 160
            Top = 79
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'PATRIMONIO'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 3
          end
          object dbLimCredito: TDBEdit
            Left = 8
            Top = 119
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'LIMITECREDITO'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 4
          end
        end
        object GroupBox2: TGroupBox
          Left = 16
          Top = 200
          Width = 313
          Height = 105
          Caption = '&3. Defaults Cont'#225'beis'
          TabOrder = 1
          object btCliente: TButton
            Left = 63
            Top = 24
            Width = 75
            Height = 25
            Caption = '&Cliente'
            TabOrder = 0
            OnClick = btClienteClick
          end
          object btFornecedor: TButton
            Left = 151
            Top = 24
            Width = 75
            Height = 25
            Caption = '&Fornecedor'
            TabOrder = 1
            OnClick = btFornecedorClick
          end
          object Button1: TButton
            Left = 101
            Top = 64
            Width = 85
            Height = 25
            Caption = 'C&onta Cont'#225'bil'
            TabOrder = 2
            OnClick = Button1Click
          end
        end
        object GroupBox3: TGroupBox
          Left = 344
          Top = 17
          Width = 353
          Height = 112
          Caption = '  &2. Datas'
          TabOrder = 2
          object Label35: TLabel
            Left = 8
            Top = 24
            Width = 89
            Height = 13
            Caption = '&1. Data de Cria'#231#227'o'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label36: TLabel
            Left = 160
            Top = 24
            Width = 137
            Height = 13
            Caption = '&2. Data do '#218'ltimo Movimento'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label37: TLabel
            Left = 8
            Top = 64
            Width = 98
            Height = 13
            Caption = '&3. Data de Altera'#231#227'o'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object Label38: TLabel
            Left = 160
            Top = 64
            Width = 132
            Height = 13
            Caption = '&4. Data de In'#237'cio Atividades'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = True
          end
          object dbDataCriacao: TDBEdit
            Left = 8
            Top = 39
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clSilver
            DataField = 'DATACRIACAO'
            DataSource = dmFCFO.dtsFCFO
            Enabled = False
            TabOrder = 0
          end
          object dbUltMovimento: TDBEdit
            Left = 160
            Top = 38
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clSilver
            DataField = 'DATAULTMOVIMENTO'
            DataSource = dmFCFO.dtsFCFO
            Enabled = False
            TabOrder = 1
          end
          object dbDataAlteracao: TDBEdit
            Left = 8
            Top = 79
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clSilver
            DataField = 'DATAULTALTERACAO'
            DataSource = dmFCFO.dtsFCFO
            Enabled = False
            TabOrder = 2
          end
          object dbInicioAtividades: TDBEdit
            Left = 160
            Top = 79
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'DTINICATIVIDADES'
            DataSource = dmFCFO.dtsFCFO
            TabOrder = 3
          end
        end
        object dbContribuinte: TDBCheckBox
          Left = 352
          Top = 192
          Width = 145
          Height = 17
          Caption = '&5. Contribuinte ICMS'
          DataField = 'CONTRIBUINTE'
          DataSource = dmFCFO.dtsFCFO
          TabOrder = 5
          ValueChecked = '1'
          ValueUnchecked = '0'
        end
        object dbSuframa: TDBEdit
          Left = 352
          Top = 232
          Width = 169
          Height = 21
          DataField = 'SUFRAMA'
          DataSource = dmFCFO.dtsFCFO
          TabOrder = 6
        end
        object GroupBox4: TGroupBox
          Left = 536
          Top = 192
          Width = 161
          Height = 113
          Caption = '&7. Ramo de Atividade'
          TabOrder = 7
          object cbComercio: TCheckBox
            Left = 8
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Com'#233'rcio'
            TabOrder = 0
            OnClick = cbComercioClick
          end
          object cbIndustria: TCheckBox
            Left = 8
            Top = 40
            Width = 97
            Height = 17
            Caption = 'Ind'#250'stria'
            TabOrder = 1
            OnClick = cbComercioClick
          end
          object cbServicos: TCheckBox
            Left = 8
            Top = 56
            Width = 97
            Height = 17
            Caption = 'Servi'#231'os'
            TabOrder = 2
            OnClick = cbComercioClick
          end
          object cbAssociacao: TCheckBox
            Left = 8
            Top = 72
            Width = 97
            Height = 17
            Caption = 'Associa'#231#227'o'
            TabOrder = 3
            OnClick = cbComercioClick
          end
          object cbProdutor: TCheckBox
            Left = 8
            Top = 88
            Width = 97
            Height = 17
            Caption = 'Produtor Rural'
            TabOrder = 4
            OnClick = cbComercioClick
          end
        end
        object dbe_CODRECEITA: TDBEdit
          Left = 352
          Top = 160
          Width = 75
          Height = 21
          Color = clWhite
          DataField = 'CODRECEITA'
          DataSource = dmFCFO.dtsFCFO
          TabOrder = 3
          OnExit = dbe_CODRECEITAExit
        end
        object dbeCodReceita_DESCRICAO: TDBEdit
          Left = 432
          Top = 160
          Width = 265
          Height = 21
          Hint = 'Observa'#231#227'o'
          Color = clWhite
          DataField = 'DESCRICAOCODRECEITA'
          DataSource = dmFCFO.dtsFCFO
          TabOrder = 4
          OnExit = dbe_CODRECEITAExit
        end
      end
      object tsDefault: TTabSheet
        Caption = 'Default'
        ImageIndex = 3
        object Label43: TLabel
          Left = 13
          Top = 5
          Width = 70
          Height = 13
          Caption = 'Representante'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object dbe_CODRPR: TDBEdit
          Left = 13
          Top = 20
          Width = 110
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'CODRPR'
          DataSource = dmFCFO.dtsFCFODEF
          TabOrder = 0
          OnExit = dbe_CODRPRExit
        end
        object dbeRepres_NOME: TDBEdit
          Left = 126
          Top = 20
          Width = 385
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NOMEREPRESENTANTE'
          DataSource = dmFCFO.dtsFCFODEF
          TabOrder = 1
          OnExit = dbe_CODRPRExit
        end
      end
      object tsCamposComplementares: TTabSheet
        Caption = 'Campos Complementares'
        ImageIndex = 4
        object Label41: TLabel
          Left = 8
          Top = 8
          Width = 83
          Height = 13
          Caption = '&1. Complementos'
        end
        object dbRevisaoCadatral: TDBMemo
          Left = 8
          Top = 32
          Width = 657
          Height = 89
          DataField = 'COMPLEMENTOS'
          DataSource = dmFCFO.dtsFCFOCompl
          TabOrder = 0
        end
      end
      object tsVinculaNatureza: TTabSheet
        Caption = 'Vincula Natureza'
        ImageIndex = 5
        object GroupBox5: TGroupBox
          Left = 0
          Top = 0
          Width = 724
          Height = 418
          Align = alClient
          Caption = 'Naturezas'
          TabOrder = 0
          object Panel5: TPanel
            Left = 2
            Top = 15
            Width = 720
            Height = 41
            Align = alTop
            BevelOuter = bvNone
            ParentColor = True
            TabOrder = 0
            object btInserirNatureza: TJvXPButton
              Left = 8
              Top = 9
              Width = 22
              Height = 22
              Hint = 'CRMi|Inserir Natureza'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 0
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
                8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
                314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
                0049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btInserirNaturezaClick
            end
            object btEditarNatureza: TJvXPButton
              Left = 34
              Top = 9
              Width = 22
              Height = 22
              Hint = 'CRMi|Editar Natureza'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 1
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
                000000200806000000737A7AF4000000206348524D00007A25000080830000F9
                FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
                7300000B0C00000B0C013F4022C8000001A0494441545847C5D2B16A5A511CC7
                F194746F87DEBAA8E8031807A7BC426E8B8383431C2C38483088AFD03181AC3E
                400D66CBAB94DBFB14DAA943B859FCE77BC2B920F2D35C359C0A1FBC7EE5F03B
                822766F65FC918928C21C918928C21C918928CC79A4C269FF0417DB749C66330
                1C21C1B4C825643CD4783CFE82DF306F8A9D9790F150A3D1E8122BD89A29B65E
                42C67D0D87C30863FF7C8D156CCD8FCD3339198B1A0C069F112181E1C6F72BAC
                7C9BE174F36C4EC6A2FAFD7E84047F7107C3EB2578BFC22F6C1D77642CA2D7EB
                4548B044136D9877ABCE2832BEA5DBED4648B0441317C860DE0376FEF29C8CBB
                743A9D087FB0441331329837C747755691719B76BBFD15299668224606F3E628
                3CEEC8A8C4715C428A05CEE05E19CC9B63AF7147C64DAD56AB84140B34102383
                7973EC3DEEC8B8AE5EAF9790628106BE218379F728F4875364CCD56AB553A478
                4203DFF10CF3EE71F0B82363AE5AAD9EC3F0841B3CFBCFCE0C478D3B32E62A95
                CA4F9830C3D1E38E8C3946D405DE6DDC91715DB95CFEE73D6280771B77640C49
                C690640C49C690640C49C690640CC74E5E00167D0673DB624922000000004945
                4E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btEditarNaturezaClick
            end
            object btExcluirNatureza: TJvXPButton
              Left = 60
              Top = 9
              Width = 22
              Height = 22
              Hint = 'CRMi|Excluir Natureza'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 2
              AutoGray = False
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
                67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
                01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
                A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
                40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
                BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
                A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
                1AB30000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btExcluirNaturezaClick
            end
            object Panel7: TPanel
              Left = 94
              Top = 5
              Width = 116
              Height = 28
              ParentColor = True
              TabOrder = 3
              object JvLabel1: TJvLabel
                Left = 1
                Top = 1
                Width = 13
                Height = 26
                Align = alLeft
                Caption = 'GRID'
                Font.Charset = ANSI_CHARSET
                Font.Color = clBlack
                Font.Height = -8
                Font.Name = 'Verdana'
                Font.Style = [fsBold, fsUnderline]
                ParentFont = False
                Transparent = True
                Angle = 90
                HotTrackFont.Charset = ANSI_CHARSET
                HotTrackFont.Color = clWindowText
                HotTrackFont.Height = -8
                HotTrackFont.Name = 'Verdana'
                HotTrackFont.Style = []
                ExplicitHeight = 24
              end
              object btnSalvarGridNatureza: TJvXPButton
                Tag = 1
                Left = 42
                Top = 3
                Width = 20
                Hint = 'CRMi|Salvar configura'#231#227'o atual do grid|0'
                CustomHint = dmPrincipal.BalloonHint1
                TabOrder = 0
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
                  206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
                  980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
                  014649444154384FD5D3BD4AC3500086E1DE41EC62965E80603B7414A786166D
                  9A16743093E0E4EC24E8A0A0223AB54108E2208837D082166909A1050B36C125
                  1EF24312A283823790F13327A06049A8E8E4F066FACEC321703200FE54FC999B
                  DFDF8C42188653A33BBA9F0420D494C40393D11DDDA702AAAAA6F623605AFFE0
                  06D34A051616AFB1BED1C1D1F1084D49434BD2D16CE93839D5A21E209D699065
                  3D1D585E5251A9DC41107A1045056B621F8D4617D5EA0D565695E8601F1C770B
                  9E5793019E1FA2546AC3F7DFE1796F204F1E8861C236091CCBC4FD700C96DD43
                  B178990E705C1BAEFB0A7676278E1804CFBE85C0A3C0080CB3857C5E4E066A11
                  502E7760DB2F5F8063D91160C3B50D0C9401B2D96D140AE7C940BD3E8EFE4137
                  BEFA2710042E7CC784491EA1F414303314B84804E2C7443B3CB84A2D97DB8D37
                  74FF0DF87DC87C009109E1A4CC0C074A0000000049454E44AE426082}
                Layout = blGlyphTop
                ParentShowHint = False
                ShowHint = True
                OnClick = btnSalvarGridNaturezaClick
              end
              object btnCarregarGridNatureza: TJvXPButton
                Tag = 1
                Left = 66
                Top = 3
                Width = 20
                Hint = 'CRMi|Carregar configura'#231#227'o salva do grid|0'
                CustomHint = dmPrincipal.BalloonHint1
                TabOrder = 1
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
                  206348524D0000870F00008C0F0000FD520000814000007D790000E98B00003C
                  E5000019CC733C857700000A396943435050686F746F73686F70204943432070
                  726F66696C65000048C79D96775454D71687CFBD777AA1CD30025286DEBBC000
                  D27B935E456198196028030E3334B121A2021145449A224850C480D150245644
                  B1101454B007240828311845542C6F46D68BAEACBCF7F2F2FBE3AC6FEDB3F7B9
                  FBECBDCF5A170092A72F9797064B0190CA13F0833C9CE911915174EC0080011E
                  608029004C5646BA5FB07B0810C9CBCD859E2172025F0401F07A58BC0270D3D0
                  33804E07FF9FA459E97C81E89800119BB339192C11178838254B902EB6CF8A98
                  1A972C66182566BE284111CB893961910D3EFB2CB2A398D9A93CB688C539A7B3
                  53D962EE15F1B64C2147C488AF880B33B99C2C11DF12B1468A30952BE237E2D8
                  540E33030014496C1770588922361131891F12E422E2E500E048095F71DC572C
                  E0640BC49772494BCFE173131205741D962EDDD4DA9A41F7E464A5700402C300
                  262B99C967D35DD252D399BC1C0016EFFC5932E2DAD24545B634B5B6B4343433
                  32FDAA50FF75F36F4ADCDB457A19F8B96710ADFF8BEDAFFCD21A0060CC896AB3
                  F38B2DAE0A80CE2D00C8DDFB62D3380080A4A86F1DD7BFBA0F4D3C2F890241BA
                  8DB1715656961197C3321217F40FFD4F87BFA1AFBE67243EEE8FF2D05D39F14C
                  618A802EAE1B2B2D254DC8A767A433591CBAE19F87F81F07FE751E06419C780E
                  9FC313458489A68CCB4B10B59BC7E60AB8693C3A97F79F9AF80FC3FEA4C5B916
                  89D2F81150638C80D4752A407EED07280A1120D1FBC55DFFA36FBEF830207E79
                  E12A938B73FFEF37FD67C1A5E225839BF039CE252884CE12F23317F7C4CF12A0
                  010148022A9007CA401DE800436006AC802D70046EC01BF88310100956031648
                  04A9800FB2401ED8040A4131D809F6806A50071A41336805C741273805CE834B
                  E01AB8016E83FB60144C80676016BC060B10046121324481E421154813D287CC
                  2006640FB941BE50101409C54209100F124279D066A8182A83AAA17AA819FA1E
                  3A099D87AE4083D05D680C9A867E87DEC1084C82A9B012AC051BC30CD809F681
                  43E0557002BC06CE850BE01D7025DC001F853BE0F3F035F8363C0A3F83E71080
                  10111AA28A18220CC405F147A29078848FAC478A900AA4016945BA913EE42632
                  8ACC206F51181405454719A26C519EA850140BB506B51E5582AA461D4675A07A
                  51375163A859D4473419AD88D647DBA0BDD011E8047416BA105D816E42B7A32F
                  A26FA327D0AF31180C0DA38DB1C2786222314998B59812CC3E4C1BE61C661033
                  8E99C362B1F2587DAC1DD61FCBC40AB085D82AEC51EC59EC107602FB0647C4A9
                  E0CC70EEB8281C0F978FABC01DC19DC10DE126710B7829BC26DE06EF8F67E373
                  F0A5F8467C37FE3A7E02BF4090266813EC08218424C2264225A1957091F080F0
                  924824AA11AD8981442E7123B192788C789938467C4B9221E9915C48D1242169
                  07E910E91CE92EE925994CD6223B92A3C802F20E7233F902F911F98D0445C248
                  C24B822DB141A246A2436248E2B9245E5253D24972B564AE6485E409C9EB9233
                  5278292D291729A6D47AA91AA99352235273D2146953697FE954E912E923D257
                  A4A764B0325A326E326C99029983321764C62908459DE242615136531A291729
                  13540C559BEA454DA21653BFA30E506765656497C986C966CBD6C89E961DA521
                  342D9A172D85564A3B4E1BA6BD5BA2B4C4690967C9F625AD4B8696CCCB2D9573
                  94E3C815C9B5C9DD967B274F9777934F96DF25DF29FF5001A5A0A710A890A5B0
                  5FE1A2C2CC52EA52DBA5ACA5454B8F2FBDA7082BEA290629AE553CA8D8AF38A7
                  A4ACE4A194AE54A57441694699A6ECA89CA45CAE7C46795A85A262AFC2552957
                  39ABF2942E4B77A2A7D02BE9BDF4595545554F55A16ABDEA80EA829AB65AA85A
                  BE5A9BDA4375823A433D5EBD5CBD477D564345C34F234FA345E39E265E93A199
                  A8B957B34F735E4B5B2B5C6BAB56A7D694B69CB69776AE768BF6031DB28E83CE
                  1A9D069D5BBA185D866EB2EE3EDD1B7AB09E855EA25E8DDE757D58DF529FABBF
                  4F7FD0006D606DC0336830183124193A19661AB6188E19D18C7C8DF28D3A8D9E
                  1B6B184719EF32EE33FE6862619262D26872DF54C6D4DB34DFB4DBF477333D33
                  96598DD92D73B2B9BBF906F32EF317CBF4977196ED5F76C78262E167B1D5A2C7
                  E283A59525DFB2D572DA4AC32AD6AAD66A84416504304A1897ADD1D6CED61BAC
                  4F59BFB5B1B411D81CB7F9CDD6D036D9F688EDD472EDE59CE58DCBC7EDD4EC98
                  76F576A3F674FB58FB03F6A30EAA0E4C870687C78EEA8E6CC726C749275DA724
                  A7A34ECF9D4D9CF9CEEDCEF32E362EEB5CCEB922AE1EAE45AE036E326EA16ED5
                  6E8FDCD5DC13DC5BDC673D2C3CD67A9CF3447BFA78EEF21CF152F26279357BCD
                  7A5B79AFF3EEF521F904FB54FB3CF6D5F3E5FB76FBC17EDE7EBBFD1EACD05CC1
                  5BD1E90FFCBDFC77FB3F0CD00E5813F06320263020B026F0499069505E505F30
                  253826F848F0EB10E790D290FBA13AA1C2D09E30C9B0E8B0E6B0F970D7F0B2F0
                  D108E3887511D7221522B9915D51D8A8B0A8A6A8B9956E2BF7AC9C88B6882E8C
                  1E5EA5BD2A7BD595D50AAB53569F8E918C61C69C8845C786C71E897DCFF46736
                  30E7E2BCE26AE366592EACBDAC676C4776397B9A63C729E34CC6DBC597C54F25
                  D825EC4E984E7448AC489CE1BA70ABB92F923C93EA92E693FD930F257F4A094F
                  694BC5A5C6A69EE4C9F09279BD69CA69D96983E9FAE985E9A36B6CD6EC5933CB
                  F7E137654019AB32BA0454D1CF54BF5047B8453896699F5993F9262B2CEB44B6
                  74362FBB3F472F677BCE64AE7BEEB76B516B596B7BF254F336E58DAD735A57BF
                  1E5A1FB7BE6783FA86820D131B3D361EDE44D894BCE9A77C93FCB2FC579BC337
                  771728156C2C18DFE2B1A5A550A2905F38B2D5766BDD36D436EEB681EDE6DBAB
                  B67F2C62175D2D3629AE287E5FC22AB9FA8DE93795DF7CDA11BF63A0D4B274FF
                  4ECC4EDECEE15D0EBB0E974997E5968DEFF6DBDD514E2F2F2A7FB52766CF958A
                  6515757B097B857B472B7D2BBBAA34AA7656BDAF4EACBE5DE35CD356AB58BBBD
                  767E1F7BDFD07EC7FDAD754A75C575EF0E700FDCA9F7A8EF68D06AA838883998
                  79F049635863DFB78C6F9B9B149A8A9B3E1CE21D1A3D1C74B8B7D9AAB9F988E2
                  91D216B845D8327D34FAE88DEF5CBFEB6A356CAD6FA3B5151F03C784C79E7E1F
                  FBFDF0719FE33D2718275A7FD0FCA1B69DD25ED40175E474CC7626768E764576
                  0D9EF43ED9D36DDBDDFEA3D18F874EA99EAA392D7BBAF40CE14CC1994F6773CF
                  CE9D4B3F37733EE1FC784F4CCFFD0B11176EF506F60E5CF4B978F992FBA50B7D
                  4E7D672FDB5D3E75C5E6CAC9AB8CAB9DD72CAF75F45BF4B7FF64F153FB80E540
                  C775ABEB5D37AC6F740F2E1F3C33E43074FEA6EBCD4BB7BC6E5DBBBDE2F6E070
                  E8F09D91E891D13BEC3B537753EEBEB897796FE1FEC607E807450FA51E563C52
                  7CD4F0B3EECF6DA396A3A7C75CC7FA1F073FBE3FCE1A7FF64BC62FEF270A9E90
                  9F544CAA4C364F994D9D9A769FBEF174E5D38967E9CF16660A7F95FEB5F6B9CE
                  F31F7E73FCAD7F366276E205FFC5A7DF4B5ECABF3CF46AD9AB9EB980B947AF53
                  5F2FCC17BD917F73F82DE36DDFBBF077930B59EFB1EF2B3FE87EE8FEE8F3F1C1
                  A7D44F9FFE050398F3FCBAC4E8D3000000097048597300000B0C00000B0C013F
                  4022C80000033849444154384F6D536D48935118BD6E4E0DB512BFF663EEB56C
                  B1C01146D2875156DB344932715196389A1194F6432BA9480822DB8CB2420C31
                  FBA153D264662962C9DCE88348D2B2306395335474EAC40D5D3A76BAEFCD3EA0
                  0E9C97E7E53ECF39CF7DEEBDC42FE5F1125B899FCA44FC92EBE5C29DB5864095
                  B137485DEF0848AE99142596F58728CE5444C87509E2B88324864B2752691AE3
                  6F01A27A28A40265E2BCE7AEE4AB36E4378C43FF641A97DA1C48BF69C38A435D
                  106C2CFF1E199753CD49F704FF1148E58B5B85FE7BDB9B934ABFA0F68D07AE05
                  3038DC5E8CCF7A59EC9CF7E184711442E50344ACCEB6C44AD4213F05D4AC7D43
                  52E9105E8FF85872EB870568EBA6905C360CC58541C88BDF23BFCECED6EA7A5C
                  105011319751C7C5A41242769B64E263AFE68DD49987F1AD0FB90D7350DE9A40
                  63AF1B959669846A7BE0976145C2B93E9653649A803041EFE324AA242250355F
                  DBA1FF8C05DAE9E301EA7C7F0E9A7B4EDCE876B1641EDA1A3B04FBAD203B3B70
                  A062107C9F2BB3BB10C5653612D19E9677A71AC759A2CE3805D5ED09EAE064FF
                  7F4351DCC704020E58E059F421B37208416B4EDA48405ACB64B9799A0D6C4BA9
                  1D9AAAB1A5927F21D6BD00D9DD89975F5C307439E11F7F61920895F7A70C4F1C
                  189D59C4DAE28FC8ADF9865B66070C1D13B8DC36869296119C6D1C4671931D9B
                  4ADEB22EAC9F6671BD9B17B838450449550359159F9983EC743F0AEA4758FC3F
                  64577E8228AB1BB3F35E64DF1D46E0DA82AF2460A3BE32EC48371B229FB0EFFA
                  0073FA1FF9353E874794D682704EF38884269C5F4F36572D16368DB20559610F
                  C8B676BAD70E1065E74FEEA2F1D63644E7BD80DBE3C5D5A74E0812CBC149D4A9
                  244C5148421545D502750B9AFADCF0D233E29D96D156899A165306669AA1BCF2
                  1E2E5ADC65F34094DE4E8F30AB9D8B4921247CDD711225CF0B5EBE2EDFE29F62
                  C2B9870E78A8889B7E9ED1615907673133E7057FA14B3BA711488BC3E2B4FDB1
                  125534BBCA91F2A3943A225E7328247A95A6D67F83DE1779C40CCD1D3B3BAA6B
                  E6191CA603131FB54248DBA6CE8F7E152F09E818A36539EC99D2EBB93D529AD9
                  10243B39288ABFE810294A26E9B46D746026BAE7344E92F2FB294BA569E40748
                  445ACE93F4C1220000000049454E44AE426082}
                Layout = blGlyphTop
                ParentShowHint = False
                ShowHint = True
                OnClick = btnCarregarGridNaturezaClick
              end
              object btnGridPadraoNatureza: TJvXPButton
                Tag = 1
                Left = 90
                Top = 3
                Width = 20
                Hint = 'CRMi|Carregar configura'#231#227'o padr'#227'o do grid|0'
                CustomHint = dmPrincipal.BalloonHint1
                TabOrder = 2
                Glyph.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                  0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
                  206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
                  980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
                  023C49444154384F6D93E14B1A611CC7FD13FC13F6B61791BD880A842446311A
                  380846395F88364BD791EC86A5E1A64E0A9CB06A5039186DAC318C8D2C74494C
                  84231848DC21DBD81CB281C2608A182A080A7EF73CA79E5EF5851FC7DDF37C3E
                  BFDF03F72800287A3334A457AAD5F3879393CE045D23EF20552275A3BD459E5E
                  410B360B4EC717783CBF118F032BCBFFC0305FA944D3DE26CF25C19E6BF50C81
                  404E12783DC0C2BC00B57A894EE16E6FEDA623A0B0DD1EC5EE6E5E126C6EFE05
                  CB66313B13C5F0B0098383D374128194528468DAE7DC73B962D8DFBF900996ED
                  3F61349C6264C444402DB45A23FAFBA7A8E40F299524D0E9FC08876B5704566B
                  02A3A32D98E7BFA1D96CC2EBDD405FDF4D2AA147D2888281016D8961DEC904AE
                  D5EF049E93C18D4603E57299343B814A758BACE9200A9EFAD630363683890916
                  7EFF0FACAFFFC2F8387B05AE542AC8E7F3C866B3482438C2DC162441A9740187
                  E39968D56816C5313B702E57C0CB5731385CAFC19DF148A7D348A552B8A7D777
                  27E8241C3E85CFB7459E31A93385A7EEB8C53A8E70229C4C26AF17F486C2D56A
                  153BC1A824F870F85984398E930B789E6F51EDD0EE142E140A78B17D2409DE87
                  3E89709CFC659280E689DB83F3F3AE84762F168BE4FC396C6C7D94046FDE1EE1
                  2416433018940B68A8E438121105F57A5D8433990C02CF0FA09D7E8CBBB32B60
                  1F3971DF6C168CA63983C16854CA043454120A1DA056AB411004327208F4DB22
                  C30816EB03DB82C522BF9597053414E894ED216B5BB2D9AEBFCA0A85E23FF3A9
                  43CDCF71BE430000000049454E44AE426082}
                Layout = blGlyphTop
                ParentShowHint = False
                ShowHint = True
                OnClick = btnGridPadraoNaturezaClick
              end
              object btnColunasNatureza: TJvXPButton
                Tag = 1
                Left = 18
                Top = 3
                Width = 20
                Hint = 'CRMi|Configurar Colunas|0'
                CustomHint = dmPrincipal.BalloonHint1
                TabOrder = 3
                Glyph.Data = {
                  07544269746D617036050000424D360500000000000036040000280000001000
                  0000100000000100080000000000000100000000000000000000000100000001
                  0000000000000101010002020200030303000404040005050500060606000707
                  070008080800090909000A0A0A000B0B0B000C0C0C000D0D0D000E0E0E000F0F
                  0F00101010001111110012121200131313001414140015151500161616001717
                  17001E181600251916002C1A1500371B1300411C110045200F0048230C004826
                  0A0048280900472B0700462D0600442E05003E32040037350300323702002D3A
                  0200283B0100233E01001E3F01001B4906001A500A001A560D0017580E001758
                  0E0017580E0019560D0017500900144A05001942010020400100313B00003D37
                  000052300000622A00006F270000772500007D23000081210000832400008626
                  00008B290000932F00009C350000A73C0000AC3F0000B0420000AF410000AF41
                  0000AF410000AF410000AF410000AF410000B0420000B1430000B3440000B646
                  0000B8480000BA490000BB4A0000BC4B0000BC4B0000BC4B0000BC4B0000BC4B
                  0000BC4B0000BC4A0100BB4A0200BB490300BA470500B9460700B9430C00B841
                  1100B73F1600B63C1D00B43A2600B2373100AF353E00AB364A00A63857009F3E
                  600097456A008E4F6D00845A700078636D006C6C6C006D6D6D006E6E6E006F6F
                  6F00707070007171710072727200737373007474740075757500767676007777
                  770078787800797979007A7A7A007B7B7B007C7C7C007D7D7D007E7E7E007F7F
                  7F00808080008181810082828200838383008484840085858500868686008787
                  870088888800898989008A8A8A008B8B8B008C8C8C008D8D8D008E8E8E008F8F
                  8F00909090009191910092929200939393009494940095959500969696009797
                  970098989800999999009A9A9A009B9B9B009C9C9C009D9D9D009E9E9E009F9F
                  9F00A0A0A000A1A1A100A2A2A200A3A3A300A4A4A400A5A5A500A6A6A600A7A7
                  A700A8A8A800A9A9A900AAAAAA00ABABAB00ACACAC00ADADAD00AEAEAE00AFAF
                  AF00B0B0B000B1B1B100B6A6B600C781C700E440E400F31CF300FB09FB00FD02
                  FD00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                  FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                  FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                  FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                  FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00FE00
                  FE00FE0FFE00FE1DFD00FE2BFC00FE37FC00FE4DFA00FE72F800FE97F600FEB2
                  F400FEC8F300FED6F200FEE1F200FEEBF200FEF2F300FEF6F300FEF9F500FEF9
                  F400FEF9F400FEF9F300FEF8F200FEF7EF00FEF5EB00FEF2E500FEEFDF00FEED
                  D800FEEBD600FEEAD300FEE9D200FEE8D000FEE7CD00FEE6CC00FEE6CA00FEE4
                  C700CBCBCBCBCB3DFFFFFF3DCBCBCBCBCBCBCBCBCBCBCB3DFFFEFA3DCBCBCBCB
                  CBCBCBCBCBCBCB3DF9F7F63DCBCBCBCBCBCBCBCBCBCBCB3DF6F5F43DCBCBCBCB
                  CBCBCBCBCBCBCB3DF3F1EE3DCBCBCBCBCBCBCBCBCBCBCB5757575757CBCBCBCB
                  CBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCB3333333333CBCBCBCB
                  CBCBCBCBCBCBCBCB336C33CBCBCBCBCBCBCB5757575757CBCB33CBCB57575757
                  57CB57FFFFFF3DCBCBCBCBCB3DFFFFFF57CB57FFFEFA3DCBCBCBCBCB3DFFFEFA
                  57CB57F9F7F63DCBCBCBCBCB3DF9F7F657CB57F6F5F43DCBCBCBCBCB3DF6F5F4
                  57CB57F3F1EE3DCBCBCBCBCB3DF3F1EE57CB57EEEEEE3DCBCBCBCBCB3DEEEEEE
                  57CB}
                Layout = blGlyphTop
                ParentShowHint = False
                ShowHint = True
                OnClick = btnColunasNaturezaClick
              end
            end
          end
          object Panel6: TPanel
            Left = 2
            Top = 56
            Width = 720
            Height = 360
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object cxGrid1: TcxGrid
              Left = 0
              Top = 0
              Width = 720
              Height = 360
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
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
                DataController.DataSource = dmFCFO.dtsFCFOVinculo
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
                object cxGrid1DBTableView1NSEQ: TcxGridDBColumn
                  DataBinding.FieldName = 'NSEQ'
                  Width = 40
                end
                object cxGrid1DBTableView1CODNAT: TcxGridDBColumn
                  DataBinding.FieldName = 'CODNAT'
                  Width = 79
                end
                object cxGrid1DBTableView1NOMENAT: TcxGridDBColumn
                  DataBinding.FieldName = 'NOMENAT'
                  Width = 545
                end
              end
              object cxGrid1Level1: TcxGridLevel
                GridView = cxGrid1DBTableView1
              end
            end
          end
        end
      end
    end
  end
  object cxDBRadioGroup1: TcxDBRadioGroup
    Left = 532
    Top = 396
    Caption = 'Atividade'
    DataBinding.DataField = 'ATIVIDADE'
    DataBinding.DataSource = dmFCFO.dtsFCFO
    ParentBackground = False
    Properties.Columns = 2
    Properties.Items = <
      item
        Caption = 'ATIVO'
        Value = 'ATIVO'
      end
      item
        Caption = 'INATIVO'
        Value = 'INATIVO'
      end>
    Properties.ReadOnly = True
    Style.TransparentBorder = True
    TabOrder = 3
    Height = 41
    Width = 157
  end
end

inherited frmCadProspect: TfrmCadProspect
  Caption = 'CRM - Cadastro de Prospect'
  ClientHeight = 481
  ClientWidth = 756
  OnActivate = FormActivate
  ExplicitWidth = 762
  ExplicitHeight = 510
  PixelsPerInch = 96
  TextHeight = 13
  object Label29: TLabel [0]
    Left = 142
    Top = 328
    Width = 42
    Height = 13
    Caption = 'Telefone'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  inherited StatusBar1: TStatusBar
    Top = 462
    Width = 756
    ExplicitTop = 462
    ExplicitWidth = 756
  end
  inherited pnlBotoes: TPanel
    Height = 462
    ExplicitHeight = 462
    inherited PageControl1: TPageControl
      Height = 433
      ExplicitHeight = 433
      inherited tbs1: TTabSheet
        ExplicitHeight = 405
        inherited Panel1: TPanel
          Height = 405
          ExplicitHeight = 405
          inherited btSair: TJvXPButton
            Hint = 'CRMi|SAIR|0'
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitHeight = 405
        inherited Panel2: TPanel
          Height = 405
          ExplicitHeight = 405
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 433
      ExplicitTop = 433
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 640
    Height = 462
    ExplicitWidth = 640
    ExplicitHeight = 462
    object PCIdent: TPageControl
      Left = 0
      Top = 0
      Width = 640
      Height = 462
      ActivePage = Identificação
      Align = alClient
      TabOrder = 0
      object Identificação: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object PcDadosIdent: TPageControl
          Left = 0
          Top = 0
          Width = 632
          Height = 434
          ActivePage = TabDados
          Align = alClient
          TabOrder = 0
          TabPosition = tpBottom
          object TabDados: TTabSheet
            Caption = 'Dados'
            object GroupBox1: TGroupBox
              Left = 0
              Top = 0
              Width = 624
              Height = 408
              Align = alClient
              Caption = 'Dados'
              TabOrder = 0
              object Label6: TLabel
                Left = 9
                Top = 19
                Width = 11
                Height = 13
                Caption = 'ID'
              end
              object DbEdtId: TDBEdit
                Left = 9
                Top = 33
                Width = 81
                Height = 21
                Color = clSilver
                DataField = 'IDPROSPECT'
                DataSource = dmProspect.DsProspect
                ReadOnly = True
                TabOrder = 0
              end
              object DBCbAtivo: TDBCheckBox
                Left = 418
                Top = 35
                Width = 65
                Height = 17
                Caption = 'Ativo'
                DataField = 'ATIVO'
                DataSource = dmProspect.DsProspect
                TabOrder = 1
                ValueChecked = '1'
                ValueUnchecked = '0'
                OnClick = DBCbAtivoClick
              end
              object GroupBox2: TGroupBox
                Left = 9
                Top = 77
                Width = 609
                Height = 72
                Caption = 'Cliente'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
                object Label3: TLabel
                  Left = 9
                  Top = 19
                  Width = 33
                  Height = 13
                  Caption = 'C'#243'digo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label4: TLabel
                  Left = 87
                  Top = 18
                  Width = 27
                  Height = 13
                  Caption = 'Nome'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label5: TLabel
                  Left = 333
                  Top = 18
                  Width = 48
                  Height = 13
                  Caption = 'CNPJ/CPF'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label7: TLabel
                  Left = 459
                  Top = 19
                  Width = 87
                  Height = 13
                  Caption = 'Inscri'#231#227'o Estadual'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object DBEdit1: TDBEdit
                  Left = 333
                  Top = 34
                  Width = 121
                  Height = 21
                  DataField = 'CPFCNPJ'
                  DataSource = dmProspect.DsProspect
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                end
                object DBEdit2: TDBEdit
                  Left = 459
                  Top = 34
                  Width = 121
                  Height = 21
                  DataField = 'INSCRESTADUAL'
                  DataSource = dmProspect.DsProspect
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                end
                object DBLcbCodCli: TcxDBLookupComboBox
                  Left = 9
                  Top = 34
                  DataBinding.DataField = 'CODCFO'
                  DataBinding.DataSource = dmProspect.DsProspect
                  ParentFont = False
                  Properties.DropDownAutoSize = True
                  Properties.ImmediatePost = True
                  Properties.KeyFieldNames = 'CODCFO'
                  Properties.ListColumns = <
                    item
                      Caption = 'C'#243'digo'
                      FieldName = 'CODCFO'
                    end
                    item
                      Caption = 'Nome'
                      FieldName = 'NOME'
                    end>
                  Properties.ListSource = dmProspect.DSCliente
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 2
                  OnExit = DBLcbCodCliExit
                  Width = 71
                end
                object DBLcbNomeCli: TcxDBLookupComboBox
                  Left = 86
                  Top = 34
                  DataBinding.DataField = 'CODCFO'
                  DataBinding.DataSource = dmProspect.DsProspect
                  ParentFont = False
                  Properties.DropDownAutoSize = True
                  Properties.ImmediatePost = True
                  Properties.KeyFieldNames = 'CODCFO'
                  Properties.ListColumns = <
                    item
                      Caption = 'C'#243'digo'
                      FieldName = 'CODCFO'
                    end
                    item
                      Caption = 'Nome'
                      FieldName = 'NOME'
                    end>
                  Properties.ListFieldIndex = 1
                  Properties.ListSource = dmProspect.DSCliente
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 3
                  OnExit = DBLcbCodCliExit
                  Width = 213
                end
                object btnAnalisarCli: TJvXPButton
                  Left = 301
                  Top = 33
                  Width = 21
                  Hint = 'CRMi|Analisar Cliente|0'
                  CustomHint = dmPrincipal.BalloonHint1
                  TabOrder = 4
                  Glyph.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                    0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                    1974455874536F6674776172650041646F626520496D616765526561647971C9
                    653C0000027849444154384F9D905B48937118C6FFEBAA88F22682A4AE84BA69
                    176527C298A998D4848C0E2A5860E1A186CDA5B9CDE916694957411711446609
                    125A7808F2B04DDB983A75D3CD69229E3025CDD0649BCE367DFABF9F3A1C78E5
                    0B0FBCEFC7F7FB7D0F1FBBA1D526F264EC3089EC9A4693851D0EB1ECAA4A95BD
                    CA8FB81E20B67B0D315DABB8680D40D2F10F172C3E44999770DEE4C5B93637CE
                    181771DAF017A7F40B20865826CDCFBFEF5F5B130465F31004A5730194FCF60B
                    02EDF4128A7E7A04817A6211CAB10541400CB12C213757E60B04820DEED9BD28
                    75CEE169DF2C9ED87F41D7338DE2EE2968AC9350774C40D53E0EA5650CC410CB
                    E264B21C8FDF1F6CF0CCF9073E7E532C8383C1BDCDE108EE7A9B0D02C359169D
                    99295F5C59093620817578181D4343E81D1D85D9E582A9BF1FDDFC99B1B71706
                    BB5D1010432C8B4A4F57CCFB7C210DDCFCA65083CD9D1A6CEE2420865876362D
                    2D6F6E7979DB063D2323C106567E6F6D400CB1EC6472F2E319AF37A4C102BF29
                    ADB51AB89A0BF0C3FC02DFEB8AE0685261E05B261AAB1E8118629938294939ED
                    F10882FCAA9768A9CB4357930EA6FA62182BEF6075A612CBA36F30DE26C754EB
                    6DF8FAD3D1F8F6268821961D9148B4B3FC874CBADD30D7284200D79714F4353C
                    84B5261B0DAFA4687E2D85AD3A15367D19882196ED8D88C8DA27163FA7DC8A3F
                    D062AD55A3FDB312CDEF32E0A82FD8B6813235AC8BDE2796F1D9C3739027FC81
                    4454BD153095A760ABD0507E179D9FB25028DDA5DD60885D9FF030C6128EB19C
                    F7BA4B031F4B2E7756EAA2BF2A624515DB3550C4883E5C3F21DA20436737CF21
                    9E704AFC5156B82EBC22082BD4918672E57127FF903CF2307F613F63FF01B7DC
                    AFD8AC97D1730000000049454E44AE426082}
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnAnalisarCliClick
                end
              end
              object GroupBox3: TGroupBox
                Left = 9
                Top = 155
                Width = 609
                Height = 119
                Caption = 'Gerais'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 3
                object Label8: TLabel
                  Left = 10
                  Top = 19
                  Width = 27
                  Height = 13
                  Caption = 'Nome'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label9: TLabel
                  Left = 10
                  Top = 64
                  Width = 71
                  Height = 13
                  Caption = 'Nome Fantasia'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object DBEdtNome: TDBEdit
                  Left = 9
                  Top = 35
                  Width = 584
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'NOME'
                  DataSource = dmProspect.DsProspect
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                end
                object DBEdtNomeFantasia: TDBEdit
                  Left = 10
                  Top = 80
                  Width = 584
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'NOMEFANTASIA'
                  DataSource = dmProspect.DsProspect
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                end
              end
              object GroupBox4: TGroupBox
                Left = 9
                Top = 281
                Width = 609
                Height = 105
                Caption = 'Contato'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 4
                object Label10: TLabel
                  Left = 235
                  Top = 20
                  Width = 42
                  Height = 13
                  Caption = 'Telefone'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label11: TLabel
                  Left = 144
                  Top = 63
                  Width = 24
                  Height = 13
                  Caption = 'Email'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label12: TLabel
                  Left = 9
                  Top = 63
                  Width = 18
                  Height = 13
                  Caption = 'Fax'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label30: TLabel
                  Left = 10
                  Top = 19
                  Width = 27
                  Height = 13
                  Caption = 'Nome'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object DBEdit5: TDBEdit
                  Left = 235
                  Top = 39
                  Width = 121
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'FONE'
                  DataSource = dmProspect.DsProspect
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                end
                object DBEdit6: TDBEdit
                  Left = 9
                  Top = 79
                  Width = 121
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'FAX'
                  DataSource = dmProspect.DsProspect
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 2
                end
                object DBEdit7: TDBEdit
                  Left = 144
                  Top = 79
                  Width = 298
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'EMAIL'
                  DataSource = dmProspect.DsProspect
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 3
                end
                object DBEdit3: TDBEdit
                  Left = 9
                  Top = 36
                  Width = 208
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'NOMECONTATO'
                  DataSource = dmProspect.DsProspect
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                end
              end
              object DBRgTipo: TcxDBRadioGroup
                Left = 96
                Top = 19
                Caption = 'Tipo'
                DataBinding.DataField = 'TIPO'
                DataBinding.DataSource = dmProspect.DsProspect
                Properties.Columns = 2
                Properties.DefaultValue = 'P'
                Properties.Items = <
                  item
                    Caption = 'Prospect'
                    Value = 'P'
                  end
                  item
                    Caption = 'Cliente'
                    Value = 'C'
                  end>
                TabOrder = 5
                OnClick = DBRgTipoClick
                Height = 42
                Width = 140
              end
              object DBRGPessoa: TcxDBRadioGroup
                Left = 251
                Top = 19
                Caption = 'Pessoa'
                DataBinding.DataField = 'PESSOA'
                DataBinding.DataSource = dmProspect.DsProspect
                Properties.Columns = 2
                Properties.DefaultValue = 'F'
                Properties.ImmediatePost = True
                Properties.Items = <
                  item
                    Caption = 'F'#237'sica'
                    Value = 'F'
                  end
                  item
                    Caption = 'Jur'#237'dica'
                    Value = 'J'
                  end>
                Properties.OnEditValueChanged = DBRGPessoaPropertiesEditValueChanged
                TabOrder = 6
                Height = 42
                Width = 130
              end
            end
          end
          object TabEndereco: TTabSheet
            Caption = 'Endere'#231'o'
            ImageIndex = 1
            object GroupBox5: TGroupBox
              Left = 0
              Top = 0
              Width = 624
              Height = 165
              Align = alClient
              Caption = 'Endere'#231'os'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label13: TLabel
                Left = 8
                Top = 18
                Width = 19
                Height = 13
                Caption = 'Rua'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label14: TLabel
                Left = 264
                Top = 18
                Width = 12
                Height = 13
                Caption = 'N'#176
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label15: TLabel
                Left = 328
                Top = 18
                Width = 28
                Height = 13
                Caption = 'Bairro'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label16: TLabel
                Left = 8
                Top = 61
                Width = 65
                Height = 13
                Caption = 'Complemento'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label17: TLabel
                Left = 305
                Top = 61
                Width = 33
                Height = 13
                Caption = 'Cidade'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label18: TLabel
                Left = 245
                Top = 61
                Width = 13
                Height = 13
                Caption = 'UF'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label19: TLabel
                Left = 8
                Top = 105
                Width = 19
                Height = 13
                Caption = 'CEP'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object DBEdit8: TDBEdit
                Left = 8
                Top = 34
                Width = 249
                Height = 21
                CharCase = ecUpperCase
                DataField = 'RUA'
                DataSource = dmProspect.DsProspect
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
              end
              object DBEdit9: TDBEdit
                Left = 264
                Top = 34
                Width = 57
                Height = 21
                CharCase = ecUpperCase
                DataField = 'NUMERO'
                DataSource = dmProspect.DsProspect
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
              end
              object DBEdit10: TDBEdit
                Left = 328
                Top = 34
                Width = 169
                Height = 21
                CharCase = ecUpperCase
                DataField = 'BAIRRO'
                DataSource = dmProspect.DsProspect
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
              end
              object DBEdit11: TDBEdit
                Left = 8
                Top = 77
                Width = 227
                Height = 21
                CharCase = ecUpperCase
                DataField = 'COMPLEMENTO'
                DataSource = dmProspect.DsProspect
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 3
              end
              object DBEdit12: TDBEdit
                Left = 8
                Top = 121
                Width = 145
                Height = 21
                CharCase = ecUpperCase
                DataField = 'CEP'
                DataSource = dmProspect.DsProspect
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 5
              end
              object lcbEtd: TJvDBComboBox
                Left = 244
                Top = 77
                Width = 53
                Height = 21
                DataField = 'UF'
                DataSource = dmProspect.DsProspect
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'AC'
                  'AL'
                  'AP'
                  'AM'
                  'BA'
                  'CE'
                  'DF'
                  'GO'
                  'ES'
                  'MA'
                  'MT'
                  'MS'
                  'MG'
                  'PA'
                  'PB'
                  'PR'
                  'PE'
                  'PI'
                  'RJ'
                  'RN'
                  'RS'
                  'RO'
                  'RR'
                  'SP'
                  'SC'
                  'SE'
                  'TO')
                ParentFont = False
                ParentShowHint = False
                ShowHint = False
                TabOrder = 4
                Values.Strings = (
                  'AC'
                  'AL'
                  'AP'
                  'AM'
                  'BA'
                  'CE'
                  'DF'
                  'GO'
                  'ES'
                  'MA'
                  'MT'
                  'MS'
                  'MG'
                  'PA'
                  'PB'
                  'PR'
                  'PE'
                  'PI'
                  'RJ'
                  'RN'
                  'RS'
                  'RO'
                  'RR'
                  'SP'
                  'SC'
                  'SE'
                  'TO')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
                ListSettings.OutfilteredValueFont.Style = []
                OnChange = lcbEtdChange
              end
              object cxDBLookupComboBox3: TcxDBLookupComboBox
                Left = 306
                Top = 77
                DataBinding.DataField = 'CIDADE'
                DataBinding.DataSource = dmProspect.DsProspect
                ParentFont = False
                Properties.DropDownAutoSize = True
                Properties.KeyFieldNames = 'NOMEMUNICIPIO'
                Properties.ListColumns = <
                  item
                    Caption = 'Munic'#237'pio'
                    FieldName = 'NOMEMUNICIPIO'
                  end>
                Properties.ListSource = dmProspect.DSCidade
                Style.Font.Charset = ANSI_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 6
                Width = 213
              end
            end
            object Resultados: TGroupBox
              Left = 0
              Top = 165
              Width = 624
              Height = 243
              Align = alBottom
              Caption = 'Contatos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cxGrid1: TcxGrid
                Left = 2
                Top = 46
                Width = 620
                Height = 195
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxGrid1DBTableView1: TcxGridDBTableView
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
                  OnCellDblClick = cxGrid1DBTableView1CellDblClick
                  DataController.DataSource = dmProspect.DsContato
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
                  OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
                  OptionsView.Indicator = True
                  object cxGrid1DBTableView1NSEQ: TcxGridDBColumn
                    DataBinding.FieldName = 'NSEQ'
                  end
                  object cxGrid1DBTableView1NOME: TcxGridDBColumn
                    DataBinding.FieldName = 'NOME'
                  end
                  object cxGrid1DBTableView1FONE: TcxGridDBColumn
                    DataBinding.FieldName = 'FONE'
                  end
                  object cxGrid1DBTableView1FAX: TcxGridDBColumn
                    DataBinding.FieldName = 'FAX'
                  end
                  object cxGrid1DBTableView1EMAIL: TcxGridDBColumn
                    DataBinding.FieldName = 'EMAIL'
                  end
                  object cxGrid1DBTableView1RAMAL: TcxGridDBColumn
                    DataBinding.FieldName = 'RAMAL'
                  end
                  object cxGrid1DBTableView1FUNCAO: TcxGridDBColumn
                    DataBinding.FieldName = 'FUNCAO'
                  end
                  object cxGrid1DBTableView1RUA: TcxGridDBColumn
                    DataBinding.FieldName = 'RUA'
                  end
                  object cxGrid1DBTableView1NUMERO: TcxGridDBColumn
                    DataBinding.FieldName = 'NUMERO'
                  end
                  object cxGrid1DBTableView1BAIRRO: TcxGridDBColumn
                    DataBinding.FieldName = 'BAIRRO'
                  end
                  object cxGrid1DBTableView1COMPLEMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'COMPLEMENTO'
                  end
                  object cxGrid1DBTableView1CIDADE: TcxGridDBColumn
                    DataBinding.FieldName = 'CIDADE'
                  end
                  object cxGrid1DBTableView1UF: TcxGridDBColumn
                    DataBinding.FieldName = 'UF'
                  end
                  object cxGrid1DBTableView1CEP: TcxGridDBColumn
                    DataBinding.FieldName = 'CEP'
                  end
                  object cxGrid1DBTableView1OBS: TcxGridDBColumn
                    DataBinding.FieldName = 'OBS'
                  end
                end
                object cxGrid1Level1: TcxGridLevel
                  GridView = cxGrid1DBTableView1
                end
              end
              object Panel3: TPanel
                Left = 2
                Top = 15
                Width = 620
                Height = 31
                Align = alTop
                BevelOuter = bvNone
                TabOrder = 1
                object btnEditCont: TJvXPButton
                  Left = 40
                  Top = 2
                  Width = 32
                  Height = 26
                  Hint = 'CRMi|Editar Contato|0'
                  CustomHint = dmPrincipal.BalloonHint1
                  TabOrder = 0
                  Glyph.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                    000000180806000000E0773DF80000000467414D410000AFC837058AE9000000
                    1974455874536F6674776172650041646F626520496D616765526561647971C9
                    653C0000068249444154484BAD957B50936716C63F41A8B0AB5411DD2DB622B5
                    90A05551A65B5759AAB6507657ACAB22A282172E4E5D5C50818A145B77B5448A
                    D2A8C5A072B5142F102108248026805C12720372212109B710406575BA0A6524
                    CFBE89F9679DAEDBE9EC3373E6CD7CDFF7FE9EF39EF79C09F573048082798AAC
                    E6393F4E8CAF110A850E028180FAC075B6E5B53DEB505C88F80233E4F23A7F87
                    C21DA1D63D3F5B56386037F9E3C47B9ADEFE72995AABE4716BE85AAD968A59B6
                    8CCAC93AF749E1A707862F876DD3EFF45DFEF61EBF55B69DFF4316F0E4E4A465
                    751B1B7B94D267D00D15DF6DC1D90ABEB94326396C795FC6E6BC5556562EBD96
                    9383A47D7B1BBCDDE6CE5AFDCE621BE115329BCD16F0F4F1F1674143C641814C
                    2A792E958AA152ABA05029D1A3D53430D23366D7E4EC88AFAB3C878B1799CF93
                    8FA72408EED6539151FB6D949F9025AB274F1E5B0C168E8D8D9D55AB95635289
                    186A0235E87BA0D769A1EBD1C060D0FF708F7DE988F4C6B2CED1CE40E49FD9C4
                    89883A3C373EE1908DF4922C6033AC593B91ACC386874D3285A2CBAC522AD0DB
                    6B405F9F01BD061D31E821065AA8945D682D3BF2E451E75AB382E3377223E9CD
                    35659F7B52D55B6CC09765301828994C423D7EFCCF24AD56334EE056F0C0401F
                    7A48C616B0582C82923CD791DFCDBCEFA0E4AEC303F95A54A52F3EF3A987835D
                    49E2421BED27141D1D4DB23753C3C3C387FAFBFB30346484C9346435110ADB70
                    F76E3DEAEA6A2197CBA056C8D154128127DDFE90B283C69BD867B7B617855379
                    777436DA7FD1C3870F28A3D1B894AC468B815EAF434B4B335A9AEF933B5040DB
                    AD82ACA303AD5C16069A0330D8BA16E29A2C72CA017165E51DBAA5CCAF14AFA6
                    9ABAFE7DF1F4D191E1AB5D1D723408F8686A69815CABC77DFD10AE75F4E32B5E
                    3304A55BF02FAD3FD8B99B5125689CCC2B282A7CCF6F95C7E184781BE925E145
                    4B52A60763CE5C59CF229EACFB8B5BAD1DCFB39A9488E3EBB0816B8047A916CE
                    57A5D891958251993F943C7F7C989804DA51D654E8A9ABA213B9B777318B2B5F
                    675609A9CCF44C1BD9A63777A5CDFCFBF7BCCFE30BB8F7FE74BEA27FF959CEC4
                    BC4C2E9CCE37C2254F0A1FB6065BEA0D38C66B07A7643B1E75AC85E8F6DF507A
                    5F8CC02F2E6356F00178FF79EF4460643C3F8559B8A384DBEC925E50418964AA
                    17068E9F24BBFFFE184BF931A3045E694558FD4D25626F8B70B14D8B3ACD0014
                    7D8318191D8542D288D2EC0870AEEE419B80834A4E05181919884B4EC547FB8F
                    C275FD5E2CD99E38B13BEDDBFA2F736E8506FFF5D4AFB62591D3D86D3CEA3E27
                    F294CA37351791793C9488D4301887F070C4841193119DE43EC462311AEB6E22
                    E74C1498590C646666E2D2A56CD4F2B85093995077AB5154518BC083FFC0CADD
                    C71173FACA53BF5DC73606447F4951AF6D4A74F78865A89624B3B0F4643102BE
                    AD4652B5146522055AC512D493F66C6C6C407E2E0BB957B2515E5E0E9148084B
                    3B1B8D03E823AD6C9970834E0389BC039B93CF617EF0C12987F7776D9FB12682
                    A29C3627B97BC430543E89D9F03951041F4619965EE0E10F054D48E5AB502951
                    41D3A383A1B717DDFD83183099303A3A0C32EDC46010FD7DBDA4A5C9846BBBC1
                    6F1162435C3A16FF25616AEEFAFD61F33F8AA128E7A0D8858B62186A3A31A0A7
                    1580FED52DF87C530D9F9C062CFF4E82901A2DBE969990251F429C4087266D3F
                    4649F92CB36219C46E529EAEAE4EEB10320AD858B1270DEF1083F91F4685BD11
                    144BEE608EBBAFCBBAF0960551A7CD5EA9F9A09DBE09DAB92AD02FF1412F6883
                    CFF54EBC7B5B8377D9DD587EBD03CC2605A9BB9200E59090BB696F6FB746490D
                    1F7FFC8C095AF867F022066F0446872D083E606D2427CAD179B5BDD7EFB25DB6
                    2418DF3A9E6FF62606B4EC7BA0E5B582562C03FD9612F49B0AD0AF49105A2646
                    559B142202158A4410B4B683C5E123E4E41578479E80E7D62358101C3B35DB2F
                    2476E74BD3FD6B6AA66BD0F4F7438A671FCC7CE891C585B7C580948976A30B34
                    7212EFA2762CCDBD8FB09BAD38592D422ABB095B99A5A01FCC30BB6D3AF4D465
                    CD76BDD3920D350E0B7DD3ED66CD5F4D98F62FD0FFA939D46F3CB7396E8CBDE3
                    7AB2E4874585EDF0BEA1803731F02A12C393D5007746B9D9ED28EBE9CCF014BD
                    634038CF9EEE9F316D9E6738E5E0BC82EC772531DD4A7A85A691F8ED34AF55D1
                    33F69D68743B5FFB6CDE85FA672EA9F9861911A9B5F61F847E4D2D5EB9937276
                    F125DFCD25E160D9F44B644739CE789B5A11B08F5AB97E37F5FA3CCB3FBA1B89
                    5F0CFC3F8BA2FE0D22FF32A262F482D70000000049454E44AE426082}
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnEditContClick
                end
                object btnAddCont: TJvXPButton
                  Left = 2
                  Top = 2
                  Width = 32
                  Height = 26
                  Hint = 'CRMi|Adicionar Contatos|0'
                  CustomHint = dmPrincipal.BalloonHint1
                  TabOrder = 1
                  Glyph.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                    0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
                    1974455874536F6674776172650041646F626520496D616765526561647971C9
                    653C000001CD49444154384F8DD25B4F13411407F025F8C9FC083CFA4014038A
                    602012AE3624349642C584200F1AC100E152361468A140200D0F04129570512E
                    4554120A0814DADD33DBE5C5D9BFBB0B65B74B299CE49FB30F7B7E3399194152
                    B5BCF2FEADFD7A314AAE9128BD16B7A8C1BF41F583DFA9AE7F8D6AFB56A8A6E7
                    1B55777FA1AA4F8BF4EAC302BD688FD0A3A6D03E00C100F2DDC15D952E38E40B
                    0D46B747CE1252FFA1C4379D4A030FDAA6FE28B2AA61EC37C1BF2DE1F36A021D
                    8B7134CF9DC0153A4275E03023B2CA51D63643D7C0DBF02F13988FA530BBA760
                    628720AE4BE8FD9AC0C7853374CEC733924C7194FAC216E09BDC3501FD3B6792
                    290DE78A8684C2F1DC3B6103423FEF04D2C371A6E18C7194788216D01A8CE604
                    ECC3C7B28653E228768F5A40CBD8F6AD8073F848323AC7D3A68005784737B302
                    D9866309A37314358A3660E4C70DC039ECAC27AE610B6816D733806C2B1B5510
                    7868C6A8C2BA01556F97806778ED1AC8B5B21DB8AA4BE0CDD08A09DCB5B23316
                    30B8AC48B71CD87D80FC86AE2555D29FE7B9FEC2E2FA1D9FE8D7F4573FE98324
                    378174D906D32508FAB6F31EB74CC72A3A2254F53EC22ADB6759C5BB19F6D217
                    6665DE102BF58CB367EE0033FE76000200E13F417F62B86A6D96A90000000049
                    454E44AE426082}
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnAddContClick
                end
                object btdExcluiCont: TJvXPButton
                  Left = 78
                  Top = 2
                  Width = 32
                  Height = 26
                  Hint = 'CRMi|Excluir Contato|0'
                  CustomHint = dmPrincipal.BalloonHint1
                  TabOrder = 2
                  Glyph.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                    000000110806000000D4AF2CC40000000467414D410000B18E7CFB5193000000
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
                    4022C80000034349444154384F75926B48536118C74F50561F024B85AE946549
                    5149544441D20DAA0FDDA88408FA1244949561657D286A9B5BDACC72E5A69B33
                    6F339D6DD3CDD636DB229D6EBAD46DA633CDD28A6E9A9A79E942FF9EF7945141
                    077E9CF3BEEFF3FFBDB7C39D525770F6A6AE20623B914E78880102FF3044B031
                    15B18B086259169E5AE1EF44616533D24C1E088BAA90906347BCD282930A13E2
                    6E1AF8F7992C2B3F76DD58070DD5B20C651731C1A50C4B03C8F617FF0A58FBCF
                    7159B9870964FC0AACDEE750D9BC106B9D3897EBF8AFE02CAD2C916A94B64658
                    1A9FC1E86A59C99FC11595FE9BB2DC0D7D4D0BAC34405218DC4FA077B5425713
                    E0DFACCF4613195C01A8EED642AAD2B389385E7039A364409C638620CF0AD16D
                    07927555C8AEF04157DD0693AB032555AD909BEB91A47342A4B1439C6B0165BE
                    F00232731245711B75409A6BC6B53B0F71C3E8829A0425CE3694D574A0B8EA09
                    B2E89C64062752F2EFB130240AED2B96FD2990172709945A08B20C4856972159
                    A9C3658516526AA7104914A06D429A6D449AC60241A616627951E66F01151F4D
                    54DD191216D82033D522CFEE87C9DD8E070DCFD0F7AE1BED5DEF681B0114387C
                    18EAE9C17B6F039B208117D007639B5859D227D458E99EDD38AEB4F182FEF73D
                    18D46BE1DBB01C9EF86318EEEDC3C75B2AD44586C1353F648065470551920C6D
                    9F8804A9A535382237F38240FB2BD4AF98876EC945F8A39722B0650D6AE705E3
                    5376261A56460C548772EB4705A1C4B0A89009AA49709717E456F861DF1F83C6
                    E573D19F9A84F63D9B31A84C87373A0A9511A1792C3B2A607C156AEEE1AADE89
                    A3E9265E50E8788C91DE5E746E5D0DFFAA05E83F7782A72E62325A0FC63CFD2D
                    A0670C5DE56B617E39A4748DB1E9465ED01CE8444F811AAEE94178B36D2D1AA3
                    66A169D91CBCDDB10EBE25333EBBA78D2B65E1B144B04096DF2C2E28C7B55227
                    64656E5E607DF41C4D870FC0BF20049EF92130EDDD09E3BEDD70CF9EF4BD7EE6
                    847E67D81839134C2422E32EA458C48AE291349DE37B8EDD8BD2471DB0FA5EE0
                    7ED34B546E898695C269DAFB5F69A59F05B1A7DD6553B8BC5F596E3C3187D818
                    B97859DCA1F84BE6F329EAA7F4730D8D22BA59F8214122F7EF3F145F141EB130
                    966A3711E11CC78DFF01B600CD5CCD3AD0060000000049454E44AE426082}
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btdExcluiContClick
                end
              end
            end
          end
          object TabAdicionais: TTabSheet
            Caption = 'Adicionais'
            ImageIndex = 2
            object GBInativo: TGroupBox
              Left = 0
              Top = 146
              Width = 624
              Height = 262
              Align = alBottom
              Caption = 'Inativo - Motivo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label24: TLabel
                Left = 7
                Top = 56
                Width = 46
                Height = 13
                Caption = 'Descri'#231#227'o'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object DBMemo1: TDBMemo
                Left = 7
                Top = 72
                Width = 578
                Height = 179
                DataField = 'DESCMOTIVO'
                DataSource = dmProspect.DsProspect
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
              end
              object cxDBLookupComboBox7: TcxDBLookupComboBox
                Left = 8
                Top = 22
                DataBinding.DataField = 'IDMOTIVO'
                DataBinding.DataSource = dmProspect.DsProspect
                ParentFont = False
                Properties.KeyFieldNames = 'IDMOTIVO'
                Properties.ListColumns = <
                  item
                    FieldName = 'IDMOTIVO'
                  end
                  item
                    FieldName = 'DESCRICAO'
                  end>
                Properties.ListFieldIndex = 1
                Properties.ListSource = dmProspect.DSMotivoInt
                Style.Font.Charset = ANSI_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 1
                Width = 577
              end
            end
            object GroupBox6: TGroupBox
              Left = 0
              Top = 0
              Width = 624
              Height = 146
              Align = alClient
              Caption = 'Dados Adicionais'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object Label20: TLabel
                Left = 10
                Top = 22
                Width = 91
                Height = 13
                Caption = 'Origem de Contato'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label21: TLabel
                Left = 12
                Top = 70
                Width = 110
                Height = 13
                Caption = 'Consultor Respons'#225'vel'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label22: TLabel
                Left = 236
                Top = 70
                Width = 72
                Height = 13
                Caption = 'Representante'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label23: TLabel
                Left = 236
                Top = 22
                Width = 76
                Height = 13
                Caption = 'Tipo de Produto'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object DBEdit13: TDBEdit
                Left = 12
                Top = 85
                Width = 207
                Height = 21
                Color = clBtnFace
                DataField = 'CODUSUARIO'
                DataSource = dmProspect.DsProspect
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ReadOnly = True
                TabOrder = 0
              end
              object cxDBLookupComboBox4: TcxDBLookupComboBox
                Left = 10
                Top = 39
                DataBinding.DataField = 'IDORIGEMCONTATO'
                DataBinding.DataSource = dmProspect.DsProspect
                ParentFont = False
                Properties.DropDownAutoSize = True
                Properties.KeyFieldNames = 'IDORIGEMCONTATO'
                Properties.ListColumns = <
                  item
                    Caption = 'ID'
                    FieldName = 'IDORIGEMCONTATO'
                  end
                  item
                    Caption = 'Descri'#231#227'o'
                    FieldName = 'DESCRICAO'
                  end>
                Properties.ListFieldIndex = 1
                Properties.ListSource = dmProspect.DSOrigemContato
                Style.Font.Charset = ANSI_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 1
                Width = 213
              end
              object cxDBLookupComboBox5: TcxDBLookupComboBox
                Left = 236
                Top = 38
                DataBinding.DataField = 'IDTIPOPROD'
                DataBinding.DataSource = dmProspect.DsProspect
                ParentFont = False
                Properties.DropDownAutoSize = True
                Properties.KeyFieldNames = 'IDTIPOPROD'
                Properties.ListColumns = <
                  item
                    Caption = 'ID'
                    FieldName = 'IDTIPOPROD'
                  end
                  item
                    Caption = 'Descri'#231#227'o'
                    FieldName = 'DESCRICAO'
                  end>
                Properties.ListFieldIndex = 1
                Properties.ListSource = dmProspect.DSTipoProduto
                Style.Font.Charset = ANSI_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 2
                Width = 213
              end
              object cxDBLookupComboBox6: TcxDBLookupComboBox
                Left = 236
                Top = 85
                DataBinding.DataField = 'IDREPRESENTANTE'
                DataBinding.DataSource = dmProspect.DsProspect
                ParentFont = False
                Properties.DropDownAutoSize = True
                Properties.KeyFieldNames = 'IDREPRESENTANTE'
                Properties.ListColumns = <
                  item
                    Caption = 'ID'
                    FieldName = 'IDREPRESENTANTE'
                  end
                  item
                    Caption = 'Descri'#231#227'o'
                    FieldName = 'DESCRICAO'
                  end>
                Properties.ListFieldIndex = 1
                Properties.ListSource = dmProspect.DSRepresentante
                Style.Font.Charset = ANSI_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 3
                Width = 213
              end
            end
          end
          object TabHistoricos: TTabSheet
            Caption = 'Hist'#243'ricos'
            ImageIndex = 3
            object GroupBox7: TGroupBox
              Left = 0
              Top = 221
              Width = 624
              Height = 169
              Align = alTop
              Caption = 'Reagendamento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cxGrid2: TcxGrid
                Left = 2
                Top = 15
                Width = 620
                Height = 152
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxGridDBTableView1: TcxGridDBTableView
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
                  DataController.DataSource = dmProspect.dsReagenda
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
                  OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
                  OptionsView.Indicator = True
                  Styles.Background = dmPrincipal.cxGridFundo
                  Styles.ContentEven = dmPrincipal.cxGridLinhaImpar
                  Styles.ContentOdd = dmPrincipal.cxGridLinhaPar
                  Styles.Header = dmPrincipal.cxGridCabecalho
                  object cxGridDBTableView1IDREAGENDA: TcxGridDBColumn
                    DataBinding.FieldName = 'IDREAGENDA'
                  end
                  object cxGridDBTableView1DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'DESCRICAO'
                  end
                  object cxGridDBTableView1RESPONSAVEL: TcxGridDBColumn
                    DataBinding.FieldName = 'RESPONSAVEL'
                  end
                  object cxGridDBTableView1DATA: TcxGridDBColumn
                    DataBinding.FieldName = 'DATA'
                  end
                  object cxGridDBTableView1DATAORIGEM: TcxGridDBColumn
                    DataBinding.FieldName = 'DATAORIGEM'
                  end
                  object cxGridDBTableView1DATADESTINO: TcxGridDBColumn
                    DataBinding.FieldName = 'DATADESTINO'
                  end
                  object cxGridDBTableView1COMENTARIO: TcxGridDBColumn
                    DataBinding.FieldName = 'COMENTARIO'
                  end
                end
                object cxGridLevel1: TcxGridLevel
                  GridView = cxGridDBTableView1
                end
              end
            end
            object GroupBox8: TGroupBox
              Left = 0
              Top = 51
              Width = 624
              Height = 170
              Align = alTop
              Caption = 'Repasse'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cxGrid3: TcxGrid
                Left = 2
                Top = 15
                Width = 620
                Height = 153
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxGridDBTableView2: TcxGridDBTableView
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
                  DataController.DataSource = dmProspect.DsRepasse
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
                  OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
                  OptionsView.Indicator = True
                  Styles.Background = dmPrincipal.cxGridFundo
                  Styles.ContentEven = dmPrincipal.cxGridLinhaImpar
                  Styles.ContentOdd = dmPrincipal.cxGridLinhaPar
                  Styles.Header = dmPrincipal.cxGridCabecalho
                  object cxGridDBTableView2IDREPASSE: TcxGridDBColumn
                    DataBinding.FieldName = 'IDREPASSE'
                  end
                  object cxGridDBTableView2DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'DESCRICAO'
                  end
                  object cxGridDBTableView2RESPONSAVEL: TcxGridDBColumn
                    DataBinding.FieldName = 'RESPONSAVEL'
                  end
                  object cxGridDBTableView2DATA: TcxGridDBColumn
                    DataBinding.FieldName = 'DATA'
                  end
                  object cxGridDBTableView2ORIGEM: TcxGridDBColumn
                    DataBinding.FieldName = 'ORIGEM'
                  end
                  object cxGridDBTableView2DESTINO: TcxGridDBColumn
                    DataBinding.FieldName = 'DESTINO'
                  end
                  object cxGridDBTableView2COMENTARIO: TcxGridDBColumn
                    DataBinding.FieldName = 'COMENTARIO'
                  end
                end
                object cxGridLevel2: TcxGridLevel
                  GridView = cxGridDBTableView2
                end
              end
            end
            object Panel6: TPanel
              Left = 0
              Top = 0
              Width = 624
              Height = 51
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              object Label25: TLabel
                Left = 4
                Top = 8
                Width = 77
                Height = 13
                Caption = 'Data de Cria'#231#227'o'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = False
                Transparent = True
              end
              object Label26: TLabel
                Left = 119
                Top = 8
                Width = 90
                Height = 13
                Caption = 'Usu'#225'rio de Cria'#231#227'o'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = False
                Transparent = True
              end
              object Label27: TLabel
                Left = 283
                Top = 8
                Width = 87
                Height = 13
                Caption = 'Data de Altera'#231#227'o'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = False
                Transparent = True
              end
              object Label28: TLabel
                Left = 399
                Top = 8
                Width = 100
                Height = 13
                Caption = 'Usu'#225'rio de Altera'#231#227'o'
                Font.Charset = ANSI_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = False
                Transparent = True
              end
              object dbDataCriacao: TDBEdit
                Left = 3
                Top = 23
                Width = 106
                Height = 21
                Color = clBtnFace
                DataField = 'DATACRIACAO'
                DataSource = dmProspect.DsProspect
                Enabled = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clGray
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
              end
              object dbUsuarioCriacao: TDBEdit
                Left = 119
                Top = 23
                Width = 158
                Height = 21
                Color = clBtnFace
                DataField = 'USUARIOCRIACAO'
                DataSource = dmProspect.DsProspect
                Enabled = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clGray
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
              end
              object dbDataAlteracao: TDBEdit
                Left = 283
                Top = 23
                Width = 106
                Height = 21
                Color = clBtnFace
                DataField = 'DATAALTERACAO'
                DataSource = dmProspect.DsProspect
                Enabled = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clGray
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
              end
              object dbUsuarioAlteracao: TDBEdit
                Left = 399
                Top = 23
                Width = 158
                Height = 21
                Color = clBtnFace
                DataField = 'USUARIOALTERACAO'
                DataSource = dmProspect.DsProspect
                Enabled = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clGray
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 3
              end
            end
          end
        end
      end
      object TabAtendimento: TTabSheet
        Caption = 'Atendimento'
        ImageIndex = 1
        object gbatendimento: TGroupBox
          Left = 0
          Top = 0
          Width = 632
          Height = 434
          Align = alClient
          Caption = 'Atendimento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object cxGrid4: TcxGrid
            Left = 2
            Top = 46
            Width = 628
            Height = 386
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxGridDBTableView3: TcxGridDBTableView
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
              OnCellDblClick = cxGridDBTableView3CellDblClick
              DataController.DataSource = dmProspect.DSAtendimento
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
              OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
              OptionsView.Indicator = True
              object cxGridDBTableView3IDATENDIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'IDATENDIMENTO'
              end
              object cxGridDBTableView3DATAAGENDAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'DATAAGENDAMENTO'
              end
              object cxGridDBTableView3OPERADOR: TcxGridDBColumn
                DataBinding.FieldName = 'OPERADOR'
              end
              object cxGridDBTableView3TIPOACAO: TcxGridDBColumn
                DataBinding.FieldName = 'TIPOACAO'
              end
              object cxGridDBTableView3DATAHORAINI: TcxGridDBColumn
                DataBinding.FieldName = 'DATAHORAINI'
              end
              object cxGridDBTableView3DATAHORAFIN: TcxGridDBColumn
                DataBinding.FieldName = 'DATAHORAFIN'
              end
              object cxGridDBTableView3RESULTCLI: TcxGridDBColumn
                DataBinding.FieldName = 'RESULTCLI'
                Width = 155
              end
              object cxGridDBTableView3MOTIVO: TcxGridDBColumn
                DataBinding.FieldName = 'MOTIVO'
                Width = 81
              end
              object cxGridDBTableView3SCRIPTTM: TcxGridDBColumn
                DataBinding.FieldName = 'SCRIPTTM'
                Width = 88
              end
              object cxGridDBTableView3SITUACAO: TcxGridDBColumn
                DataBinding.FieldName = 'SITUACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = dmProspect.imgList
                Properties.Items = <
                  item
                    Description = 'AGENDADO'
                    ImageIndex = 3
                    Value = 'G'
                  end
                  item
                    Description = 'EM ANDAMENTO'
                    ImageIndex = 4
                    Value = 'A'
                  end
                  item
                    Description = 'FINALIZADO'
                    ImageIndex = 5
                    Value = 'F'
                  end>
                Width = 137
              end
            end
            object cxGridLevel3: TcxGridLevel
              GridView = cxGridDBTableView3
            end
          end
          object Panel4: TPanel
            Left = 2
            Top = 15
            Width = 628
            Height = 31
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 1
            object btnEditAtend: TJvXPButton
              Left = 37
              Top = 2
              Width = 32
              Height = 26
              Hint = 'CRMi|Editar Atendimento|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 0
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                000000180806000000E0773DF80000000467414D410000AFC837058AE9000000
                1974455874536F6674776172650041646F626520496D616765526561647971C9
                653C0000068249444154484BAD957B50936716C63F41A8B0AB5411DD2DB622B5
                90A05551A65B5759AAB6507657ACAB22A282172E4E5D5C50818A145B77B5448A
                D2A8C5A072B5142F102108248026805C12720372212109B710406575BA0A6524
                CFBE89F9679DAEDBE9EC3373E6CD7CDFF7FE9EF39EF79C09F573048082798AAC
                E6393F4E8CAF110A850E028180FAC075B6E5B53DEB505C88F80233E4F23A7F87
                C21DA1D63D3F5B56386037F9E3C47B9ADEFE72995AABE4716BE85AAD968A59B6
                8CCAC93AF749E1A707862F876DD3EFF45DFEF61EBF55B69DFF4316F0E4E4A465
                751B1B7B94D267D00D15DF6DC1D90ABEB94326396C795FC6E6BC5556562EBD96
                9383A47D7B1BBCDDE6CE5AFDCE621BE115329BCD16F0F4F1F1674143C641814C
                2A792E958AA152ABA05029D1A3D53430D23366D7E4EC88AFAB3C878B1799CF93
                8FA72408EED6539151FB6D949F9025AB274F1E5B0C168E8D8D9D55AB95635289
                186A0235E87BA0D769A1EBD1C060D0FF708F7DE988F4C6B2CED1CE40E49FD9C4
                89883A3C373EE1908DF4922C6033AC593B91ACC386874D3285A2CBAC522AD0DB
                6B405F9F01BD061D31E821065AA8945D682D3BF2E451E75AB382E3377223E9CD
                35659F7B52D55B6CC09765301828994C423D7EFCCF24AD56334EE056F0C0401F
                7A48C616B0582C82923CD791DFCDBCEFA0E4AEC303F95A54A52F3EF3A987835D
                49E2421BED27141D1D4DB23753C3C3C387FAFBFB30346484C9346435110ADB70
                F76E3DEAEA6A2197CBA056C8D154128127DDFE90B283C69BD867B7B617855379
                777436DA7FD1C3870F28A3D1B894AC468B815EAF434B4B335A9AEF933B5040DB
                AD82ACA303AD5C16069A0330D8BA16E29A2C72CA017165E51DBAA5CCAF14AFA6
                9ABAFE7DF1F4D191E1AB5D1D723408F8686A69815CABC77DFD10AE75F4E32B5E
                3304A55BF02FAD3FD8B99B5125689CCC2B282A7CCF6F95C7E184781BE925E145
                4B52A60763CE5C59CF229EACFB8B5BAD1DCFB39A9488E3EBB0816B8047A916CE
                57A5D891958251993F943C7F7C989804DA51D654E8A9ABA213B9B777318B2B5F
                675609A9CCF44C1BD9A63777A5CDFCFBF7BCCFE30BB8F7FE74BEA27FF959CEC4
                BC4C2E9CCE37C2254F0A1FB6065BEA0D38C66B07A7643B1E75AC85E8F6DF507A
                5F8CC02F2E6356F00178FF79EF4460643C3F8559B8A384DBEC925E50418964AA
                17068E9F24BBFFFE184BF931A3045E694558FD4D25626F8B70B14D8B3ACD0014
                7D8318191D8542D288D2EC0870AEEE419B80834A4E05181919884B4EC547FB8F
                C275FD5E2CD99E38B13BEDDBFA2F736E8506FFF5D4AFB62591D3D86D3CEA3E27
                F294CA37351791793C9488D4301887F070C4841193119DE43EC462311AEB6E22
                E74C1498590C646666E2D2A56CD4F2B85093995077AB5154518BC083FFC0CADD
                C71173FACA53BF5DC73606447F4951AF6D4A74F78865A89624B3B0F4643102BE
                AD4652B5146522055AC512D493F66C6C6C407E2E0BB957B2515E5E0E9148084B
                3B1B8D03E823AD6C9970834E0389BC039B93CF617EF0C12987F7776D9FB12682
                A29C3627B97BC430543E89D9F03951041F4619965EE0E10F054D48E5AB502951
                41D3A383A1B717DDFD83183099303A3A0C32EDC46010FD7DBDA4A5C9846BBBC1
                6F1162435C3A16FF25616AEEFAFD61F33F8AA128E7A0D8858B62186A3A31A0A7
                1580FED52DF87C530D9F9C062CFF4E82901A2DBE969990251F429C4087266D3F
                4649F92CB36219C46E529EAEAE4EEB10320AD858B1270DEF1083F91F4685BD11
                144BEE608EBBAFCBBAF0960551A7CD5EA9F9A09DBE09DAB92AD02FF1412F6883
                CFF54EBC7B5B8377D9DD587EBD03CC2605A9BB9200E59090BB696F6FB746490D
                1F7FFC8C095AF867F022066F0446872D083E606D2427CAD179B5BDD7EFB25DB6
                2418DF3A9E6FF62606B4EC7BA0E5B582562C03FD9612F49B0AD0AF49105A2646
                559B142202158A4410B4B683C5E123E4E41578479E80E7D62358101C3B35DB2F
                2476E74BD3FD6B6AA66BD0F4F7438A671FCC7CE891C585B7C580948976A30B34
                7212EFA2762CCDBD8FB09BAD38592D422ABB095B99A5A01FCC30BB6D3AF4D465
                CD76BDD3920D350E0B7DD3ED66CD5F4D98F62FD0FFA939D46F3CB7396E8CBDE3
                7AB2E4874585EDF0BEA1803731F02A12C393D5007746B9D9ED28EBE9CCF014BD
                634038CF9EEE9F316D9E6738E5E0BC82EC772531DD4A7A85A691F8ED34AF55D1
                33F69D68743B5FFB6CDE85FA672EA9F9861911A9B5F61F847E4D2D5EB9937276
                F125DFCD25E160D9F44B644739CE789B5A11B08F5AB97E37F5FA3CCB3FBA1B89
                5F0CFC3F8BA2FE0D22FF32A262F482D70000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btnEditAtendClick
            end
            object btnAddAtend: TJvXPButton
              Left = 3
              Top = 2
              Width = 32
              Height = 26
              Hint = 'CRMi|Adicionar Atendimento|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 1
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
                1974455874536F6674776172650041646F626520496D616765526561647971C9
                653C000001CD49444154384F8DD25B4F13411407F025F8C9FC083CFA4014038A
                602012AE3624349642C584200F1AC100E152361468A140200D0F04129570512E
                4554120A0814DADD33DBE5C5D9BFBB0B65B74B299CE49FB30F7B7E3399194152
                B5BCF2FEADFD7A314AAE9128BD16B7A8C1BF41F583DFA9AE7F8D6AFB56A8A6E7
                1B55777FA1AA4F8BF4EAC302BD688FD0A3A6D03E00C100F2DDC15D952E38E40B
                0D46B747CE1252FFA1C4379D4A030FDAA6FE28B2AA61EC37C1BF2DE1F36A021D
                8B7134CF9DC0153A4275E03023B2CA51D63643D7C0DBF02F13988FA530BBA760
                628720AE4BE8FD9AC0C7853374CEC733924C7194FAC216E09BDC3501FD3B6792
                290DE78A8684C2F1DC3B6103423FEF04D2C371A6E18C7194788216D01A8CE604
                ECC3C7B28653E228768F5A40CBD8F6AD8073F848323AC7D3A68005784737B302
                D9866309A37314358A3660E4C70DC039ECAC27AE610B6816D733806C2B1B5510
                7868C6A8C2BA01556F97806778ED1AC8B5B21DB8AA4BE0CDD08A09DCB5B23316
                30B8AC48B71CD87D80FC86AE2555D29FE7B9FEC2E2FA1D9FE8D7F4573FE98324
                378174D906D32508FAB6F31EB74CC72A3A2254F53EC22ADB6759C5BB19F6D217
                6665DE102BF58CB367EE0033FE76000200E13F417F62B86A6D96A90000000049
                454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAddAtendClick
            end
            object btnExcluiAtend: TJvXPButton
              Left = 73
              Top = 2
              Width = 32
              Height = 26
              Hint = 'CRMi|Excluir Atendimento|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 2
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                000000110806000000D4AF2CC40000000467414D410000B18E7CFB5193000000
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
                4022C80000034349444154384F75926B48536118C74F50561F024B85AE946549
                5149544441D20DAA0FDDA88408FA1244949561657D286A9B5BDACC72E5A69B33
                6F339D6DD3CDD636DB229D6EBAD46DA633CDD28A6E9A9A79E942FF9EF7945141
                077E9CF3BEEFF3FFBDB7C39D525770F6A6AE20623B914E78880102FF3044B031
                15B18B086259169E5AE1EF44616533D24C1E088BAA90906347BCD282930A13E2
                6E1AF8F7992C2B3F76DD58070DD5B20C651731C1A50C4B03C8F617FF0A58FBCF
                7159B9870964FC0AACDEE750D9BC106B9D3897EBF8AFE02CAD2C916A94B64658
                1A9FC1E86A59C99FC11595FE9BB2DC0D7D4D0BAC34405218DC4FA077B5425713
                E0DFACCF4613195C01A8EED642AAD2B389385E7039A364409C638620CF0AD16D
                07927555C8AEF04157DD0693AB032555AD909BEB91A47342A4B1439C6B0165BE
                F00232731245711B75409A6BC6B53B0F71C3E8829A0425CE3694D574A0B8EA09
                B2E89C64062752F2EFB130240AED2B96FD2990172709945A08B20C4856972159
                A9C3658516526AA7104914A06D429A6D449AC60241A616627951E66F01151F4D
                54DD191216D82033D522CFEE87C9DD8E070DCFD0F7AE1BED5DEF681B0114387C
                18EAE9C17B6F039B208117D007639B5859D227D458E99EDD38AEB4F182FEF73D
                18D46BE1DBB01C9EF86318EEEDC3C75B2AD44586C1353F648065470551920C6D
                9F8804A9A535382237F38240FB2BD4AF98876EC945F8A39722B0650D6AE705E3
                5376261A56460C548772EB4705A1C4B0A89009AA49709717E456F861DF1F83C6
                E573D19F9A84F63D9B31A84C87373A0A9511A1792C3B2A607C156AEEE1AADE89
                A3E9265E50E8788C91DE5E746E5D0DFFAA05E83F7782A72E62325A0FC63CFD2D
                A0670C5DE56B617E39A4748DB1E9465ED01CE8444F811AAEE94178B36D2D1AA3
                66A169D91CBCDDB10EBE25333EBBA78D2B65E1B144B04096DF2C2E28C7B55227
                64656E5E607DF41C4D870FC0BF20049EF92130EDDD09E3BEDD70CF9EF4BD7EE6
                847E67D81839134C2422E32EA458C48AE291349DE37B8EDD8BD2471DB0FA5EE0
                7ED34B546E898695C269DAFB5F69A59F05B1A7DD6553B8BC5F596E3C3187D818
                B97859DCA1F84BE6F329EAA7F4730D8D22BA59F8214122F7EF3F145F141EB130
                966A3711E11CC78DFF01B600CD5CCD3AD0060000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btnExcluiAtendClick
            end
            object btAltColunaAtend: TJvXPButton
              Left = 118
              Top = 2
              Width = 32
              Height = 26
              Hint = 'CRMi|Alterar Colunas Grid|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 3
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
                1974455874536F6674776172650041646F626520496D616765526561647971C9
                653C0000018B49444154384FA5535D4B0251109DBF184545441F141114598982
                164184144491A2655912A6C9668AAB89AEA2988598495114F4F9DE0F1082C04E
                77067AF3A1B50387B333CC9DB333BB9700FC8BD435A74D6DE8EFCD85E81B9CC7
                8AE11738424FB01F3EC2167C80F5E01EF37BB798DDBD8165FB1AD3DE2B38F72E
                9B7C4E1AB84EDF5B1EE3036669D93A6F490376EE8413EB65755E3570865FF9C1
                34C6568B2C448EA36749341A0DD4EB7554AB557C7E7DA3582CA25028209BCD4A
                ACEB3A92C924E2F1B8D48FB8F22CAA815A5827185ACEB210F1B619B55A4DDCCB
                E5B238E6F379E47239A4522989354D43341A45241291FAC1A50C0B117FAA4E30
                B0986221B2EEDF49A252A988BB6118E298C964904EA7118BC5240E8542080683
                08040252DFEF4CB21059761A92308B1EDB290BD18CB72E8952A92473FFCECC9A
                482464668EFD7E3F7C3E1FDC6EB7D4775B4F5888A63D35499845D7BCC6227741
                9BDCBC903F6B7CAD84515701C32B86DAF2992CAA7F41479F23815E7B5CBD764C
                396B506798DC81DADE30336C9BFC3B413F34DD430ECC877B8D0000000049454E
                44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btAltColunaAtendClick
            end
          end
          object JvXPButton1: TJvXPButton
            Left = 156
            Top = 17
            Width = 32
            Height = 26
            Hint = 'CRMi|Salvar configura'#231#227'o atual do grid|0'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 2
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C0000029649444154384F8D925B4F13411886FB97802E9E127F85D7865381
              523080889C349A78A1469068344211B41028208A6201BB80064528542C184C39
              14DA2294023D4377D9B6FBFACD54B922848B27936EE77DBE777746936D18AB20
              9A093B1124946C83A812C82E4973A1740C97AE8DE3629988F3063174B95C9C13
              F4C357006898C0B8E08E63C12D414EA89088F8510AE1C32476C30A02D104FF2D
              2929EC4512D8F0CBEAB8633F71F5816D5FD05BF299C0B9B011C79D3E3FE20A85
              6963C1A319046309EC52201A4F72718456EFFE11567D32AC8E2048026A223341
              D84182DBE61DBE89C104FE8882E041824F660D76A88D6B47C6EAB684BA4E0FBE
              2E8520E847542650ECAE4312F8F8264661A30D7E5A63720A32B50A1D24A93A9B
              2E61794B428DC98DDE491F84E2619040546D6B07B8D5E383872A32360347343D
              C9A7C7A414B602CA71D8B915C7CD57EBE89AF8036DD1472EC0F43209BAB77975
              1D4D2F6AB2A1F4C91CCA087DF32C74F49CFDF79FAAB61574583DD0160E91808E
              69CA19457DD726BD1B416B7D9717F59D0C0F6A4D1E9AB881EA8E7554B5BB50D9
              B68AAA976B68B5B8A0D5BD4F0B2697A2E930910E122461E19AD76E5EF9463B09
              2878DDB8422CE3D9E00AB20ADEA505138B610A7BFFE1399ECEC334B9BAC3C5C3
              9514AC6871A2BCE5379AFA9790953FC00456888E10EA4C5E7EDE67A1ECF92F3C
              EC5944665E3F347435313A1FE275253AB2FB5FF24E85DD8992A73F71AF731E99
              B97D242815316C0F5283B46072EDF3A9304171F30FDC6DB793C00CCD3983551D
              9A0D90C07DE606BAC65934186DC8C8E951354289757DE0FB1E06A6764F7CDF93
              68689D41ED8B692608B08FF858D07FB208FAD1A0503C42D7D3C26F98B6F003B2
              748374546F9199FF863E581F55EEA590994FCEC8E98E64E49ABFFD059BCC14ED
              F64310C30000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = JvXPButton1Click
          end
        end
      end
    end
  end
end

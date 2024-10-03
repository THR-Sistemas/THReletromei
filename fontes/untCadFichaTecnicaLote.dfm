inherited frmCadFichaTecnicaLote: TfrmCadFichaTecnicaLote
  Caption = 'Cadastro de Lote de Ficha T'#233'cnica'
  ClientHeight = 562
  ClientWidth = 806
  FormStyle = fsNormal
  Visible = False
  ExplicitWidth = 812
  ExplicitHeight = 591
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 543
    Width = 806
    Visible = False
    ExplicitTop = 543
    ExplicitWidth = 806
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 806
    Height = 41
    Align = alTop
    TabOrder = 1
    object pnlEdicao: TPanel
      Left = 1
      Top = 1
      Width = 206
      Height = 39
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 0
      object btnSalvar: TJvXPButton
        Left = 5
        Top = 5
        Width = 94
        Height = 31
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Salvar'
        TabOrder = 0
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
          000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C000001DB494441545847C5D1BD4A2B61100660955389880316923F922637
          10D86B10A244489126458AB0A408849CDE5A38C7664DA7C55E828560632596D6
          E2157817C2F8669985C9EE7C7E5943D6E261F9E62F2F6487997F95592C93592C
          93592C53AE309FCFF7E0C470909D75C1ECBEECEC5A7D2D57C012011B2EB3B32E
          980D656701DF86C81566B319011B9C01D00BE141B4E59DEE2DC0192257984EA7
          046C7006402F52730184EABDB4003344AE30994C08D8E00C805EA4E60208D53B
          7503B9102B8FA5F1784CC0066700F422351740A8DE5A3BBBBBF2581A8D46046C
          7006402F52730184EAADF9030C874302363803A017A9B90042F5D6FC01068301
          011B9C01D03B872B518310AC1BFE00FD7E9F800D5770BCA6BF60DDF007E8F57A
          04BC25FE00DD6E9780B7C41FA0D3E910B078CCF68BC28D58DDF30768B55A042C
          9200F85EC35D41B7B21B437ACF1FA0D96C12B04802E07B0F2F053DCB6E0CE93D
          7F8046A341C062E3BF00376275CF1FA05EAF13B04802E0FB0CEF05BDC96E0CE9
          BD1F07B884FF05FD93DD62016AB51A018B2400BE87705494ECC690DEF307A856
          AB042C9200F87EA8DABA3E653756B51F0738858B827AB2BB51805738DBD013AC
          1FA052A910F096AC15600F4EB6E44FF6F7561EBFC12C96C92C96C92C968777BE
          0023740476AA67A0A00000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSalvarClick
      end
      object btnCancelar: TJvXPButton
        Left = 105
        Top = 5
        Width = 94
        Height = 31
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Cancelar'
        TabOrder = 1
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
          000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C00000193494441545847DDCEAF4B835118C5F10982D9BA5F6CA041933083
          D1302C0B131606B230615C160663D8048BCDBF416D36837151D0208849906BF3
          1FD032ED8FDFC13B7891B3C1F5C22B183E30CE73DEBB9333B33F25C32CC9304B
          32CC920CB324C34546A3D132B671805EE210BB5855DF2C22C379923FF1B03926
          3856DFCE234365381C6E6282779CA08EADC40EBA7882E148BDA1C850190C0667
          F8C09ABA4F715BC6186FEAAEC850E9F7FB37B850B7343A7B30ACA8FB4F324CEB
          F57A97F0F8C47BF27B9137185EF18275F5EE8C0C67BADD6E0B96B8C3758009A6
          DFDD6249BD3F25C3994EA7738A7B18EAAA330F7D8F0F9C634375A66498D66EB7
          1D0C4103E87B3CAB5B9A0CD35AAD96832168007D8FF801CD66D3C1103480BE47
          FC8046A3E160081A40DF237E40AD567330040DA0EF113FA05AAD3A188206D0F7
          881F50A9541C0C4103E87BC40F2897CB0E86A001F43DE207944A250743D000FA
          1EFF6040B1587430040DA0EF113FA0502838188206D0F7F85F031E310EF085F8
          01F97C7E1F0FBF74A5DE4C93619664982519664986D9B1DC37606AE2823F9667
          410000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCancelarClick
      end
    end
    object pnlInclusao: TPanel
      Left = 207
      Top = 1
      Width = 306
      Height = 39
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 1
      object btnNovo: TJvXPButton
        Left = 6
        Top = 5
        Width = 94
        Height = 31
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Novo'
        TabOrder = 0
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
          000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C000001B1494441545847D5D23D4B235114C671D96A1BC1CE25931793AF60
          6B952E902245B60812214584C02C2195F67E02F52B6CB76CB3DB2E6C6161B9C5
          7617064BB1B610443DFE0726CBC9E4E4EADCE0C8163F189E73EEE129664344DE
          951996C90CCB648679B3D96C1B3B057CB2EE58CC50E3D801EE2105FCB26E59CC
          706E3A9D1EE30992F98E138F53A47BEB1588E3F803CE20399FADFD39E651B617
          5E6032997CC43788C15B807994ED8517188FC73F202B780B308FB2BDF002A3D1
          C84156F016601E657BE10586C3A1C3237A8628BFAF31DFC239BE5873CB523018
          0C1C1EF2F95B590AFAFDBEC3FB15E8F57A0E410578F717B7CA96B5A72D05DD6E
          D721A800EF128852BC40A7D371082AC0BB04A2142FD06AB51C820AF02E8128C5
          0B349B4D87A002BC4B204AF1028D46C3C15B80F91EAE0D0F10E506F99D58DF5A
          389CAAD7EB0EDE02CCDB904047FAD6C2E154AD5673F01660DE8604F217A856AB
          0EDE02CC777161B8832897C8EFECEB5B0B87532CBC586015DE25D0058AFF8451
          14390415E05D0251FEDF02E9E3AB57FAF753F1BD7E814AA5F215BF0B38546F7F
          E28FB2A96F5BCCB04C665826332C931996C90CCB231BCF53AB66B4DE695F1C00
          00000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNovoClick
      end
      object btnSair: TJvXPButton
        Left = 210
        Top = 4
        Width = 94
        Height = 31
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Sair  '
        TabOrder = 1
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
          000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C000001E7494441545847C5D64F4A235110C77165D4113C41FE9B807800DF
          0566190812988064914560B2C81008811C4010110FE0C2E5C02C7AF0026EC59D
          30AB1C405CE946BD40B0E6DBC36B78AFA9A4F5A1EDE243A8EAAAEA1F248BAC88
          C8A7529B79529B79529B79529BAEC964F21DD76FD4D26E69D466623C1EFFC41C
          62DD6678423CF743BBA7519BA3D16815C710C75C9B753133B5B3E10186C3E13A
          7E415232033033B5B361010683C1162E218ACC00CC4CED6C58807EBF6F200B64
          0660666A67C302F47A3D03C11D2E52FEB8B31A6606B8C581F65CE315DD6ED740
          F0DBED7F24AFE8743A0682CF09D06EB70D04C101D8DDD5FA8B7845ABD5321004
          076037C23936B5E7695ED16C360D04C101D88DEC8DBF6868332EAF68341A0682
          E000EC46F646EC19FBDA5CC22BEAF5BA81203800BB91BD9178C129D6B479AFA8
          D56A06023500FD020E33CC10DF48BB42217DD32BAAD5AA81400D407FCF3E0FF5
          806FEE4DEF05954AC540A006A0BF679F87BAC7E200E572D940A006A05FC06186
          19E21B695758FE1530B034C06BB01BD91B89179C20FB47582A950C04C101D88D
          EC8DD82396FE3DF30A86DF33C00DB6B5199757B0900498E1E88DBED81B718033
          7C756F2FE215C562D14002FD7F219F3BEECD2C5EC1F206CA8156DD5BAFA536F3
          A436F3A436F3A436F3232BFF00130E1F8490AF2A7F0000000049454E44AE4260
          82}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSairClick
      end
      object JvXPButton1: TJvXPButton
        Left = 106
        Top = 5
        Width = 94
        Height = 31
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Excluir'
        TabOrder = 2
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000014
          0000001408060000008D891D0D0000000467414D410000B18F0BFC6105000000
          E249444154384F9D94890E82301044F19BD5A889F1BECF78FCAFCE80DB9475A8
          D897BC84C074A1A5DB42D08393EA32C9080EAACB6676F0F5F1C41B0DECA1E538
          46728016322FD073843EC717043AF00C7DC8BC426608BF5A656828AABECCCBF0
          CADD538E61F903D4C31CC31275A10AFCE312D6E07651C13672392439D36F2C66
          CCA01AA85CC39FB003D460E50226893BA0ADDCC3929C62E657D1B887730D4587
          5005722CD7B44DEBDD20C3EA59EC0396A4C21B68F4A1CAD0AF638CADE3435BE8
          99429FE30CEC44AA119F28B533CE318796E334653183BBFF0E9321C0193D6194
          2B8A3773A1FA777FE001490000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = JvXPButton1Click
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 806
    Height = 502
    Align = alClient
    TabOrder = 2
    object PageControl1: TPageControl
      Left = 1
      Top = 1
      Width = 804
      Height = 500
      ActivePage = TabFollowUp
      Align = alClient
      TabOrder = 0
      object TabFollowUp: TTabSheet
        Caption = 'Lotes'
        object cxGrid1: TcxGrid
          Left = 0
          Top = 320
          Width = 796
          Height = 152
          Align = alBottom
          TabOrder = 0
          object cxGrid1DBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dmFichaTecnicaLote.dsFicha
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Editing = False
            OptionsView.GroupByBox = False
            object cxGrid1DBTableView1DATA: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAO'
              Width = 262
            end
            object cxGrid1DBTableView1CONTATO: TcxGridDBColumn
              DataBinding.FieldName = 'ACABAMENTO'
              Width = 290
            end
            object cxGrid1DBTableView1Column1: TcxGridDBColumn
              DataBinding.FieldName = 'CHAPA'
            end
            object cxGrid1DBTableView1Column2: TcxGridDBColumn
              DataBinding.FieldName = 'DESENHO'
            end
            object cxGrid1DBTableView1Column3: TcxGridDBColumn
              DataBinding.FieldName = 'DIMENSAO'
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
        object cxDBMemo2: TcxDBMemo
          Left = 0
          Top = 200
          Align = alClient
          DataBinding.DataField = 'DESCRICAO'
          DataBinding.DataSource = dmFichaTecnicaLote.dtsFichaTecnicaLote
          Properties.ReadOnly = True
          TabOrder = 1
          Height = 120
          Width = 796
        end
        object cxGrid2: TcxGrid
          Left = 0
          Top = 0
          Width = 796
          Height = 200
          Align = alTop
          TabOrder = 2
          object cxGridDBTableView1: TcxGridDBTableView
            OnDblClick = cxGrid1DBTableView1DblClick
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dmFichaTecnicaLote.dtsFichaTecnicaLote
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Editing = False
            OptionsView.GroupByBox = False
            object cxGridDBColumn1: TcxGridDBColumn
              DataBinding.FieldName = 'NOME'
              Width = 262
            end
            object cxGridDBColumn2: TcxGridDBColumn
              DataBinding.FieldName = 'USUARIOCRIACAO'
              Width = 290
            end
            object cxGridDBColumn3: TcxGridDBColumn
              DataBinding.FieldName = 'DATACRIACAO'
            end
            object cxGridDBColumn4: TcxGridDBColumn
              DataBinding.FieldName = 'USUARIOALTERACAO'
            end
            object cxGridDBColumn5: TcxGridDBColumn
              DataBinding.FieldName = 'DATAALTERACAO'
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxGridDBTableView1
          end
        end
      end
      object TabDados: TTabSheet
        Caption = 'Dados'
        ImageIndex = 1
        object cxGroupBox3: TcxGroupBox
          Left = 11
          Top = 16
          Caption = 'Nome'
          TabOrder = 0
          Height = 47
          Width = 657
          object cxDBTextEdit1: TcxDBTextEdit
            Left = 3
            Top = 16
            DataBinding.DataField = 'NOME'
            DataBinding.DataSource = dmFichaTecnicaLote.dtsFichaTecnicaLote
            TabOrder = 0
            Width = 651
          end
        end
        object cxGroupBox5: TcxGroupBox
          Left = 11
          Top = 271
          Caption = 'Cria'#231#227'o'
          TabOrder = 1
          Height = 48
          Width = 291
          object cxDBTextEdit3: TcxDBTextEdit
            Left = 3
            Top = 16
            DataBinding.DataField = 'DATACRIACAO'
            DataBinding.DataSource = dmFichaTecnicaLote.dtsFichaTecnicaLote
            Enabled = False
            TabOrder = 0
            Width = 129
          end
          object cxDBTextEdit4: TcxDBTextEdit
            Left = 138
            Top = 16
            DataBinding.DataField = 'USUARIOCRIACAO'
            DataBinding.DataSource = dmFichaTecnicaLote.dtsFichaTecnicaLote
            Enabled = False
            TabOrder = 1
            Width = 150
          end
        end
        object cxGroupBox1: TcxGroupBox
          Left = 11
          Top = 69
          Caption = ' Descri'#231#227'o (Ctrc + Enter para nova linha): '
          TabOrder = 2
          Height = 196
          Width = 657
          object cxDBMemo1: TcxDBMemo
            Left = 3
            Top = 15
            Align = alClient
            DataBinding.DataField = 'DESCRICAO'
            DataBinding.DataSource = dmFichaTecnicaLote.dtsFichaTecnicaLote
            TabOrder = 0
            Height = 172
            Width = 651
          end
        end
        object cxGroupBox2: TcxGroupBox
          Left = 374
          Top = 271
          Caption = 'Altera'#231#227'o'
          TabOrder = 3
          Height = 48
          Width = 291
          object cxDBTextEdit2: TcxDBTextEdit
            Left = 138
            Top = 16
            DataBinding.DataField = 'USUARIOALTERACAO'
            DataBinding.DataSource = dmFichaTecnicaLote.dtsFichaTecnicaLote
            Enabled = False
            TabOrder = 0
            Width = 150
          end
          object cxDBTextEdit5: TcxDBTextEdit
            Left = 3
            Top = 16
            DataBinding.DataField = 'DATAALTERACAO'
            DataBinding.DataSource = dmFichaTecnicaLote.dtsFichaTecnicaLote
            Enabled = False
            TabOrder = 1
            Width = 129
          end
        end
      end
    end
  end
end

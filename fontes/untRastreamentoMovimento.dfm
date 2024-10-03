inherited frmRastreamentoMovimento: TfrmRastreamentoMovimento
  Caption = 'Rastreamento'
  ClientHeight = 441
  ClientWidth = 837
  FormStyle = fsNormal
  Visible = False
  OnShow = FormShow
  ExplicitWidth = 843
  ExplicitHeight = 470
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 422
    Width = 837
    Visible = False
    ExplicitTop = 422
    ExplicitWidth = 837
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 837
    Height = 41
    Align = alTop
    TabOrder = 1
    object btnSair: TJvXPButton
      Left = 8
      Top = 5
      Width = 94
      Height = 32
      CustomHint = dmPrincipal.BalloonHint1
      Caption = '       Sair  '
      TabOrder = 0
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
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 41
    Width = 837
    Height = 381
    Align = alClient
    TabOrder = 2
    object cxGridDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = dmPedido.dtsRastrear
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object cxGridDBTableView1TIPO: TcxGridDBColumn
        Caption = 'Tipo'
        DataBinding.FieldName = 'TIPO'
        Width = 72
      end
      object cxGridDBTableView1MOV: TcxGridDBColumn
        Caption = 'Movimento'
        DataBinding.FieldName = 'MOV'
        Width = 296
      end
      object cxGridDBTableView1PEDIDO: TcxGridDBColumn
        Caption = 'Pedido'
        DataBinding.FieldName = 'PEDIDO'
        Width = 103
      end
      object cxGridDBTableView1DATAEMISSAO: TcxGridDBColumn
        Caption = 'Emiss'#227'o'
        DataBinding.FieldName = 'DATAEMISSAO'
        Width = 90
      end
      object cxGridDBTableView1CRIACAO: TcxGridDBColumn
        Caption = 'Cria'#231#227'o'
        DataBinding.FieldName = 'CRIACAO'
        Width = 128
      end
      object cxGridDBTableView1VALORLIQUIDO: TcxGridDBColumn
        Caption = 'Valor L'#237'quido'
        DataBinding.FieldName = 'VALORLIQUIDO'
        Width = 110
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
end

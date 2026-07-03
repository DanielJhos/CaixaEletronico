program EscalasoftProject;

uses
  Vcl.Forms,
  uFormCaixaEletronico in 'scr\Forms\uFormCaixaEletronico.pas' {frmCaixaEletronico},
  Models.Cedula in 'scr\Models\Models.Cedula.pas',
  Intf.EstrategiaSaque in 'scr\Interfaces\Intf.EstrategiaSaque.pas',
  Models.Inventario in 'scr\Models\Models.Inventario.pas',
  Models.Conta in 'scr\Models\Models.Conta.pas',
  Service.CaixaEletronico in 'scr\Services\Service.CaixaEletronico.pas',
  Strategy.EstrategiaMenorQuantidade in 'scr\Strategies\Strategy.EstrategiaMenorQuantidade.pas',
  Strategy.EstrategiaPreservarCedulasGrandes in 'scr\Strategies\Strategy.EstrategiaPreservarCedulasGrandes.pas',
  Intf.Notificacao in 'scr\Interfaces\Intf.Notificacao.pas',
  Service.Notificador in 'scr\Services\Service.Notificador.pas',
  Service.LogArquivo in 'scr\Services\Service.LogArquivo.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmCaixaEletronico, frmCaixaEletronico);
  ReportMemoryLeaksOnShutdown := True;
  Application.Run;
end.

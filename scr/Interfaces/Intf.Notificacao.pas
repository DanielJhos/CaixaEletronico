unit Intf.Notificacao;

interface

type
  INotificacao = interface
    ['{67D14D00-A5E4-49FD-B06C-8D398704E4A9}']
    procedure Notificar(const Mensagem: string);
  end;

implementation

end.

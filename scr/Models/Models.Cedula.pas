unit Models.Cedula;

interface

type
  TCedula = class
  private
    Fvalor: Currency;
    Fquantidade: Integer;
  public
    property valor: Currency read Fvalor write Fvalor;
    property quantidade: Integer read Fquantidade write Fquantidade;
  end;

implementation

end.

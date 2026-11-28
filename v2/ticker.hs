type MXID = String;
type NotciId = String;

data TicketKlesi
  = VerifyTik
  | ModeratorTik
  | TestTik;

data Notci = Notci {
};

data BardaOp = Ticket MXID TicketKlesi
             | Ban MXID
             | Verify MXID
             | Help;

data BardaOpP = BardaOpP {
  op :: BardaOp,
  cpedu :: MXID,
  cpeduNotci :: NotciId
};

main :: IO ();
main = _;

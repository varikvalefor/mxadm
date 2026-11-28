type MXID = String;

data TicketKlesi
  = VerifyTik
  | ModeratorTik
  | TestTik;

data BardaOp = Ticket MXID TicketKlesi
             | Ban MXID
             | Verify MXID
             | Help;

main :: IO ();
main = _;

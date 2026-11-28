type MXID = String;

data TicketKlesi
  = Verify
  | Moderator
  | Test;

data BardaOp = Ticket MXID TicketKlesi
             | Ban MXID
             | Verify MXID;

main :: IO ();
main = _;

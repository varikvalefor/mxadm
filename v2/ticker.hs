type MXID = String;

data TicketKlesi
  = Verify
  | Moderator
  | Test;

data BardaOp = Ticket MXID TicketKlesi
             | Ban MXID
             | Verify MXID
             | Help;

main :: IO ();
main = _;

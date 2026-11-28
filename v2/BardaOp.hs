module BardaOp where

import JicmuTypes (MXID, ErrorCode, Notci, NotciId);
import CmaluOp (CmaluOp);

data TicketKlesi
  = VerifyTik
  | ModeratorTik
  | TestTik;

data BardaOp = Ticket MXID TicketKlesi
             | Ban MXID
             | Verify MXID
             | Help;

data BardaOpP = BardaOpP {
  op :: BardaOp,
  cpedu :: MXID,
  cpeduNotci :: NotciId
};

data OpQueue = [CmaluOp];

queue :: BardaOpP -> OpQueue;
queue = _;

exec :: BardaOpP -> IO (Maybe ErrorCode);
exec = _;

module CmaluOp where

import JicmuTypes (Notci, MXID, NotciId, KumfaId, ErrorCode);

data CmaluOp = Benji Notci KumfaId [MXID]
             | Invite MXID KumfaId;

exec :: CmaluOp -> IO (Maybe ErrorCode);
exec = _;

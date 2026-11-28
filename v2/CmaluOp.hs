module CmaluOp where

import JicmuTypes (Notci, MXID, NotciId, KumfaId, ErrorCode, TkrState);

data CmaluOp = Benji Notci KumfaId [MXID]
             | Invite MXID KumfaId;

exec :: TkrState -> CmaluOp -> IO (Maybe ErrorCode);
exec = _;

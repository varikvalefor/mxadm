-- ni'o cipra
-- .i la .varik. na birti

import BardaOp (BardaOpP);
import JicmuTypes (Notci, MXID, NotciId, KumfaId, ErrorCode);
import Control.Concurrent (threadDelay);

data CmaluOp = Benji Notci KumfaId [MXID];

retrieve :: IO [BardaOpP];
retrieve = _;

exec :: BardaOpP -> IO (Maybe ErrorCode);
exec = _;

main :: IO ();
main = retrieve >>= maybe main _ . _ . sequence . mapM_ exec >> threadDelay 30000 >> main;

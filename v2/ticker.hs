-- ni'o cipra
-- .i la .varik. na birti

import BardaOp (BardaOpP, exec);
import JicmuTypes (Notci, MXID, NotciId, KumfaId, ErrorCode);
import Control.Concurrent (threadDelay);

retrieve :: TkrState -> IO [BardaOpP];
retrieve = _;

main :: IO ();
main = retrieve _ >>= maybe main _ . _ . sequence . mapM_ exec >> threadDelay 30000 >> main;

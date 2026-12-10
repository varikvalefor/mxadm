-- ni'o cipra
-- .i la .varik. na birti

import BardaOp (BardaOpP, exec);
import JicmuTypes (Notci, MXID, NotciId, KumfaId, ErrorCode, TkrState, sequin);
import Control.Concurrent (threadDelay);
import System.OpenBSD.Plegg (plegg);

retrieve :: TkrState -> IO [BardaOpP];
retrieve = _;

lupe :: TkrState -> IO ();
lupe t = retrieve t >>= maybe (_ t) . sequin . sequence . mapM_ (exec t) >> threadDelay 30000 >> main;

main :: IO ();
main = plegg _ >> (lupe =<< _);

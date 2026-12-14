-- ni'o cipra
-- .i la .varik. na birti

import BardaOp (BardaOpP, exec);
import CmaluOp (CmaluOpP);
import JicmuTypes (
  ErrorCode,
  TkrState,
  NotciId,
  KumfaId,
  sequin,
  Notci,
  MXID
  );
import Control.Concurrent (threadDelay);
import System.OpenBSD.Plegg (plegg, Promise(..));

import qualified CmaluOp;

retrieve :: TkrState -> IO [BardaOpP];
retrieve = _;

lupe :: TkrState -> IO ();
lupe t = retrieve t >>= mapM_ (exec t) >> sipna >> lupe t
  where {
    sipna = threadDelay (15 * 10 ^ 9)
};

zastiState :: IO TkrState;
zastiState = _;

main :: IO ();
main = plegg p >> zastiState >>= \t -> xruti t >> lupe t
  where {
    p = [Stdio,
         RPath, WPath, CPath, Flock,
         INet, Dns];

    xruti :: TkrState -> IO ();
    xruti t = cmaluOps t >> bardaOps t
      where {
        cmaluOps :: TkrState -> IO ();
        cmaluOps t = (_ :: IO [CmaluOpP]) >>= mapM_ (CmaluOp.exec t);

        bardaOps :: TkrState -> IO ();
        bardaOps t = (_ :: IO [BardaOpP]) >>= mapM_ (exec t);
    };
};

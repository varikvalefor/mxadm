-- ni'o cipra
-- .i la .varik. na birti

import Notci (Notci);
import BardaOp (BardaOpP, exec);
import CmaluOp (CmaluOpP);
import JicmuTypes (
  ErrorCode,
  TkrState,
  NotciId,
  KumfaId,
  sequin,
  MXID
  );
import Data.Maybe (
  catMaybes
  );
import Control.Concurrent (threadDelay);
import System.OpenBSD.Plegg (plegg, Promise(..));

import qualified BardaOp;
import qualified CmaluOp;

-- | ni'o ga naja co'e gi la'o zoi. @cninoNotci t@ .zoi. me'oi .pure.
-- lo porsi be fi lo'i notci poi lo nu facki tu'a ke'a cu se lidne lo
-- lidne je nu tcidu lo notci... ku'o je cu jai rinka lo nu jmina pe'a
-- lo notci lo me'oi .database.
cninoNotci :: TkrState -> IO [Notci];
cninoNotci = _;

-- | ni'o la'o zoi @cninoOps t@ .zoi. me'oi .pure. lo porsi be fi lo'i
-- co'e poi lo notci cu jai .indika lo du'u lo prenu cu djica tu'a ke'a
-- je poi lo nu facki tu'a ke'a cu se lidne lo lidne je nu tcidu lo
-- notci
--
-- .i la'oi .@cninoOps t@. na srana lo me'oi .database.
cninoOps :: TkrState -> IO [BardaOpP];
cninoOps = \t -> catMaybes . map BardaOp.parse <$> cninoNotci t;

-- | ni'o sa'u la'oi .@lupe@. jai rinka lo nu tcidu lo cnino je notci
-- ce'o cu zutke pe'a tu'a lo mapti... je cu rapli pe'a zukte pe'a 
-- la'oi .@lupe@.
lupe :: TkrState -> IO ();
lupe t = cninoOps t >>= mapM_ (exec t) >> sipna >> lupe t
  where {
    sipna = threadDelay $ 15 * 10 ^ 9;
};

zastiState :: IO (Maybe TkrState);
zastiState = _;

cninoState :: IO TkrState;
cninoState = _;

-- | ni'o la'oi .@zastiBarda@. me'oi .pure. lo'i me'oi .'CmaluOpP'. poi
-- lo me'oi .database. cu jai .indika lo du'u cadga fa lo nu zukte tu'a
-- ke'a
zastiCmalu :: IO [CmaluOpP];
zastiCmalu = _;

-- | ni'o la'oi .@zastiBarda@. me'oi .pure. lo'i me'oi .'BardaOpP'. poi
-- lo me'oi .database. cu jai .indika lo du'u cadga fa lo nu zukte tu'a
-- ke'a
zastiBarda :: IO [BardaOpP];
zastiBarda = _;

-- | ni'o sa'u la'oi .@main@. jai rinka lo nu jundi lo lidne je ke
-- me'oi .database. jai se djica je cu rapli pe'a ke tcidu je se jai se
-- zukte pe'a lo cnino je notci
main :: IO ();
main = plegg p >> zastiState >>= wZasti
  where {
    p = [Stdio,
         RPath, WPath, CPath, Flock,
         INet, Dns];

    wZasti :: Maybe TkrState -> IO ();
    wZasti Nothing = cninoState >>= wZasti . Just;
    wZasti (Just t) = cmaluOps t >> bardaOps t >> lupe t
      where {
        cmaluOps :: TkrState -> IO ();
        cmaluOps t = zastiCmalu >>= mapM_ (CmaluOp.exec t);

        bardaOps :: TkrState -> IO ();
        bardaOps t = zastiBarda >>= mapM_ (exec t);
    };
};

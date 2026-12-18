module JicmuTypes where
import qualified Data.ByteString.Lazy.UTF8 as BS8

import Data.List (
  nub
  );

-- | ni'o la'oi .MXID. se ctaipe lo me'oi .MXID. no'u lo judri be lo
-- me'oi .Matrix. jaspu
type MXID = String;

-- | ni'o la'oi .NotciId. se ctaipe lo mu'oi glibau. event_id .glibau.
type NotciId = String;

-- | ni'o la'oi .KumfaId. se ctaipe lo judri be lo me'oi .Matrix. ke
-- tavla kumfa pe'a
type KumfaId = String;

-- | ni'o la'oi .'Kumfa'. se ctaipe lo sinxa be lo tavla kumfa pe'a co
-- me'oi .Matrix.
data Kumfa = Kumfa {
  kumfaId :: KumfaId
} deriving (Show, Eq, Read);

data TicketKlesi =
  VerifyTik |
  ModeratorTik |
  IncidentTik |
  TestTik
  deriving (Show, Eq, Read);

data Ticket = Ticket {
  -- | ni'o la'o zoi. @sesrana_mxid t@ .zoi. liste lo'i me'oi .MXID. be
  -- lo co'e ja prenu je ke se srana be lo se sinxa be la'oi .@t@.
  sesrana_mxid :: [MXID],
  klesi :: TicketKlesi,
  tkp :: KumfaId
} deriving (Show, Eq, Read);

data TkrState = TkrState {
  runId :: String,
  tickets :: [Ticket],
  -- \^ TODO: .i xu mapti fa lo nu muvgau pe'a fi lo me'oi .database.
  kumfa :: [Kumfa],
  -- \^ TODO: .i xu mapti fa lo nu muvgau pe'a fi lo me'oi .database.
  kumfaKlesi :: [(KumfaId, KumfaId)]
  -- \^ TODO: .i xu la'oi .Graph. zmadu fi le ka ce'u mapti ba'e le
  -- proga  .i xu banzuka le ka ce'u mapti kei lo nu jmina pe'a fi lo'i
  -- jai sarcu
  --
  -- \^ TODO: .i xu mapti fa lo nu muvgau pe'a fi lo me'oi .database.
} deriving (Show, Eq, Read);

-- | ni'o mapti le velcki je se lidne fa lu ga jo da brode de di gi ga
-- ja cmima di fa lo .orsi be da bei de gi su'o de xi re zo'u ga je da
-- de xi re brode di gi de xi re de brode di
-- .i la'o zoi. @cnita x xz@ .zoi. liste lo'i ro co'e poi ke'a se brode
-- lo su'o cmima be la'oi .@x@. bei la'oi .@xz@.
cnita :: Eq a => [a] -> [(a, a)] -> [a];
cnita = \b xs -> cnita' b xs $ map snd $ filter ((`elem` b) . fst) xs
  where {
  cnita' :: Eq a
         -- \| .i liste lo'i jai se facki
         => [a]
         -- \| .i liste lo'i jai cumki jenai jai se facki
         -> [(a,a)]
         -- \| .i liste lo'i da'i se brode
         -> [a]
         -> [a];
  cnita' cons xs mt = case map snd $ filter (flip elem mt . fst) xs of {
    [] -> mt ++ cons;
    c2@(_:_) -> nub $ cnita' (mt ++ cons) (setMinus1 xs c2) c2;
  };

  setMinus1 z x = filter (not . flip elem x . fst) z;
};

module PowerLevels where
import JicmuTypes (MXID);

data PowerLevels = PowerLevels {
  ban :: Int,
  invite :: Int,
  events_default :: Int,
  mxid :: [(MXID, Int)]
} deriving (Show, Eq, Read);

module PowerLevels where
import JicmuTypes (MXID);

data PowerLevels = PowerLevels {
  ban :: Int,
  mxid :: [(MXID, Int)]
} deriving (Show, Eq, Read);

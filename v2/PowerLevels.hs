module PowerLevels where
import JicmuTypes (MXID);

data PowerLevels = PowerLevels {
  prenu :: [(MXID, Int)]
} deriving (Show, Eq, Read);

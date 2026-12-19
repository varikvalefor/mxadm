module Notci where
import qualified Data.ByteString.Lazy.UTF8 as BS8

-- | ni'o la'oi .Notci. se ctaipe lo notci je ke se benji be fu
-- la'oi .Matrix.  .i ro da poi ke'a ctaipe la'oi .@Notci@. je cu mapti
-- zo'u lo me'oi .'json'. be da cu te gerna la'oi .JSON.
data Notci = Notci {
  -- | .i ro da poi ke'a ctaipe la'oi .@Notci@. zo'u lo me'oi .@json@.
  -- be da cu du ja sinxa lo notci je ke se sinxa be da
  --
  -- .i cusku le me zo ja co'e ki'u zo'e joi le su'u vo'a na birti lo
  -- du'u lo notci cu lerpoi ji kau cu sucta
  json :: BS8.ByteString
} deriving (Show, Eq, Read);

body :: Notci -> Maybe String;
body = _;

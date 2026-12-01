module JicmuTypes where

-- | ni'o la'oi .MXID. se ctaipe lo me'oi .MXID. no'u lo judri be lo
-- me'oi .Matrix. jaspu
type MXID = String;

-- | ni'o la'oi .NotciId. se ctaipe lo mu'oi glibau. event_id .glibau.
type NotciId = String;

-- | ni'o la'oi .KumfaId. se ctaipe lo judri be lo me'oi .Matrix. ke
-- tavla kumfa pe'a
type KumfaId = String;

data ErrorCode = ErrGeneric String;

data Notci = Notci {
};

data TkrState = TkrState {
}

module BardaOp where

import Notci (Notci, body);
import CmaluOp (CmaluOpP);
import Data.Bool (bool);
import TkrState (TkrState(..));
import Data.Either (Either, either);
import JicmuTypes (MXID, NotciId, TicketKlesi, KumfaId);

-- | ni'o sa'u ro da poi ke'a ctaipe la'oi .SeCpedu. zo'u da sinxa lo
-- te tcidu se cpedu pe'a je ke se benji be fu la'oi .Matrix.
data SeCpedu =
  -- | .i la'o zoi. Ticket m k .zoi. mapti tu'a lo nu lo se judri be
  -- la'oi .m. benji zoi zoi. !mxadm ticket `k` .zoi.
  --
  -- .i sa'u nai ru'e la'o zoi. @Ticket m k@ .zoi. jai rinka lo nu zbasu
  -- ko'a goi lo me'oi .ticket. ke tavla kumfa je ke srana be ko'e goi
  -- lo prenu je ke zukte be tu'a lo se judri be la'oi .@k... ge'u kei
  -- je lo nu co'e ja vi'ecpe ko'e ko'a... kei je lo mapti stika pe'a be
  -- ko'a... be'o noi ke'a srana zo'e je lo
  -- mu'oi glibau. power level .glibau.
  Ticket MXID TicketKlesi |
  -- | .i sa'u ga naja co'e gi la'o zoi. @TicketTolsti m k@ .zoi. jai
  -- rinka lo nu tolsti tu'a lo me'oi .ticket. pe la'oi .@k@. je cu
  -- vimcu pe'a la'oi .@k@. lo liste be lo'i co'e ja na'e mulno
  TicketTolsti MXID KumfaId |
  -- | .i la'o zoi. @Ban m krinu@ .zoi. mapti tu'a lo konkatena be zoi
  -- zoi. !mxadm yesreallyban .zoi. bei lo valsi bitmu lerfu bei la'oi
  -- .@m@. bei lo valsi bitmu lerfu bei la'oi .krinu.
  -- 
  -- .i sa'u nai ru'e la'o zoi. @Ban m krinu@ .zoi. jai rinka lo nu
  -- jostolcru lo se me'oi .MXID. lo ro tavla kumfa pe'a je ke se jai
  -- .indika be lo gaftercu'a co'e... kei goi ko'a ge'u joi lo nu benji
  -- zo'e pe la'oi .@krinu@.
  Ban MXID String |
  -- | .i la'o zoi. @Unban m krinu@ .zoi. mapti tu'a lo konkatena be zoi
  -- zoi. !mxadm yesreallyunban .zoi. bei lo valsi bitmu lerfu bei la'oi
  -- .@m@. bei lo valsi bitmu lerfu bei la'oi .krinu.
  --
  -- .i sa'u nai ru'e la'o zoi. @Unban m krinu@ .zoi. jai rinka lo nu
  -- na'e jostolcru lo se judri be la'oi .@m@... je cu benji lo jai
  -- .indika be lo du'u la'oi .@krinu@. velski lo krinu be lo nu xruti
  -- pe'a
  Unban MXID String |
  -- | .i la'o zoi. @Kick m krinu@ .zoi. mapti tu'a lo konkatena be zoi
  -- zoi. !mxadm yesreallykick .zoi. bei lo valsi bitmu lerfu bei la'oi
  -- .@m@. bei lo valsi bitmu lerfu bei la'oi .krinu.
  --
  -- .i sa'u nai ru'e la'o zoi. @Ban m krinu@ .zoi. jai rinka lo nu
  -- vimcu pe'a lo se me'oi .MXID. lo ro tavla kumfa pe'a je ke se jai
  -- .indika be lo gaftercu'a co'e... kei goi ko'a ge'u joi lo nu benji
  -- zo'e pe la'oi .@krinu@.
  Kick MXID String |
  -- | .i va'o zo'e fa la'o zoi. @Mute m@ .zoi. jai rinka lo nu li
  -- ni'u cu binxo pe'a lo ni lo se judri be la'oi .@m@. me'oi .Matrix.
  -- vlipa
  Mute MXID Bool |
  -- | .i va'o tu'a ko'a goi lo me'oi .ticket. ke tavla kumfa pe'a fa
  -- la'o zoi. @Verify m makcu@ .zoi. jai rinka lo nu vimcu pe'a ko'a lo
  -- liste be lo'i na'e mulno ke me'oi .ticket. ke tavla kumfa pe'a kei
  -- je lo nu benji lo vi'ecpe notci lo se judri be la'oi .@m@. kei je
  -- lo nu tolcru lo nu la'oi .@m@. benji fi ko'a
  --
  -- .i ga jonai ga je la'oi .@makcu@. du la'oi .'True'. gi ko'a goi
  -- la'o zoi. @Verify m makcu@ .zoi. jai rinka lo nu benji lo vi'ecpe
  -- notci pe lo makcu ke tavla kumfa pe'a gi ko'a jai rinka lo nu benji
  -- lo vi'ecpe notci pe lo na'e makcu ke tavla kumfa pe'a
  Verify MXID Bool |
  -- | .i la'oi .Hoot. jai rinka lo nu benji lo cunso pe'a je ke cmima
  -- be le liste pe la .varik.
  Hoot |
  -- | .i rinka lo nu benji zo'e pe lo me'oi .RoboCop. pixra... ge'u
  -- ce'o zo'e pe zoi glibau. Ain't shit. .glibau.
  Thanks |
  -- | ni'o la'o zoi. @VimcuPe'aBenji m d@ .zoi. mapti lo su'u
  -- la'oi .@d@. jai rinka lo nu vimcu pe'a lo notci pe la'oi .@m@...
  -- kei kei je cu jai rinka lo nu benji lo velski be tu'a lo du ja se
  -- sinxa be la'oi .@d@. lu'u joi tu'a lo du ja se sinxa be la'oi .@m@.
  -- lo mapti je ke tavla kumfa pe'a
  VimcuPe'aBenji Notci Notci |
  -- | .i rinka lo nu benji le me'oi .Dazz. pixra
  Brick |
  -- | .i la'oi .Help. jai rinka lo nu benji lo notci je ke jai
  -- .indika be tu'a lo notci je ke mapti be la'oi .MXADM.
  Help;

-- | ni'o sa'u la'oi .BardaOpP. se ctaipe lo sinxa be lo notci je ke
-- srana be la'oi .MXADM... be'o be'o poi ke'a sampu je cu jai steci
-- lo su'u spuda
--
-- .i sa'u nai ru'e ro da poi ke'a ctaipe la'oi .BardaOpP. je cu mapti
-- zo'u lo se jatna be lo me'oi .@cpedu@. be da cu benji lo notci je ke
-- se cmene pe'a be lo mu'oi zoi. @cpeduNotci@ .zoi. be da be'o be'o poi
-- ke'a jai .indika lo du'u lo prenu pe lo se jatna be lo
-- me'oi .@cpedu@. be da cu djica lo se rinka be tu'a lo me'oi .@op@. be
-- da
data BardaOpP = BardaOpP {
  op :: SeCpedu,
  cpedu :: MXID,
  cpeduNotci :: Notci
};

-- | ni'o ro da poi ke'a mapti je ctaipe la'oi .@OpQueue@. zo'u jinvi lo
-- du'u ro de poi ke'a cmima da zo'u co'e ja sarcu fa lo nu de mleca lo
-- da'i se lidne be de bei da lo ka ma kau detri tu'a ce'u
type OpQueue = [CmaluOpP];
-- | ni'o ro da poi ke'a mapti je ctaipe la'oi .@OpQueue@. zo'u ba'e na
-- jinvi lo du'u ro de poi ke'a cmima da zo'u co'e ja sarcu fa lo nu de
-- mleca lo da'i se lidne be de bei da lo ka ma kau detri tu'a ce'u
type Desync = [CmaluOpP];

-- | ni'o sa'u la'oi .@queue@. bixygau pe'a lo barda lo porsi be lo'i
-- cmalu
--
-- .i sa'u nai ru'e ro da poi ke'a me'oi .'BardaOpP'. zo'u ga jonai ga
-- je frili cumki fa lo nu lo na'e porsi je se cmima cu jai rinka tu'a
-- lo se sinxa be da gi lo me'oi .@queue@. be da cu du lo porsi be lo'i
-- cmalu be'o poi ke'a jai rinka lo jai se .indika be tu'a da... je poi
-- na sarcu fa lo nu ro de poi ke'a xi re cmima ke'a xi pa zo'u de
-- lidne lo se lidne be da bei tu'a ke'a lo'i jai se troci pe'a... gi
-- lo me'oi .@queue@. be da cu du lo porsi be lo'i cmalu be'o poi ke'a
-- jai rinka lo jai se .indika be tu'a da je poi jinvi le du'u co'e ja
-- sarcu fa lo su'u ro de poi ke'a xi re cmima ke'a xi pa zo'u de lidne
-- lo se lidne be de bei ke'a lo'i jai se zukte
queue :: BardaOpP -> Either Desync OpQueue;
queue theOp = case op theOp of {
  Ticket p k -> _;
  TicketTolsti m k -> _;
  Ban p k -> _;
  Unban p k -> _;
  Kick p k -> _;
  Mute p k -> _;
  Verify p makcu -> _;
  Hoot -> _;
  Thanks -> _;
  VimcuPe'aBenji m b -> _;
  Brick -> _;
  Help -> _;
};

exec' :: TkrState -> Either Desync OpQueue -> IO ();
exec' t = either (mapM_ (exec' t . Right . (:[]))) r
  where {
  r :: OpQueue -> IO ();
  r [] = pure ();
  r (x:xs) = _ x >>= bool (_ >> r xs) (r $ x:xs);
  -- \^ TODO: .i djica lo nu me'oi .database. ningau pe'a
};

-- | ni'o la'o zoi. @exec t b@ .zoi. jai rinka ga ce'o lo nu troci tu'a
-- la'oi .@b@. tu'a la'oi .@t@. gi ga jonai ga je snada tu'a la'oi .@b@.
-- gi tolsti gi rapli pe'a zukte tu'a vo'a
exec :: TkrState -> BardaOpP -> IO ();
exec t b = jm b >> exec' t (queue b)
  where {
    -- \| .i jmina pe'a fi lo me'oi .database.
    jm :: BardaOpP -> IO ();
    jm = _;
};

-- | ni'o ga jonai ga je la'oi .@x@. jai .indika lo du'u djica tu'a ko'a
-- goi lo me'oi .'BardaOpP'. gi la'o zoi. @parse x@ .zoi. me'oi .'Just'.
-- @x@. gi la'o zoi. @parse x@ .zoi. du la'oi .'Nothing'.
parse :: Notci -> Maybe BardaOpP;
parse x = case (Notci.body x) of {
  Nothing -> Nothing;
  Just bd -> if take (length pfx) bd == pfx then _ else Nothing;
} where {
  pfx = "!mxadm ";
};

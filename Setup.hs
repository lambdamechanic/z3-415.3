import Distribution.Simple
import Distribution.Simple.Setup (ConfigFlags(..))
import System.Directory (makeAbsolute)
import System.FilePath ((</>))

main :: IO ()
main = defaultMainWithHooks simpleUserHooks
  { confHook = \pd flags -> do
      absInclude <- makeAbsolute "vendor/z3-4.15.3/include"
      absLib <- makeAbsolute "vendor/z3-4.15.3/bin"
      let absStatic = absLib </> "libz3.a"
          extraArgs =
            [ "--extra-include-dirs=" ++ absInclude
            , "--extra-lib-dirs=" ++ absLib
            , "--ghc-option=-optl" ++ absStatic
            , "--ghc-option=-optl-Wl,-rpath," ++ absLib
            ]
      let flags' = flags
            { configConfigureArgs = configConfigureArgs flags ++ extraArgs
            }
      confHook simpleUserHooks pd flags'
  }

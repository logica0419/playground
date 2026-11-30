import Data.List (delete)
import System.Directory (removeFile, renameFile)
import System.Environment (getArgs)
import System.IO (hClose, hPutStr, openTempFile)

main = do
  (command : argList) <- getArgs
  dispatch command argList

dispatch :: String -> [String] -> IO ()
dispatch "add" = add
dispatch "view" = view
dispatch "remove" = remove
dispatch "bump" = bump

add :: [String] -> IO ()
add [fileName, todoItem] = appendFile fileName (todoItem ++ "\n")

view :: [String] -> IO ()
view [fileName] = do
  contents <- readFile fileName

  let todoTasks = lines contents
      label n s = show n ++ " - " ++ s
      numberedTasks = zipWith label [0 ..] todoTasks

  putStr $ unlines numberedTasks

remove :: [String] -> IO ()
remove [fileName, numberString] = do
  let number = read numberString

  renameIOTx
    fileName
    ( \contents ->
        let todoTasks = (lines contents)
            target = todoTasks !! number
         in unlines $ delete target todoTasks
    )

bump :: [String] -> IO ()
bump [fileName, numberString] = do
  let number = read numberString

  renameIOTx
    fileName
    ( \contents ->
        let todoTasks = (lines contents)
            target = todoTasks !! number
         in unlines $ target : delete target todoTasks
    )

renameIOTx :: String -> (String -> String) -> IO ()
renameIOTx fileName f = do
  contents <- readFile fileName

  let newContents = f contents

  (tempName, tempHandle) <- openTempFile "." "temp"
  hPutStr tempHandle newContents
  hClose tempHandle
  removeFile fileName
  renameFile tempName fileName

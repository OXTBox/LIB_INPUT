script "LIB_USER_KEYBINDS"
######################################################################################
## USER KEYBINDS, part of LIB_INPUT  (tube k1-01, Opus 3 Dec 2026)
## Command keys a person can change while a game or app runs: one press = one named
## action (F11 = record, F12 = end the recording, Ctrl+S = save ...).
## lib_input = the controls we build into our apps; this = the plain file in the Data folder a person
## edits to override our default keys, no window needed. Commands first (keys that DO something once).
##
##   start using stack "<projects>/LIB_INPUT/livecode/lib_user_keybinds.livecodescript"
##   Keys.Load "SequenceLauncher", tDefaultsFile    -- the app's own defaults, then the user's file
##   on rawKeyDown pKey
##      switch Keys.Action(pKey, "SequenceLauncher")
##         case "record" ...
##
## Files (plain UTF-8 text, one line an action, tabs between columns, # = comment):
##   action TAB keys TAB note [TAB fixed]       keys by name: F11, Ctrl+S, Escape; more than one: F11|Ctrl+R
##   the app's defaults: any file the app ships (LIB_INPUT/keybinds/example_keybinds.txt shows the form)
##   the user's copy:    <Data folder>/Keybinds/<App>_keybinds.txt   (written from the defaults the first
##                       time; delete it to get the defaults back). "fixed" actions cannot be changed.
## Key names: LIB_INPUT/Input/Default/keybind_keys.txt (name, rawKey codes, raylib number, words).
##
##   Keys.Load app, defaults        defaults = a file path or the text itself; the result: empty or why
##   Keys.Action(rawKey [, app])    the action for this key with the modifiers held now (empty: none)
##   Keys.ActionWith(rawKey, mods [, app])   the same with mods given ("Ctrl,Shift"): tests, raylib
##   Keys.Actions([app])  Keys.KeysOf(action [, app])  Keys.Note(action [, app])  Keys.Fixed(action [, app])
##   Keys.Bind action, keys [, app] (saved at once; the result: empty or why)   Keys.Reset [app]
##   Keys.Clashes([app])            key TAB action,action for a key on more than one action
##   Keys.Codes(name)  Keys.NameOf(rawKey)  Keys.Raylib(name)  Keys.Words(keys)
##   Keys.Folder()  Keys.File(app)  Keys.UseFolder path (tests; empty = normal)  Keys.UseTable path
##   Keys.Error()                   why the last handler did nothing
######################################################################################

local sError       -- why the last handler did nothing
local sFolder      -- Keys.UseFolder (tests), else empty
local sTablePath   -- Keys.UseTable, else Input/Default/keybind_keys.txt
local sTableRead   -- true once keybind_keys.txt is read
local sNameCodes   -- [name] = rawKey codes, comma list
local sCodeName    -- [code] = name
local sNameRay     -- [name] = raylib number
local sNameWords   -- [name] = words for people
local sApp         -- the app loaded last (the default for every app parameter)
local sActs        -- [app] = actions in file order, one a line
local sKeys        -- [app][action] = keys now ("F11|Ctrl+R")
local sDefKeys     -- [app][action] = the app's default keys
local sNotes       -- [app][action] = note
local sFixed       -- [app][action] = true
local sLookup      -- [app][combo] = the first action on that combo

function Keys.Error
   return sError
end Keys.Error

-------------------------------------------------------------------- key names
command Keys.UseTable pPath
   put pPath into sTablePath
   put false into sTableRead
end Keys.UseTable

private function keysTablePath
   local tPath
   if sTablePath is not empty then return sTablePath
   put the filename of stack "LIB_USER_KEYBINDS" into tPath
   set the itemDel to "/"
   return item 1 to -3 of tPath & "/Input/Default/keybind_keys.txt"
end keysTablePath

private command keysReadTable
   local tText, tLine, tName, tCode
   if sTableRead is true then exit keysReadTable
   put empty into sNameCodes
   put empty into sCodeName
   put empty into sNameRay
   put empty into sNameWords
   put keysReadFile(keysTablePath()) into tText
   set the itemDel to tab
   repeat for each line tLine in tText
      if tLine is empty or char 1 of tLine is "#" then next repeat
      put item 1 of tLine into tName
      put item 2 of tLine into sNameCodes[tName]
      put item 3 of tLine into sNameRay[tName]
      put item 4 of tLine into sNameWords[tName]
      set the itemDel to ","
      repeat for each item tCode in sNameCodes[tName]
         if sCodeName[tCode] is empty then put tName into sCodeName[tCode]
      end repeat
      set the itemDel to tab
   end repeat
   set the itemDel to ","
   put (the keys of sNameCodes is not empty) into sTableRead
end keysReadTable

-- a name as keybind_keys.txt writes it ("f11" -> "F11"), empty when unknown
private function keysName pName
   local tKey
   keysReadTable
   repeat for each key tKey in sNameCodes
      if tKey is pName then return tKey
   end repeat
   return empty
end keysName

function Keys.Codes pName
   put keysName(pName) into pName
   if pName is empty then return empty
   return sNameCodes[pName]
end Keys.Codes

function Keys.NameOf pRaw
   keysReadTable
   return sCodeName[pRaw]
end Keys.NameOf

function Keys.Raylib pName
   put keysName(pName) into pName
   if pName is empty then return empty
   return sNameRay[pName]
end Keys.Raylib

-- "F11|Ctrl+R" -> "F11 or Ctrl+R" in people's words
function Keys.Words pKeys
   local tOne, tPart, tOut, tWord
   set the itemDel to "|"
   repeat for each item tOne in pKeys
      put empty into tWord
      set the itemDel to "+"
      repeat for each item tPart in tOne
         if keysName(tPart) is not empty and sNameWords[keysName(tPart)] is not empty then
            put sNameWords[keysName(tPart)] & "+" after tWord
         else
            put tPart & "+" after tWord
         end if
      end repeat
      delete the last char of tWord
      set the itemDel to "|"
      if tOut is not empty then put " or " after tOut
      put tWord after tOut
   end repeat
   set the itemDel to ","
   return tOut
end Keys.Words

-- one key as written ("ctrl+shift+f11") -> "Ctrl+Shift+F11" (modifiers in that order), empty when unknown
private function keysCombo pText
   local tPart, tMods, tName, tLow
   set the itemDel to "+"
   repeat for each item tPart in pText
      put word 1 to -1 of tPart into tPart
      if tPart is "Ctrl" or tPart is "Control" then
         put "C" after tMods
      else if tPart is "Alt" or tPart is "Option" then
         put "A" after tMods
      else if tPart is "Shift" then
         put "S" after tMods
      else if tName is empty then
         put keysName(tPart) into tName
         if tName is empty then
            set the itemDel to ","
            return empty
         end if
      else
         set the itemDel to ","
         return empty                       -- two keys that are not modifiers
      end if
   end repeat
   set the itemDel to ","
   if tName is empty then return empty
   return keysMods(tMods) & tName
end keysCombo

-- "CS" / "Ctrl,Shift" -> "Ctrl+Shift+"
private function keysMods pMods
   local tOut
   if pMods contains "C" then put "Ctrl+" after tOut
   if pMods contains "A" then put "Alt+" after tOut
   if pMods contains "S" then put "Shift+" after tOut
   return tOut
end keysMods

-------------------------------------------------------------------- where the user's files are
function Keys.Folder
   local tRoot, tErr
   if sFolder is not empty then return sFolder
   try
      put Data.Root() into tRoot              -- LIB_DATA in use: its Data folder
   catch tErr
      put empty into tRoot
   end try
   if tRoot is empty then
      put specialFolderPath("documents") into tRoot
      if tRoot is empty then put $HOME into tRoot
      put "/Data" after tRoot
   end if
   return tRoot & "/Keybinds"
end Keys.Folder

command Keys.UseFolder pPath
   put pPath into sFolder
end Keys.UseFolder

function Keys.File pApp
   local tName, tChar
   if pApp is empty then put sApp into pApp
   repeat for each char tChar in pApp
      if tChar is among the chars of "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_" then
         put tChar after tName
      else
         put "_" after tName
      end if
   end repeat
   if tName is empty then put "app" into tName
   return Keys.Folder() & "/" & tName & "_keybinds.txt"
end Keys.File

-------------------------------------------------------------------- loading and saving
command Keys.Load pApp, pDefaults
   local tText, tLine, tAct, tUser, tOne, tBad, tTaken
   put empty into sError
   if pApp is empty then return keysFail("no app named")
   keysReadTable
   if sTableRead is not true then return keysFail("no key names: " & keysTablePath())
   if pDefaults contains tab or pDefaults contains return then
      put pDefaults into tText
   else
      if there is not a file pDefaults then return keysFail("no defaults file: " & pDefaults)
      put keysReadFile(pDefaults) into tText
   end if
   put pApp into sApp
   delete variable sActs[pApp]
   delete variable sKeys[pApp]
   delete variable sDefKeys[pApp]
   delete variable sNotes[pApp]
   delete variable sFixed[pApp]
   set the itemDel to tab
   repeat for each line tLine in tText
      if tLine is empty or char 1 of tLine is "#" then next repeat
      put word 1 to -1 of item 1 of tLine into tAct
      if tAct is empty then next repeat
      if tAct is not among the lines of sActs[pApp] then put tAct & return after sActs[pApp]
      put keysClean(item 2 of tLine) into sKeys[pApp][tAct]
      put sKeys[pApp][tAct] into sDefKeys[pApp][tAct]
      put item 3 of tLine into sNotes[pApp][tAct]
      put (word 1 of item 4 of tLine is "fixed") into sFixed[pApp][tAct]
   end repeat
   -- the user's file: its keys win, action by action (never on a fixed one, never an action the app lacks)
   if there is a file Keys.File(pApp) then
      put keysReadFile(Keys.File(pApp)) into tUser
      repeat for each line tLine in tUser
         if tLine is empty or char 1 of tLine is "#" then next repeat
         put word 1 to -1 of item 1 of tLine into tAct
         if tAct is not among the lines of sActs[pApp] then
            put tAct & " " after tBad
            next repeat
         end if
         if sFixed[pApp][tAct] is true then next repeat
         put keysClean(item 2 of tLine) into tOne
         if tOne is empty and item 2 of tLine is not empty then
            put tAct & " " after tBad
         else
            put empty into tTaken
            put keysNotFixed(pApp, tOne, tTaken) into tOne
            if tTaken is not empty then put tAct & "(" & word 1 to -1 of tTaken & " is fixed) " after tBad
            put tOne into sKeys[pApp][tAct]
         end if
      end repeat
   else
      Keys.Save pApp                          -- the first time: the user gets a copy to edit
   end if
   set the itemDel to ","
   keysBuild pApp
   if tBad is not empty then
      put "the user's file has lines this app does not know or keys with no name, left out: " & word 1 to -1 of tBad into sError
   end if
   return empty
end Keys.Load

-- "f11 | ctrl+r" -> "F11|Ctrl+R"; keys with no name are dropped (empty when none is left)
private function keysClean pKeys
   local tOne, tOut, tC
   set the itemDel to "|"
   repeat for each item tOne in pKeys
      put keysCombo(word 1 to -1 of tOne) into tC
      if tC is not empty and tC is not among the items of tOut then put tC & "|" after tOut
   end repeat
   delete the last char of tOut
   set the itemDel to tab
   return tOut
end keysClean

-- fixed actions claim their keys first, so no file can take Escape away from "next"
private command keysBuild pApp
   local tAct, tOne, tPass
   delete variable sLookup[pApp]
   repeat with tPass = 1 to 2
      repeat for each line tAct in sActs[pApp]
         if (sFixed[pApp][tAct] is true) is not (tPass is 1) then next repeat
         set the itemDel to "|"
         repeat for each item tOne in sKeys[pApp][tAct]
            if sLookup[pApp][tOne] is empty then put tAct into sLookup[pApp][tOne]
         end repeat
         set the itemDel to ","
      end repeat
   end repeat
end keysBuild

-- a changeable action's keys without any key a fixed action holds; pDropped gets what was taken out
private function keysNotFixed pApp, pKeys, @pDropped
   local tOne, tOut, tAct, tTaken
   set the itemDel to "|"
   repeat for each item tOne in pKeys
      put false into tTaken
      repeat for each line tAct in sActs[pApp]
         if sFixed[pApp][tAct] is true and tOne is among the items of sKeys[pApp][tAct] then put true into tTaken
      end repeat
      if tTaken then
         put tOne & " " after pDropped
      else
         put tOne & "|" after tOut
      end if
   end repeat
   delete the last char of tOut
   return tOut
end keysNotFixed

command Keys.Save pApp
   local tText, tAct, tFile
   if pApp is empty then put sApp into pApp
   put "# " & pApp & " keybinds (LIB_INPUT user keybinds): action TAB keys TAB note. Keys by name: F11, Ctrl+S, Escape;" & return & \
         "# more than one: F11|Ctrl+R. Change the keys column only. 'fixed' lines cannot be changed." & return & \
         "# Delete this file to get the app's defaults back. Key names: LIB_INPUT/Input/Default/keybind_keys.txt" & return into tText
   repeat for each line tAct in sActs[pApp]
      put tAct & tab & sKeys[pApp][tAct] & tab & sNotes[pApp][tAct] after tText
      if sFixed[pApp][tAct] is true then put tab & "fixed" after tText
      put return after tText
   end repeat
   put Keys.File(pApp) into tFile
   if not keysMakeFolder(Keys.Folder()) then return keysFail("could not make the folder " & Keys.Folder())
   put textEncode(tText, "UTF-8") into URL ("binfile:" & tFile)
   if the result is not empty then return keysFail("could not save " & tFile & ": " & the result)
   return empty
end Keys.Save

-------------------------------------------------------------------- asking and changing
function Keys.Action pRaw, pApp
   local tMods
   if the controlKey is down then put "C" after tMods
   if the optionKey is down then put "A" after tMods
   if the shiftKey is down then put "S" after tMods
   return Keys.ActionWith(pRaw, tMods, pApp)
end Keys.Action

-- pMods: "Ctrl,Shift" or the letters "CS"; Shift on a letter is a modifier like any other
function Keys.ActionWith pRaw, pMods, pApp
   local tName, tM
   if pApp is empty then put sApp into pApp
   put Keys.NameOf(pRaw) into tName
   if tName is empty then return empty
   if pMods contains "Ctrl" or pMods contains "Control" or pMods contains "C" then put "C" after tM
   if pMods contains "Alt" or pMods contains "A" then put "A" after tM
   if pMods contains "Shift" or pMods contains "S" then put "S" after tM
   return sLookup[pApp][keysMods(tM) & tName]
end Keys.ActionWith

function Keys.Actions pApp
   if pApp is empty then put sApp into pApp
   return line 1 to -1 of sActs[pApp]
end Keys.Actions

function Keys.KeysOf pAction, pApp
   if pApp is empty then put sApp into pApp
   return sKeys[pApp][pAction]
end Keys.KeysOf

function Keys.Note pAction, pApp
   if pApp is empty then put sApp into pApp
   return sNotes[pApp][pAction]
end Keys.Note

function Keys.Fixed pAction, pApp
   if pApp is empty then put sApp into pApp
   return sFixed[pApp][pAction] is true
end Keys.Fixed

-- new keys for one action, saved at once. Refused: a fixed action, a key with no name, a fixed action's key.
-- Another action on the same key is allowed and said (Keys.Clashes): the line higher in the file wins.
command Keys.Bind pAction, pKeys, pApp
   local tClean, tOne, tAct
   put empty into sError
   if pApp is empty then put sApp into pApp
   if pAction is not among the lines of sActs[pApp] then return keysFail("no action " & pAction & " in " & pApp)
   if sFixed[pApp][pAction] is true then return keysFail(pAction & " is fixed")
   set the itemDel to tab
   put keysClean(pKeys) into tClean
   set the itemDel to ","
   if tClean is empty and pKeys is not empty then return keysFail("no key named " & pKeys)
   set the itemDel to "|"
   repeat for each item tOne in tClean
      repeat for each line tAct in sActs[pApp]
         if sFixed[pApp][tAct] is true and tOne is among the items of sKeys[pApp][tAct] then
            set the itemDel to ","
            return keysFail(tOne & " belongs to " & tAct & " (fixed)")
         end if
      end repeat
   end repeat
   set the itemDel to ","
   put tClean into sKeys[pApp][pAction]
   keysBuild pApp
   Keys.Save pApp
   return the result
end Keys.Bind

command Keys.Reset pApp
   local tAct
   if pApp is empty then put sApp into pApp
   repeat for each line tAct in sActs[pApp]
      put sDefKeys[pApp][tAct] into sKeys[pApp][tAct]
   end repeat
   keysBuild pApp
   Keys.Save pApp
   return the result
end Keys.Reset

function Keys.Clashes pApp
   local tAct, tOne, tOn, tOut, tKey
   if pApp is empty then put sApp into pApp
   repeat for each line tAct in sActs[pApp]
      set the itemDel to "|"
      repeat for each item tOne in sKeys[pApp][tAct]
         put tAct & "," after tOn[tOne]
      end repeat
   end repeat
   set the itemDel to ","
   repeat for each key tKey in tOn
      delete the last char of tOn[tKey]
      if the number of items of tOn[tKey] > 1 then put tKey & tab & tOn[tKey] & return after tOut
   end repeat
   delete the last char of tOut
   sort lines of tOut
   return tOut
end Keys.Clashes

-------------------------------------------------------------------- small helpers
private function keysFail pWhy
   put pWhy into sError
   return pWhy
end keysFail

private function keysReadFile pPath
   local tData
   if there is not a file pPath then return empty
   put URL ("binfile:" & pPath) into tData
   put textDecode(tData, "UTF-8") into tData
   replace numToCodepoint(13) & numToCodepoint(10) with return in tData
   replace numToCodepoint(13) with return in tData
   return tData
end keysReadFile

private function keysMakeFolder pPath
   local tSoFar, tPart
   if there is a folder pPath then return true
   set the itemDel to "/"
   repeat for each item tPart in pPath
      put tPart after tSoFar
      if tSoFar is not empty and there is not a folder tSoFar then create folder tSoFar
      put "/" after tSoFar
   end repeat
   set the itemDel to ","
   return there is a folder pPath
end keysMakeFolder

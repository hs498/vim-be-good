local sqlite = require("sqlite")
local M = {}
local db = sqlite({uri = vim.fn.stdpath("data") .. "/scoresDb.db"})

local function dbConnectionExists()
    return db:exists("scores")
end

local function createDb()
    db:create("scores", {
	id = true,
	date = "text", 
	score = "real",
	gameMode = "text",
    })
end

function M.saveScore(score1,gameMode2)
      db:open()
      
      if not dbConnectionExists() then
         createDb()
      end
      db:insert("scores",{date=os.date("%c"),score=score1,gameMode=gameMode2})
      db:close()
end
  
return M 



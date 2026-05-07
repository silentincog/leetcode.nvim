return {
  'kawre/leetcode.nvim',
  enabled = true,
  lazy = vim.fn.argv()[1] ~= 'lc',
  cmd = 'Leet',
  dependencies = {
    -- include a picker of your choice, see picker section for more details
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
  },
  opts = {
    arg = 'lc',
  },
  config = function(_,opts)
    require('leetcode').setup(opts)

    local commands=require('leetcode.command')
    local prefix='\\l'
    local mapOpts={silent=true,remap=false}
    local function mergedOpts(descOpt)
      return vim.tbl_extend("force",mapOpts,{desc=descOpt})
    end

    vim.keymap.set('n' , prefix.."rq" , function() commands.q_run() end , mergedOpts("Run Solution") )
    vim.keymap.set('n' , prefix.."sq" , function() commands.q_submit() end , mergedOpts("Submit Solution") )
    vim.keymap.set('n' , prefix.."pi" , function() commands.info() end , mergedOpts("Get Problem Info") )
    vim.keymap.set('n' , prefix.."ph" , function() commands.hints() end , mergedOpts("Get Hints") )
    vim.keymap.set('n' , prefix.."cl" , function() commands.change_lang() end , mergedOpts("Change Language") )
    vim.keymap.set('n' , prefix.."lp" , function() commands.problems() end , mergedOpts("List Problems") )
    vim.keymap.set('n' , prefix.."rs" , function() commands.restore() end , mergedOpts("Restore") )
    vim.keymap.set('n' , prefix.."ls" , function() commands.last_submit() end , mergedOpts("Last Submit") )
  end,
}

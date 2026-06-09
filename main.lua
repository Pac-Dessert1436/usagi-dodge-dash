function _config()
  return { name = "Usagi Dodge Dash", game_id = "com.usagiengine.dodgedash" }
end

function _init()
  State = {
    game_state = "title",
    player = {
      x = 0,
      y = 0,
      w = 25,
      h = 25
    },
    enemies = {},
    score = 0,
    lives = 5,
    enemy_spawn_timer = 0,
    enemy_spawn_interval = 0.5
  }
  reset_player()
end

function reset_player()
  State.player.x = (usagi.GAME_W - State.player.w) / 2
  State.player.y = usagi.GAME_H - State.player.h - 10
end

function spawn_enemy()
  local x = math.random(10, usagi.GAME_W - 10)
  local radius = math.random(5, 15)
  local speed = math.random(100, 250)
  
  local colors = {
    gfx.COLOR_DARK_PURPLE,
    gfx.COLOR_ORANGE,
    gfx.COLOR_DARK_BLUE,
    gfx.COLOR_PINK,
    gfx.COLOR_YELLOW,
    gfx.COLOR_INDIGO
  }
  local color = colors[math.random(#colors)]
  
  table.insert(State.enemies, {
    x = x,
    y = -radius,
    r = radius,
    speed = speed,
    color = color
  })
end

function _update(dt)
  if State.game_state == "playing" then
    local player_speed = 200
    if input.held(input.LEFT) then
      State.player.x -= player_speed * dt
    end
    if input.held(input.RIGHT) then
      State.player.x += player_speed * dt
    end
    State.player.x = util.clamp(State.player.x, 0, usagi.GAME_W - State.player.w)
    State.enemy_spawn_timer += dt
    if State.enemy_spawn_timer >= State.enemy_spawn_interval then
      State.enemy_spawn_timer = 0
      spawn_enemy()
    end
    
    State.enemy_spawn_interval = math.max(0.15, 0.5 - State.score / 100)
  end
  
  for i = #State.enemies, 1, -1 do
    local enemy = State.enemies[i]
    
    if State.game_state == "playing" then
      enemy.y += enemy.speed * dt
    end
    
    if enemy.y - enemy.r > usagi.GAME_H then
      State.score += 10
      table.remove(State.enemies, i)
    else
      if util.circ_rect_overlap(
        {x = enemy.x, y = enemy.y, r = enemy.r},
        {x = State.player.x, y = State.player.y, w = State.player.w, h = State.player.h}
      ) then
        State.lives -= 1
        table.remove(State.enemies, i)
        
        if State.lives <= 0 then
          State.game_state = "game_over"
        end
      end
    end
  end
  
  if State.game_state == "playing" and input.pressed(input.BTN2) then
    State.game_state = "paused"
  end
  
  if input.pressed(input.BTN1) then
    if State.game_state == "title" then
      State.game_state = "playing"
      State.score = 0
      State.lives = 5
      State.enemy_spawn_timer = 0
      State.enemy_spawn_interval = 0.5
      State.enemies = {}
      reset_player()
    elseif State.game_state == "paused" then
      State.game_state = "playing"
    end
  end
  
  if State.game_state == "game_over" then
    if input.pressed(input.BTN1) then
      State.game_state = "playing"
      State.score = 0
      State.lives = 5
      State.enemy_spawn_timer = 0
      State.enemy_spawn_interval = 0.5
      State.enemies = {}
      reset_player()
    elseif input.pressed(input.BTN3) then
      usagi.quit()
    end
  end
end

function _draw(dt)
  gfx.clear(gfx.COLOR_BLUE)
  
  for _, enemy in ipairs(State.enemies) do
    gfx.circ_fill(enemy.x, enemy.y, enemy.r, enemy.color)
  end
  
  gfx.rect_fill(State.player.x, State.player.y, State.player.w, State.player.h, gfx.COLOR_GREEN)
  
  gfx.text("Score: " .. State.score, 10, 10, gfx.COLOR_WHITE)
  gfx.text("Lives: " .. State.lives, usagi.GAME_W - 60, 10, gfx.COLOR_WHITE)
  
  local center_x = usagi.GAME_W / 2
  local center_y = usagi.GAME_H / 2
  
  if State.game_state == "title" then
    gfx.text_ex("DODGE DASH", center_x - 70, center_y - 60, 2, 0, gfx.COLOR_WHITE, 1)
    gfx.text("Use LEFT & RIGHT arrows to move", center_x - 100, center_y - 30, gfx.COLOR_WHITE)
    gfx.text("Dodge the falling circles", center_x - 90, center_y - 20, gfx.COLOR_WHITE)
    gfx.text("Survive as long as you can!", center_x - 95, center_y - 10, gfx.COLOR_WHITE)
    gfx.text("Press Z/BTN1 to start", center_x - 70, center_y + 15, gfx.COLOR_TRUE_WHITE)
  elseif State.game_state == "paused" then
    gfx.text_ex("PAUSED", center_x - 35, center_y - 20, 2, 0, gfx.COLOR_WHITE, 1)
    gfx.text("Press Z/BTN1 to resume", center_x - 70, center_y + 10, gfx.COLOR_WHITE)
  elseif State.game_state == "game_over" then
    gfx.text_ex("GAME OVER", center_x - 55, center_y - 30, 2, 0, gfx.COLOR_WHITE, 1)
    gfx.text("Press C/BTN3 to exit the game", center_x - 85, center_y + 5, gfx.COLOR_WHITE)
    gfx.text("Press Z/BTN1 to restart", center_x - 75, center_y + 20, gfx.COLOR_WHITE)
  end
end
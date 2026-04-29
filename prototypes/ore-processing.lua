-- ##############################################################################################
local recipe = data.raw.recipe
local furnace = data.raw.furnace
local res = data.raw.resource
-- local add_results = CTDmod.lib.recipe.add_results
-- ----------------------------------------------------------------------------------------------

-- ##############################################################################################
-- ДОБЫЧА РУДЫ (добавляем содержание камня в руды) / Реализовать требование жидкостей при добыче!
-- ----------------------------------------------------------------------------------------------
if mods ["angelsrefining"] and mods ["angelssmelting"] and mods ["bobplates"] then
        -- Сапфиритовая руда
    local ore1 = res["angels-ore1"]
    if ore1 and ore1.minable then
        if ore1.minable.results then
            -- ore1.minable.required_fluid = "water"
            -- ore1.minable.fluid_amount = 100
            table.insert(ore1.minable.results,
                {type = "item", name = "stone", amount = 1, probability = 0.25}
            )
        end
    end

        -- Дживолитовая руда
    local ore2 = res["angels-ore2"]
    if ore2 and ore2.minable then
        if ore2.minable.results then
            -- ore2.minable.required_fluid = "steam"
            -- ore2.minable.fluid_amount = 200
            table.insert(ore2.minable.results,
                {type = "item", name = "stone", amount = 1, probability = 0.25}
            )
        end
    end

        -- Стиратитовая руда
    local ore3 = res["angels-ore3"]
    if ore3 and ore3.minable then
        if ore3.minable.results then
            -- ore3.minable.required_fluid = "water"
            -- ore3.minable.fluid_amount = 150
            table.insert(ore3.minable.results,
                {type = "item", name = "stone", amount = 1, probability = 0.25}
            )
        end
    end

        -- Кротиниевая руда
    local ore4 = res["angels-ore4"]
    if ore4 and ore4.minable then
        if ore4.minable.results then
            -- ore4.minable.required_fluid = "steam"
            -- ore4.minable.fluid_amount = 250
            table.insert(ore4.minable.results,
                {type = "item", name = "stone", amount = 1, probability = 0.25}
            )
        end
    end

        -- Рубитовая руда
    local ore5 = res["angels-ore5"]
    if ore5 and ore5.minable then
        if ore5.minable.results then
            -- ore5.minable.required_fluid = "steam"
            -- ore5.minable.fluid_amount = 200
            table.insert(ore5.minable.results,
                {type = "item", name = "stone", amount = 1, probability = 0.25}
            )
        end
    end

        -- Бобмониевая руда
    local ore6 = res["angels-ore6"]
    if ore6 and ore6.minable then
        if ore6.minable.results then
            -- ore6.minable.required_fluid = "water"
            -- ore6.minable.fluid_amount = 250
            table.insert(ore6.minable.results,
                {type = "item", name = "stone", amount = 1, probability = 0.25}
            )
        end
    end

        -- Уголь
    local coal = res["coal"]
    if coal and coal.minable then
        if coal.minable.results then
            table.insert(coal.minable.results,
                {type = "item", name = "stone", amount = 1, probability = 0.05}
            )
        elseif coal.minable.result then
            coal.minable.results = {
                {type = "item", name = "coal", amount = 1, probability = 1},
                {type = "item", name = "stone", amount = 1, probability = 0.05}
            }
            coal.minable.result = nil
        end
    end
-- ----------------------------------------------------------------------------------------------
-- ДРОБЛЕНИЕ РУДЫ
-- ----------------------------------------------------------------------------------------------
    local ores = {"angels-ore1", "angels-ore2", "angels-ore3", "angels-ore4", "angels-ore5", "angels-ore6"}
    local disable_hand = {["angels-ore1"] = true, ["angels-ore3"] = true}

    for _, ore in ipairs(ores) do
        local crushed = ore .. "-crushed"

            -- Отключаем ручное дробление
        if disable_hand[ore] then
            recipe[ore .. "-crushed-hand"].enabled = false
        end

            -- Настраиваем основное дробление
        recipe[crushed].energy_required = 1
        recipe[crushed].ingredients = {{type = "item", name = ore, amount = 2}}
        recipe[crushed].results = {
            {type = "item", name = ore .. "-crushed", amount = 2},
            {type = "item", name = "angels-stone-crushed", amount = 1, probability = 0.25}
        }
    end

    --     -- Дробление сапфиритовой руды
    -- recipe["angels-ore1-crushed-hand"].enabled = false
    -- recipe["angels-ore1-crushed"].energy_required = 1
    -- recipe["angels-ore1-crushed"].ingredients = {{type = "item", name = "angels-ore1", amount = 2}}
    -- recipe["angels-ore1-crushed"].results = {
    --     {type = "item", name = "angels-ore1-crushed", amount = 2},
    --     {type = "item", name = "angels-stone-crushed", amount = 1, probability = 0.25}
    -- }

    --     -- Дробление дживолитовой руды
    -- recipe["angels-ore2-crushed"].energy_required = 1
    -- recipe["angels-ore2-crushed"].ingredients = {{type = "item", name = "angels-ore2", amount = 2}}
    -- recipe["angels-ore2-crushed"].results = {
    --     {type = "item", name = "angels-ore2-crushed", amount = 2},
    --     {type = "item", name = "angels-stone-crushed", amount = 1, probability = 0.25}
    -- }

    --     -- Дробление стиратитовой руды
    -- recipe["angels-ore3-crushed-hand"].enabled = false
    -- recipe["angels-ore3-crushed"].energy_required = 1
    -- recipe["angels-ore3-crushed"].ingredients = {{type = "item", name = "angels-ore3", amount = 2}}
    -- recipe["angels-ore3-crushed"].results = {
    --     {type = "item", name = "angels-ore3-crushed", amount = 2},
    --     {type = "item", name = "angels-stone-crushed", amount = 1, probability = 0.25}
    -- }

    --     -- Дробление кротиниевой руды
    -- recipe["angels-ore4-crushed"].energy_required = 1
    -- recipe["angels-ore4-crushed"].ingredients = {{type = "item", name = "angels-ore4", amount = 2}}
    -- recipe["angels-ore4-crushed"].results = {
    --     {type = "item", name = "angels-ore4-crushed", amount = 2},
    --     {type = "item", name = "angels-stone-crushed", amount = 1, probability = 0.25}
    -- }

    --     -- Дробление рубитовой руды
    -- recipe["angels-ore5-crushed"].energy_required = 1
    -- recipe["angels-ore5-crushed"].ingredients = {{type = "item", name = "angels-ore5", amount = 2}}
    -- recipe["angels-ore5-crushed"].results = {
    --     {type = "item", name = "angels-ore5-crushed", amount = 2},
    --     {type = "item", name = "angels-stone-crushed", amount = 1, probability = 0.25}
    -- }

    --     -- Дробление бобмониевой руды
    -- recipe["angels-ore6-crushed"].energy_required = 1
    -- recipe["angels-ore6-crushed"].ingredients = {{type = "item", name = "angels-ore6", amount = 2}}
    -- recipe["angels-ore6-crushed"].results = {
    --     {type = "item", name = "angels-ore6-crushed", amount = 2},
    --     {type = "item", name = "angels-stone-crushed", amount = 1, probability = 0.25}
    -- }
-- ----------------------------------------------------------------------------------------------
-- ПЕРЕПЛАВКА В ПЕЧАХ
-- ----------------------------------------------------------------------------------------------
    furnace["stone-furnace"].result_inventory_size = 2
    furnace["steel-furnace"].result_inventory_size = 2
    furnace["electric-furnace"].result_inventory_size = 2
    -- furnace["electric-furnace-2"].result_inventory_size = 2
    -- furnace["electric-furnace-3"].result_inventory_size = 2

        -- Переплавка дробленной сапфиритовой руды в печах
    recipe["iron-plate"].energy_required = 7
    recipe["iron-plate"].ingredients = {{type = "item", name = "angels-ore1-crushed", amount = 3}}
    recipe["iron-plate"].results = {
        {type = "item", name = "iron-plate", amount = 2},
        {type = "item", name = "angels-slag", amount = 1, probability = 0.5}
    }
    recipe["iron-plate"].main_product = "iron-plate"

        -- Переплавка дробленной дживолитовой руды в печах
    data:extend(
        {
            {
                type = "recipe",
                name = "iron-plate-from-angels-ore2-crushed",
                category = "smelting",
                subgroup = "angels-iron-casting",
                energy_required = 7,
                enable = true,
                ingredients = {{type = "item", name = "angels-ore2-crushed", amount = 3}},
                results = {
                    {type = "item", name = "iron-plate", amount = 2},
                    {type = "item", name = "angels-slag", amount = 1, probability = 0.5}
                },
                main_product = "iron-plate"
            }
        }
    )

        -- Переплавка дробленной стиратитовой руды в печах
    recipe["copper-plate"].energy_required = 7
    recipe["copper-plate"].ingredients = {{type = "item", name = "angels-ore3-crushed", amount = 3}}
    recipe["copper-plate"].results = {
        {type = "item", name = "copper-plate", amount = 2},
        {type = "item", name = "angels-slag", amount = 1, probability = 0.5}
    }
    recipe["copper-plate"].main_product = "copper-plate"

        -- Переплавка дробленной кротиниевой руды в печах
    data:extend(
        {
            {
                type = "recipe",
                name = "copper-plate-from-angels-ore4-crushed",
                category = "smelting",
                subgroup = "angels-copper-casting",
                energy_required = 7,
                enable = true,
                ingredients = {{type = "item", name = "angels-ore4-crushed", amount = 3}},
                results = {
                    {type = "item", name = "copper-plate", amount = 2},
                    {type = "item", name = "angels-slag", amount = 1, probability = 0.5}
                },
                main_product = "copper-plate"
            }
        }
    )
        -- Переплавка дробленной рубитовой руды в печах
    data:extend(
        {
            {
                type = "recipe",
                name = "angels-plate-lead-from-angels-ore5-crushed",
                category = "smelting",
                subgroup = "angels-lead-casting",
                energy_required = 7,
                enable = true,
                ingredients = {{type = "item", name = "angels-ore5-crushed", amount = 3}},
                results = {
                    {type = "item", name = "bob-lead-plate", amount = 2},
                    {type = "item", name = "angels-slag", amount = 1, probability = 0.5}
                },
                main_product = "bob-lead-plate"
            }
        }
    )
        -- Переплавка дробленной бобмониевой руды в печах
    data:extend(
        {
            {
                type = "recipe",
                name = "angels-plate-tin-from-angels-ore6-crushed",
                category = "smelting",
                subgroup = "angels-tin-casting",
                energy_required = 7,
                enable = true,
                ingredients = {{type = "item", name = "angels-ore6-crushed", amount = 3}},
                results = {
                    {type = "item", name = "bob-tin-plate", amount = 2},
                    {type = "item", name = "angels-slag", amount = 1, probability = 0.5}
                },
                main_product = "bob-tin-plate"
            }
        }
    )
end
-- ----------------------------------------------------------------------------------------------
--------------------------------------
-- CONFIGURACIÓN INICIAL
--------------------------------------

display.setDefault("background", 0.85, 0.75, 0.95)

--------------------------------------
-- TITULO
--------------------------------------

local titulo = display.newText({
    text = "Calculadora de IMC",
    x = display.contentCenterX,
    y = 40,
    font = native.systemFontBold,
    fontSize = 28
})
titulo:setFillColor(1)

--------------------------------------
-- CAMPOS DE ENTRADA
--------------------------------------

local peso = native.newTextField(display.contentCenterX, 110, 260, 50)
peso.placeholder = "Peso (kg)"
peso.inputType = "decimal"
peso.size = 28

local altura = native.newTextField(display.contentCenterX, 180, 260, 50)
altura.placeholder = "Altura (ej. 1.70)"
altura.inputType = "decimal"
altura.size = 28

--------------------------------------
-- TEXTO RESULTADO
--------------------------------------

local resultado = display.newText({
    text = "IMC: --",
    x = display.contentCenterX,
    y = 250,
    font = native.systemFont,
    fontSize = 22
})
resultado:setFillColor(0, 0, 0)

--------------------------------------
-- FUNCIÓN PARA CALCULAR IMC
--------------------------------------

local function calcularIMC()

    -- Permitir coma o punto decimal
    local textoPeso = peso.text:gsub(",", ".")
    local textoAltura = altura.text:gsub(",", ".")

    local p = tonumber(textoPeso)
    local h = tonumber(textoAltura)

    -- Validaciones
    if peso.text == "" or altura.text == "" then
        resultado.text = "Completa todos los campos"
        return
    end

    if not p or not h then
        resultado.text = "Usa solo números"
        return
    end

    if h <= 0 then
        resultado.text = "Altura inválida"
        return
    end

    -- Cálculo del IMC
    local imc = p / (h * h)
    imc = math.floor(imc * 10) / 10

    -- Clasificación
    local categoria = ""

    if imc < 18.5 then
        categoria = "Bajo peso"
    elseif imc < 25 then
        categoria = "Peso normal"
    elseif imc < 30 then
        categoria = "Sobrepeso"
    else
        categoria = "Obesidad"
    end

    resultado.text = "IMC: " .. imc .. " (" .. categoria .. ")"

end

--------------------------------------
-- FUNCIÓN PARA LIMPIAR CAMPOS
--------------------------------------

local function limpiar()

    peso.text = ""
    altura.text = ""
    resultado.text = "IMC: --"

end

--------------------------------------
-- BOTÓN CALCULAR
--------------------------------------

local btnCalcular = display.newText({
    text = "Calcular IMC",
    x = display.contentCenterX,
    y = 320,
    font = native.systemFontBold,
    fontSize = 24
})

btnCalcular:setFillColor(0, 1, 0)
btnCalcular:addEventListener("tap", calcularIMC)

--------------------------------------
-- BOTÓN LIMPIAR
--------------------------------------

local btnLimpiar = display.newText({
    text = "Limpiar",
    x = display.contentCenterX,
    y = 370,
    font = native.systemFontBold,
    fontSize = 22
})

btnLimpiar:setFillColor(1, 1, 0)
btnLimpiar:addEventListener("tap", limpiar)
-- MostrarPista.lua
-- Coloca este Script dentro de la pieza CartelTexto.

-- Objetos que utilizará el script
local cartel = script.Parent
local texto = cartel.SurfaceGui.TextLabel
local jugadores = game:GetService("Players")

-- Configuración de la pista
local distanciaMaxima = 25
local mensaje = "PISTA: busca la llave en recepción"

-- Repetimos la comprobación durante todo el juego
while true do
	local hayJugadorCerca = false

	-- Revisamos todos los jugadores
	for _, jugador in ipairs(jugadores:GetPlayers()) do
		local personaje = jugador.Character
		local raiz = personaje and personaje:FindFirstChild("HumanoidRootPart")

		if raiz then
			local distancia = (raiz.Position - cartel.Position).Magnitude

			if distancia <= distanciaMaxima then
				hayJugadorCerca = true
				break
			end
		end
	end

	-- Enseñamos u ocultamos la pista
	if hayJugadorCerca then
		texto.Text = mensaje
	else
		texto.Text = ""
	end

	task.wait(0.1)
end

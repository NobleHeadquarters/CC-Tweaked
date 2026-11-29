local sensor = peripheral.find("altitude_sensor")

local lastHeight = 0

while true do
    local val = lastHeight - sensor.getHeight()
    if val < 0 then val = 0 end
    if val > 15 then val = 15 end
    redstone.setAnalogOutput("back", val)
    lastHeight = sensor.getHeight()
    os.sleep(0.5)
end
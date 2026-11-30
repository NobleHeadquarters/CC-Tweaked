local sensor = peripheral.find("altitude_sensor")
local modem = peripheral.find("modem")

rednet.open(peripheral.getName(modem))

local signalTrim = 0

while true do
    local id, setHeight = rednet.receive("altitude")
    local val = math.floor(setHeight) - 5 - math.floor(sensor.getHeight())
    local val = val + signalTrim
    if val < 0 then val = 0 end
    if val > 15 then val = 15 end
    
    redstone.setAnalogOutput("back", val)
    print()
    print("Current signal strength is " .. val)
    print("Current altitude is " .. math.floor(sensor.getHeight()))
    print("Goal altitude is " .. math.floor(setHeight) - 5)
    local difference = math.floor(setHeight) - 5 - math.floor(sensor.getHeight()) 
    print("Blocks to goal is " .. difference)

    lastHeight = sensor.getHeight()

    if math.abs(difference) > 2 then
        if difference > 0 then
            signalTrim = signalTrim + 1
        elseif difference < 0 then
            signalTrim = signalTrim - 1
        end
        if signalTrim < -15 then signalTrim = -15 end
        if signalTrim > 15 then signalTrim = 15 end
        print("Adjusted signal trim to: " .. signalTrim)
    end
end

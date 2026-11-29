local sensor = peripheral.find("altitude_sensor")

local setHeight = 130

local lastHeight = setHeight

local signalTrim = 0

while true do
    local val = setHeight - sensor.getHeight()
    local val = val + signalTrim
    if val < 0 then val = 0 end
    if val > 15 then val = 15 end
    
    redstone.setAnalogOutput("back", val + signalTrim)
    print("Current signal strength is: " .. val)

    lastHeight = sensor.getHeight()
    os.sleep(1)
    if math.abs(setHeight - sensor.getHeight()) > 2 then
        if setHeight - sensor.getHeight() > 0 then
            signalTrim = signalTrim + 1
        elseif setHeight - sensor.getHeight() < 0 then
            signalTrim = signalTrim - 1
        end
        if signalTrim < -15 then signalTrim = -15 end
        if signalTrim > 15 then signalTrim = 15 end
        print("Adjusted signal trim to: " .. signalTrim)
    end
end

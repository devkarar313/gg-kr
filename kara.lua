-- سكريتق يتخذ المدخلات منك
function customMoneyChanger()
    gg.setVisible(false)
    
    -- طلب المدخلات من المستخدم
    local currentMoney = gg.prompt({
        "💰 أدخل فلوسك الحالية:",
        "🎯 أدخل القيمة الجديدة التي تريدها:"
    }, {
        "400",    -- قيمة افتراضية
        "5000"    -- قيمة افتراضية
    })
    
    -- تحقق إذا ضغط المستخدم إلغاء
    if currentMoney == nil then
        gg.toast("❌ تم الإلغاء")
        return
    end
    
    -- حول القيم إلى أرقام
    local current = tonumber(currentMoney[1])
    local new = tonumber(currentMoney[2])
    
    if current and new then
        gg.clearResults()
        gg.toast("يبحث عن: " .. current)
        
        -- البحث عن القيمة الحالية
        gg.searchNumber(current, gg.TYPE_DWORD)
        local results = gg.getResults(100)
        
        if #results > 0 then
            -- التعديل على النتائج
            for i, v in ipairs(results) do
                v.value = new
            end
            gg.setValues(results)
            gg.toast("✅ تم تغيير " .. #results .. " قيمة من " .. current .. " إلى " .. new)
        else
            gg.toast("❌ لم أجد القيمة " .. current)
        end
    else
        gg.toast("⚠️ أدخل أرقام صحيحة")
    end
end

-- تشغيل السكريتق
customMoneyChanger()

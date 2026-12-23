if SERVER then
    timer.Create("EDA_EnforceNoCollideLoop", 0.2, 0, function()
        for _, ent in ipairs(ents.FindByClass("prop_ragdoll")) do
            if IsValid(ent) then
                if ent:GetCollisionGroup() ~= COLLISION_GROUP_DEBRIS_TRIGGER then
                    ent:SetCollisionGroup(COLLISION_GROUP_DEBRIS_TRIGGER)
                end
                if IsValid(ent:GetOwner()) and ent:GetOwner():IsPlayer() then
                    ent:SetOwner(NULL)
                end
            end
        end
    end)
end

hook.Add("PhysgunPickup", "000_AllowRagdollPhysgun", function(ply, ent)
    if IsValid(ent) and ent:GetClass() == "prop_ragdoll" then
        return true
    end
end)
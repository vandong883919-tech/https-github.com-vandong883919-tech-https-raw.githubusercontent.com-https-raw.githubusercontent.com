-- Script giảm lag cơ bản cho Roblox
print("REZHUB của bạn đang kích hoạt...")

-- Tự động giảm chất lượng đồ họa của các hiệu ứng
local lighting = game:GetService("Lighting")
lighting.GlobalShadows = false
lighting.FogEnd = 9e9

for _, v in pairs(workspace:GetDescendants()) do
    if v:IsA("Part") or v:IsA("MeshPart") then
        v.Material = Enum.Material.SmoothPlastic -- Biến mọi thứ thành nhựa mịn để mượt hơn
    elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
        v:Destroy() -- Xóa bỏ các hiệu ứng hạt gây lag
    end
end

print("Đã tối ưu hóa đồ họa thành công!")

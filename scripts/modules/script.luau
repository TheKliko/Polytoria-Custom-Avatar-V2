local module = {
    characterPivotOffsets = {
        Vector3.New(0, 0.35, 0),  -- Head
        Vector3.New(0, 0.3, 0),  -- Torso
        Vector3.New(0.6, 0, 0),  -- LeftArm. Up and Right are swapped, because the attachment is rotated
        Vector3.New(0.6, 0, 0),  -- RightArm. Up and Right are swapped, because the attachment is rotated
        Vector3.New(0.1, -0.15, 0),  -- LeftLeg
        Vector3.New(-0.1, -0.15, 0)  -- RightLeg
    }
}

return module
function output = customConv(I, kernel, pad_type)
    if nargin < 3
        pad_type = 0;
    end
    kernel = rot90(kernel, 2);

    I = im2double(I);
    
    [iH, iW, nC] = size(I);
    [kH, kW] = size(kernel);
    
    padH = floor(kH/2);
    padW = floor(kW/2);
    
    output = zeros(size(I));

    for c = 1:nC
        padded = padarray(I(:,:,c), [padH padW], pad_type, 'both');
        for i = 1:iH
            for j = 1:iW
                region = padded(i:i+kH-1, j:j+kW-1);
                output(i,j,c) = sum(sum(region .* kernel));
            end
        end
    end
end
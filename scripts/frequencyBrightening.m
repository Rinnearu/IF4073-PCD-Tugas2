function output = frequencyBrightening(img, alpha)
    if size(img, 3) == 3
        output = zeros(size(img));
        for c = 1:3
            output(:,:,c) = brightenGray(img(:,:,c), alpha);
        end
    else
        output = brightenGray(img, alpha);
    end
end

function out = brightenGray(gray, alpha)
    D0 = 50;

    gray = im2double(gray);
    [M, N] = size(gray);

    F = fftshift(fft2(gray));

    [u, v] = meshgrid(-floor(N/2):ceil(N/2)-1, -floor(M/2):ceil(M/2)-1);
    D = sqrt(u.^2 + v.^2);
    
    H_low = exp(-(D.^2) / (2 * (D0^2)));
    H = 1 + alpha * H_low;
    
    G = H .* F;

    out = real(ifft2(ifftshift(G)));
end

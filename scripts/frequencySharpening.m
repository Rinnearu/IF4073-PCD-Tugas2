function output = frequencySharpening(img, type, D0, n)
    if nargin < 4
        n = 1; % Default value for n if not provided
    end
    if nargin < 3
        D0 = 50; % Default value for D0 if not provided
    end
    
    if size(img,3) == 3
        output = zeros(size(img));
        for c = 1:3
            output(:,:,c) = freqSharpeningGray(img(:,:,c), type, D0, n);
        end
    else
        output = freqSharpeningGray(img, type, D0, n);
    end
end

function out = freqSharpeningGray(gray, type, D0, n)
    [M, N] = size(gray);

    P = 2 * M;
    Q = 2 * N;

    gray = im2double(gray);

    fp = zeros(P,Q);

    for i = 1:M
        for j = 1:N
            fp(i,j) = gray(i,j);     
        end
    end

    F = fftshift(fft2(fp,P,Q));
    % S2 = log(1 + abs(F)); % Magnitude
    
    [u, v] = meshgrid(-floor(N/2):ceil(N/2)-1, -floor(M/2):ceil(M/2)-1);
    D = sqrt(u.^2 + v.^2);
    
    switch upper(type)
        case 'IHPF'
            H = double(D > D0);
        case 'GHPF'
            H = 1 - exp(-(D.^2) / (2 * (D0^2)));
        case 'BHPF'
            H = 1 ./ (1 + (D0 ./ (D + eps)).^(2*n));
        otherwise
            error('Unknown filter type: use IHPF, GHPF, or BHPF');
    end
    
    G = H .* F;

    out = real(ifft2(ifftshift(G)));
    out = out(1:M, 1:N);
end
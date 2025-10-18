function noisy = addGaussianNoise(img, mean_val, sigma)
    if nargin < 2
        mean_val = 0;
    end

    if nargin < 3
        sigma = 0.02;
    end

    img = im2double(img);
    noise = sigma * randn(size(img)) + mean_val;
    noisy = img + noise;

    noisy(noisy < 0) = 0;
    noisy(noisy > 1) = 1;
end
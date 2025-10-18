function output = spatialSmoothing(I, n, type, sigma)
    if nargin < 3
        type = 'mean';
    end

    if nargin < 4
        sigma = n / 5;
    end

    I = im2double(I);
    
    switch lower(type)
        case 'mean'
            kernel = ones(n, n) / (n * n);
        case 'gaussian'
            [x, y] = meshgrid(-(n-1)/2:(n-1)/2, -(n-1)/2:(n-1)/2);
            kernel = (1 / (2 * pi * sigma^2)) * exp(- (x.^2 + y.^2) / (2 * sigma^2));
            kernel = kernel / sum(kernel(:));
        otherwise
            error('Type must be "mean" or "gaussian"');
    end
    
    output = customConv(I, kernel);
end
function noisy = addSaltPepperNoise(img, density)
    if nargin < 2
        density = 0.05; % default
    end

    img = im2double(img);
    noisy = img;

    rand_map = rand(size(img));

    pepper_thresh = density / 2;
    salt_thresh   = 1 - density / 2;

    if size(img, 3) == 1
        noisy(rand_map < pepper_thresh) = 0;
        noisy(rand_map > salt_thresh) = 1;    
    else
        for c = 1:3
            channel = img(:,:,c);
            channel(rand_map(:,:,c) < pepper_thresh) = 0;
            channel(rand_map(:,:,c) > salt_thresh) = 1;
            noisy(:,:,c) = channel;
        end
    end
end
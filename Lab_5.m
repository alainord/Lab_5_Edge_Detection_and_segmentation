%% Lab 5: Edge Detection and Segmentation
close all; clear; clc;

%% 0) Read and preprocess image
Irgb = imread('peppers.png');
I = im2double(rgb2gray(Irgb));  % Convert to grayscale, double precision

%% 1) Basic derivative filters (Sobel, Prewitt)
edges_sobel   = edge(I, 'Sobel');
edges_prewitt = edge(I, 'Prewitt');

figure('Name','Gradient-based filters','Color','w');
montage({edges_sobel, edges_prewitt}, 'Size', [1 2]);
title('Sobel | Prewitt edges');

%% 2) Multi-stage detector (Canny)
% Canny combines Gaussian smoothing, gradient magnitude,
% non-maximum suppression, and hysteresis thresholding.
edges_canny = edge(I, 'Canny', [0.05 0.2]);

figure('Name','Canny','Color','w');
imshow(edges_canny);
title('Canny edges');

%% 3) Zero-crossing operator (Laplacian of Gaussian)
% LoG highlights edges by detecting sign changes after Laplacian filtering.
edges_log = edge(I, 'log');

figure('Name','LoG','Color','w');
imshow(edges_log);
title('Laplacian of Gaussian edges');

%% 4) Segmentation using Otsu threshold
% Otsu chooses a threshold that minimizes intra-class variance
% (i.e., separates foreground/background based on histogram).
level = graythresh(I);
BW = imbinarize(I, level);

figure('Name','Otsu Threshold','Color','w');
montage({I, BW}, 'Size', [1 2]);
title('Original | Otsu binary mask');

%% 5) Label and visualize segmented regions
[L, num] = bwlabel(BW);
RGB = label2rgb(L);

figure('Name','Labeled Regions','Color','w');
imshow(RGB);
title(['Labeled regions: ', num2str(num)]);
%To segment the images I have used one of the edge detection techniques which is the Gaussian derivate mask. 
%In this, I have used the Gaussian mask of standard deviation 1 and the size of the mask is 6.
%This mask is convolved with two 1st derivates masks (horizontal and vertical) with the same shape. 
%These are then convolved with grayscale image with shape as same. 
%The output of the two convolved images is combined into a single image using L2-norm. 
%A threshold value is calculated with the help of Matlab's internal function graythresh[1]. 
%This threshold value is passed in the imbinarize[2] function which converts the image into binary format.
%After this, I used 2 morphological functions which are built in Matlab’s library. 
%Those are bwperim[3] which return perimeter pixels of the image and bwskel[4] which converts objects in the image to 1 pixel wide lines.
%References:
%1. https://uk.mathworks.com/help/images/ref/graythresh.html
%2. https://uk.mathworks.com/help/images/ref/imbinarize.html
%3. https://uk.mathworks.com/help/images/ref/bwperim.html
%4. https://uk.mathworks.com/help/images/ref/bwskel.html

function [seg]=segment_image(I)
    I_gray=im2gray(I);
    gaussian=fspecial('gaussian',6,1);
    mask_x=conv2(gaussian,[-1,1],'same');
    mask_y=conv2(gaussian,[-1;1],'same');
    ans_x=conv2(I_gray,mask_x,'same');
    ans_y=conv2(I_gray,mask_y,'same');
    ans_1=sqrt((ans_x.^2)+(ans_y.^2));
    thres=graythresh(ans_1); 
    seg=imbinarize(ans_1,thres);
    seg=bwperim(seg,4);
    seg=bwskel(seg);
end
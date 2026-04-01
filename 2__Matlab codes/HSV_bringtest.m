clear all; close all; clc;

%I=imread('D:\star\蚊子圖片\共用\20190925拍攝黏紙\投影向量去背\降階8test\DSC_3846.JPG');
%J=1.2*I;
%imshow(1.5*I); 

file_path =  'D:\star\GoogleNetV4_sex_3x3dilation_RGB2HSV_seperate1.4_20200618\ori_3x3dilation\3x3dailation_20191118_NewTest_ORI\';% 影象資料夾路徑

img_path_list = dir(strcat(file_path,'*.jpg'));%獲取該資料夾中所有jpg格式的影象
img_num = length(img_path_list);%獲取影象總數量

if img_num > 0 %有滿足條件的影象
    for j = 1:img_num %逐一讀取影象
        image_name = img_path_list(j).name;% 影象名
        I =  imread(strcat(file_path,image_name));
        image_name_split = regexp(image_name, '.jpg', 'split');
        image_name_split = char(image_name_split(1));
        %----------------------------------------------HSI調亮度1.2------------------------------------------------%
        
        [m,n,k] = size(I);
        hsv = rgb2hsv(I);
        H = hsv(:,:,1);
        S = hsv(:,:,2);
        V = hsv(:,:,3);

        v2 = double(V);
        this_r = 1.6;
        [row,lengths] = size(v2);
        result = [row,lengths];
        result_v = double(result);
        tmp_Max = max(max(v2));
        tmp_Min = min(min(v2));
        
        for i = 1:row
            for j = 1:lengths
                result_v(i,j) =  ((double(v2(i,j)-tmp_Min)/double(tmp_Max-tmp_Min))^this_r);
            end    
        end
      
       result_v = double(result_v);      
       X = cat(3,H,S,result_v);
       Xx = hsv2rgb(X);
        
        %imwrite(J,'D:\star\蚊子圖片\共用\20190925拍攝黏紙\投影向量去背\降階8test\DSC_3846_HSV調亮度1.2.jpg');
       imwrite(Xx,['D:\star\GoogleNetV4_sex_3x3dilation_RGB2HSV_seperate1.6_20200618\3x3dailation_20191118_NewTest_ORI_HSV1.6\' image_name_split '.jpg']);
        %------------------------------------------輸出正在執行的影像----------------------------------------------%        

        fprintf('%d %d %s\n',i,j,strcat(file_path,image_name));% 顯示正在處理的影象名           

    end
end


% %         for i = 1:m
% %             for j = 1:n
% %                 hsv(i,j,3) = 1.2*hsv(i,j,3);
% %             end    
% %         end    
%%J = hsv2rgb(hsv);



clear, close all;
clc;

file_path =  'C:\Users\star\Desktop\TESTdilero\新增資料夾\Armigeres  (29)_8.jpg';% 影象資料夾路徑
img_path_list = dir(strcat(file_path,'*.jpg'));%獲取該資料夾中所有jpg格式的影象
img_num = length(img_path_list);%獲取影象總數量
if img_num > 0 %有滿足條件的影象
        for j = 1:img_num %逐一讀取影象
            image_name = img_path_list(j).name;% 影象名
            img_ori =  imread(strcat(file_path,image_name));
            
            %---------------------------------------------------------------------------------------------------
            
            GYS = img_ori;
            GYS2 = img_ori;

            %%img_ori=imread('D:\star\計畫\yolo要裝軟體\matlab蚊子對比拉開20190805\Original_Image\公\Aedesaeg\4_Aedesaeg 2.jpg');%讀入影像存入變數img中

            %---------------------------------------------------------------G通道-------------------------------------------------------------------%

            [M,N,O] = size(img_ori);    %將f矩陣大小放入M(Y軸),N(X軸),O(層)值中


            img_R = img_ori;                     %先複製三份f影像 fr(紅),fg(綠),fb(藍)
            img_G = img_ori;
            img_B = img_ori;
            img_R(1:M,1:N,2:3)=0;                %將fr(紅)中,第2:3層影像設為白色
            img_G(1:M,1:N,1)=0;                  %將fg(綠)中,第1層影像設為白色
            img_G(1:M,1:N,3)=0;                  %將fg(綠)中,第3層影像設為白色
            img_B(1:M,1:N,1:2)=0;               %將fr(藍)中,第1:2層影像設為白色

            img_G2=img_G(:,:,2);  % RGB彩色影像 產生G通道灰階影像
            
            %-----------------------------------------------------拉到0-255------------------------------------------------------------------------%
            
            g_max=max(max(img_G2));
            g_min=min(min(img_G2));
            [row,col,m]=size(img_G2);
            img_G3=img_G2;
            for i=1:row
                for j=1:col 
                    img_G3(i,j)=(img_G2(i,j)-g_min)/double(g_max-g_min);
                    img_G3 = im2double(img_G3);
                    img_G3(i,j)=round((img_G3(i,j)*255),0);
                end
            end

            img_G3 = uint8(img_G3);

            %imwrite(img_G2,'D:\star\計畫\yolo要裝軟體\matlab蚊子對比拉開20190805\YSG個別調到0-255\4_Aedesaeg 2_G.jpg');

            %---------------------------------------------------------------Y通道-------------------------------------------------------------------%
            R=img_ori(:,:,1); 
            G=img_ori(:,:,2); 
            B=img_ori(:,:,3); 

            img_Y = 0.299 * R + 0.587 * G + 0.114 * B;

            %imwrite(img_Y,'D:\star\計畫\yolo要裝軟體\matlab蚊子對比拉開20190805\YSG個別調到0-255\4_Aedesaeg 2_Y.jpg');

            %---------------------------------------------------------------S通道-------------------------------------------------------------------%

            img_HSV=rgb2hsv(img_ori);

            img_H = img_HSV(:,:,1);     %先複製三份f影像 fr(紅),fg(綠),fb(藍)
            img_S = img_HSV(:,:,2); 
            img_V = img_HSV(:,:,3); 

            imwrite(img_S,'C:\Users\star\Desktop\TESTdilero\新增資料夾\Armigeres  (29)_8_S.jpg');

            k_max=max(max(img_S));
            k_min=min(min(img_S));
            [row,col,m]=size(img_S);
            img_SS = img_S;
            for i=1:row
                for j=1:col 
                    img_SS(i,j)=(img_S(i,j)-k_min)/double(k_max-k_min);
                    img_SS(i,j)=round((img_SS(i,j)*255),0);
                end
            end

            img_SS = uint8(img_SS);
            %imwrite(img_SS,'D:\star\計畫\yolo要裝軟體\matlab蚊子對比拉開20190805\YSG個別調到0-255\4_Aedesaeg 2_SS.jpg');

            %----------------------------------------------------------------------------------------------------------------------------------------%

            GYS2(:,:,1)=img_G2;
            GYS2(:,:,2)=img_Y;
            GYS2(:,:,3)=img_SS;

            % GYS2=cat(3,img_G2,img_Y,img_SS);

            % GYS = cat(3,img_G2,img_Y,img_SS);
            % imshow(uint8(GYS));
            %imwrite(GYS,'D:\star\計畫\yolo要裝軟體\matlab蚊子對比拉開20190805\YSG_train\4_Aedesaeg 2_GYS2.jpg');
            imwrite(GYS2,['C:\Users\star\Desktop\TESTdilero\新增資料夾\' image_name '_GYS']);
            
            %---------------------------------------------------------------------------------------------------
            
            fprintf('%d %d %s\n',i,j,strcat(file_path,image_name));% 顯示正在處理的影象名
            %影象處理過程 省略
        end
end
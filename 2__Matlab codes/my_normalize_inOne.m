% **正規化**
% 參數說明
% pic1 要正規化的灰階圖
% r       取的gamma值,r為1即將圖片拉0~1
%
%
function result = my_normalize_inOne (pic1,r)
    this_pic1 = double(pic1);
    this_r = double(r);
    [row,lengths] = size(this_pic1);
    result = [row,lengths];
    result = double(result);
    tmp_Max=max(max(this_pic1));
    tmp_min=min(min(this_pic1));
    for i=1:row
        for j=1:lengths
            result(i,j) =  ((double(this_pic1(i,j)-tmp_min)/double(tmp_Max-tmp_min))^this_r);
        end
    end
end
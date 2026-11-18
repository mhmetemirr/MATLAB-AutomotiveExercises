toplam_hasar=0
tumsek_sayisi=0
hasar = 0
for h=1:100
tumsek_sayisi=tumsek_sayisi+1
    if h<3
 
    hasar=hasar
 toplam_hasar:hasar+0   
fprintf('Hasar yok, guncel toplam hasar: %d\n', toplam_hasar);
elseif h>=3 && h<=7
    hasar=h^2
    toplam_hasar=toplam_hasar+h^2
   fprintf('Toplam Hasar: %d\n', toplam_hasar);
    else 
      toplam_hasar=toplam_hasar+h^3
      hasar=h^3
     fprintf('Toplam Hasar: %d\n', toplam_hasar);
    end 
kayit(h) = toplam_hasar;
end 
sinir= 15000000;
x= 1:100;
figure;

plot(x,kayit,'r--','LineWidth',2.5)
hold on 
guvenli= kayit<=sinir
plot(x(guvenli),kayit(guvenli),'g-','LineWidth',1.6)

yline(sinir,'k:','Kirilma Siniri','LineWidth',2.5)
grid on 
xlabel('Tumsek Yuksekligi')
ylabel('Kumulatif Hasar')
legend('Kirilma Sonrasi (TEHLIKE)','Guvenli')
title('Tumsek Yuksekligine Bagli Suspansiyonlardaki Kumulatif Hasar')

sicaklikk =fopen("sicaklik_verisi.txt","r")
fgetl(sicaklikk)
data= fscanf(sicaklikk,'%f %f', [2,inf])

fclose(sicaklikk)
data=data'
zaman= data(:,1)
mevcut_sicaklik= data(:,2)

ortalama_sicaklik= mean(mevcut_sicaklik)
en_yuksek_sicaklik= max(mevcut_sicaklik)
yuksek_sicaklik = sum(mevcut_sicaklik > 45.0);
asan_degerler = mevcut_sicaklik(mevcut_sicaklik > 45.0);
asan_zamanlar = zaman(mevcut_sicaklik > 45.0);

fprintf("45.0 C ustu olcum sayisi: %d\n", yuksek_sicaklik);
fprintf("Asim anindaki sicakliklar (C): ");
fprintf("%.1f ", asan_degerler);
fprintf("\n");
fark=mevcut_sicaklik(end)-mevcut_sicaklik(1)
fprintf("SON VE ILK SICAKLIK FARKI: %f\n", fark)
if en_yuksek_sicaklik> 50.0 
    fprintf("ASIRI ISINMA, &2.f\n DERECEYE ULASILMISTIR")
else 
end
grafik1= plot(zaman,mevcut_sicaklik,"-o")
grid on
xlabel('zaman')
ylabel('sicaklik')
title('ZAMAN-SICAKLIK EGRISI')

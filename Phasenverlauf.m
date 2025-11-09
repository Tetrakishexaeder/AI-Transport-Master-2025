clc
clear
close all

PHA=[ones(1,10),zeros(1,20),ones(1,10).*-1,zeros(1,20),ones(1,10)];
PHB=[zeros(1,10),ones(1,10),zeros(1,20),ones(1,10).*-1,zeros(1,20)];
PHC=[zeros(1,20),ones(1,10),zeros(1,20),ones(1,10).*-1,zeros(1,10)];
t=0:length(PHA)-1;
t=t.*.1;

subplot(3,1,1)
area(t,PHA)
title("Phase A")
ylabel("U_A/U_{max}")
grid on

subplot(3,1,2)
area(t,PHB,FaceColor="yellow")
title("Phase B")
ylabel("U_A/U_{max}")
grid on

subplot(3,1,3)
area(t,PHC,FaceColor="Green")
title("Phase C")
ylabel("U_A/U_{max}")
xlabel("t/Schritte")
grid on
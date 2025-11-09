clc
clear
close all

% variablen um das Programmieren uzu erleichtern
spt = 20; %Schritte pro Teiler
teiler = 1/spt;
limits = [0 1.1];

PHAHI=[ones(1,spt),zeros(1,2*spt),zeros(1,2*spt),ones(1,2*spt)];
PHALO=[zeros(1,2*spt),ones(1,spt),ones(1,spt),zeros(1,3*spt)];

PHBHI=[zeros(1,spt),ones(1,spt),zeros(1,spt),ones(1,spt),zeros(1,3*spt)];
PHBLO=[ones(1,spt),zeros(1,2*spt),zeros(1,spt),ones(1,spt),zeros(1,spt),ones(1,spt)];

PHCHI=[zeros(1,2*spt),ones(1,spt),zeros(1,spt),ones(1,spt),zeros(1,2*spt)];
PHCLO=[zeros(1,spt),ones(1,spt),zeros(1,3*spt),ones(1,spt),zeros(1,spt)];
t=0:length(PHAHI)-1;
t=t.*teiler;

subplot(3,2,1)
area(t,PHAHI)
title("Phase A HIGH")
ylabel("U_A/V_{DD}")
grid on
yticks([0 1])
ylim(limits)

subplot(3,2,2)
area(t,PHALO)
title("Phase A LOW")
ylabel("U_A/V_{DD}")
grid on
yticks([0 1])
ylim(limits)

subplot(3,2,3)
area(t,PHBHI,FaceColor="yellow")
title("Phase B HIGH")
ylabel("U_A/V_{DD}")
grid on
yticks([0 1])
ylim(limits)

subplot(3,2,4)
area(t,PHBLO,FaceColor="yellow")
title("Phase B LOW")
ylabel("U_A/V_{DD}")
grid on
yticks([0 1])
ylim(limits)

subplot(3,2,5)
area(t,PHCHI,FaceColor="Green")
title("Phase C HIGH")
ylabel("U_A/V_{DD}")
xlabel("t/Schritte")
grid on
yticks([0 1])
ylim(limits)

subplot(3,2,6)
area(t,PHCLO,FaceColor="Green")
title("Phase C LOW")
ylabel("U_A/V_{DD}")
xlabel("t/Schritte")
grid on
yticks([0 1])
ylim(limits)
%Note1: Chi:China; Us:The United States; BL:Baseline scenario; AI:AI scenario.

%Note2: Replacing 'X'2025 with 'X'2026 will yield the result for 2026.

%The code is written by Matlab2024
%% Parameter
clear
load('AI2035IOTsENG2.mat');

%CO2 emission intensity 
C_ChiBL=IOTsChiBL2025(1:18,26);
C_ChiAI=IOTsChiAI2025(1:18,26);
C_UsBL=IOTsUsBL2025(1:18,26);
C_UsAI=IOTsUsAI2025(1:18,26);

C2_ChiBL=IOTsChiBL2025(19:36,26);
C2_ChiAI=IOTsChiAI2025(19:36,26);
C2_UsBL=IOTsUsBL2025(19:36,26);
C2_UsAI=IOTsUsAI2025(19:36,26);

%Total output
X_ChiBL=IOTsChiBL2025(1:18,24);
X_ChiAI=IOTsChiAI2025(1:18,24);
X_UsBL=IOTsUsBL2025(1:18,24);
X_UsAI=IOTsUsAI2025(1:18,24);

%Total import
IM_ChiBL=IOTsChiBL2025(19:36,23);
IM_ChiAI=IOTsChiAI2025(19:36,23);
IM_UsBL=IOTsUsBL2025(19:36,23);
IM_UsAI=IOTsUsAI2025(19:36,23);

%Direct consumption coefficient (domestic goods)
AD_ChiBL=IOTsChiBL2025(1:18,1:18)./repmat(X_ChiBL',18,1);
AD_ChiAI=IOTsChiAI2025(1:18,1:18)./repmat(X_ChiAI',18,1);
AD_UsBL=IOTsUsBL2025(1:18,1:18)./repmat(X_UsBL',18,1);
AD_UsAI=IOTsUsAI2025(1:18,1:18)./repmat(X_UsAI',18,1);

%Direct consumption coefficient (imported goods)
A_IM_ChiBL=IOTsChiBL2025(19:36,1:18)./repmat(X_ChiBL',18,1);
A_IM_ChiAI=IOTsChiAI2025(19:36,1:18)./repmat(X_ChiAI',18,1);
A_IM_UsBL=IOTsUsBL2025(19:36,1:18)./repmat(X_UsBL',18,1);
A_IM_UsAI=IOTsUsAI2025(19:36,1:18)./repmat(X_UsAI',18,1);

%Final demand (domestic goods)
YD_ChiBL=sum(IOTsChiBL2025(1:18,19:22),2);
YD_ChiAI=sum(IOTsChiAI2025(1:18,19:22),2);
YD_UsBL=sum(IOTsUsBL2025(1:18,19:22),2);
YD_UsAI=sum(IOTsUsAI2025(1:18,19:22),2);

%Final demand (imported goods)
YIM_ChiBL=sum(IOTsChiBL2025(19:36,19:21),2);
YIM_ChiAI=sum(IOTsChiAI2025(19:36,19:21),2);
YIM_UsBL=sum(IOTsUsBL2025(19:36,19:21),2);
YIM_UsAI=sum(IOTsUsAI2025(19:36,19:21),2);

%Final demand (Domestic goods - intermediate import)
Y_ChiBL=sum(IOTsChiBL2025(1:18,19:22),2)-IM_ChiBL+YIM_ChiBL;
Y_ChiAI=sum(IOTsChiAI2025(1:18,19:22),2)-IM_ChiAI+YIM_ChiAI;
Y_UsBL=sum(IOTsUsBL2025(1:18,19:22),2)-IM_UsBL+YIM_UsBL;
Y_UsAI=sum(IOTsUsAI2025(1:18,19:22),2)-IM_UsAI+YIM_UsAI;

%Export
YE_ChiBL=IOTsChiBL2025(1:18,22);
YE_ChiAI=IOTsChiAI2025(1:18,22);
YE_UsBL=IOTsUsBL2025(1:18,22);
YE_UsAI=IOTsUsAI2025(1:18,22);

%Direct consumption coefficient (domestic + imported goods)
A_ChiBL=(IOTsChiBL2025(1:18,1:18)+IOTsChiBL2025(19:36,1:18))./repmat(X_ChiBL',18,1);
A_ChiAI=(IOTsChiAI2025(1:18,1:18)+IOTsChiAI2025(19:36,1:18))./repmat(X_ChiAI',18,1);
A_UsBL=(IOTsUsBL2025(1:18,1:18)+IOTsUsBL2025(19:36,1:18))./repmat(X_UsBL',18,1);
A_UsAI=(IOTsUsAI2025(1:18,1:18)+IOTsUsAI2025(19:36,1:18))./repmat(X_UsAI',18,1);


E_d_ChiBL=diag(C_ChiBL)*inv(eye(18)-A_ChiBL);
E_d_ChiAI=diag(C_ChiAI)*inv(eye(18)-A_ChiAI);
E_d_UsBL=diag(C_UsBL)*inv(eye(18)-A_UsBL);
E_d_UsAI=diag(C_UsAI)*inv(eye(18)-A_UsAI);

%% Calculation
%Emissions from domestic production
EEP_ChiBL=E_d_ChiBL*Y_ChiBL;
EEP_ChiAI=E_d_ChiAI*Y_ChiAI;
EEP_UsBL=E_d_UsBL*Y_UsBL;
EEP_UsAI=E_d_UsAI*Y_UsAI;

%Emissions from domestic consumption 
EEC_ChiBL=diag(C_ChiBL)*inv(eye(18)-AD_ChiBL)*(YD_ChiBL-YE_ChiBL)+...
    diag(C2_ChiBL)*inv(eye(18)-A_ChiBL)*A_IM_ChiBL*inv(eye(18)-AD_ChiBL)*(YD_ChiBL-YE_ChiBL)...
    +diag(C2_ChiBL)*inv(eye(18)-A_ChiBL)*YIM_ChiBL;

EEC_ChiAI=diag(C_ChiAI)*inv(eye(18)-AD_ChiAI)*(YD_ChiAI-YE_ChiAI)+...
    diag(C2_ChiAI)*inv(eye(18)-A_ChiAI)*A_IM_ChiAI*inv(eye(18)-AD_ChiAI)*(YD_ChiAI-YE_ChiAI)...
    +diag(C2_ChiAI)*inv(eye(18)-A_ChiAI)*YIM_ChiAI;

EEC_UsBL=diag(C_UsBL)*inv(eye(18)-AD_UsBL)*(YD_UsBL-YE_UsBL)+...
    diag(C2_UsBL)*inv(eye(18)-A_UsBL)*A_IM_UsBL*inv(eye(18)-AD_UsBL)*(YD_UsBL-YE_UsBL)...
    +diag(C2_UsBL)*inv(eye(18)-A_UsBL)*YIM_UsBL;

EEC_UsAI=diag(C_UsAI)*inv(eye(18)-AD_UsAI)*(YD_UsAI-YE_UsAI)+...
    diag(C2_UsAI)*inv(eye(18)-A_UsAI)*A_IM_UsAI*inv(eye(18)-AD_UsAI)*(YD_UsAI-YE_UsAI)...
    +diag(C2_UsAI)*inv(eye(18)-A_UsAI)*YIM_UsAI;

%Export emission
EEE_ChiBL=diag(C_ChiBL)*inv(eye(18)-AD_ChiBL)*YE_ChiBL+...
    diag(C2_ChiBL)*inv(eye(18)-A_ChiBL)*A_IM_ChiBL*inv(eye(18)-AD_ChiBL)*YE_ChiBL;

EEE_ChiAI=diag(C_ChiAI)*inv(eye(18)-AD_ChiAI)*YE_ChiAI+...
    diag(C2_ChiAI)*inv(eye(18)-A_ChiAI)*A_IM_ChiAI*inv(eye(18)-AD_ChiAI)*YE_ChiAI;

EEE_UsBL=diag(C_UsBL)*inv(eye(18)-AD_UsBL)*YE_UsBL+...
    diag(C2_UsBL)*inv(eye(18)-A_UsBL)*A_IM_UsBL*inv(eye(18)-AD_UsBL)*YE_UsBL;

EEE_UsAI=diag(C_UsAI)*inv(eye(18)-AD_UsAI)*YE_UsAI+...
    diag(C2_UsAI)*inv(eye(18)-A_UsAI)*A_IM_UsAI*inv(eye(18)-AD_UsAI)*YE_UsAI;

%Import emission
EEI_ChiBL=diag(C2_ChiBL)*inv(eye(18)-A_ChiBL)*YIM_ChiBL+...
    diag(C2_ChiBL)*inv(eye(18)-A_ChiBL)*A_IM_ChiBL*inv(eye(18)-AD_ChiBL)*YD_ChiBL;

EEI_ChiAI=diag(C2_ChiAI)*inv(eye(18)-A_ChiAI)*YIM_ChiAI+...
    diag(C2_ChiAI)*inv(eye(18)-A_ChiAI)*A_IM_ChiAI*inv(eye(18)-AD_ChiAI)*YD_ChiAI;

EEI_UsBL=diag(C2_UsBL)*inv(eye(18)-A_UsBL)*YIM_UsBL+...
    diag(C2_UsBL)*inv(eye(18)-A_UsBL)*A_IM_UsBL*inv(eye(18)-AD_UsBL)*YD_UsBL;

EEI_UsAI=diag(C2_UsAI)*inv(eye(18)-A_UsAI)*YIM_UsAI+...
    diag(C2_UsAI)*inv(eye(18)-A_UsAI)*A_IM_UsAI*inv(eye(18)-AD_UsAI)*YD_UsAI;

%check
er7=EEP_UsAI-EEC_UsAI-EEE_UsAI+EEI_UsAI;

% Net embodied carbon emissions in the trade balance
EEB_ChiBL=EEP_ChiBL-EEC_ChiBL;
EEB_ChiAI=EEP_ChiAI-EEC_ChiAI;
EEB_UsBL=EEP_UsBL-EEC_UsBL;
EEB_UsAI=EEP_UsAI-EEC_UsAI;

Result_Chi=[EEP_ChiBL,EEP_ChiAI,EEC_ChiBL,EEC_ChiAI,EEE_ChiBL,EEE_ChiAI,EEI_ChiBL,EEI_ChiAI,EEB_ChiBL,EEB_ChiAI];
Result_Us=[EEP_UsBL,EEP_UsAI,EEC_UsBL,EEC_UsAI,EEE_UsBL,EEE_UsAI,EEI_UsBL,EEI_UsAI,EEB_UsBL,EEB_UsAI];

% Result summary
T_Result_Chi=sum(Result_Chi,1);
T_Result_Us=sum(Result_Us,1);











figure
plot(mean(pband_theta_subj_Doze_25));
hold on
plot(mean(pband_theta_subj_Doze_15));
plot(mean(pband_theta_subj_Doze_9));
plot(mean(pband_theta_subj_Control));
xlabel('time(s)');ylabel('theta power');legend('Doze 25','Doze 15','Doze 9','Control')

figure
plot(mean(pband_Beta_subj_Doze_25));
hold on
plot(mean(pband_Beta_subj_Doze_15));
plot(mean(pband_Beta_subj_Doze_9));
plot(mean(pband_Beta_subj_Control));
xlabel('time(s)');ylabel('beta power');legend('Doze 25','Doze 15','Doze 9','Control')

figure
plot(mean(pband_LowGamma_subj_Doze_25));
hold on
plot(mean(pband_LowGamma_subj_Doze_15));
plot(mean(pband_LowGamma_subj_Doze_9));
plot(mean(pband_LowGamma_subj_Control));
xlabel('time(s)');ylabel('LowGamma power');legend('Doze 25','Doze 15','Doze 9','Control')

figure
plot(mean(pband_HighGamma_subj_Doze_25));
hold on
plot(mean(pband_HighGamma_subj_Doze_15));
plot(mean(pband_HighGamma_subj_Doze_9));
plot(mean(pband_HighGamma_subj_Control));
xlabel('time(s)');ylabel('HighGamma power');legend('Doze 25','Doze 15','Doze 9','Control')


figure
plot(mean(Sampen_subj_Doze_25));
hold on
plot(mean(Sampen_subj_Doze_15));
plot(mean(Sampen_subj_Doze_9));
plot(mean(Sampen_subj_Control));
xlabel('time(s)');ylabel('Sampen');legend('Doze 25','Doze 15','Doze 9','Control')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


figure;
errorbar(1,mean(pband_theta_total_Doze_25),std(pband_theta_total_Doze_25));
hold on
errorbar(2,mean(pband_theta_total_Doze_15),std(pband_theta_total_Doze_15));
errorbar(3,mean(pband_theta_total_Doze_9),std(pband_theta_total_Doze_9));
errorbar(4,mean(pband_theta_total_Control),std(pband_theta_total_Control));
ax = gca;
xticks = get(ax,'XTickLabel');
xticks{1} = ''; xticks{2} = 'Doze 25';xticks{3}=''; xticks{4} = 'Doze 15';xticks{5} =''; xticks{6} = 'Doze 9';xticks{7} =''; xticks{8} = 'Control';xticks{9} = '';
set(ax,'XTickLabel',xticks) % set tick labels to updated values
title ('theta total')

figure;
errorbar(1,mean(pband_Beta_total_Doze_25),std(pband_Beta_total_Doze_25));
hold on
errorbar(2,mean(pband_Beta_total_Doze_15),std(pband_Beta_total_Doze_15));
errorbar(3,mean(pband_Beta_total_Doze_9),std(pband_Beta_total_Doze_9));
errorbar(4,mean(pband_Beta_total_Control),std(pband_Beta_total_Control));
ax = gca;
xticks = get(ax,'XTickLabel');
xticks{1} = ''; xticks{2} = 'Doze 25';xticks{3}=''; xticks{4} = 'Doze 15';xticks{5} =''; xticks{6} = 'Doze 9';xticks{7} =''; xticks{8} = 'Control';xticks{9} = '';
set(ax,'XTickLabel',xticks) % set tick labels to updated values
title ('Beta total')
%%-------------
figure;
errorbar(1,mean(pband_LowGamma_total_Doze_25),std(pband_LowGamma_total_Doze_25));
hold on
errorbar(2,mean(pband_LowGamma_total_Doze_15),std(pband_LowGamma_total_Doze_15));
errorbar(3,mean(pband_LowGamma_total_Doze_9),std(pband_LowGamma_total_Doze_9));
errorbar(4,mean(pband_LowGamma_total_Control),std(pband_LowGamma_total_Control));
ax = gca;
xticks = get(ax,'XTickLabel');
xticks{1} = ''; xticks{2} = 'Doze 25';xticks{3}=''; xticks{4} = 'Doze 15';xticks{5} =''; xticks{6} = 'Doze 9';xticks{7} =''; xticks{8} = 'Control';xticks{9} = '';
set(ax,'XTickLabel',xticks) % set tick labels to updated values
title ('LowGamma total')
%%-------------------
figure;
errorbar(1,mean(pband_HighGamma_total_Doze_25),std(pband_HighGamma_total_Doze_25));
hold on
errorbar(2,mean(pband_HighGamma_total_Doze_15),std(pband_HighGamma_total_Doze_15));
errorbar(3,mean(pband_HighGamma_total_Doze_9),std(pband_HighGamma_total_Doze_9));
errorbar(4,mean(pband_HighGamma_total_Control),std(pband_HighGamma_total_Control));
ax = gca;
xticks = get(ax,'XTickLabel');
xticks{1} = ''; xticks{2} = 'Doze 25';xticks{3}=''; xticks{4} = 'Doze 15';xticks{5} =''; xticks{6} = 'Doze 9';xticks{7} =''; xticks{8} = 'Control';xticks{9} = '';
set(ax,'XTickLabel',xticks) % set tick labels to updated values
title ('HighGamma total')


figure
for n=1:6
    subplot(6,1,n)
    plot(Sampen_subj_Doze_25(n,:));
end
title('Sampen Doze 25')
figure
for n=1:6
    subplot(6,1,n)
    plot(Sampen_subj_Doze_15(n,:));
end
title('sampen Doze 15')
figure
for n=1:6
    subplot(6,1,n)
    plot(Sampen_subj_Doze_9(n,:));
end
title('sampen Doze 9')
figure
for n=1:6
    subplot(6,1,n)
    plot(Sampen_subj_Control(n,:));
end
title('sampen Control')
   %%%%%%%%%%%%%%%% %%%%%%%%%%%%%%%%%%%%%%%%%
figure
for n=1:6
    subplot(6,1,n)
    plot(pband_theta_subj_Doze_25(n,:));
end
title('theta Doze 25')
figure
for n=1:6
    subplot(6,1,n)
    plot(pband_theta_subj_Doze_15(n,:));
end
title('theta Doze 15')
figure
for n=1:6
    subplot(6,1,n)
    plot(pband_theta_subj_Doze_9(n,:));
end
title('theta Doze 9')
figure
for n=1:6
    subplot(6,1,n)
    plot(pband_theta_subj_Control(n,:));
end
title('theta Control')
    
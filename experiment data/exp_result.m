clear
%% radar
% radar=load('radar.mat');
% radar=radar.radar';
% radar=10*log(radar);
% pcolor(radar)
% 
% % xticks=(0:5:64);
% % yticks=(0:10:100);
% % yticklabels(0:0.5:7.2)
% shading flat
% set(gca,'xtick',1:10:63);
% set(gca,'ytick',1:10:100);
% set(gca,'yticklabel',0:1:10);
% 
% xlabel('Beam index','Fontsize',10);
% ylabel('Range (m)','Fontsize',10);
% 
% c=colorbar;
% set(get(c,'ylabel'),'string','Normlized amplitude (dB)','Fontsize',10);

%% cgm cons
cgm=load('cgm.mat');
cgm=cgm.cgm;

cmap = parula(256);
cmap(1,:)=1;
colormap(cmap);
cgm(6,6:7)=min(min(cgm));
 
minc=min(min(cgm));
maxc=max(max(cgm));

cgm=cgm-minc+1;
cgm=cgm*256/max(max(cgm));


cgm(6,6:7)=0;

pcolor(cgm)
set(gca,'xtick',1:1:12);
set(gca,'xticklabel',0:0.5:7.2);
set(gca,'yticklabel',0:0.5:7.2);

xlabel('x (m)','Fontsize',10);
ylabel('y (m)','Fontsize',10);

set(gcf,'color','white');
c=colorbar('ylim',[2,256]);
set(c,'YTick',2:40:256,'YTickLabel',round(minc):5:round(maxc))
set(get(c,'ylabel'),'string','RSS (dBm)','Fontsize',10);

%% ckm cons
% bim=load('bim.mat');
% cgm=load('cgm.mat');
% radar=load('radar.mat');
% bim=bim.bim;
% cgm=cgm.cgm;
% radar=radar.radar;
% 
% bim1=bim(:,:,1)+1;
% bim2=bim(:,:,2)+1;
% bim3=bim(:,:,3)+1;
% 
% 
% 
% figure(1)
% cmap = parula(64);
% cmap(1,:)=1;
% colormap(cmap);
% pcolor(bim1)
% 
% grid on
% box on
% 
% set(gca,'xticklabel',0:0.5:7.2);
% set(gca,'yticklabel',0:0.5:7.2);
% 
% xlabel('x (m)','Fontsize',10);
% ylabel('y (m)','Fontsize',10);
% 
% set(gcf,'color','white');
% c=colorbar('horiz','northoutside','xlim',[2,64],'AxisLocation','in');
% set(get(c,'title'),'string','Beam index','Fontsize',10);
% 
% figure(2)
% cmap = parula(64);
% cmap(1,:)=1;
% colormap(cmap);
% pcolor(bim2)
% 
% grid on
% box on
% 
% set(gca,'xticklabel',0:0.5:7.2);
% set(gca,'yticklabel',0:0.5:7.2);
% 
% xlabel('x (m)','Fontsize',10);
% ylabel('y (m)','Fontsize',10);
% 
% set(gcf,'color','white');
% c=colorbar('horiz','northoutside','xlim',[2,64],'AxisLocation','in');
% set(get(c,'title'),'string','Beam index','Fontsize',10);
% 
% figure(3)
% cmap = parula(64);
% cmap(1,:)=1;
% colormap(cmap);
% pcolor(bim3)
% 
% grid on
% box on
% 
% set(gca,'xticklabel',0:0.5:7.2);
% set(gca,'yticklabel',0:0.5:7.2);
% 
% xlabel('x (m)','Fontsize',10);
% ylabel('y (m)','Fontsize',10);
% 
% set(gcf,'color','white');
% c=colorbar('horiz','northoutside','xlim',[2,64],'AxisLocation','in');
% 
% set(get(c,'title'),'string','Beam index','Fontsize',10);

%% ckm apply
% ckm=load('rss_ckm.mat');
% loc=load('rss_loc.mat');
% 
% rss1=ckm.rss_ckm(1:62);
% rss2=loc.rss_loc(1:62);
% xtic=linspace(0,6.4,62);
% 
% plot(xtic,rss1,'LineWidth',2)
% hold on
% plot(xtic,rss2,'-','LineWidth',2,LineStyle='-.')
% 
% grid on
% box on
% 
% xlim([0,6.4]);
% ylim([-35,0]);
% xticks(0:0.8:7.2);
% xlabel('x (m)');
% ylabel('RSS (dBm)');
% legend('CKM-based aligment','Location-based aligment',fontsize=14);
% set(gcf,'color','white');
x = -5:0.001:5;
% j = no. of Fz (longitudinal = 4 //// lateral = 5)

for i = 1:3
    figure
%     tiledlayout(2,1)
    ax1 = nexttile;
    for j = 1:4
        b = B_Lookup3d_map(j,i,1);
        c = C_Lookup3d_map(j,i,1);
        d = D_Lookup3d_map(j,i,1);
        e = E_Lookup3d_map(j,i,1);
        Fy = 0.145037737730217*100000*sin(c*atan(b*(x-x*e+(e/b)*(atan(b*x)))))/4.4482216152605;
        plot(ax1,x,Fy,'DisplayName',['Fz = ' num2str(FZ_binvalues(j))''],'SeriesIndex',j)  
        hold on
    end
    hold off
    title('Fy vs Slip Angle at P = 8 lbs at IA = ', num2str(IA_binvalues(i))'')
    xlabel('SA') 
    ylabel('Fy')
    legend('show');
    lgd = legend;
    lgd.Layout.Tile = 'east';
end 



for i = 1:3
    figure
    ax2 = nexttile;
    for j = 1:4
        
        b = B_Lookup3d_map(j,i,2);
        c = C_Lookup3d_map(j,i,2);
        d = D_Lookup3d_map(j,i,2);
        e = E_Lookup3d_map(j,i,2);
        Fy = 0.145037737730217*100000*sin(c*atan(b*(x-x*e+(e/b)*(atan(b*x)))))/4.4482216152605;
        plot(ax2,x,Fy,'DisplayName',['Fz = ' num2str(FZ_binvalues(j))''],'SeriesIndex',j)
        hold on
    end
    hold off 
    title('Fy vs Slip Angle at P = 12 lbs at IA = ', num2str(IA_binvalues(i))'')
    xlabel('SA')
    ylabel('Fy')
    legend('show');
    lgd = legend;
    lgd.Layout.Tile = 'east';
end



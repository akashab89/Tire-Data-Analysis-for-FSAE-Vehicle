    x = -3:0.1:3;
%     tiledlayout(2,1)
% i = range of values required 
% ax1 = nexttile;

for j = [1] 
    figure
    for i = 1:unit
        b = Vq_b1(i,j);
        c = Vq_c1(i,j);
        e = Vq_e1(i,j);
        Fy = 0.145037737730217*100000*sin(c*atan(b*(x-x*e+(e/b)*(atan(b*x)))))/4.4482216152605;
        tableA(i,:)=[Fy];
        plot(x,Fy,'DisplayName',['Fz = ' num2str(Yq(i,1))''])  
        hold on
    end
    grid on
    xlabel('SA') 
    ylabel('Fy')
    legend('show');
    lgd = legend;
    if j==1
        title('Fy vs Slip Angle at P = 8 lbs at IA = 0')
    elseif j==9
        title('Fy vs Slip Angle at P = 8 lbs at IA = 2')
    else
        title('Fy vs Slip Angle at P = 8 lbs at IA = 4')
    end
end 
hold off

for j = [1,9,17] 
    figure
    for i = 1:unit
        b = Vq_b2(i,j);
        c = Vq_c2(i,j);
        e = Vq_e2(i,j);
        Fy = 0.145037737730217*100000*sin(c*atan(b*(x-x*e+(e/b)*(atan(b*x)))))/4.4482216152605;
        plot(x,Fy,'DisplayName',['Fz = ' num2str(Yq(i,1))''])  
        hold on
    end
    grid on
    xlabel('SA') 
    ylabel('Fy')
    legend('show');
    lgd = legend;
    if j==1
        title('Fy vs Slip Angle at P = 12 lbs at IA = 0')
    elseif j==9
        title('Fy vs Slip Angle at P = 12 lbs at IA = 2')
    else
        title('Fy vs Slip Angle at P = 12 lbs at IA = 4')
    end
end 
hold off


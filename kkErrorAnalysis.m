function [points,peaks,regions,cases] = kkErrorAnalysis()
[w,ideal,recovered,err,phase,exactPhase,centers,widths] = evaluateCase(1,0);
points = table(w',ideal',recovered',err',phase',exactPhase', ...
    'VariableNames',{'Shift','Ideal','Recovered','Error','EstimatedPhase','ExactPhase'});

peakData = zeros(3,6);
for k = 1:3
    ix = find(abs(w-centers(k)) <= 5*widths(k));
    [h0,i0] = max(ideal(ix)); [h1,i1] = max(recovered(ix));
    peakData(k,:) = [w(ix(i0)),w(ix(i1)),w(ix(i1))-w(ix(i0)), ...
        h0,h1,100*(h1-h0)/h0];
end
peaks = array2table(peakData, 'VariableNames', ...
    {'IdealPosition','RecoveredPosition','PositionError','IdealHeight','RecoveredHeight','HeightErrorPercent'});
disp(peaks);

% Compare errors at the low-shift edge, across all three peaks, in the high-shift tail,
% and at the high-shift edge. These intervals refer to this simulated spectrum.
limits = [200 399;400 1800;1801 3300;3301 3500];
regionData = zeros(4,4);
for k = 1:4
    mask = w>=limits(k,1) & w<=limits(k,2);
    regionData(k,:) = [limits(k,:),sqrt(mean(err(mask).^2)),max(abs(err(mask)))];
end
regions = array2table(regionData,'VariableNames',{'Lower','Upper','RMSE','MaxAbsError'});
disp(regions);

% Keep physical parameters and range fixed; alter only grid spacing or extension.
% Extension repeats the endpoint log-amplitudes; it is not zero padding.
steps = [1;.5;.25;1;1]; pads = [0;0;0;1;3];
caseData = zeros(5,5);
for k = 1:5
    [wc,~,~,ec] = evaluateCase(steps(k),pads(k));
    caseData(k,:) = [steps(k),pads(k),numel(wc),sqrt(mean(ec.^2)),max(abs(ec))];
end
cases = array2table(caseData,'VariableNames', ...
    {'GridSpacing','EndpointCopiesPerSide','OriginalPointCount','RMSE','MaxAbsError'});
disp(cases);
fprintf('Baseline RMSE: %.9f a.u.\n',sqrt(mean(err.^2)));
fprintf('Phase RMSE: %.9f rad\n',sqrt(mean((phase-exactPhase).^2)));
end

function [w,ideal,recovered,err,phase,exactPhase,centers,widths] = evaluateCase(step,padFactor)
    [w,ideal,background,total,centers,widths] = simulateCars(step);
    exactPhase = angle(total);
    [recovered,phase] = recoverKK(abs(total),background,padFactor);
    err = recovered - ideal;
end

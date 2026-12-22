% Optional export. Recompute both analyses and write only the five CSVs.
[points,peaks,regions,cases] = kkErrorAnalysis();
results = kkBackgroundSensitivity();
out = fullfile(pwd,'error_analysis_results');
if ~isfolder(out), mkdir(out); end
writetable(points,fullfile(out,'pointwise.csv'));
writetable(peaks,fullfile(out,'peaks.csv'));
writetable(regions,fullfile(out,'regions.csv'));
writetable(cases,fullfile(out,'controls.csv'));
out = fullfile(pwd,'backgroundSensitivityResults');
if ~isfolder(out), mkdir(out); end
writetable(results,fullfile(out,'backgroundSensitivity.csv'));

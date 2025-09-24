% audit_mat_inventory.m
function audit_mat_inventory(root)
if nargin==0, root = pwd; end
folders = {'TrainingData','TestData','ForwardMat','Signals','Test_Dictionaries'};
for f = 1:numel(folders)
    d = fullfile(root, folders{f});
    if exist(d,'dir')
        files = dir(fullfile(d,'*.mat'));
        for i = 1:numel(files)
            fp = fullfile(files(i).folder, files(i).name);
            fprintf('\n=== %s ===\n', fp);
            whos('-file', fp);
        end
    end
end
end

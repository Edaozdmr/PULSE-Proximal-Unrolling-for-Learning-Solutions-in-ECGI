function introspect_training_file(fp)
% Tek bir .mat dosyasının içindeki alan adlarını ve boyutlarını yazdırır (güvenli sürüm)

    % Dosyayı yükle
    S = load(fp);
    disp(['--- ', fp, ' ---']);

    % Kök seviye alanlar (struct ise)
    if isstruct(S)
        try
            rf = fieldnames(S);
            if ~isempty(rf)
                disp(['[root] alanlar: ', strjoin(rf', ', ')]);
            end
        catch
            % struct değilse ya da fieldnames alınamazsa sessiz geç
        end
    end

    % FEATURES
    if isfield(S, 'features')
        ffs = fieldnames(S.features);
        if ~isempty(ffs)
            disp(['[features] alanlar: ', strjoin(ffs', ', ')]);
            for i = 1:numel(ffs)
                X = S.features.(ffs{i});
                if isnumeric(X)
                    sz = size(X);
                    % boyutu stringe çevir
                    szstr = sprintf('%dx', sz);
                    szstr = szstr(1:end-1); % sondaki 'x'i at
                    fprintf('  features.%s : [%s]\n', ffs{i}, szstr);
                end
            end
        else
            disp('[features] alan yok');
        end
    else
        disp('[features] yok');
    end

    % TS
    if isfield(S, 'ts')
        tfs = fieldnames(S.ts);
        if ~isempty(tfs)
            disp(['[ts] alanlar: ', strjoin(tfs', ', ')]);
            for i = 1:numel(tfs)
                X = S.ts.(tfs{i});
                if isnumeric(X)
                    sz = size(X);
                    szstr = sprintf('%dx', sz);
                    szstr = szstr(1:end-1);
                    fprintf('  ts.%s : [%s]\n', tfs{i}, szstr);
                end
            end
        else
            disp('[ts] alan yok');
        end
    else
        disp('[ts] yok');
    end
end
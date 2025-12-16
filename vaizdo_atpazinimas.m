close all
clear all
clc

%% ===============================
%% TRAINING DATA FEATURE EXTRACTION
%% ===============================
% Name of training image with handwritten symbols
pavadinimas = 'symbols.png';

% Number of symbol rows in training image
eiluciu_sk = 3;

% Feature extraction (your function)
pozymiai_tinklo_mokymui = pozymiai_raidems_atpazinti(pavadinimas, eiluciu_sk);

% Convert cell array to matrix
P = cell2mat(pozymiai_tinklo_mokymui);

%% ===============================
%% TARGET MATRIX CREATION
%% ===============================
% Number of classes (symbols)
klasiu_sk = 11;                 % number of symbols (classes)
simboliu_sk = size(P,2);        % number of extracted symbols

T = zeros(klasiu_sk, simboliu_sk);

for i = 1:simboliu_sk
    klase = mod(i-1, klasiu_sk) + 1;
    T(klase, i) = 1;
end


%% ===============================
%% RBF NETWORK CREATION
%% ===============================
% ❗ Reduced number of RBF neurons
rbf_neuronu_sk = 7;      % was 13
sigma = 1;

% Create RBF neural network
tinklas = newrb(P, T, 0, sigma, rbf_neuronu_sk);

%% ===============================
%% NETWORK TEST (TRAINING IMAGE)
%% ===============================
% Use all data for testing
P2 = P;   % test using all available symbols


% Network output
Y2 = sim(tinklas, P2);

% Find recognized class
[~, b2] = max(Y2);

%% ===============================
%% RESULT VISUALIZATION
%% ===============================
raidziu_sk = size(P2, 2);
atsakymas = [];

for k = 1:raidziu_sk
    switch b2(k)
        case 1,  atsakymas = [atsakymas 'A'];
        case 2,  atsakymas = [atsakymas 'B'];
        case 3,  atsakymas = [atsakymas 'C'];
        case 4,  atsakymas = [atsakymas 'D'];
        case 5,  atsakymas = [atsakymas 'E'];
        case 6,  atsakymas = [atsakymas 'F'];
        case 7,  atsakymas = [atsakymas 'G'];
        case 8,  atsakymas = [atsakymas 'H'];
        case 9,  atsakymas = [atsakymas 'I'];
        case 10, atsakymas = [atsakymas 'K'];
        case 11, atsakymas = [atsakymas 'J'];
    end
end

disp('Recognition result (training image test):')
disp(atsakymas)

%% ===============================
%% TEST IMAGE RECOGNITION
%% ===============================
pavadinimas = 'handwritten.png';  % your handwritten numbers image
pozymiai_patikrai = pozymiai_raidems_atpazinti(pavadinimas, 1);

P_test = cell2mat(pozymiai_patikrai);
Y_test = sim(tinklas, P_test);
[~, b_test] = max(Y_test);

atsakymas = [];
for k = 1:length(b_test)
    switch b_test(k)
        case 1,  atsakymas = [atsakymas 'A'];
        case 2,  atsakymas = [atsakymas 'B'];
        case 3,  atsakymas = [atsakymas 'C'];
        case 4,  atsakymas = [atsakymas 'D'];
        case 5,  atsakymas = [atsakymas 'E'];
        case 6,  atsakymas = [atsakymas 'F'];
        case 7,  atsakymas = [atsakymas 'G'];
        case 8,  atsakymas = [atsakymas 'H'];
        case 9,  atsakymas = [atsakymas 'I'];
        case 10, atsakymas = [atsakymas 'K'];
        case 11, atsakymas = [atsakymas 'J'];
    end
end

figure, text(0.1,0.5,atsakymas,'FontSize',38)
axis off
title('Recognized symbols')

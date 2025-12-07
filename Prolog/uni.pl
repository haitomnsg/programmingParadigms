% Base classes
person(X) :- student(X).
person(X) :- faculty(X).

% Student hierarchy
student(X) :- undergraduate(X).
student(X) :- graduate_student(X).

% Graduate student hierarchy
graduate_student(X) :- masters_student(X).
graduate_student(X) :- phd_student(X).

% Example facts
undergraduate(alice).
masters_student(bob).
phd_student(carol).
faculty(dr_smith).
faculty(dr_jones).

% Example queries:
% ?- person(alice).           % true
% ?- student(bob).            % true
% ?- graduate_student(carol). % true
% ?- person(dr_smith).        % true
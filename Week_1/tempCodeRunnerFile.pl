% Define spam keywords
spam_keyword("free").
spam_keyword("win").
spam_keyword("money").
spam_keyword("offer").
spam_keyword("urgent").

% Convert input string to list of words and check if any spam keyword exists
is_spam(Mail) :-
    split_string(Mail, " ", ".,!?", Words),
    member(Word, Words),
    downcase_atom(Word, Lower),
    spam_keyword(Lower), !.

% Example query:
% ?- is_spam("Congratulations! You have won free money!").
% true.

% ?- is_spam("Meeting tomorrow at 10am.").
% false.
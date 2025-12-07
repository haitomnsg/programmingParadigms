def is_spam(mail):
    spam_keywords = ["free", "win", "money", "offer", "urgent"]
    lower_mail = mail.lower()
    for keyword in spam_keywords:
        if keyword in lower_mail:
            return True
    return False

# Example
mail = "Congratulations! You have won free money!"
print("Spam" if is_spam(mail) else "Not Spam")
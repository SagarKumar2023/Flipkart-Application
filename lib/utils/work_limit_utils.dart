String limitLength(String text, {int maxLength = 6}) {
  if (text.length <= maxLength) return text;
  return '${text.substring(0, maxLength)}...';
}
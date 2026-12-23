

public with sharing class timeAgoLabel { 

    public static String timeAgoLabel(Date pastDate, Date today) {
        if (pastDate == null || today == null) {
            return null;
        }

        Integer gap = pastDate.daysBetween(today);

        if (gap == 0) {
            return 'today';
        } else if (gap == 1) {
            return 'yesterday';
        } else if (gap >= 2 && gap <= 6) {
            return gap + ' days ago';
        } else if (gap >= 7 && gap <= 29) {
            Integer weeks = gap / 7;
            return weeks + ' weeks ago';
        } else {
            Integer months = gap / 30;
            return months + ' months ago';
        }
    }
}


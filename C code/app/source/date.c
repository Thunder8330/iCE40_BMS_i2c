#include "date.h"

/******************************************************************************/
struct date_t const DATE_UTC_EPOCH = {
        .year  = 1970,
        .month = 1,
        .day   = 1,
        .hour  = 0,
        .min   = 0,
        .sec   = 0,
        .ms    = 0,
};

/******************************************************************************/
#define SECOND_PER_DAY  ((int32_t)(3600L * 24L))
#define SECOND_PER_YEAR ((int32_t)(365L * SECOND_PER_DAY))


static int const DAY_PER_MONTH[12] = { 31, 28, 31, 30, 31, 30,
                                       31, 31, 30, 31, 30, 31 };

int is_leap_year (int year) {
        return (0 == year % 4) && ((year % 100) || (0 == year % 400));
}

int get_day_in_month (int month, int year) {
        if ((month < 1) || (month > 12)) return -1;
        if (month != 2) return DAY_PER_MONTH[month - 1];
        if (is_leap_year (year)) return DAY_PER_MONTH[month - 1] + 1;
        return DAY_PER_MONTH[month - 1];
}

/******************************************************************************/
int32_t date2sec (struct date_t *date) {
        int32_t m, y;
        int32_t sec = SECOND_PER_YEAR
                      * (((int32_t)date->year) - DATE_UTC_EPOCH.year);
		
        for (y = DATE_UTC_EPOCH.year; y < date->year; y++) {
                if (is_leap_year (y)) sec += SECOND_PER_DAY;
        }
		
        for (m = 1; m < date->month; m++) {
                sec += SECOND_PER_DAY * ((int32_t)get_day_in_month (m, date->year));
        }
        sec += SECOND_PER_DAY * (((int32_t)date->day) - 1L)
               + 3600L * ((int32_t)date->hour)
               + 60L * ((int32_t)date->min) + ((int32_t)date->sec);
        return sec;
}


#ifndef __DATE_H__
#define __DATE_H__

#include <stdint.h>

int is_leap_year (int year);
int get_day_in_month (int month, int year);
int32_t get_sec_in_year (int year);

/** @brief Date, or date difference *******************************************/
struct date_t {
        /** @brief Year (4 digits) */
        int year;
        /** @brief Month of the year, between 1 and 12 */
        int month;
        /** @brief Day of month, between 1 and 31 */
        int day;
        /** @brief Hour of the day, between 0 and 23 */
        int hour;
        /** @brief Minutes, between 0 and 59 */
        int min;
        /** @brief Seconds, between 0 and 59 (60 if +1 leap second) */
        int sec;
        /** @brief Milliseconds complement, between 0 and 999 */
        int ms;
};

// 1st of january 1970
extern struct date_t const DATE_UTC_EPOCH;

// 1st of january 2000
extern struct date_t const DATE_ORIGIN;

void date_format (struct date_t* date);

void date_increment (struct date_t* date);

/**************************************************************************//**
* @brief Translate a date structure to its ISO 8601 representation:
*        YYYY-MM-DDTHH:MN:SS[.UUUUUU] where:
*         - YYYY is the year;
*         - MM is the month of the year, between 01 and 12;
*         - DD is the day of the month, between 01 and 31;
*         - HH is the hour of the day, between 00 and 23;
*         - MN is the minute of the hour, between 00 and 59;
*         - SS is the second of the minute, between 00 and 59 (60 for leap
*           second);
*         - UUUUUU (optional) is the micro-second of the second, between
*           000000 and 999999.
*
* @param[in] date The date structure instance to convert in human readable str.
* @param[out] buff The buffer where to print the date.
* @param[in] buffsz The buffer size.
* @return The date representation length (19 or 26 bytes, depending on us) if
*         success, -1 if error (the buffer size is less than 19 or 26 bytes).
******************************************************************************/
int date2iso8601str (struct date_t const * date, char* buff, int buff_sz);

int32_t iso8601str2date (char const * str, int str_sz, struct date_t* date);

/**************************************************************************//**
* @brief Compare two dates.
* @param[in] left The first Date instance to compare.
* @param[in] right The second Date instance to compare.
* @return -1 if <tt>left</tt> is less than <tt>right</tt>, 0 if the
*         dates are equal, and +1 if <tt>left</tt> is greater than
*         <tt>right</tt>.
******************************************************************************/
int date_compare (struct date_t const * left, struct date_t const * right);

int32_t date2sec (struct date_t * date);

void sec2date (int32_t sec, struct date_t* date);

int32_t date_diff (struct date_t const * t1, struct date_t const * t0);

void date_add (struct date_t* t, int32_t s);

#endif

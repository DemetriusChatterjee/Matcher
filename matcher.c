/**
 * You can modify this file.
 */

#include "matcher.h"

/**
 * Your helper functions can go below this line
 */

/**
 * Returns true if character matches a period in the pattern
 * For grep, period matches any single character except newline
 */
int matches_period(char c) {
    if (c == '\0' || c == '\n') return 0;
    return 1;
}

/**
 * Returns true if character matches a backslashed character in pattern
 * For grep, backslash treats the following character as a literal
 */
int matches_escaped(char c, char pattern_char) {
    // Treat pattern_char as literal character to match
    return c == pattern_char;
}

/**
 * Returns number of consecutive occurrences of char c in string s
 */
int count_consecutive(char *s, char c) {
    int count = 0;
    while (*s == c) {
        count++;
        s++;
    }
    return count;
}

/**
 * Returns true if character matches an optional character (?)
 */
int matches_question_mark(char *line, char prev_char) {
    if (*line == '\0') return 1;  // Zero occurrence is valid
    
    // Handle special case where prev_char is '.'
    if (prev_char == '.') {
        return *line != '\n';
    }
    
    // Match zero or one occurrence
    return *line == prev_char || *line != prev_char;
}

/**
 * Returns true if character matches a plus pattern
 * For grep, matches one or more occurrences of preceding character
 */
int matches_plus(char *line, char prev_char) {
    if (*line == '\0') return 0;
    
    // Handle special case where prev_char is '.'
    if (prev_char == '.') {
        int count = 0;
        while (*line != '\0' && *line != '\n') {
            count++;
            line++;
        }
        return count >= 1;
    }
    
    // Regular character matching
    if (*line != prev_char) return 0;
    return count_consecutive(line, prev_char) >= 1;
}


/**
 * Your helper functions can go above this line
 */


/**
 * Returns true if partial_line matches pattern, starting from
 * the first char of partial_line.
 */
int matches_leading(char *partial_line, char *pattern) {
    if (*pattern == '\0') return 1;
    if (*partial_line == '\0') return 0;

    // Handle escaped characters
    if (*pattern == '\\') {
        if (!matches_escaped(*partial_line, *(pattern + 1))) return 0;
        return matches_leading(partial_line + 1, pattern + 2);
    }

    // Handle + operator
    if (*(pattern + 1) == '+') {
        if (!matches_plus(partial_line, *pattern)) return 0;
        // Skip past matched chars
        while (*partial_line == *pattern) partial_line++;
        return matches_leading(partial_line, pattern + 2);
    }

    // Handle ? operator 
    if (*(pattern + 1) == '?') {
        if (!matches_question_mark(partial_line, *pattern)) return 0;
        if (*partial_line == *pattern) partial_line++;
        return matches_leading(partial_line, pattern + 2);
    }

    // Handle . wildcard
    if (*pattern == '.') {
        return matches_leading(partial_line + 1, pattern + 1);
    }

    // Handle literal character
    if (*pattern != *partial_line) return 0;
    return matches_leading(partial_line + 1, pattern + 1);
}

/**
 * Implementation of your matcher function, which
 * will be called by the main program.
 *
 * You may assume that both line and pattern point
 * to reasonably short, null-terminated strings.
 */
int rgrep_matches(char *line, char *pattern) {
    // Try matching pattern at each position in line
    while (*line != '\0') {
        if (matches_leading(line, pattern)) {
            return 1;
        }
        line++;
    }
    return 0;
}

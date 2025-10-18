# Log Parser Perl Scripts

This directory contains Perl scripts for parsing log files and counting error occurrences.

## Files

- `log_parser.pl`: Basic log parser that counts ERROR occurrences
- `log_parser_enhanced.pl`: Enhanced log parser with customizable patterns
- `sample.log`: Sample log file for testing
- Random `.pl` files: Generated output files with analysis results

## Usage

### Basic Log Parser
```bash
perl log_parser.pl <log_file_path>
```

### Enhanced Log Parser
```bash
perl log_parser_enhanced.pl <log_file_path> [search_pattern]
```

Examples:
- `perl log_parser_enhanced.pl /path/to/logfile.log` (searches for "ERROR")
- `perl log_parser_enhanced.pl /path/to/logfile.log CRITICAL` (searches for "CRITICAL")

## Features

- Parses log files to count error occurrences
- Generates a randomly named `.pl` file with analysis results
- Provides detailed statistics about error types
- Supports custom search patterns
- Case-insensitive pattern matching

## Output

The scripts generate a Perl file with:
- Total error count
- Count of each unique error message
- Full error lines from the log
- Metadata about the analysis
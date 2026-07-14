#!/usr/bin/env perl
#===============================================================================
#
#         FILE: parse.pl
#
#        USAGE: ./parse.pl  
#
#  DESCRIPTION: 
#
#      OPTIONS: ---
# REQUIREMENTS: ---
#         BUGS: ---
#        NOTES: ---
#       AUTHOR: MAXIM SVIRIDENKO (), sviridenko.maxim@gmail.com
# ORGANIZATION: 
#      VERSION: 1.0
#      CREATED: 07.07.2026 21:44:21
#     REVISION: ---
#===============================================================================

use strict;
use warnings;
use Mojo::DOM;
use Mojo::File qw(path);

# 1. Load the local HTML file content
my $file_path; # = 'check/*.html';
my $html_content; # = path($file_path)->slurp;
my @files = glob("~/Downloads/check/*");
while (<@files>){
#	print "Open file: $_\n";
	$html_content = path($_)->slurp;


# 2. Initialize the DOM parser
my $dom = Mojo::DOM->new($html_content);

# 3. Extract data using CSS selectors

# Find the document title
#my $title = $dom->at('title')->text;
#print "Page Title: $title\n\n";

# Find all links and their destinations
#print "Links in this file:\n";
foreach my $link ($dom->find('h1')->[1]) {
    my $text = $link->text;
#    my $url  = $link->attr('href');
    print "$text\n";
}

# Find elements by class name
#print "\nItems in container:\n";
#foreach my $item ($dom->find('.item-list li')->each) {
#    print " * " . $item->text . "\n";
};



#!/bin/elvish
 
target-height=450
real-height=150
width=1500
color='#ffffff'
gain=-4
padding=(/ (- $target-height $real-height) 2)
 
use path
use str
 
find -L music -mindepth 2 -type d | each {|dir|
    var out = waveforms/(path:base $dir).png
    if ?(test -f $out) { continue }
    echo Generating $out
    ffmpeg -nostdin -loglevel quiet -hide_banner -i concat:(str:join '|' [$dir/*]) -filter_complex '[0:a]aformat=channel_layouts=mono,compand=gain='$gain',showwavespic=s='$width'x'$real-height':colors='$color',pad=height='$target-height':y='$padding':color=0x00000000' $out
}
(END)

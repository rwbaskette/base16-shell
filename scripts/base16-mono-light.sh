#!/bin/sh
# base16-shell (https://github.com/chriskempson/base16-shell)
# Base16 Shell template by Chris Kempson (http://chriskempson.com)
# Black and White Light scheme by User (based on Paper Light theme)
export BASE16_THEME=black-and-white-light

color00="ff/ff/ff" # Base 00 - White (light background)
color01="b8/b8/b8" # Base 01
color02="a0/a0/a0" # Base 02
color03="a0/a0/a0" # Base 03 - Bright Black
color04="70/70/70" # Base 04
color05="38/38/38" # Base 05 - Dark Gray (foreground)
color06="28/28/28" # Base 06
color07="00/00/00" # Base 07 - Black (bright white invert)
color08="50/50/50" # Base 08
color09="70/10/10" # Base 09 - Red (for git untracked/unstaged)
color10="10/60/10" # Base 0A - Green (for git staged)
color11="c0/c0/30" # Base 0B - Yellow (for git modified)
color12="30/30/c0" # Base 0C - Blue
color13="c0/30/c0" # Base 0D - Magenta
color14="30/c0/c0" # Base 0E - Cyan
color15="20/20/20" # Base 0F - Bright White (for commit hashes)
color16="48/48/48" # Base 09
color17="18/18/18" # Base 0F
color18="20/20/20" # Base 01 (unused in light)
color19="30/30/30" # Base 02 (unused in light)
color20="a0/a0/a0" # Base 04 (unused in light)
color21="e8/e8/e8" # Base 06 (unused in light)
color_foreground="38/38/38" # Base 05
color_background="ff/ff/ff" # Base 00

if [ -n "$TMUX" ]; then
  put_template() { printf '\033Ptmux;\033\033]4;%d;rgb:%s\033\033\\\033\\' $@; }
  put_template_var() { printf '\033Ptmux;\033\033]%d;rgb:%s\033\033\\\033\\' $@; }
  put_template_custom() { printf '\033Ptmux;\033\033]%s%s\033\033\\\033\\' $@; }
elif [ "${TERM%%[-.]*}" = "screen" ]; then
  put_template() { printf '\033P\033]4;%d;rgb:%s\007\033\\' $@; }
  put_template_var() { printf '\033P\033]%d;rgb:%s\007\033\\' $@; }
  put_template_custom() { printf '\033P\033]%s%s\007\033\\' $@; }
elif [ "${TERM%%-*}" = "linux" ]; then
  put_template() { [ $1 -lt 16 ] && printf "\e]P%x%s" $1 $(echo $2 | sed 's/\///g'); }
  put_template_var() { true; }
  put_template_custom() { true; }
else
  put_template() { printf '\033]4;%d;rgb:%s\033\\' $@; }
  put_template_var() { printf '\033]%d;rgb:%s\033\\' $@; }
  put_template_custom() { printf '\033]%s%s\033\\' $@; }
fi

put_template 0  $color00
put_template 1  $color01
put_template 2  $color02
put_template 3  $color03
put_template 4  $color04
put_template 5  $color05
put_template 6  $color06
put_template 7  $color07
put_template 8  $color08
put_template 9  $color09
put_template 10 $color10
put_template 11 $color11
put_template 12 $color12
put_template 13 $color13
put_template 14 $color14
put_template 15 $color15

put_template 16 $color16
put_template 17 $color17
put_template 18 $color18
put_template 19 $color19
put_template 20 $color20
put_template 21 $color21

if [ -n "$ITERM_SESSION_ID" ]; then
  put_template_custom Pg 383838 # foreground
  put_template_custom Ph ffffff # background
  put_template_custom Pi 383838 # bold color
  put_template_custom Pj b8d1ff # selection color
  put_template_custom Pk 383838 # selected text color
  put_template_custom Pl 383838 # cursor
  put_template_custom Pm ffffff # cursor text
else
  put_template_var 10 $color_foreground
  if [ "$BASE16_SHELL_SET_BACKGROUND" != false ]; then
    put_template_var 11 $color_background
    if [ "${TERM%%-*}" = "rxvt" ]; then
      put_template_var 708 $color_background # internal border (rxvt)
    fi
  fi
  put_template_custom 12 "30/30/30" # cursor
  put_template_custom 13 "ff/ff/ff" # cursor text
fi

unset -f put_template
unset -f put_template_var
unset -f put_template_custom
unset color00
unset color01
unset color02
unset color03
unset color04
unset color05
unset color06
unset color07
unset color08
unset color09
unset color10
unset color11
unset color12
unset color13
unset color14
unset color15
unset color16
unset color17
unset color18
unset color19
unset color20
unset color21
unset color_foreground
unset color_background
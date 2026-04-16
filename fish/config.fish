

function fish_greeting
    echo Hello friend!
    echo The time is (set_color yellow)(date +%T)(set_color --reset) and this machine is called $hostname
end

set -g fish_greeting

if status is-interactive
# Commands to run in interactive sessions can go here
end

attcker VM folder holds python program that listens to target VM for keystrokes on 0.0.0.0 (all interfaces)

target VM is sent a supposed "Free VPN" from attacker VM through any phishing scam. "Free VPN" runs by executing the shell script file Execute_VPN.

executing this script makes it appear that a vpn is now connected but in actuality it also runs a python program in data/code/Free_VPN.py that acts as a keylogger and sends keystrokes to attacker even if terminal is closed.

For safety reasons key logger is shutdown if esc key is pressed.

target VM folder also has keylogger monitor. a script that warns user if a keylogger is running and where the program is located

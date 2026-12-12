# dec/13/2026 00:40:36 by RouterOS 6.44.4
# software id = PVB7-534N
#
# model = RBD52G-5HacD2HnD
# serial number = BEEB0A5109A2
/ip firewall filter
add action=accept chain=input comment="seg DNS A" dst-port=53 protocol=udp \
    src-address=192.168.10.0/24
add action=accept chain=input comment="seg DNS B" dst-port=53 protocol=udp \
    src-address=192.168.20.0/24
add action=drop chain=input comment="seg A tidak ke router" src-address=\
    192.168.10.0/24
add action=drop chain=input comment="seg B tidak ke router" src-address=\
    192.168.20.0/24
add action=accept chain=forward comment="seg A ke server 8080" dst-address=\
    192.168.88.253 dst-port=8080 protocol=tcp src-address=192.168.10.0/24
add action=accept chain=forward comment="seg B ke server 8080" dst-address=\
    192.168.88.253 dst-port=8080 protocol=tcp src-address=192.168.20.0/24
add action=drop chain=forward comment="seg A tidak ke B" dst-address=\
    192.168.20.0/24 src-address=192.168.10.0/24
add action=drop chain=forward comment="seg B tidak ke A" dst-address=\
    192.168.10.0/24 src-address=192.168.20.0/24
add action=drop chain=forward comment="seg A tidak ke admin atau server lain" \
    dst-address=192.168.88.0/24 src-address=192.168.10.0/24
add action=drop chain=forward comment="seg B tidak ke admin atau server lain" \
    dst-address=192.168.88.0/24 src-address=192.168.20.0/24

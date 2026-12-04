cp -v /vagrant/files/ns1.olimpo.test/named /etc/default/
cp -v /vagrant/files/ns1.olimpo.test/named.conf.options /etc/bind
named-checkconf /etc/bind/named.conf.options
cp -v /vagrant/files/ns1.olimpo.test/named.conf.local /etc/bind
named-checkconf /etc/bind/named.conf.local
cp -v /vagrant/files/ns1.olimpo.test/olimpo.test.dns /var/lib/bind
named-checkzone olimpo.test. /var/lib/bind/olimpo.test.dns
cp -v /vagrant/files/ns1.olimpo.test/192.168.57.dns /var/lib/bind

systemctl restart named
systemctl status named

# install dependencies
sudo apt-get update && sudo apt-get install -y flex bison libpcap-dev libdnet-dev libdumbnet-dev zlib1g-dev liblzma-dev openssl libssl-dev libtirpc-dev

#  WIN: scp "D:\D-drive files\Downloads\daq-2.0.7.tar.gz"  shuhari@192.168.80.130:/tmp/ and all zip files
# import zip file in /usr/src/snort_src    do for daq first
    sudo cp /tmp/snort-2.9.20.tar.gz /usr/src/snort_src
    sudo tar zxf snort-2.9.20.tar.gz
# go to snort-2.9.20  
    sudo ./configure
    sudo make
    sudo make install

## run bas script one.sh

### snort_src
  cd snort-2.9.20 
  tar
  ./configure
  make
  make install
  
# MAKE DIR
sudo mkdir -p /etc/snort/rules /var/log/snort /usr/local/lib/snort_dynamicrules
# copy config fiiles
sudo cp /usr/src/snort_src/snort-2.9.20/etc/*.conf* /etc/snort/
sudo cp /usr/src/snort_src/snort-2.9.20/etc/*.map /etc/snort/
# create rule files
sudo touch /etc/snort/rules/white_list.rules /etc/snort/rules/black_list.rules /etc/snort/rules/local.rules
# change permission
sudo chmod -R 5775 /etc/snort/ /var/log/snort/ /usr/local/lib/snort_dynamicrules/
sudo chown -R snort:snort /etc/snort/ /var/log/snort/ /usr/local/lib/snort_dynamicrules/

## edit snort.conf

sudo snort -T -c /etc/snort/snort.conf -i ens33


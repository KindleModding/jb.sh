#!/bin/sh

# Check if we need to do something with the KMC job
if [ -f "/var/local/kmc/system_patches/kmc.conf" ] ; then
	if [ ! -f "/etc/upstart/kmc.conf" ] ; then
		make_mutable "/etc/upstart/kmc.conf"
		rm -rf "/etc/upstart/kmc.conf"
		cp -f "/var/local/kmc/system_patches/kmc.conf" "/etc/upstart/kmc.conf"
		chmod 0664 "/etc/upstart/kmc.conf"
		make_immutable "/etc/upstart/kmc.conf"
	fi
fi

# Check if we need to do something with the KMC Unbrick job
if [ -f "/var/local/kmc/system_patches/kmc_unbrick.conf" ] ; then
	if [ ! -f "/etc/upstart/kmc_unbrick.conf" ] ; then
		make_mutable "/etc/upstart/kmc_unbrick.conf"
		rm -rf "/etc/upstart/kmc_unbrick.conf"
		cp -f "/var/local/kmc/system_patches/kmc_unbrick.conf" "/etc/upstart/kmc_unbrick.conf"
		chmod 0664 "/etc/upstart/kmc_unbrick.conf"
		make_immutable "/etc/upstart/kmc_unbrick.conf"
	fi
fi
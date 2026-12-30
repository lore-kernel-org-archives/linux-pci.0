Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632720;
	b=Vw50fEH28i/DWRX2MA/buxLRu6aBtQ4lOHW0h2SoOw7of/tLbY9pzHKiNbDAy3KeoJ7C
	 NEeWlSZAcxadaGSymLxWAN8KYWssdDyB8eTjTSoODodIsYOVxZikBsKqOnCndpchBurci
	 WRum7pZ/pPM37CYEv0DCZVMsFKck3w93RVmlqarKzC0uBejB3uKZAZ+84n25M8IEtG8Tn
	 G6guhl/BaRPxZNtja9yKWCFiZVt8qlqCUQTzKYFCqRMDp1UaST0D5ACRbSwg4m+rwyx0i
	 jKP2Bx+bLqcQefYkvWLHWrgv328GTV2U4YDs+MKkuz4qlJqg6Sq2ZVCuxVYHzKj3X+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632720;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=0xU1h3OudFubPb305sXsezNoLd6nxsLhPQQzr8imBgs=;
	b=dJbzo6W0OxOQZH1MjC8ijAmn1JAa83BTlooqBNGgjJe+rEbzVjtmMGoDgK1w/EyacqFu
	 gFSo2ExsbdeBv4Va7XpBKIv/48kOKVKE+BkaViKi920Txit/rBPTOYVLPUbGJp6jNGyhz
	 U7heCNaxsIYks3nKQFIdR6IjJO6MsPlIv3e9i2fm7C8VEOTX7f2f2BdXEwJ3hAJgBn4Od
	 4Dy/EeDedXTA3NFJ0F2QQ5ZhfR6GVbK5AEsq3eDWcSAhXyfd2RB8CMHsnEII+V0Du1sbg
	 46n+6Y/9M3zwIW7kq7tNx/g1xznjwNbw4GylnWKICXV3EEehZBpp0cy6MDjLdE0cy1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RQIm0UZn;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B774606A31F;
	Wed, 30 Dec 2026 12:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B774606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RQIm0UZn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798632719; x=1830168719;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=0xU1h3OudFubPb305sXsezNoLd6nxsLhPQQzr8imBgs=;
  b=RQIm0UZnT26Tut8V33B6azbaOwGilMCyJU2sHtKbVEY/GNnP5THxhlzB
   5glOCWtwlDXY8mQC+QgNCmXJAoNF0nFLD4GWtWyER22573RgIqV+VeonJ
   nEYi4GPVgWi01BY1ek5M+RMAuBH0abTOk0PMoMIJVCUqpQfnZCfh5a3V/
   Up6kNYPVChIbCZ5WeoQbzNwmB0f8n26fmzpXl1cmGwyUKT78FBdrogYdR
   Jlh7ya7nSFwFRhKbjj8bOdhyUGGAHg1c9WKmGIAJilY3nJrpHNmWH4uHP
   NC12gRvoSn+KekcRPNrWRPbSCxnngb/jAHMgJQHgxjDgI1fV+QKJLWFEB
   Q==;
X-CSE-ConnectionGUID: 5lD0CHVDTLyKegzRR3/Ahg==
X-CSE-MsgGUID: o5b7U5p0RiaxWxb1E/S6cA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7447431"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7447431"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:11:59 -0800
X-CSE-ConnectionGUID: Rzyaf0YiT8eQPoxTPZUjXg==
X-CSE-MsgGUID: 6aLHLuwvQiiJlQ+/CJYr/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17863997"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.90])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:11:56 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 30 Dec 2026 14:11:53 +0200 (EET)
To: "Rafael J. Wysocki" <rafael@kernel.org>
cc: Linux PCI <linux-pci@vger.kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
    Linux ACPI <linux-acpi@vger.kernel.org>, 
    Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
    Mika Westerberg <westeri@kernel.org>
Subject: Re: [PATCH v3 1/2] PCI: acpiphp: Add requisite locking to
 acpiphp_enable_slot()
In-Reply-To: <1978286.tdWV9SEqCh@rafael.j.wysocki>
Message-ID: <bd737336-a27f-dc47-46f7-c21e8946b04a@linux.intel.com>
References: <2437768.ElGaqSPkdT@rafael.j.wysocki> <1978286.tdWV9SEqCh@rafael.j.wysocki>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 28 Dec 2026, Rafael J. Wysocki wrote:

> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> 
> Even though acpi_bus_scan() is required to be called under
> acpi_scan_lock, acpiphp_enable_slot() calls it without that
> lock by mistake.
> 
> Address that by making acpiphp_enable_slot() use a new function
> called acpi_scan_lock_acquire_sysfs(), defined by analogy with
> lock_device_hotplug_sysfs(), for acquiring acpi_scan_lock.
> 
> Using plain acpi_scan_lock_acquire() in acpiphp_enable_slot() might
> cause it to deadlock with acpiphp_unregister_hotplug_slot() that runs
> under acpi_scan_lock and acquires the kernfs lock of the "power" slot
> attribute in sysfs that is held when acpiphp_enable_slot() runs.
> 
> Fixes: 3757b94802fb ("ACPI / hotplug: Fix concurrency issues and memory leaks")
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> ---
>  drivers/acpi/scan.c                |   11 +++++++++++
>  drivers/pci/hotplug/acpiphp_glue.c |   19 ++++++++++++++++---
>  include/acpi/acpi_bus.h            |    1 +
>  3 files changed, 28 insertions(+), 3 deletions(-)
> 
> --- a/drivers/acpi/scan.c
> +++ b/drivers/acpi/scan.c
> @@ -7,6 +7,7 @@
>  
>  #include <linux/async.h>
>  #include <linux/auxiliary_bus.h>
> +#include <linux/delay.h>
>  #include <linux/module.h>
>  #include <linux/init.h>
>  #include <linux/slab.h>
> @@ -59,6 +60,16 @@ void acpi_scan_lock_acquire(void)
>  }
>  EXPORT_SYMBOL_GPL(acpi_scan_lock_acquire);
>  
> +int acpi_scan_lock_acquire_sysfs(void)
> +{
> +	if (mutex_trylock(&acpi_scan_lock))
> +		return 0;
> +
> +	/* Avoid busy looping (5 ms of sleep should do). */
> +	msleep(5);
> +	return restart_syscall();
> +}
> +
>  void acpi_scan_lock_release(void)
>  {
>  	mutex_unlock(&acpi_scan_lock);
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -982,19 +982,32 @@ void acpiphp_remove_slots(struct pci_bus
>   */
>  int acpiphp_enable_slot(struct acpiphp_slot *slot)
>  {
> +	int ret;
> +
> +	/*
> +	 * Ensure proper synchronization with ACPI device enumeration and
> +	 * hotplug, but avoid deadlocking with acpiphp_unregister_hotplug_slot()
> +	 * invoked via acpi_device_hotplug() and acpi_pci_root_remove().
> +	 */
> +	ret = acpi_scan_lock_acquire_sysfs();
> +	if (ret)
> +		return ret;
> +
>  	pci_lock_rescan_remove();
>  
>  	if (slot->flags & SLOT_IS_GOING_AWAY) {
> -		pci_unlock_rescan_remove();
> -		return -ENODEV;
> +		ret = -ENODEV;
> +		goto unlock;
>  	}
>  
>  	/* configure all functions */
>  	if (!(slot->flags & SLOT_ENABLED))
>  		enable_slot(slot, false);
>  
> +unlock:
>  	pci_unlock_rescan_remove();
> -	return 0;
> +	acpi_scan_lock_release();
> +	return ret;

Hi Rafael,

Is this enough or is there similar problem with pci_rescan_remove_lock
wrt. remove so should both locks do the trylock-delay dance?

Quoting LLM analysis:
 
"v3 fixes only the wait for acpi_scan_lock. After getting it, both
function still block in pci_lock_rescan_remove() with the kernfs active
reference of "power" held:
 
    CPU0: power_write_file() [active ref]
            acpiphp_enable_slot(): acpi_scan_lock taken
              pci_lock_rescan_remove()                      waits for CPU1
    CPU1: remove_store() of a bridge above the slot
            pci_stop_and_remove_bus_device_locked()         rescan lock held
              pci_remove_bus() -> pcibios_remove_bus() -> acpi_pci_remove_bus()
                acpiphp_remove_slots() -> acpiphp_drop_bridge()
                  cleanup_bridge() -> acpiphp_unregister_hotplug_slot()
                    pci_hp_deregister() -> pci_hp_del() -> fs_remove_slot()
                      sysfs_remove_file("power")            waits for CPU0"


I'm preparing similar series to fix sysfs writes vs remove deadlocks using
trylock + small delay similar to your approach so alternatively I could 
base my series on top of yours and add acpiphp rescan trylock fix into my 
series so we don't need to agree on how to trylock pci_rescan_remove_lock:

554dd9241d03 (pci-sysfs-rescan-deadlock) PCI/IOV: Avoid deadlock between sriov_vf_msix_c$
083e3a65bb4e PCI/IOV: Avoid deadlock between sriov_numvfs write and device removal
91b907013030 PCI/sysfs: Avoid deadlock between rescan and device removal


>  }
>  
>  /**
> --- a/include/acpi/acpi_bus.h
> +++ b/include/acpi/acpi_bus.h
> @@ -639,6 +639,7 @@ static inline bool acpi_bus_can_wakeup(a
>  #endif
>  
>  void acpi_scan_lock_acquire(void);
> +int acpi_scan_lock_acquire_sysfs(void);
>  void acpi_scan_lock_release(void);
>  void acpi_lock_hp_context(void);
>  void acpi_unlock_hp_context(void);
> 
> 
> 
> 

-- 
 i.


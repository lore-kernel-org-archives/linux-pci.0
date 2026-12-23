Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037099;
	b=DZRHTUOWsZXKR41DJ9AUwBXZO+qcaDUhzFVOqPDpvgo6fu8MDRSJBYIAqa0ZXey2HRes
	 BFvWfp3Dg+12Fw467sSQ6HXfgwQ56vM3KJuaEWccbzwl1zH12LG2gBTOwko7gJPD2zAmA
	 IzExy6RXh36VXY7nVJSsxl7Q/nqVx2eiNLtFE0+1KLZ98k3sX9LiuyrcjUCZ6j3fhu7jy
	 nZD+wIR8iKkHaA5Lcw4njLOhKumGKdQz4vqv+6TqvEvO7uO5qFFlnhtbxVSxxNSza+USn
	 vzl2WyWAp94QOq8Vcvro71Ji9O2PKPALLDmtEpO+kbpwG9I9Tc9A4ehWFTxjTjwPBug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037099;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=dqWjDuBjMYL07uQDREZRoCspop389TRSqQst/NYm8no=;
	b=x1oZLP3LsEVFk+ycQ424oRKiYW+EGwze6MyirmAPqM9GwdoGXCTaULdGZn8JBXT1R4y3
	 3y/GOugEZELNHGFxS+RPP7XCi4LqV0n4UdKvKlDBEWYYt6JeNyDUXU2LXSGY6jGq0tDpa
	 2UXEGGC5ge2RNTcCOhlkpu/zYRe6L7o8LH0Z10I3gImv5dpdA1Rtmui4+EKuTpTk0Nl4u
	 mEmR7urm0YuINRLwjKM1bBb6IQKbCQBbAl3XPUYUrK/UU+S7z/ihaStb5+YCsMHmmYPrM
	 IBc4XxDTW6TyL3Nlo1RcGGcbYhBAdEo7TEhIVwKEOXk2HWGF+jzoAtUU964Zw/nVv7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ti8sSK4g;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A44606A31A;
	Wed, 23 Dec 2026 14:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ti8sSK4g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798037098; x=1829573098;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=dqWjDuBjMYL07uQDREZRoCspop389TRSqQst/NYm8no=;
  b=Ti8sSK4gcXlr5rNDSO5rRG5T4RcDlwIHcD9uhLCVPUVSkKtYWLb8unrG
   a75yDbmWRa9p5K3QxRuazLg4vRE5m1aRICmz/OpvjagPihEjvvRBHtLED
   V4TzJe246sJuuCoG9tJqdYSER2+w2zcgFOV3fRcg+c2jTTBON+d+Mt55U
   TzbI1T3fhM/kPOuH1jiBOuQJ/6PwEG2Pi/x1pRZAxKEZOe0H2YdwgKls8
   qe4PEb4GZD8LsizTSbZFrNuv2h79ju185naCkaBR6WaNLhQPcU7sgKLZZ
   +oMtMsSvkmt7oEcAzrei9acBX80LQW7NEj4EUHgYfCCcnmm9lXtEoMLlT
   A==;
X-CSE-ConnectionGUID: MrlXFqZBRyO/ce2cxUEwXA==
X-CSE-MsgGUID: sCbKyhSESQmIHp4sWNSGfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7115548"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7115548"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:44:57 -0800
X-CSE-ConnectionGUID: +uA5BKOnTU6iBYizsFPtXw==
X-CSE-MsgGUID: 2/2LnutiR1+ypS4SnTzSTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19322858"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.194])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:44:53 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 23 Dec 2026 16:44:49 +0200 (EET)
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
cc: bhelgaas@google.com, linux-pci@vger.kernel.org, tj@kernel.org, 
    Lukas Wunner <lukas@wunner.de>, LKML <linux-kernel@vger.kernel.org>, 
    stable@vger.kernel.org
Subject: Re: [PATCH] PCI/sysfs: Hold device reference across device_remove_file_self()
 in remove_store()
In-Reply-To: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
Message-ID: <fc4134d6-df6a-ec26-b2a2-4c6f5f49e3b9@linux.intel.com>
References: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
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

On Mon, 21 Dec 2026, Gaobin Huang wrote:

> Commit bc6caf02ccce ("pci: use device_remove_file_self() instead of
> device_schedule_callback()") replaced device_schedule_callback() with
> device_remove_file_self() in remove_store():
> 
> 	if (val && device_remove_file_self(dev, attr))
> 		pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));

Hi,

It isn't necessary to quote what can be seen from the diff.

> Unlike device_schedule_callback(), which took an explicit kobject
> reference before running asynchronously, device_remove_file_self()
> breaks the kernfs active protection on the remove attribute without
> holding a reference on @dev.
> 
> When remove_store() on a child PCI device races with concurrent
> removal of an ancestor PCI bridge (e.g., concurrent writes to a parent
> bridge's and child endpoint's sysfs remove attributes, or hot-unplug):
> 
>   1. The child remove_store() calls device_remove_file_self(),
>      allowing device_del() on the child to proceed without waiting,
>      and then blocks on pci_lock_rescan_remove().
>   2. The ancestor removal holds pci_rescan_remove_lock, recursively
>      runs pci_remove_bus_device() -> pci_destroy_dev() on the child,
>      and drops the last reference via put_device(), freeing the child
>      struct pci_dev synchronously.
>   3. The child remove_store() acquires pci_rescan_remove_lock and
>      passes the freed struct pci_dev to pci_stop_and_remove_bus_device():
> 
> 	BUG: KASAN: slab-use-after-free in pci_stop_bus_device+0x1c/0xd0
> 	Read of size 8 at addr ffff88810530e018
> 	Call Trace:
> 	 pci_stop_bus_device+0x1c/0xd0
> 	 pci_stop_and_remove_bus_device+0x35/0x70
> 	 pci_stop_and_remove_bus_device_locked+0x1f/0x30
> 	 remove_store+0xf9/0x110
> 	Freed by task 117:
> 	 kfree+0x179/0x530
> 	 device_release+0x81/0x140
> 	 put_device+0x24/0x30
> 	 pci_remove_bus_device+0x1c1/0x1e0
> 	 pci_remove_bus_device+0x64/0x1e0
> 	 pci_stop_and_remove_bus_device_locked+0x1f/0x30
> 	 remove_store+0xf9/0x110
> 
> Take a pci_dev reference with pci_dev_get() before calling
> device_remove_file_self() and release it with pci_dev_put() after

Drop both "with pci_dev_xx()". 

> pci_stop_and_remove_bus_device_locked() returns, keeping the struct
> pci_dev (and its pci_bus reference) alive until removal finishes.
> 
> Also return early in pci_stop_and_remove_bus_device() if
> PCI_DEV_REMOVED is already set so a racing caller that loses the
> pci_rescan_remove_lock does not issue spurious config-space accesses
> in pci_stop_dev() -> pci_pme_active() against an already-removed
> device.
> 
> Fixes: bc6caf02ccce ("pci: use device_remove_file_self() instead of device_schedule_callback()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
> ---
> Tooling note:
> Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
> assistant helped draft the initial analysis, patch, and changelog;
> I reviewed all code changes and verified the fix under KASAN+LOCKDEP
> in KVM.
> 
>  drivers/pci/pci-sysfs.c | 9 +++++++--
>  drivers/pci/pci.h       | 5 +++++
>  drivers/pci/remove.c    | 2 ++
>  3 files changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/pci-sysfs.c b/drivers/pci/pci-sysfs.c
> index 1f21856aa..a8323be85 100644
> --- a/drivers/pci/pci-sysfs.c
> +++ b/drivers/pci/pci-sysfs.c
> @@ -515,13 +515,18 @@ static struct device_attribute dev_attr_dev_rescan = __ATTR(rescan, 0200, NULL,
>  static ssize_t remove_store(struct device *dev, struct device_attribute *attr,
>  			    const char *buf, size_t count)
>  {
> +	struct pci_dev *pdev = to_pci_dev(dev);
>  	unsigned long val;
>  
>  	if (kstrtoul(buf, 0, &val) < 0)
>  		return -EINVAL;
>  
> -	if (val && device_remove_file_self(dev, attr))
> -		pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));
> +	if (val) {
> +		pci_dev_get(pdev);

I suggest declaring the variable only here and use __free() so its 
the variable's lifetime doesn't exceed the validity of the reference.

> +		if (device_remove_file_self(dev, attr))
> +			pci_stop_and_remove_bus_device_locked(pdev);
> +		pci_dev_put(pdev);
> +	}
>  	return count;
>  }
>  static DEVICE_ATTR_IGNORE_LOCKDEP(remove, 0220, NULL,


-- 
 i.


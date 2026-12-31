Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741888;
	b=MOaDfRncOo1h4izMs6m/ScVLvT4zfUtAt28Phb/RWZa5CGzKyXbiT7BSoV2Cwu9id1RV
	 661D1AI2ceGzDos3wYGCPPznZarhpxi+SJeQ11aACUUpSHP7xpvGJkck3MdVneofdCS3t
	 W4G+2myN8PKK9UgDJK39Nr9qZ44/BKDlsiwNpSzCLNHQaP1JmQqtvvlutPhQeyud57J/Y
	 /cHJx66chP/ikbxj12QRd99swfRr6ME5Rlp1c7bRSmMyZj35zqK0FbY2Y1XtBLAxZp561
	 GE+mykEl7YW5Dl9LlOvDWGNdqZBn4MPACBQtz4q3jZq9fAmWXphEGki0U26XxO8Q5WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741888;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=4Z68BCIOQwhHarBuelQVNyzabgkev29dXZzs9zE87j4=;
	b=qKMm/jXy6HN1EuiVfJLoY2Ro7aV2fH2zI6QP38dwaTNwaUwKibnwG2r2MbnAYh6ipsaW
	 QUAdQaH64sLHqjFvea2TgBVdHHHz5U9S/AqNdva9+FEAA2pRQEiZtZHttIHb2Q4/wlzZY
	 dzm0hW0Z4WBhP25Al6GkI3DBu6K7W2XFT2xwuLAxaLZT/NtDahp0MhxSE3eI5uV/z7whU
	 cB0/RbBCNz7KK5K5XYVhDGSk4KNWotJpkNzAOnwmkX/g0AWD+ZhaaNvsmQU4cRvtYTcSv
	 1euuYbpGF/LcubpNq5X8usAGxBuCyC1dHuEqSn4ZNO8uUhUqFmxsr91HG/gTo+zAeIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="XrVnXN/b";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62078606A31F;
	Thu, 31 Dec 2026 18:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62078606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XrVnXN/b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798741888; x=1830277888;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=4Z68BCIOQwhHarBuelQVNyzabgkev29dXZzs9zE87j4=;
  b=XrVnXN/bok62+PoMD6O4V+MwGVH6o3DiJ38OkM/PIFx1ozZ4k0SwRDkz
   b8VYr/ruaJY305OldKQ/lCj+znxjUucgssZlynZkpWDd9f8W8zh/aQbeC
   vkYPQ5pORjbsAxZ4qDPEsgyw0Ivmh7t5nnxHqNNRbXVTfWDmOCtYPgPwN
   z2iQKX/jOe4DTMgVivF2gHPnGpcjpeyZiGZRv6goh3H1ncWJYFxOW4bAT
   yx1bj3K1IM6oUQn8lJ9O8dqkfDWTvnvDPQNt3jN2a/Fn5EJGsEGw2Idjw
   c29zfM8iiF5ph5LmdTPf5btCRQmpBv1OdhEvaNBuhlmomZYgq9FQ3H4WY
   Q==;
X-CSE-ConnectionGUID: zNzywIVnQeaHpNe9N7v81A==
X-CSE-MsgGUID: 55HNuVaxSzCOitQRf/YWxg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7658989"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7658989"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:31:27 -0800
X-CSE-ConnectionGUID: sqwba6iiTfWz31ce5fNSFg==
X-CSE-MsgGUID: ISnXGHImThqyvqaiQa0HDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="22903384"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.167])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:31:24 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Thu, 31 Dec 2026 20:31:21 +0200 (EET)
To: Christoph Loy <loy.christoph@gmail.com>
cc: bhelgaas@google.com, linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, rathodpriyank@google.com
Subject: Re: [PATCH 4/4] PCI: acpiphp: Hold bridge resumed during resource
 assignment
In-Reply-To: <20261230183704.20702-5-loy.christoph@gmail.com>
Message-ID: <dab548fe-7331-7107-55df-1ad8155d555e@linux.intel.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com> <20261230183704.20702-1-loy.christoph@gmail.com> <20261230183704.20702-5-loy.christoph@gmail.com>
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

On Wed, 30 Dec 2026, Christoph Loy wrote:

> pci_assign_unassigned_bridge_resources(dev) writes the bridge's
> window registers via pci_setup_bridge().  Nothing held dev resumed
> across that call: acpiphp_check_bridge() only holds a runtime PM
> reference on the enclosing bridge, and pci_scan_bridge_extend()
> drops its pm_runtime_put(&dev->dev) without marking the device busy.
> 
> For a pcieport bridge with bridge_d3 enabled and no added children
> yet below it (e.g. a Thunderbolt switch downstream port enumerated
> before the NHI behind it appeared), the runtime PM workqueue could
> run pci_pm_runtime_suspend() concurrently: snapshot a torn window
> into saved_config_space[], or complete while the config writes are
> dropped in D3cold, leaving pci_reenable_device() to power the
> device to D0 while it is still RPM_SUSPENDED.
> 
> Hold dev resumed with pm_runtime_get_sync(&dev->dev) from right
> after pci_scan_bridge() returns until the assignment finishes,
> covering pcibios_resource_survey_bus() and the assignment itself,
> mirroring pciehp_enable_slot().  All callers already hold

pciehp_enable_slot() doesn't call either of those??? You should really 
review what non-sense your LLM writes and not just dump it on use 
unchecked.

> pci_lock_rescan_remove(), and runtime resume does not need that
> lock, so this cannot deadlock.
> 
> Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
> ---
>  drivers/pci/hotplug/acpiphp_glue.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
> index 92da652add1..36e00b211d2 100644
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -526,10 +526,18 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
>  
>  		max = pci_scan_bridge(bus, dev, max, 1);
>  		if (dev->subordinate) {
> +			/*
> +			 * Keep dev resumed across the survey and assignment
> +			 * below: pci_scan_bridge() dropped its PM reference
> +			 * without marking dev busy, and bridge_d3 runtime
> +			 * suspend must not race the window programming.
> +			 */

Wouldn't it be better to wrap the whole thing instead of dropping PM ref 
in the middle?

> +			pm_runtime_get_sync(&dev->dev);
>  			pcibios_resource_survey_bus(dev->subordinate);
>  			/* Assign the bridge itself, not just devices below it. */
>  			if (acpiphp_bridge_needs_assignment(dev))
>  				pci_assign_unassigned_bridge_resources(dev);
> +			pm_runtime_put(&dev->dev);
>  		}
>  	}
>  }
> 

-- 
 i.


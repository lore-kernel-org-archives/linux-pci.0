Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741197;
	b=bAlc1s+HClANv7KfOmVuxkxPfXyH4acLSC0wpP2RKpYEuvBYOQ8Q/DgrJVPK0gf75WHY
	 fKy/LvTDWnX2tHO7OReaaaciAPxj9Tr0o9a8OdHZreSGO6zgH/L35xLKjnPBKhMIQxp1B
	 6dtWARyO2OKH1PI87dWk+wKzsmrjxxr7B5ZDa/6POO5USVksUwOvfG4TFkaf01Eo+waE+
	 +e5CI563q/sJ/aWplzAuCzxnBrGQvU/1WZzdPJHX00qcmcdS0MvJSQUagEFOxo5AgoXgG
	 aB1rvcOvsWap/8PIaHU3q9EXE1pe0GccbyTIMkcZlIKhpEOTasek/jk8SkPcdpne7gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741197;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=tWtOe6sQTKGxMVb/6LkeITrUhmUlnX9G4dc7K2hNO9E=;
	b=fzMRgfPxuI0imtbENPI7xoQtR8vb5Mi3NVh6IchsG/iwYr9WmXEKp8r9/BI++RU4JRER
	 dtYDu01R2RzIhUUmvjePR0aD9Kq5skaHG6iBXIwbmlD06zYsGsxYLhwtFpIlFWc29llSw
	 Q6xt3oSM49FulN+PeNjw5vi+1iZANKCoUoLfc97Z+88dUlGB8HzC6oPfQl8wtK5oBNJr6
	 mknp+c9upbPIiuqnpNvD9/3+/BzMXn+KvSkS9+jjvH+PlJjLhQmkwOyq2MghoWvh/ekHb
	 jvknWV3Ubg9KygLuiXQEqCvMzKPlBrsMkTFxTpEOqLDA/Aqkh1VaR9wiiPW/xiQrpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z6yTXY5e;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7885D606A31F;
	Thu, 31 Dec 2026 18:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7885D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z6yTXY5e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798741197; x=1830277197;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=tWtOe6sQTKGxMVb/6LkeITrUhmUlnX9G4dc7K2hNO9E=;
  b=Z6yTXY5elpSaIONkun7qBNtoZBXptJrW1ZORD1ec0BRINoFUvwhJOVy6
   /Xs/HofBu2r7bDlw9Qt5c3GlltO+y0BPujJ8gtq6yvX2Z7eU5vj0NlvaR
   YVvF7Fo2dBHzsPousmOMXp5GIlic99Y/7Mt2NToyOODgxyxCLvz7wxvW7
   cNwjVKk3iu6BE2PWR2yKONxPZvwUjZx4j9gg72qOwozNzTrg5P6zHoscQ
   fAruWtH+dkw3OfCx0J7Ot8c31SqZHY23Ay8GRBqOg7KpppnXiH0ylr6eh
   0aXtGrzGGWLftku4h7kHQOqqzb4oLjTTiQ+ymSoc5hgSwKsp3ebBSrJpf
   Q==;
X-CSE-ConnectionGUID: yASSm3/xQBqH9JyfS0J/eA==
X-CSE-MsgGUID: L6tkMmMXSyCuBOU0PvHLjg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7534810"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7534810"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:19:56 -0800
X-CSE-ConnectionGUID: uzYABBMYTwycds//2p/BSg==
X-CSE-MsgGUID: EyRXaE0eQECZtpOZ9vC4jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20680689"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.167])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:19:53 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Thu, 31 Dec 2026 20:19:49 +0200 (EET)
To: Christoph Loy <loy.christoph@gmail.com>
cc: bhelgaas@google.com, linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, rathodpriyank@google.com, 
    stable@vger.kernel.org
Subject: Re: [PATCH 2/4] PCI: hotplug: Assign bridge windows when rescanning
 non-hotplug bridges
In-Reply-To: <20261230183704.20702-3-loy.christoph@gmail.com>
Message-ID: <4c20db88-672a-8ea2-90f2-4124bee97394@linux.intel.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com> <20261230183704.20702-1-loy.christoph@gmail.com> <20261230183704.20702-3-loy.christoph@gmail.com>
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

> On a Dell XPS 15 9570 with an Alpine Ridge Thunderbolt 3 controller,
> hot-plugging a Thunderbolt dock after boot left the Thunderbolt host
> controller (NHI, 8086:15d9) unusable: boltctl list did not show the dock
> and the thunderbolt driver failed to probe the NHI.  Booting with the
> dock already attached worked.
> 
> The root port is managed by pciehp.  The NHI sits behind 03:00.0, a
> non-hotplug bridge that pciehp does not enumerate.  The Thunderbolt
> firmware powers the NHI up a few seconds later and sends an ACPI Notify
> event, which makes acpiphp_native_scan_bridge() rescan that bridge.
> Because the bridge was empty during the initial scan, its memory window
> had been disabled as unused:
> 
>   pci 0000:03:00.0: disabling bridge window ... (unused)
> 
> acpiphp_native_scan_bridge() then only sized and assigned resources for
> the subordinate bus:
> 
>   pcibios_resource_survey_bus(dev->subordinate);
>   pci_bus_size_bridges(dev->subordinate);
>   pci_bus_assign_resources(dev->subordinate);
> 
> pci_bus_size_bridges() turns the bridge window into a request with a
> size and alignment but no parent, and pci_bus_assign_resources()
> allocates the NHI BAR inside that unallocated window.  The allocator
> treats the sizing value as a real address and places the BAR at
> 0x00100000, inside system RAM, while the bridge hardware does not
> forward that range at all:
> 
>   pci 0000:04:00.0: BAR 0 [mem 0x00100000-0x0013ffff]
>   thunderbolt 0000:04:00.0: BAR 0: can't reserve [mem 0x00100000-...]
>   thunderbolt 0000:04:00.0: error -EBUSY: cannot obtain PCI resources
> 
> Assign resources for the bridge itself as well, using the helper that
> pciehp and shpchp already use.  pci_assign_unassigned_bridge_resources()
> sizes the bus below the bridge, allocates the bridge window on its
> parent bus, assigns the devices below the bridge inside that window,
> and programs the bridge's base/limit registers.  The NHI then lands in
> the free hole of the parent window:
> 
>   03:00.0 window -> [mem 0xca000000-0xca0fffff]
>   04:00.0 BAR 0  -> [mem 0xca000000-0xca03ffff]
> 
> Calling the helper on the enclosing hotplug bridge is not an option:
> commit 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly
> under the non-hotplug bridge") moved away from that because resizing
> all hotplug bridges could reserve extra I/O space over ACPI GPE
> registers.  Assign resources only for the non-hotplug bridge that
> gained a new child.
> 
> acpiphp_sanitize_bus() only walked &bus->devices.  Since enable_slot()
> now also assigns resources below bridges on that bus via
> acpiphp_native_scan_bridge(), a child below such a bridge whose
> assignment failed would never be checked, and the recursive
> pci_bus_add_devices(bus) would add it anyway despite its required
> resources not having been assigned.  Recurse into dev->subordinate in
> acpiphp_sanitize_bus() so such devices are removed before they are
> added, matching the existing cleanup for devices directly on the bus.
> 
> Fixes: 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly under the non-hotplug bridge")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
> ---
>  drivers/pci/hotplug/acpiphp_glue.c | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
> index fc95d5814ec..3d9af2dc6a8 100644
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -465,7 +465,14 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
>  		max = pci_scan_bridge(bus, dev, max, 1);
>  		if (dev->subordinate) {
>  			pcibios_resource_survey_bus(dev->subordinate);
> -			pci_bus_size_and_assign_resources(dev->subordinate);
> +			/*
> +			 * The bridge may have been empty during an earlier
> +			 * scan, leaving its windows unassigned (e.g. the
> +			 * Thunderbolt NHI appearing after the root port was
> +			 * hot-added).  Assign the bridge itself as well,
> +			 * not just the devices below it.
> +			 */
> +			pci_assign_unassigned_bridge_resources(dev);

I really hate how inconsistent all these fitting and assignment algorithm 
entrypoints are (and how confusingly they're named). The naming problems 
might be the cause for the first problem. I should looked at that at some 
point (but it doesn't look the first thing as there are many higher prio 
items than that and too much pending work that it would conflict with).

Generally, it looks correct to resize the windows of the bus itself in 
case of hotplug (except with realloc=off which is another thing that I've 
worked to fix but that it will take many prerequisites to reach that 
point).

Could this actually use pci_assign_unassigned_slot_resources() like the 
else branch and therefore the call be moved after the if/else?

>  		}
>  	}
>  }
> @@ -736,6 +743,15 @@ static void acpiphp_sanitize_bus(struct pci_bus *bus)
>  	unsigned long type_mask = IORESOURCE_IO | IORESOURCE_MEM;
>  
>  	list_for_each_entry_safe_reverse(dev, tmp, &bus->devices, bus_list) {
> +		/*
> +		 * Assignment in enable_slot() also covers devices below
> +		 * bridges on this bus, so sanitize those hierarchies too;
> +		 * otherwise pci_bus_add_devices() would add a device
> +		 * whose required resources were never assigned.
> +		 */

I'm not sure if this comment is really beneficial at all.

Also, LLMs write overly verbose comments, so you have to contantly 
instruct them to be brief/terse and write to experienced developers.
Otherwise our code will soon be littered by multi-line comments that add
no value.

I think these two changes are logically separate so I don't know why you 
put them into a single change.

> +		if (dev->subordinate)
> +			acpiphp_sanitize_bus(dev->subordinate);
> +
>  		for (i = 0; i < PCI_BRIDGE_RESOURCES; i++) {
>  			struct resource *res = &dev->resource[i];
>  			if ((res->flags & type_mask) && !res->start &&
> 

-- 
 i.


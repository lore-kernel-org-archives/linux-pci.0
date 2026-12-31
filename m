Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738766;
	b=U3KIRpmhH3ZTdqEkMxWJTO7xv+yNkgq7dF/09VFhO3PxWo1tlciI2j5Wdm3UD+Uramrb
	 RMV0+EWHNYmzHWPLuOUtZee8t7+Wnq871PP/B11aLrwI13NoTTP204OLNx7qQJwazz5HD
	 opeyTsLE3zqtBYrdteL7iu5uU3Ai1edflBcVnqGhm98MiM0RWwkr17miQajIIH7KbqjFO
	 PE3EG1UB4b8uVbVRxagxxU4APFMPJOgn88Zy9JV11BRqa23Liq/ov7qVQsptMQLTlvuzV
	 ujBCb5rm3pT8YMeUhT6+L+UrWttiR+flO20m1DNUnysd6yuW82pnlY5pEXLN7ojp1sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738766;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=9vhgIiRfp93ZL3U7xDLcjclJuIx7Asg3u6Ydclv3kFg=;
	b=GYRlR8FV1T53xy0ODw3jTisCirOR7onOh2ACdEdxt3YOs1cKY2QM/+WcPvctUIOqaDWh
	 2FIntrJu4ZJDqY7Sda+Xl/MtEprcBe8aAt1L2WzmzDUw7xdNsL6GczeKtvMg22BM/DMpm
	 EmIePhXTINQfKnlWLDx5bsHqn6LYVq3mzhF3Z2YJmscCpJd6RcWhxVxlysLYlvAiimSBX
	 JioS6PkhMs4t+p92r5JzqL0J0nFQTO4Esv+UEbcyuunkS3d4+Men7ZUkunUIgbQSJoVQj
	 S6jLAgo9H1/zNuQydrs6lT8BRcGEKyxUrikEcxDIxrbZbeIsbQg84N/1l7l5Kypc4+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YxhsOrW+;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9F5606A31F;
	Thu, 31 Dec 2026 17:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YxhsOrW+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798738766; x=1830274766;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=9vhgIiRfp93ZL3U7xDLcjclJuIx7Asg3u6Ydclv3kFg=;
  b=YxhsOrW+sgOrgzELtf79aUsVhp24fA/OTyOO7KlbOsVT4BfAROCHTtvx
   HCNEPRRPuemmv1RvnDbyDXysEbvhFKNyB3UAlq7JnqIx/npsGTLiunP95
   rBLkfelXBJfQSkssRVBUCZgSNFXBjAv4LQO+t2mCDkKwP5VLXPnD2yePA
   9eqP/J2fYtUfyv7FS1+N6uckG69YAVElGTG4QVHe71ip8oXQgO0D0Hkxk
   Rwhu3TQMcHmCf0xe3VZwWIYrzr2SLfWUZoVtMNEdCY3uxP7f/r2awoRtv
   D5KmlD4sU5zRgQXvR1kSe+cCA2wLn91LaEZZPmK8E+ArlNAga3UQ2JUod
   w==;
X-CSE-ConnectionGUID: t2dS1kf7THGBKUWVB6hIMw==
X-CSE-MsgGUID: XJd4PK4DT4ixGVwIR0taqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7684797"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7684797"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 09:39:25 -0800
X-CSE-ConnectionGUID: FEe/OfzgSm+/+s26YJSDMg==
X-CSE-MsgGUID: ZL94wft8QfKwqSGZux6RBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="22577297"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.167])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 09:39:23 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Thu, 31 Dec 2026 19:39:18 +0200 (EET)
To: Christoph Loy <loy.christoph@gmail.com>
cc: bhelgaas@google.com, linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, rathodpriyank@google.com
Subject: Re: [PATCH 3/4] PCI: acpiphp: Only assign bridge resources when
 needed
In-Reply-To: <20261230183704.20702-4-loy.christoph@gmail.com>
Message-ID: <160aa58e-a38a-f09f-9121-06777ea3d2f9@linux.intel.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com> <20261230183704.20702-1-loy.christoph@gmail.com> <20261230183704.20702-4-loy.christoph@gmail.com>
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

> acpiphp_native_scan_bridge() called
> pci_assign_unassigned_bridge_resources(dev) for every non-hotplug
> bridge on every ACPI Notify rescan.  Unlike pciehp and shpchp, which
> only assign resources when an empty slot gains a new device, this
> also ran for bridges that were already active and unchanged.
> 
> __pci_bridge_assign_resources() unconditionally calls
> pci_setup_bridge(), which briefly closes live prefetchable MMIO and
> I/O windows in hardware while rewriting them, and overwrites
> PCI_BRIDGE_CONTROL with the scan-time bus->bridge_ctl.  Worse, if a
> round 1 allocation below an active bridge fails,
> pci_prepare_next_assign_round() releases the bridge window with
> whole_subtree, detaching live resources below it before round 2
> reassigns them possibly at different addresses or not at all.

Hi,

To me this approach looks very hacky. And the ugly "check first step" code 
below confirms my suspicion.

We don't want more steps like that which just make the algorithm less and 
less tractable on overall. Instead, we should try to simplify things 
instead so that one thing/decision is only done in one place (my pending 
work heads to that direction in multiple yet to be series).

What should be done instead wrt. to problem you're seeing:

- Not release live resources that are in use by any endpoint driver. I've 
one inflight series towards that direction related to releasing subtrees 
[1] and more work somewhere deep down in my pending work chain to troly 
prevent touching anything resource that can be live.

- Not write bridge windows that are not changed (I've series to implement 
that already, and will send it somewhere in January but please realize 
I've many series which are pending and this isn't among the most higher 
prio ones as it's not on a critical path for some other series that has 
prerequisites; I'm also bit worried in overloading Bjorn with 10+ series 
outstanding if I send everything out at once). This series will be good 
also for emulated/virtualized scenarios as there rewriting window has 
non-trivial cost unlike on bare metal.

- Only write everything to HW once after all things have been sized and 
assigned, until then, everything should be tentative and reversable. I'm 
half way to get there. That is, enough setup data structures exist in one 
of my series, but I've not tried to implement the actual write-once 
approach yet. In any case, that's months if not a year away in 
upstreaming because of all prerequisites to pull this one off, but we'll 
see.

PCI_BRIDGE_CONTROL overwriting is also a bug that is fixed in my series. 
Furthermore, that register also lacks proper RMW locking that I've 
another series to addresses.

[1] https://lore.kernel.org/linux-pci/20261214193310.1954-1-ilpo.jarvinen@linux.intel.com/

-- 
 i.

> Only call pci_assign_unassigned_bridge_resources() when assignment
> is actually needed: when the bridge's own windows are not assigned
> yet (e.g. the bridge was empty during an earlier scan, as with the
> Thunderbolt NHI appearing after the root port was hot-added), when a
> device below the bridge was just discovered by the rescan and has
> not been added yet, or when a device below the bridge still has a
> required resource that is not assigned.  Already-active, unchanged
> bridges are left alone.
>
> Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
> ---
>  drivers/pci/hotplug/acpiphp_glue.c | 73 ++++++++++++++++++++++++++----
>  1 file changed, 65 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
> index 3d9af2dc6a8..92da652add1 100644
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -441,6 +441,68 @@ static int acpiphp_rescan_slot(struct acpiphp_slot *slot)
>  	return pci_scan_slot(slot->bus, PCI_DEVFN(slot->device, 0));
>  }
>  
> +static bool acpiphp_bridge_window_unassigned(struct pci_dev *dev)
> +{
> +	int i;
> +
> +	for (i = PCI_BRIDGE_IO_WINDOW; i <= PCI_BRIDGE_PREF_MEM_WINDOW; i++) {
> +		struct resource *res = &dev->resource[i];
> +
> +		if ((res->flags & (IORESOURCE_IO | IORESOURCE_MEM)) &&
> +		    resource_size(res) && !resource_assigned(res))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +static int acpiphp_check_child_needs_assignment(struct pci_dev *dev,
> +						  void *data)
> +{
> +	struct resource *res;
> +	bool *need_assignment = data;
> +	int i;
> +
> +	/* Newly discovered (not yet added) or still-unassigned required BARs. */
> +	if (!pci_dev_is_added(dev)) {
> +		*need_assignment = true;
> +		return 1;
> +	}
> +
> +	pci_dev_for_each_resource(dev, res, i) {
> +		if ((res->flags & (IORESOURCE_IO | IORESOURCE_MEM)) &&
> +		    resource_size(res) && !resource_assigned(res) &&
> +		    !pci_resource_is_optional(dev, i)) {
> +			*need_assignment = true;
> +			return 1;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * Assignment rewrites live bridge windows in hardware and may release
> + * and reassign the hierarchy below the bridge on a failed round, so
> + * only run it when the bridge window is unassigned or devices below
> + * the bridge still need resources.
> + */
> +static bool acpiphp_bridge_needs_assignment(struct pci_dev *dev)
> +{
> +	bool need_assignment = false;
> +
> +	if (!dev->subordinate)
> +		return false;
> +
> +	if (acpiphp_bridge_window_unassigned(dev))
> +		return true;
> +
> +	pci_walk_bus(dev->subordinate, acpiphp_check_child_needs_assignment,
> +		     &need_assignment);
> +
> +	return need_assignment;
> +}
> +
>  static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
>  {
>  	struct pci_bus *bus = bridge->subordinate;
> @@ -465,14 +527,9 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
>  		max = pci_scan_bridge(bus, dev, max, 1);
>  		if (dev->subordinate) {
>  			pcibios_resource_survey_bus(dev->subordinate);
> -			/*
> -			 * The bridge may have been empty during an earlier
> -			 * scan, leaving its windows unassigned (e.g. the
> -			 * Thunderbolt NHI appearing after the root port was
> -			 * hot-added).  Assign the bridge itself as well,
> -			 * not just the devices below it.
> -			 */
> -			pci_assign_unassigned_bridge_resources(dev);
> +			/* Assign the bridge itself, not just devices below it. */
> +			if (acpiphp_bridge_needs_assignment(dev))
> +				pci_assign_unassigned_bridge_resources(dev);
>  		}
>  	}
>  }


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630900;
	b=jBe2EL494g9JnfYQWSAc9VFy++/h/aZw8GqGOXa2pcbxkZB8s8qc8oMfRQGvgwnnam8O
	 xfGfvmQOE603h66BkeiU9MS9ewzdxb5nTcmxb7QFqGRb+m4Zo8wNU6PfUU9g284kKiSPT
	 FCpi8rbh6YS9pg3oaKA27egoaOM7zQLKoTJDZaSjRBVJXLkhVcDEnIAm1ttYax0JXXJJr
	 odAQErNccmy+pmdyJQu2PV/25/kUNFI0B0zTCSmkfQJD9oSJa4dJ0eR3wSVeJa4ZIVGrs
	 vqdpX3WA00pDVOFtTE1GlZ/WaZTHhbtPd3g2wvJWAExLAvFlsKO6bYKbmu6Y/oFxGCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630900;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=nbaa/4dHiGMCLxoUAjucNPEPutHoizRpwS6zf6obwwA=;
	b=UM0NnRxWzx2fijZTlXhZ7ktyQA5En8ZHzqg3daQIwnG4a9Mt2wd74ptKYDGWJHMPBT0B
	 JkgzdpqjVuzEvQgc8CXA0rDyF7ZgqfKk4KQqTzmt+GPpM5tM/FCgC5+VNw/GhoVDnshaO
	 2rmhkE26prit9UvqCFMFOszNs8TtvIcPBN0poiL76JKzuaapmiNKi9iM5Y/sFAQ8HvIQs
	 GkEuxGc9u5ZFqeVFyilhc4/dFPdWET4B6IRrvW2TMkk9tO2Zhb3dd3nsZILwqv9tkJypa
	 s8jDVMUTSzy9h5nnURSIxE/dFfzr5GOxJAd5dMeiHWCWuE1/TI/HPGVKUSM2Oev+cGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VjoLYqrG;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18A6606A685;
	Fri, 18 Dec 2026 21:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A18A6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VjoLYqrG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630900; x=1829166900;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=RrckXCn2NO+k5AWxtw0wCg7D77hlk92CxTBFiE7ujMc=;
  b=VjoLYqrGQY8mR/M+8CRH4GXJbdVRR7NnR10835SGJDM3A/G1ApopbGT0
   LfiCGWzHo6p6LBwqh0BJ7pO/U7lStY2dQatrh2Z6tt8Cal2GwN61dxN2l
   67dShn3uI99EnH434AIXPAUEjgnyuEX9DDGCY6QIriU2lAlKDsx5AdKDO
   a1WSpxsqdvF94jteOddHW7SEKcA+v0MXSDdun2Tp8EUT5Aub71RMAvLm9
   YmQ3SHIoiCWl0rKCeRpKJ86Ti8sfsdqco9lQiC5ObAzgYLI6O9AUGQ9nJ
   N9t8yxxxvRM6XLs+EGW84WWwylwdoF4PJAnoYy/JChPcZL7afJmNuuLZo
   w==;
X-CSE-ConnectionGUID: QdjeZxqHS+WpHqCIIuDB6g==
X-CSE-MsgGUID: MSSuxoMkSJq1O5a8rmLkbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="876817"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="876817"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:54:59 -0800
X-CSE-ConnectionGUID: 5Hwl0WhTTpKea1ZuvdOg0g==
X-CSE-MsgGUID: NSosonl0QvufQ3EknoH+iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="19838074"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:54:57 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 18 Dec 2026 23:54:54 +0200 (EET)
To: Priyank Rathod <rathodpriyank@google.com>
cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] PCI: Keep first-pass assignments when only optional
 resources fail
In-Reply-To: <20261217221320.2220719-1-rathodpriyank@google.com>
Message-ID: <b59395c4-855c-8527-91b1-547d1e790334@linux.intel.com>
References: <20261217221320.2220719-1-rathodpriyank@google.com>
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

On Thu, 17 Dec 2026, Priyank Rathod wrote:

> In __assign_resources_sorted(), the early-exit check when only optional
> resources fail in pass 1 is gated on list_empty(realloc_head).  Because
> optional resources (SR-IOV VF BARs, disabled Expansion ROMs, and bridge
> windows with add_size) populate realloc_head, an optional failure falls
> through to release assigned resources and repack them in LIFO order via
> reassign_resources_sorted(), fragmenting tight windows and causing
> unrelated VF BAR assignments to fail with -ENOMEM.

Hi,

What "unrelated" even means here? The point of this algorithm is to 
return failures so that we can make room for those BARs by releasing 
upstreaming windows. It's normal behavior that it returns failures in 
early rounds so the above just doesn't explain what actually fails here.

Hmm, for some reason I though add_list/realloc_head was alignment ordered 
(probably because I've had a patch to change that for more than year among 
my pending changes), but it isn't? I think that's what causes the ordering 
problem for reassign step that uses realloc_head to walk.

(That description is really bad in explaining what actually happens, there 
are many dots left for the reader to connect.)

> - Track whether pass 1 applied realloc_head and restore unassigned
>   save_head entries before inspecting failures so purely optional bridge
>   windows return to size 0 for pci_resource_is_optional().

I've another series which should fix fully optional window failure 
detection:

https://lore.kernel.org/linux-pci/20261209221011.2413-1-ilpo.jarvinen@linux.intel.com/

Does that help?

It removes the need to "return to size 0" entirely because the first loop 
doesn't mess up the size (this is also going to be the absolute 
requirement later when the code will start to deal also with assigned 
resources, as changing them without resource APIs will corrupt the 
resource tree).

I addition, I've another series  which simplifies 
__assign_resources_sorted() so that it actually becomes somewhat tractable 
(removing the in-between release complete from the picture, resources are 
then only released between rounds). But that has quite many dependencies 
still (simple fixes & preparatory refactoring, etc., in part because the 
PCI resource placement generalization series got stalled and I do need 
to touch pbus_size_mem()).

> - Take the early-exit path whenever pass 1 applied realloc_head and no
>   required resource failed, removing only this bus's entries from
>   realloc_head.
> - When falling through after pass 1 applied realloc_head, compute
>   fail_type from required failures only and drop unaffected unassigned
>   optional resources from realloc_head.


 
> Fixes: 2499f5348431 ("PCI: Rework optional resource handling")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
> ---
> Notes:
> I originally hit and verified this fix on real x86_64 and arm64 servers
> with a multi-function SR-IOV NIC (75+ VFs with 64-bit above-4G VF BARs
> and an optional 32-bit Expansion ROM) during sysfs remove, Secondary Bus
> Reset, and PCI rescan: without this patch, failing to place the optional
> 32-bit ROM caused already-assigned 64-bit VF BARs to be released and
> repacked in LIFO order, failing subsequent SR-IOV VF enablement with
> -ENOMEM; with this patch, first-pass VF BAR assignments are preserved
> and VF enablement succeeds.
> 
> I also reproduced and verified this exact commit on QEMU q35 with:
> 
>   00:02.0 Root Port (32-bit window fe800000-fe9fffff,
>                      64-bit pref window fc00000000-fdffffffff)
>    01:00.0 Switch USP -> 02:00.0 Switch DSP
>     03:00.0 igb (SR-IOV, 2MB Expansion ROM added after boot)
> 
> followed by removing 01:00.0 and rescanning (the 2MB ROM does not fit in
> the DSP's 1MB non-prefetchable window):
> - Before: bus 03 released all 5 assigned MMIO BARs and swapped VF BAR 0
>   and VF BAR 3 during LIFO repacking.
> - After: only the optional ROM fails on bus 03, 0 assigned BARs are
>   released, all BARs keep their first-pass assignments, and
>   sriov_numvfs=7 succeeds with no warnings.
> 
>  drivers/pci/setup-bus.c | 71 ++++++++++++++++++++++++++++++-----------
>  1 file changed, 52 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
> index 1a2050fe0403..99a99b15c809 100644
> --- a/drivers/pci/setup-bus.c
> +++ b/drivers/pci/setup-bus.c
> @@ -521,14 +521,22 @@ static void assign_requested_resources_sorted(struct list_head *head,
>  	}
>  }
>  
> -static unsigned long pci_fail_res_type_mask(struct list_head *fail_head)
> +static unsigned long pci_fail_res_type_mask(struct list_head *fail_head,
> +					    bool required_only)
>  {
>  	struct pci_dev_resource *fail_res;
>  	unsigned long mask = 0;
>  
>  	/* Check failed type */
> -	list_for_each_entry(fail_res, fail_head, list)
> +	list_for_each_entry(fail_res, fail_head, list) {
> +		int idx = pci_resource_num(fail_res->dev, fail_res->res);
> +
> +		if (required_only &&
> +		    pci_resource_is_optional(fail_res->dev, idx))
> +			continue;
> +
>  		mask |= fail_res->flags;
> +	}
>  
>  	/*
>  	 * One pref failed resource will set IORESOURCE_MEM, as we can
> @@ -617,6 +625,7 @@ static void __assign_resources_sorted(struct list_head *head,
>  	struct pci_dev *dev;
>  	unsigned long fail_type;
>  	resource_size_t align;
> +	bool realloc_applied = true;
>  
>  	if (!realloc_head)
>  		realloc_head = &dummy_head;
> @@ -630,6 +639,7 @@ static void __assign_resources_sorted(struct list_head *head,
>  		if (pci_dev_res_add_to_list(&save_head, dev_res->dev,
>  					    dev_res->res, 0, 0)) {
>  			pci_dev_res_free_list(&save_head);
> +			realloc_applied = false;
>  			goto assign;
>  		}
>  	}
> @@ -688,35 +698,58 @@ static void __assign_resources_sorted(struct list_head *head,
>  		goto out;
>  	}
>  
> -	/* Without realloc_head and only optional fails, nothing more to do. */
> -	if (!pci_required_resource_failed(&local_fail_head, 0) &&
> -	    list_empty(realloc_head)) {
> -		list_for_each_entry(save_res, &save_head, list) {
> -			struct resource *res = save_res->res;
> +	/*
> +	 * Restore unassigned resources before inspecting failures so
> +	 * purely optional bridge windows (size0 == 0, add_size > 0) return
> +	 * to size 0 and pci_resource_is_optional() classifies them properly.
> +	 */
> +	list_for_each_entry_safe(save_res, tmp_res, &save_head, list) {
> +		res = save_res->res;
>  
> -			if (resource_assigned(res))
> -				continue;
> +		if (resource_assigned(res))
> +			continue;
>  
> -			pci_dev_res_restore(save_res);
> -		}
> +		pci_dev_res_restore(save_res);
> +		list_del(&save_res->list);
> +		kfree(save_res);
> +	}
> +
> +	/*
> +	 * When pass 1 already applied realloc_head and only optional
> +	 * resources failed, all required resources succeeded and optional
> +	 * resources were already tried in descending alignment order.
> +	 */
> +	if (realloc_applied &&

My series linked above avoids touching the resources in step 1 so you can 
probably keep using list_empty() as before.

> +	    !pci_required_resource_failed(&local_fail_head, 0)) {
> +		list_for_each_entry(dev_res, head, list)
> +			pci_dev_res_remove_from_list(realloc_head,
> +						     dev_res->res);
>  		pci_dev_res_free_list(&local_fail_head);
>  		pci_dev_res_free_list(&save_head);
>  		goto out;
>  	}
>  
>  	/* Check failed type */
> -	fail_type = pci_fail_res_type_mask(&local_fail_head);
> +	fail_type = pci_fail_res_type_mask(&local_fail_head, realloc_applied);
>  	/* Remove not need to be released assigned res from head list etc */
>  	list_for_each_entry_safe(dev_res, tmp_res, head, list) {
>  		res = dev_res->res;
>  
> -		if (resource_assigned(res) &&
> -		    !pci_need_to_release(fail_type, res)) {
> -			/* Remove it from realloc_head list */
> -			pci_dev_res_remove_from_list(realloc_head, res);
> -			pci_dev_res_remove_from_list(&save_head, res);
> -			list_del(&dev_res->list);
> -			kfree(dev_res);
> +		if (resource_assigned(res)) {
> +			if (!pci_need_to_release(fail_type, res)) {
> +				/* Remove it from realloc_head list */
> +				pci_dev_res_remove_from_list(realloc_head, res);
> +				pci_dev_res_remove_from_list(&save_head, res);
> +				list_del(&dev_res->list);
> +				kfree(dev_res);
> +			}
> +		} else if (realloc_applied &&
> +			   !(res->flags & fail_type &
> +			     (IORESOURCE_IO | IORESOURCE_MEM))) {
> +			int idx = pci_resource_num(dev_res->dev, res);
> +
> +			if (pci_resource_is_optional(dev_res->dev, idx))
> +				pci_dev_res_remove_from_list(realloc_head, res);

This will break the multi round feedback so the upstream windows won't 
get enlarged to accomodate the optional resources?

Also, I somehow feel you're putting more than one logical change into one 
here.

-- 
 i.


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649680;
	b=Owqc8RqyCDbDUlXJA6ygMZ0Q2zyGSPL6dGKSQfyewZiqI4wDgkGJAePCo6//j5y2jS3T
	 6G8sk70wNMvpWGedzM+q+hZ9rBAi4/KoyIUSgZU1lZZV/P5JoxUQveYXizD+728FI0YD0
	 /tg434d7zIN1Wnb72MrHAclnnNdzY4sqgjThJ6Us94byQxqrjxhZr1/pOeeB6jd/PETuc
	 xVWdoRqFWsyn51+T6A1Fx+mL0Zkt1GmeW9vCKWTESPZLV5U8B6qV83S9seOAmWssKyRMh
	 PAcj8v7w6L5qp4431/a7SCJvuVGIVcMLJYEBGDwdaEBKCbGjGM1Yk64mNyLcgRw8vPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649680;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=x2McYR/LuRp54zJqKFO3vTfDubEqr6oJl9SLVUOAgpk=;
	b=w/DUoSGWaih9w5pQ50azWtzUKoQWT03pREq3/vgt4a5vZrVcb+O6pptRtYPEc6WJfHom
	 JX0XKmlJdfNnUAjoL6Q7lqoiXAEhJHA7wh2sDG4XxUunEwViCwtz8X+HEP3YuV1gx6I01
	 1RMqwCTgctSqfaLjTXQyITYawt1RX8ELlaqZXO4D/0JI0h5ui6vgRfxnP07njpCUPYVSf
	 eyO2z7NbNZPAiwJk5ABZPblX2i2DVMObLc2oHdHskQjwyLhdyto24rxFXjhqDFW3SXABJ
	 7FhpwFQu03IrGJLbzDoztT3qOSojmr9XJwubzwoKTsoufwNIMQdvsweBe+aIF8VTk+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P45DRAUM;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5144B606A332;
	Mon,  7 Dec 2026 13:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5144B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P45DRAUM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796649679; x=1828185679;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=x2McYR/LuRp54zJqKFO3vTfDubEqr6oJl9SLVUOAgpk=;
  b=P45DRAUMNhTpht8j5+I/eSiZewDYeR9t89UH31WPmKabAwj2u0RFQDNB
   UhdbnXezUux1nC8Z+uhXZhEG83AktkBcUe1C+BHeJaqpE8bDLxjtnQj0v
   cyDcxYwCdTt7UjD6aqcGUeWN3jw7DZVDkLfxP5mHegGCkGg/ry9bcOkXr
   ns8OXu8KfX5LsjZm72lcnRUBVoq1vaiTJZDb++tHJHLVGgwF0jtrtA+Qb
   LcnHJvarkQzdxMwvfPVtsosmI7KK1hiwqCNoYET4eh80BSNC5Tcjs6+N4
   7oYF9byd1dOwtG36Jga3Zwvsb4fa0yLDPJ+V+LTPKtrEh6xT0q1FgZuPa
   g==;
X-CSE-ConnectionGUID: O/F1oAstTTyiIzjWLYoUHg==
X-CSE-MsgGUID: Yzt41db8TgaMQFFfsyfM9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5537342"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5537342"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:21:18 -0800
X-CSE-ConnectionGUID: bjYxDgs1Rz2lI2wUO5amCQ==
X-CSE-MsgGUID: aoMG2U+lQ6ia42dvLu5xHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14967181"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:21:15 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 7 Dec 2026 15:21:10 +0200 (EET)
To: Yang Siyuan <hsyysy@163.com>
cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
    x86@kernel.org, Thomas Gleixner <tglx@kernel.org>, 
    Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
    Dave Hansen <dave.hansen@linux.intel.com>, 
    "H . Peter Anvin" <hpa@zytor.com>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 5/8] x86/PCI: Warn when BARs overlap ECAM
In-Reply-To: <20261207115504.1682865-6-hsyysy@163.com>
Message-ID: <b0d7981e-7a57-b562-291d-7ed636ff57d0@linux.intel.com>
References: <20261207115504.1682865-1-hsyysy@163.com> <20261207115504.1682865-6-hsyysy@163.com>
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

On Mon, 7 Dec 2026, Yang Siyuan wrote:

> insert_resource() nests a resource that is completely contained in ECAM
> under cfg->res and returns success, so checking the result of
> insert_resource_conflict() misses the most interesting case: a BAR that
> firmware programmed inside ECAM.  It also reports empty bridge windows
> that merely contain ECAM.
> 
> Walk the PCI device list at late_initcall and report standard, ROM and
> SR-IOV VF BARs whose ranges overlap an ECAM region.  A single device
> walk compares each BAR against all snapshotted ECAM ranges.
>
> Treat a BAR that is already linked as valid even if PCI core has not
> cleared IORESOURCE_UNSET yet, and keep an unlinked fixed BAR that
> pci_claim_resource() failed to claim.  Skip unlinked zero-based, unset,
> or disabled resources.  Read dev->resource[] under
> pci_rescan_remove_lock() and device_lock(), so PCIe hotplug reallocation
> and sysfs BAR resize cannot expose a transient range.
> 
> Snapshot the ECAM ranges under pci_mmcfg_lock, so a concurrent host
> bridge hot-add cannot push an existing region out of the array.  Derive
> the range from address, start_bus and end_bus like the allocator does,
> so a stale cfg->res.end or a cfg->res reset by
> release_child_resources() does not change what is reported.
> 
> Signed-off-by: Yang Siyuan <hsyysy@163.com>
> ---
>  arch/x86/pci/mmconfig-shared.c | 93 ++++++++++++++++++++++++++++++++++
>  1 file changed, 93 insertions(+)
> 
> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
> index 115a1e5ca..c693ccb9b 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c
> @@ -1028,6 +1028,99 @@ static bool pcibios_bar_overlaps(const struct resource *ecam)
>  	return false;
>  }
>  
> +static void __init pcibios_check_bar_overlaps(const struct resource *ecam,
> +					      int n)
> +{
> +	struct pci_dev *dev = NULL;
> +	int i, j;
> +
> +	/*
> +	 * PCIe hotplug reallocates resources under pci_rescan_remove_lock
> +	 * without taking device_lock() for every BAR write.
> +	 */
> +	pci_lock_rescan_remove();
> +	for_each_pci_dev(dev) {
> +		device_lock(&dev->dev);
> +		/*
> +		 * Check the standard BARs, the ROM BAR and the SR-IOV VF
> +		 * BAR resources.  Bridge windows are not reported: they
> +		 * legitimately cover ECAM, and a BAR is what aliases
> +		 * configuration space accesses.
> +		 */
> +		for (i = 0; i < PCI_BRIDGE_RESOURCES; i++) {
> +			const struct resource *res = &dev->resource[i];

pci_resource_n()

> +
> +			if (!pcibios_bar_valid(res))
> +				continue;
> +
> +			for (j = 0; j < n; j++) {
> +				if (!resource_overlaps(res, &ecam[j]))
> +					continue;
> +
> +				pci_warn(dev, "resource %d %pR overlaps ECAM %pR; configuration space access may be corrupted\n",
> +					 i, res, &ecam[j]);

It would probably be more helpful if pci_resource_name() would be moved to 
linux/pci.h and then you use start with "%s %pR: ..." like the resource 
prints normally on PCI side do.

> +			}
> +		}
> +		device_unlock(&dev->dev);
> +	}
> +	pci_unlock_rescan_remove();
> +}
> +
> +/*
> + * Report BARs that ended up inside ECAM.  insert_resource() nests a
> + * resource that is completely contained in ECAM under cfg->res and
> + * returns success, so looking at the insertion result alone misses the
> + * most interesting case.  Walk the device list instead and report the
> + * actual BARs; this also avoids reporting empty bridge windows that
> + * merely contain ECAM.
> + *
> + * Snapshot the ECAM ranges while holding pci_mmcfg_lock, then walk the
> + * devices under device_lock.  Use the same address/start_bus/end_bus
> + * range as the allocator: cfg->res can be stale or reset by a hotplug
> + * reallocation round.
> + */
> +static int __init pcibios_check_ecam_overlaps(void)
> +{
> +	struct pci_mmcfg_region *cfg;
> +	struct resource *ecam;
> +	int n = 0, i = 0;
> +	u64 start, end;
> +
> +	mutex_lock(&pci_mmcfg_lock);
> +	list_for_each_entry(cfg, &pci_mmcfg_list, list)
> +		n++;
> +	if (!n) {
> +		mutex_unlock(&pci_mmcfg_lock);
> +		return 0;
> +	}
> +
> +	ecam = kcalloc(n, sizeof(*ecam), GFP_KERNEL);
> +	if (!ecam) {
> +		mutex_unlock(&pci_mmcfg_lock);
> +		return 0;
> +	}
> +
> +	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
> +		if (!pcibios_ecam_range(cfg, &start, &end))
> +			continue;
> +		if ((u64)(resource_size_t)start != start ||
> +		    (u64)(resource_size_t)end != end)

What is the purpose of that double cast? Is this a non-obvious way to do 
>= 4GB check?

> +			continue;
> +		ecam[i].start = (resource_size_t)start;
> +		ecam[i].end = (resource_size_t)end;

After the check above, these casts make even less sense.

> +		ecam[i].flags = IORESOURCE_MEM;
> +		i++;
> +	}
> +	mutex_unlock(&pci_mmcfg_lock);
> +
> +	if (i)
> +		pcibios_check_bar_overlaps(ecam, i);
> +
> +	kfree(ecam);
> +	return 0;
> +}
> +late_initcall(pcibios_check_ecam_overlaps);
> +
>  /* Add ECAM information for host bridges */
>  int pci_mmconfig_insert(struct device *dev, u16 seg, u8 start, u8 end,
>  			phys_addr_t addr)
> 

-- 
 i.


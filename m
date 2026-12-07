Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648882;
	b=CjwH6Hls2NF2eQULhbHvpodQ0Z6DLtk7yJgyLMQM3s1t+NWTJjbNmSlV4nViPdRzEs+u
	 rwN2sN29ZgGLb0MgarF8VQh1eTm4bBBr+Nkq7uwps9PgygS0cTGlVXKssiJXsKO/OfheJ
	 Zo9+CLqCEy2WDK6nvDhUhnbVJjv8wYkLpVDZTtRe8485PoI4doEeOjnN4/p8Y+MUUsSi4
	 J49k7lnyuAH2F7L1fL2Hc2eqCDDyyuiDZECagXrmJwhLLXTUJOB3ePyecXzAAr290Jwdw
	 gv4tyCzuJK0NuvzJIEyGYFp1HHAfGke7EsmNJa4aSZSENIoYEPtvL43YDzSaa0STW2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648882;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=BZGNuo3l/9/Cl/BGp2jNkO7EB7zrTFcytKLqKVZDlJA=;
	b=Wn94y0iAWnmU+SCEP9PKVnsc6BnIHX7izewsJgObNXPjaJ0J1l9xlUAcpBPLS/7WrNhB
	 rz8R8hotVqv16QekWhldwd6mEF562EbKlBxmfLYfafyVqwmdOu2Yuoh8eUY2+yCGl+xNS
	 DXYVZu8qvycGidv1BmReO6wPxXsq2WJeZRKcOZ/o6t65JNI5vgrQ0LTdS1EmEwPKxYMLT
	 smirMcVNETyTqRO6UMsCtoX2culNZ0OR8EESsUddqaDWT3QlE7hTl5AqwNT13p7Wxwevh
	 ePewcqByaemx7/pXeCyJ9CIVU2qiKo2bPGuIi1GrrmGHdAaOTiqd0G0WB+g2/slj8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NdiLJiRD;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED899606A31F;
	Mon,  7 Dec 2026 13:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED899606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NdiLJiRD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796648882; x=1828184882;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=BZGNuo3l/9/Cl/BGp2jNkO7EB7zrTFcytKLqKVZDlJA=;
  b=NdiLJiRDRGV45JgoHb9gu1AjAD4O5Voq8zMN1bKZ+pn6aztzuLeO8SZK
   VSaorkysye6henL3+ZzQhLM3vmr1RHGSEnSVnxxa69OuJB6fL3fHOV2C+
   X78qpkcMFoLnNq6SaxyT1eZiVIsYggidkvb3ZSgg7iwAcnUl4qC+rFA0Z
   troXIS8Me25GbKwvgVU2dQbw8d0syMPYH7yQB3vBnTp9rf3fBBdT9qvk3
   LdqZu8Xq2P44aMlKGuOLPGj17VuZ/l2FFa66tZpqUj0EOgESnSJZlBI/b
   Jp0HOIy0tWZ9o3BrBJe2RI53bjabRy1xVEs4qwwWhAlRmARHbAjsz2K11
   g==;
X-CSE-ConnectionGUID: OWr/aNA+TYCHherznATQkQ==
X-CSE-MsgGUID: 6sN6MQm8S4O3vUhZvCxTZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5463068"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5463068"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:07:10 -0800
X-CSE-ConnectionGUID: taSTaUfzSRCCFoBbRbURyQ==
X-CSE-MsgGUID: FkMFIQ1gTcCtuesSvAYd8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14702021"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:07:05 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 7 Dec 2026 15:07:00 +0200 (EET)
To: Yang Siyuan <hsyysy@163.com>
cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
    x86@kernel.org, Thomas Gleixner <tglx@kernel.org>, 
    Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
    Dave Hansen <dave.hansen@linux.intel.com>, 
    "H . Peter Anvin" <hpa@zytor.com>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 3/8] x86/PCI: Sync ECAM resource after bus number
 fixup
In-Reply-To: <20261207115504.1682865-4-hsyysy@163.com>
Message-ID: <4f017b09-d9b6-43a0-9d42-4a276512a26e@linux.intel.com>
References: <20261207115504.1682865-1-hsyysy@163.com> <20261207115504.1682865-4-hsyysy@163.com>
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

> pci_mmcfg_check_end_bus_number() adjusts cfg->end_bus when
> hostbridge-probed regions overlap, but leaves cfg->res.end and the
> resource name describing the original range.  The stale resource can
> cover MMIO beyond the aperture Linux actually maps, so
> pci_mmcfg_late_insert_resources() and anything else looking at cfg->res
> see a larger region than the hardware uses.
> 
> Recompute res.end and the resource name from the final bus range, but do
> it after pci_mmcfg_reject_broken().  is_mmconf_reserved() uses the
> current resource size as the starting point when it halves the range to
> find a firmware reservation; changing res.end before that check would
> change the sizes it tries and can disable ECAM on older machines.
> 
> Fixes: 56ddf4d3cf04 ("x86/PCI: MMCONFIG: add resource to struct pci_mmcfg_region")
> Signed-off-by: Yang Siyuan <hsyysy@163.com>
> ---
>  arch/x86/pci/mmconfig-shared.c | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
> index 9749820f6..41cf6ffbc 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c
> @@ -680,6 +680,29 @@ static int pci_mmcfg_for_each_region(int (*func)(__u64 start, __u64 size,
>  #define set_apei_filter()
>  #endif
>  
> +/*
> + * Sync cfg->res with the bus range that will be mapped.  Do this only
> + * after pci_mmcfg_reject_broken(): is_mmconf_reserved() uses the current
> + * resource size as the starting point when it halves the range to find a
> + * firmware reservation, so changing it before that check would alter the
> + * sizes it tries.
> + */
> +static void __init pci_mmcfg_sync_resources(void)
> +{
> +	struct pci_mmcfg_region *cfg;
> +
> +	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
> +		if (cfg->end_bus < cfg->start_bus)
> +			continue;
> +
> +		cfg->res.end = cfg->res.start +
> +			PCI_MMCFG_BUS_OFFSET(cfg->end_bus - cfg->start_bus + 1) - 1;

Use resource helper to adjust size.

> +		snprintf(cfg->name, PCI_MMCFG_RESOURCE_NAME_LEN,
> +			 "PCI ECAM %04x [bus %02x-%02x]",
> +			 cfg->segment, cfg->start_bus, cfg->end_bus);
> +	}
> +}
> +
>  static void __init __pci_mmcfg_init(int early)
>  {
>  	pr_debug("%s(%s)\n", __func__, early ? "early" : "late");
> @@ -688,6 +711,8 @@ static void __init __pci_mmcfg_init(int early)
>  	if (list_empty(&pci_mmcfg_list))
>  		return;
>  
> +	pci_mmcfg_sync_resources();
> +
>  	if (pcibios_last_bus < 0) {
>  		const struct pci_mmcfg_region *cfg;
>  
> 

-- 
 i.


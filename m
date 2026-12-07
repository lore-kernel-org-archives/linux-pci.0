Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649784;
	b=rBeu8NXX1loHJjtzAiT0Puarao1CVZVirsfnL0SkD4wb4Yhb5aN6xNLAAPOtpLtrJXut
	 7OWeQG4JSd4NAaNHD+REJ1DTLwIMmuyVKoWzrcUMbfrGeYMprhSU/KW+Obn7ewi+clVeX
	 uVJvJCmud3EyU/43WKpiNT4oIrYaBkZfdNv0+XTiYiG+Rirkd8P9g9gdXSCZsHfBBO/2g
	 mnn+ORVTF/OuTo6/FUd2jqPng3GwPNG52qDhUBYHJ9L9wACM6v0LIJJn1BYAbaSWh6zll
	 RyXh5cyd5awQopb2dVYd2s6bDKuBzYPXeGuklU4MfBEnGWc48EjrkE18D2d/5zGJoGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649784;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=Q0JpulYp+1qZVlNNpmYGx2zsmhsPhy8fn4AjcuRVo/4=;
	b=obKd2umPKeblpRUTgzBna5wG50rV7KjKm613GaQdust+TXcNS0aK6u3rip0rpHUHrNy7
	 Htzz8poVYkawFRt4WlG5kK5JfKM6LVRSHIMG66rgdzKQOGV0+eKYnuq7xz6/LreBTuPrL
	 vHRGqw7v2bCN8RLzSaKYuxQ1XD9aUIrwjhCarpW7lLLZKSyX2M1OKCAULtGtssqtQjWry
	 5PLvH6QwRdC0u9MI+KpR93cNYNwSewBrVDfBd0MGFaV8fd4IrEkLs1SokbvPoqiJdNNSo
	 GWQjZvawCdEyJiSd+lK6hhLM9DCaXvW4dDItlsr43MaVyj24FS52g7i3OdSjSQY7ciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YmD4G+5R;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A897606A322;
	Mon,  7 Dec 2026 13:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A897606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YmD4G+5R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796649785; x=1828185785;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=Q0JpulYp+1qZVlNNpmYGx2zsmhsPhy8fn4AjcuRVo/4=;
  b=YmD4G+5R8nUiE/z72ca0eiZzpFDE0uiTFMNwoVxvpHYEWAfmfgmbfHY2
   dPMFkIv1TRM5jmnNIwJwMr6lr6dB3UT2eZzm4lZIZBS72TJGUwavTiQa2
   HQlcXEC7YdVSDlpR2IXstvk9OZjLUDtgTT8HBubK3OJc1MUa3DURdyWfb
   2evVr1xlUI/PmgmSk+1jdYjrDou71/CCKa2gx2bZtyqf+XxzFZFYtNuDR
   t1gU17R1gSuJZmrEMKKQLOlu/nni4+aST2s0y20O3dkfMwKDakSmjka4r
   cTrpefmBuuZTTc0mcvvo1vMNjabdQ1fYyk8Y/M5O9LRMW9KAj5EG4qy3u
   A==;
X-CSE-ConnectionGUID: lUvG2IWZSGOE0UqzIw5/fQ==
X-CSE-MsgGUID: 8rigMJsZQ72UILYtRE4IZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5663183"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5663183"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:23:04 -0800
X-CSE-ConnectionGUID: UJHhtW1MTOKqCMJnqbxibw==
X-CSE-MsgGUID: a+HpWm+WSh616kiNMleRlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14588359"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:23:00 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 7 Dec 2026 15:22:54 +0200 (EET)
To: Yang Siyuan <hsyysy@163.com>
cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
    x86@kernel.org, Thomas Gleixner <tglx@kernel.org>, 
    Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
    Dave Hansen <dave.hansen@linux.intel.com>, 
    "H . Peter Anvin" <hpa@zytor.com>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 8/8] x86/PCI: Protect APEI ECAM walk with
 pci_mmcfg_lock
In-Reply-To: <20261207115504.1682865-9-hsyysy@163.com>
Message-ID: <b5353601-2068-7f14-15cb-52860e40cfe8@linux.intel.com>
References: <20261207115504.1682865-1-hsyysy@163.com> <20261207115504.1682865-9-hsyysy@163.com>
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

> pci_mmcfg_for_each_region() walks pci_mmcfg_list through
> arch_apei_filter_addr without holding pci_mmcfg_lock or an RCU read-side
> critical section, so host bridge hot-remove could free a region during
> the walk.
> 
> Take pci_mmcfg_lock for the whole walk.  The callback can allocate
> memory, so an RCU read-side section is not an option.
> 
> Use pcibios_ecam_range() for the reported range as well.  cfg->res can
> have been reset by a hotplug reallocation while the actual mapping still
> uses address/start_bus/end_bus.
> 
> Fixes: d91525eb8ee6 ("ACPI, EINJ: Enhance error injection tolerance level")
> Signed-off-by: Yang Siyuan <hsyysy@163.com>
> ---
>  arch/x86/pci/mmconfig-shared.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
> index dd0dcd9ec..f21c3dbdd 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c
> @@ -681,16 +681,25 @@ static int pci_mmcfg_for_each_region(int (*func)(__u64 start, __u64 size,
>  				     void *data), void *data)
>  {
>  	struct pci_mmcfg_region *cfg;
> +	u64 start, end;
>  	int rc;
>  
> -	if (list_empty(&pci_mmcfg_list))
> -		return 0;
> -
> +	/*
> +	 * The callback may allocate memory, so use the mutex rather than
> +	 * an RCU read-side critical section.  Hot-remove takes the same
> +	 * lock before it unlinks and frees a region.
> +	 */
> +	mutex_lock(&pci_mmcfg_lock);

With guard() you would not need to duplicate unlock call.

>  	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
> -		rc = func(cfg->res.start, resource_size(&cfg->res), data);
> -		if (rc)
> +		if (!pcibios_ecam_range(cfg, &start, &end))
> +			continue;
> +		rc = func(start, end - start + 1, data);
> +		if (rc) {
> +			mutex_unlock(&pci_mmcfg_lock);
>  			return rc;
> +		}
>  	}
> +	mutex_unlock(&pci_mmcfg_lock);
>  
>  	return 0;
>  }
> 

-- 
 i.


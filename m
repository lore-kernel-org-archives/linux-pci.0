Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817331;
	b=P4NEiLP2XCReihv51LLURg9+K7EDC+AIRJ6fuHtaBOTjGQ5gAwyX1jD9Z23gTMJxr+Hu
	 PPZhdMM0jsPllbv9vGojhlDzzpdZmJN9h2Tsd5BdWgthzR3awU/6JwxPiE902DvQsXJGB
	 1k5igrc3koaCPUS7mdAk1YkugpdVB7ECxTcIwhbe0kV0JOYDSxVXDlzFX/Rg6f2jOWvpw
	 DHTzTbkn7I/LXjVRIboK5HGNxsAhjw175SLeCeYavae89TJZDuMW2MG1A/piUMhnQdbJi
	 BSeQTgi70nZwDNgI/ebTZJRWBJfpfdBQoepn76iwSlZsbeV49HbaUuvGPlgaXTTCZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817331;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=FpLK+AuqP9Vx89okMph3EMHPeSCRoU9q31cwlJ1J4NM=;
	b=wvGCX6WlgHrK9OA1F2IZT/uxZ8fWX1HfRhea5/EXwCGfAdHu3LUZ83cryZk5kA7htB5z
	 C9FIWA36hWsKlYg9ZhNBU7GjDBQy8Hh6kMHHvSfnD/IF93vKTJOS0YfFWjxoSrEvubQwc
	 H2jAcTxViZmjf7BpzzCOF0BqkSwdsauLezsX8DoamZjMmzInAUJyQk3ZDmp1c5h/6le3F
	 OmlauCQy81eyqJTkAwmfIZofDOBhwC8EHbINpx27jotbwu+AJH26IkvIcZcsSrFMmLyry
	 AfCitCBgW0R1uXbfzf6IpgCrO1ZS5ISYlWap9AgwXUBooBcg4QEJXVIheqaHyU0eudg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z2IKD6EN;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DC7606A32D;
	Wed,  9 Dec 2026 11:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DC7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z2IKD6EN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796817331; x=1828353331;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=FpLK+AuqP9Vx89okMph3EMHPeSCRoU9q31cwlJ1J4NM=;
  b=Z2IKD6ENbPWzYBysl2Th61434f6vXFQjIP0PeOaDSUPUuc6qpae59hqc
   evPBoUZKS1e4BtdLy/bWjdaTjhnrRo/EXfyUbUwFuc2/QR+D5xUQph0BG
   /bm0Fzv2piQn0Dn/MHMhjJCnjVukHC7cSnD5kSTDPlCFdBV0E48r6E57c
   7W276/FPuK6ojqbaLEGvMqrO31JS4Li3AXoL7temPKKzOFKAekrp0HNcc
   tfTScUcDTn908BXjPFx2DKQt7kO5nTCVCygsXFBJPKn+u95NSNHDms6Hd
   sJZKZpT516C6XaUX2IwKYQMzh3CiGAMlndKzdsBey9qtOWVxCcUADNOLZ
   A==;
X-CSE-ConnectionGUID: n5s8VynzQMymHS6xZTjBbw==
X-CSE-MsgGUID: rnT728evREmoqaizkzF/GA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5722578"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5722578"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:55:30 -0800
X-CSE-ConnectionGUID: dO8+3WGYT1GpqTarESd6Ig==
X-CSE-MsgGUID: hUCIGdtTSwKcGfL4zVVwDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15155496"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.65])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:55:27 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 9 Dec 2026 13:55:23 +0200 (EET)
To: Yang Siyuan <hsyysy@163.com>
cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
    x86@kernel.org, Thomas Gleixner <tglx@kernel.org>, 
    Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
    Dave Hansen <dave.hansen@linux.intel.com>, 
    "H . Peter Anvin" <hpa@zytor.com>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4 01/13] PCI: Avoid underflow when clipping a resource
 to a region
In-Reply-To: <20261208153307.3326815-2-hsyysy@163.com>
Message-ID: <4af01395-3afd-a4b0-6b45-6c6575d2ec0a@linux.intel.com>
References: <20261208153307.3326815-1-hsyysy@163.com> <20261208153307.3326815-2-hsyysy@163.com>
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

On Tue, 8 Dec 2026, Yang Siyuan wrote:

> pci_clip_resource_to_region() represented a resource that does not
> intersect the requested region as [start, start - 1].  If start is zero,
> start - 1 wraps to the maximum resource_size_t, so the resulting range is
> [0, U64_MAX] rather than empty; the caller then uses that value as max.

No, this explanation is plain wrong on how struct resource works. A
resource with start=0 and end = start-1 means a zero-sized resource even 
if end underflows. See how resource_size() and resource_set_size() work.
Related to this, a common error is to initialize resource by hand using 
default initializer, which results in wrong resource that has size 1 
instead of expected 0.

However, the resource should then have also carry IORESOURCE_UNSET flag 
because it's outside of normal realm of valid resources (zero-sized 
resource should never be added into the resource tree). But everything is 
not yet consistent when it comes to properly setting UNSET.

Only the root anchor resource is an exception to the above rule and truly 
has a [0, U64_MAX] range, but that also means its size is not among 
representable numbers of resource_size_t type. There should be no real 
need reason to calculate size of the root anchor resource so this small 
shortcoming is harmless.

So effectively what the removed end assignmed does, is this:

resource_set_size(0)


It seems fine, however, to change pci_clip_resource_to_region() to return 
false AFAICT so the code change itself is fine. But the explanation should 
be fixed.

> Make the helper return false when there is no intersection and skip the
> resource in the caller.  This matches resource_intersection() and avoids
> constructing an invalid range.
> 
> Fixes: f75b99d5a77d ("PCI: Enforce bus address limits in resource allocation")
> Signed-off-by: Yang Siyuan <hsyysy@163.com>
> ---
>  drivers/pci/bus.c | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
> index 655ed5343..0031a8de7 100644
> --- a/drivers/pci/bus.c
> +++ b/drivers/pci/bus.c
> @@ -169,7 +169,7 @@ static struct pci_bus_region pci_high = {(pci_bus_addr_t) 0x100000000ULL,
>   * addresses of resources we allocate, e.g., we may need a resource that
>   * can be mapped by a 32-bit BAR.
>   */
> -static void pci_clip_resource_to_region(struct pci_bus *bus,
> +static bool pci_clip_resource_to_region(struct pci_bus *bus,
>  					struct resource *res,
>  					struct pci_bus_region *region)
>  {
> @@ -182,9 +182,10 @@ static void pci_clip_resource_to_region(struct pci_bus *bus,
>  		r.end = region->end;
>  
>  	if (r.end < r.start)
> -		res->end = res->start - 1;
> -	else
> -		pcibios_bus_to_resource(bus, res, &r);
> +		return false;
> +
> +	pcibios_bus_to_resource(bus, res, &r);
> +	return true;
>  }
>  
>  static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
> @@ -220,7 +221,8 @@ static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
>  			continue;
>  
>  		avail = *r;
> -		pci_clip_resource_to_region(bus, &avail, region);
> +		if (!pci_clip_resource_to_region(bus, &avail, region))
> +			continue;
>  
>  		/*
>  		 * "min" is typically PCIBIOS_MIN_IO or PCIBIOS_MIN_MEM to
> 

-- 
 i.


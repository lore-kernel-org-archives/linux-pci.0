Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648645;
	b=eeUqz6Qv+M8rL+hxLZJNUbAdTk/c3pnkhVpy/0WN4lQhVumbmRVYnvZmzsRTYIXLicP5
	 bLOsKejwbawVXIC08moRjniuDYcm4Vsxa40xkVR1/DCgQz1lFi0v17f61y3cOnnzMnz7n
	 4H8gxLX/T802MR8T85fSZ1NPZO0dlz4bcGpDqQuUM0ril5fdMxvoFV/Uon0LxrPOlS9an
	 7quelcfB4L8+xWyqCm79hIn0fDodDnx+MZh//B9S9P5j8xCM2K7lxA5irrBc7Q8XvDRNH
	 sIPvsalSOwiFrgRUA2aVsZSC2eQEDOPloFkCh3+QC9/wqdyCkXlR3cMgfdw2lgeWkBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648645;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=tAwUqQ6m7+bQxYYM0HndTg1NgIW17ieDieyCgrjV2nQ=;
	b=sCivGgQIqkaR+xbGD6QAAt8YdH7sLrBzQ/PP9UnSHkOG5EiSRjlPdrtYcpWHN2Ee867o
	 iuUc+k7dUFaI37KKyshmstKi7qWfhNlxrulHQcVL20mOuzh88NTrgsWkriY8Q/i6Cd/Um
	 WXQEIikKnwLgdNm4INMV29BMGpIcvLDl7tN6XBalnlD8sjuo1F8XiU82T5kzc6DjKUX+X
	 jlvzwgYt0Q1r70Xckc3vvLoEGtgPnKX3sVWqKl0HFcErPgerxb/nrpEyKtlWY7X8uH6ks
	 9mxnWweE0U2e1NHR/iCdxAtO6DADwKC+iEjKJQcQRNi1nNAsIU7hyYlyy20u3MoGaoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SkuRkyTM;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A2F606A31D;
	Mon,  7 Dec 2026 13:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SkuRkyTM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796648645; x=1828184645;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=tAwUqQ6m7+bQxYYM0HndTg1NgIW17ieDieyCgrjV2nQ=;
  b=SkuRkyTMk8xxAaDimvxO5c0xBupip59XxckpfWIeFdME3KQtN/qsGLIC
   +NBfSP+u5BOGamJKcP9naKv9ByrUcGxkIAoExkUVA8zyhHG18+FAlAK64
   PlOdiEzGYVPN5CTTQcB8SWUao3y3z+1yATgNSjLEQjGN5hHbfpBLHPFf/
   w4oMCrUujN4bGwukfJlIu97E8trzr9nqM6Z9QZQCZNle1FLXP5/N/PNRf
   qbG1Fnmvgq8Q+ZRIee3BFEeZFCChWccQC4R9zGLalFzYJwjZCFT3Xo/78
   iB/Fwm0KNGPdqem+9OWOLngsJ7npA+tWwH4Rcl2jv2AB/CQyF/Dyu7IxK
   g==;
X-CSE-ConnectionGUID: sLqLRZX4R+mWyaE5wyIaEQ==
X-CSE-MsgGUID: dagK7Jc0T86eMp3fk8semw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5535524"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5535524"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:04:04 -0800
X-CSE-ConnectionGUID: y9Mdy3iOQqaCj435+yZ1DQ==
X-CSE-MsgGUID: Fm4tivSdRlaqFEiyaehg8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14961176"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:04:00 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 7 Dec 2026 15:03:55 +0200 (EET)
To: Yang Siyuan <hsyysy@163.com>
cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
    x86@kernel.org, Thomas Gleixner <tglx@kernel.org>, 
    Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
    Dave Hansen <dave.hansen@linux.intel.com>, 
    "H . Peter Anvin" <hpa@zytor.com>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 1/8] PCI: Avoid underflow when clipping a resource to
 a region
In-Reply-To: <20261207115504.1682865-2-hsyysy@163.com>
Message-ID: <241df1e5-caa2-20b2-f6a8-f1c7de2ff9d2@linux.intel.com>
References: <20261207115504.1682865-1-hsyysy@163.com> <20261207115504.1682865-2-hsyysy@163.com>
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

> pci_clip_resource_to_region() represents a resource that does not
> intersect the requested region as [start, start - 1].  If start is zero,
> start - 1 underflows to the maximum resource_size_t

This is very bogus. resource_size() does not return maximum 
resource_size_t!

Which code gets "maximum resource_size_t", you forgot to tell us a key 
detail?

>, and the caller can
> mistake the resource for a huge valid range.
> 
> Use an empty range that cannot underflow and skip it in the caller.
> 
> Signed-off-by: Yang Siyuan <hsyysy@163.com>
> ---
>  drivers/pci/bus.c | 15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
> index 655ed5343..b489aeca2 100644
> --- a/drivers/pci/bus.c
> +++ b/drivers/pci/bus.c
> @@ -181,10 +181,17 @@ static void pci_clip_resource_to_region(struct pci_bus *bus,
>  	if (r.end > region->end)
>  		r.end = region->end;
>  
> -	if (r.end < r.start)
> -		res->end = res->start - 1;
> -	else
> +	if (r.end < r.start) {
> +		/*
> +		 * The resource does not intersect the region.  Use an
> +		 * empty range that does not underflow when res->start
> +		 * is zero.

This comment is very very alarming to me and is totally wrong. What code 
depends on end not "underflowing"? That code sounds very much broken to me 
if it does not properly handle start at 0 and end at -1 when it comes to 
dealing with resources.

Do not hack around such broken code by setting start to non-zero but fix 
the root cause instead.

> +		 */
> +		res->start = 1;
> +		res->end = 0;

No, please do not write these by hand. There's resource_set_range() 
that avoids the common pitfalls (into which you already fell once).


> +	} else {
>  		pcibios_bus_to_resource(bus, res, &r);
> +	}
>  }
>  
>  static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
> @@ -221,6 +228,8 @@ static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
>  
>  		avail = *r;
>  		pci_clip_resource_to_region(bus, &avail, region);
> +		if (avail.end < avail.start)
> +			continue;
>  
>  		/*
>  		 * "min" is typically PCIBIOS_MIN_IO or PCIBIOS_MIN_MEM to
> 

-- 
 i.


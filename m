Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054718;
	b=eSZFaAUCAC0I3UvPibg8ON37PuCik3ohLskNL7i5nIurPu0yB8EW05RRWZ+DnlWeqF51
	 zQ8MBzTqOgrRKch+sOmDQ95ZooyHz2Qh/s39exFAGwK6LbBXzjiFs6UNEq853t57FwrGB
	 1LuvZIOkiXkBmHzU5IniigA0MZKzLtQqvgyMZpAPQOE5XA1wZpinBlSXvv8KNrMYtZ3eg
	 heiXhNkcOIcBo94MIraTIe/ZO2FROe36wZy7qyaf35m8if8/K/VoOkJiutq2Jqd6RMy9i
	 KzxADphBjzpxTL7XO6bVAgroHJJUukoBwl4mvs1isR21tzeQfLGkiPOPvZ4qERfamKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054718;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=5Sy4Vpmfri0J0gIzRFLLj5vP33aecE/B+N/PvYbqq1Q=;
	b=GrwtXBZRjytatVpPpmhAatDYP+Tg/YSNeFqpJnCeEAQ2xbfbiSUXy4qtTvmstfuOe6M8
	 2zOqghoiZlGNUV3DLTzyIrrxY+PA56F6dz0ks5dDACu86aJhaitgYXm2JsCzWipONu63C
	 5IpsvLxUVZDa+o36FjAvW1JEYjeyndwmQn1R7XisfAWlWhanknQjtjz1H4p8wD4R3b1Ug
	 43H3V70PVI5zBhPt1dxvDU5AL5YHxw8pJT9MJuriVUc9GHmyylDTdcvUHSj7ulQStAmK+
	 334uPhUaaSmyHTO/JxLmNAklcHvuxYPzvRqlyXJ78aQ1aWSvZK38OPcmmiBY7MnlhGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m33paidx;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C620A606A334;
	Wed, 23 Dec 2026 19:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C620A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m33paidx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798054718; x=1829590718;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=6atu8uAeNLgE+x2XRUqb/LQOUFw2LXS6vZWP5BwAhwo=;
  b=m33paidxlQNsek1lPY98eGiqd+7lVbwB8bnEyNLKAR4VrOzYLRwk5pZ8
   2/GwbRd4wE4f3/HKpF3r73+DNTi4s53vC4IbWZnUX5iFizsplHopo0bll
   6B4+0HtCmijwKvEhhINo0f0eSW+pc6Qdk/nSVLyj44lXKJYgom5m1QAwR
   ot8D4y4w+N/8l8tNvDHucwE2T8rkKxaKezaHNgbF4jMfwuwnSwSbmvpQy
   I4hvjSdjoKcdHg4Hrr7dO5DzlBLADZDhqRyKgdE1rw69Ra+ge024fqYyQ
   0KG4maEiuge554C9Jh0hi8j/AJB6lqCqjfdaAqtlZSjAFiZj5BnTOokbZ
   Q==;
X-CSE-ConnectionGUID: Fkut3HEfRW6k1b58Wy/G/g==
X-CSE-MsgGUID: Q1DmDAhaRlKfRb0zf0Ufbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="246007"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="246007"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 11:38:37 -0800
X-CSE-ConnectionGUID: ZHb1tQiHRU67RWEFrBKSyg==
X-CSE-MsgGUID: 48HcbAWYRDG9AsNEKPYm6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19127331"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.194])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 11:38:34 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 23 Dec 2026 21:38:32 +0200 (EET)
To: Nirmoy Das <nirmoyd@nvidia.com>
cc: bhelgaas@google.com, make24@iscas.ac.cn, linux-pci@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] PCI: Fix host bridge double put in
 pci_register_host_bridge()
In-Reply-To: <20261019161636.2540334-1-nirmoyd@nvidia.com>
Message-ID: <ae763f5d-507a-7716-db43-7e887f457e9d@linux.intel.com>
References: <20261019161636.2540334-1-nirmoyd@nvidia.com>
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

On Mon, 19 Oct 2026, Nirmoy Das wrote:

> When device_register() fails for the root bus, the unregister path in
> pci_register_host_bridge() drops a bridge reference with put_device()
> and then releases the bus with put_device(&bus->dev). The bus release
> callback, release_pcibus_dev(), also drops bus->bridge, so the bridge
> loses two references for the one taken when the bus was set up.

Now this largely tells where the double put occurs and how (=spelling 
code out). IMO it would be better if this would be written from a 
different perspective that is, who has the ownership of the reference 
which makes it obvious who is responsible for put'ting it.

> This frees the host bridge before pci_register_host_bridge() returns.
> The caller then drops its own reference on freed memory, either in
> pci_create_root_bus() or in the devres action of
> devm_pci_alloc_host_bridge().
> 
> KASAN reports the use after free in pci_host_probe() when the bus device
> registration fails:
> 
>   BUG: KASAN: slab-use-after-free in pci_host_probe+0x17c/0x180
>   Read of size 8 at addr ffff00000699d840 by task insmod/61
>   Freed by task 61:
>    kfree+0x274/0x4ec
>    pci_release_host_bridge_dev+0x88/0xa4
>    device_release+0x9c/0x1ec
>    kobject_put+0x138/0x24c
>    put_device+0x10/0x1c
>    release_pcibus_dev+0x30/0x60
>    device_release+0x9c/0x1ec
>    kobject_put+0x138/0x24c
>    put_device+0x10/0x1c
>    pci_register_host_bridge+0x63c/0x1244
>    pci_scan_root_bus_bridge+0x110/0x24c
>    pci_host_probe+0x34/0x180
>   refcount_t: underflow; use-after-free.
> 
> Tested on arm64 under QEMU/KVM with KASAN, using a test module that
> occupies the pci_bus sysfs name so that device_register() of the root bus
> fails with -EEXIST. With the fix, pci_host_probe() returns the error and
> the devres teardown completes without KASAN or refcount warnings.
> 
> Fixes: 804443c1f278 ("PCI: Fix reference leak in pci_register_host_bridge()")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Nirmoy Das <nirmoyd@nvidia.com>
> ---
>  drivers/pci/probe.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 9a178e0e5f7f467..86dbfd4873963e8 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -1149,7 +1149,6 @@ static int pci_register_host_bridge(struct pci_host_bridge *bridge)
>  	return 0;
>  
>  unregister:
> -	put_device(&bridge->dev);
>  	device_del(&bridge->dev);
>  free:
>  #ifdef CONFIG_PCI_DOMAINS_GENERIC

The code change itself looks fine.

-- 
 i.


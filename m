Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893282;
	b=iOJhC+X5tdU7xa9NowH0+shV+g4S2M6SKrWsufFQeAtxMxmOCRffPinWxIx7bu3f5Ngf
	 yAFATk6DK7mnEhuwagKFgtorlq/a2rPs2w6ZbN/79M5FKNHQupiPpZuwoZvAaAhPhzs1Z
	 zLlYvhOpOTqmjChAWmCi67SsK/vOYLLJcQT+uGr72PceCqwaoHZnGz9dAdgQDPWFJfo2J
	 X7951KWxWS0ZxvRd7ZUAn2jrz2ZSlowGSkm1kd6JW40A7UX/DGi/1LPCxc/D4kq7ToeWM
	 6LvjwO8+hSHmLT9fwuBWM6c9Yhdhw/jyooeuCYCdHeG7Fb4rkbCSGLgLwGhDFczt28g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893282;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=Z0lyaTOvtYs0xdtyDs1qR9fI6Aa1YnqB87Z/2Swn7hY=;
	b=Kzz12wEHAg/K37zz58MxHZhegFoLdIoDAMk4qsB3vPtbDpsK3mvjFDnjsLzNG5xRvIsr
	 3vfEJ5Ohp/AsAwCcg7hP5V95DLhELRgDlp9dv9MV2qca7CmUJMw+YnODtCOTrfEkD29qX
	 A8ZAr34xOY/Xaw9dp8ZNJB3XTe0vkI+KTiwwOUGpt0WlTN3vy8COk7GKVd+4xAsmvOdgN
	 P6+ZL6pOfZPg81ysojhSrUkRQYLXXmDImhVVYi75YwGCW55Vq5uDlPZY20evM3R7dyZI1
	 J1CrD+kV+7eF5dy12bSTmv95BwORg8ZZjQ47j4QBQjVnUzrq28iy8noLaS6ZT41nEHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m3bPMKxj;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8043B606A31A;
	Mon, 21 Dec 2026 22:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8043B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m3bPMKxj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797893281; x=1829429281;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=Z0lyaTOvtYs0xdtyDs1qR9fI6Aa1YnqB87Z/2Swn7hY=;
  b=m3bPMKxjcJM/wjcxW44GbZhEC/W6eNfOWnyoZP7zx3hhzcbEQX7p2vBG
   tVfJVTPH8WnEAJO/iEDfuL28Y0cvcFtiBCYOvZusldr7ShhXZ9VozNXL6
   g58owyLy2bB8YLVIsK/mDxPtvPa0a/nKKdt9y1TjDgbv+yaIwmsV83UOf
   tHq/kqg9ZTcWfy1KQqN+lv089+LtZi8HH+Fn8LzqfF/LIHMV6CazrOSvH
   L6T3mWJrFTnDWUVYMiku3gesMrdgyyL+1tKDeBVT37LitDxZ80Rxaom8L
   PxxY+M6lFV9K0Om3WW0+7N68POlEZ5ZFlSkCAY8/ypfTj7EZbig/2XF00
   Q==;
X-CSE-ConnectionGUID: ItoaLCvPQhiqfwsjIAoSQw==
X-CSE-MsgGUID: 9+PaWqneQRWtGmkSoxsJTw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7058659"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7058659"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:48:00 -0800
X-CSE-ConnectionGUID: MkNFvQ/LSD+zwJuruykC4g==
X-CSE-MsgGUID: KMbC/HzOTGWgzPzAp2S7Vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18589149"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.217])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:47:58 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 22 Dec 2026 00:47:51 +0200 (EET)
To: Yifan Feng <evanfengff@gmail.com>
cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] PCI: Keep the size found in a bridge memory window as
 optional size
In-Reply-To: <20261221221534.54405-1-evanfengff@gmail.com>
Message-ID: <fda03a07-762a-aa5d-b9cb-de84eb9f67bc@linux.intel.com>
References: <20261221221534.54405-1-evanfengff@gmail.com>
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

On Mon, 21 Dec 2026, Yifan Feng wrote:

> Until commit f909e3ee3ed1 ("PCI: Remove old_size limit from bridge window
> sizing"), pbus_size_mem() did not size an unassigned bridge window
> smaller than the size its resource had. Now a bridge with nothing behind
> it loses its memory windows when they are sized again, for example after
> the bridge was removed and rescanned: they are disabled as unused.

So you basically told the kernel to remove it along with the 
information that came from FW (including its window size), and then expect 
kernel to keep that information (for the removed device).

Kernel saw very much correctly that the window is unused. For future 
hoptplug reserve, we've hpmemsize parameter. If that parameter doesn't 
work in your case, then it should be fixed.

This proposed change means a window can never shrink, doesn't it? Which in 
turn means some other cases will break.

> Such a bridge can have hotplug slots. For a conventional PCI bridge that
> was found at boot or by a rescan and whose slots are handled by acpiphp,
> is_hotplug_bridge is not set and no reserve is added, so the windows that
> firmware had set up were the only room for a card added later. That card
> now gets no memory:
> 
>   pci 0000:04:01.0: BAR 0 [mem size 0x00020000]: can't assign; no space
>   pci 0000:04:01.0: BAR 0 [mem size 0x00020000]: failed to assign
>   e1000 0000:04:01.0: probe with driver e1000 failed with error -5

Too little information to actually see the root cause. This is just 
secondary effects and the root cause occurs earlier.

> Request the size found in the window as its optional size, which is
> given up when it does not fit. Do this only for a window that still holds
> the range read from the bridge. A window that was released, as in the BAR
> resize that the commit fixed, or that could not be claimed or assigned
> starts at 0 or has IORESOURCE_UNSET, and a window that was sized as
> unused before has IORESOURCE_DISABLED. A bridge that gets a hotplug
> reserve asks for that reserve only, as before.
> 
> Fixes: f909e3ee3ed1 ("PCI: Remove old_size limit from bridge window sizing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
> Tested in QEMU (x86-64, i440fx and q35, SeaBIOS) on pci/next: eight
> topologies, six "pci=" settings, 22 steps each (rescan, remove and
> rescan of devices and of bridges, SR-IOV, hot-add through acpiphp and
> pciehp, resource_alignment); every device, resource and driver
> compared with the unpatched kernel after each step. Without the patch
> the card added below the rescanned bridge fails as above; with it the
> card works, as on 6.1 and on the parent of f909e3ee3ed1. With
> pci=hpmemsize=0,hpiosize=0 the unpatched kernel fails the same way for

Don't you specifically ask for this problem to happen with hpmemsize=0 
param (that no reserve is left by the kernel)? It's not entirely clear if 
this is (shooting one's own foot) is actually a requirement to trigger 
this problem or if it happen also without it because your report is a 
messy summary.

In addition, I actually would want to do realloc=off such that nothing is 
released or downsized, it would just keeps the sizes as they are (but the 
code isn't there yet for all cases unfortunately). And I'm not sure though 
how big regression that would cause especially for hotplug cases that do 
not really abide realloc=off currently (but I already have a change to 
that effect among my pending changes along with other realloc 
improvements).

> PCIe root ports whose slots acpiphp handles (QEMU q35), and the patch
> fixes that too.
> 
> One step is worse with the patch: a 512 MiB BAR found by a later
> rescan below that bridge is not assigned, because the kept window is
> not sized again. The parent of f909e3ee3ed1 and 6.1 do the same, and
> so does the unpatched kernel when the bridge was never removed.
> 
> The old size is part of the window's one optional request: when it
> does not fit, the optional sizes of the devices below (ROM, VF BARs)
> are not added either, as with a hotplug reserve. Before the commit the
> old size was required.
> 
> Not changed: a bridge with a hotplug reserve gets only that reserve
> after a rescan, also where firmware had given it more (QEMU
> pcie-root-port pref64-reserve=).
> 
> Not tested: a BAR resize (no such device in QEMU 7.2) and other
> architectures. By reading: where pci_read_bridge_bases() is not called
> (arm64, riscv), the window resource starts at 0 and the patch does
> nothing.
> 
> Found with the help of an AI coding assistant.
> 
>  drivers/pci/setup-bus.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
> index e9b6fe8ee52d..9ce277dc8ab7 100644
> --- a/drivers/pci/setup-bus.c
> +++ b/drivers/pci/setup-bus.c
> @@ -1304,6 +1304,10 @@ static void pbus_size_mem(struct pci_bus *bus, struct resource *b_res,
>  	if (resource_assigned(b_res))
>  		return;
>  
> +	if (realloc_head && !add_size && b_res->start &&
> +	    !(b_res->flags & (IORESOURCE_UNSET | IORESOURCE_DISABLED)))
> +		add_size = resource_size(b_res);
> +
>  	max_order = 0;
>  	size = 0;
>  
> 
> base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
> 

-- 
 i.


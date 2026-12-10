Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923554;
	b=OcRsuXSSjLhhI2hdQsuHHwEnTK5jf5IWl/9qCei+S9uGIgTxwDTkXTX6hpRg1nLJ9t+h
	 NhWW0Pk5fEeAWiq6mWvf9/PYnYlJN/VJdSgnSOscvdc6G3iL1Y6Sl8sgDhXiJ6Jbe6lL7
	 POGA+AMY4SmRYOpzhffrDosmdkKtB5Fabfj+1ZwKOQ1kITFIRvz+4+xkeifxeQ+8+AvOW
	 kTYBq+gtwnUiTLwOx/SN4ULfBngxJhYo8IR5Y1ziii/J+4OVPHdIcfbTTUR4WRBPXmrBX
	 E3NQXnqxVV+d/Oks1CzYYJjAq8HuXcRkuOwCvzdSAuiOx+p2X69Bf4Kw6UveA4mjtoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XjiSRR4Mdi62KY5CXcvJeTRvIt4eztw5MhiYy11pNGo=;
	b=TqZCuW/QFhL6Jg0s2e8DJQ3QoaCw9AIDNWBUIsSfrQ41++6rk3EdJxZ5GyuG39lDUHfd
	 C4GM78cSFdfLZD81ttoigEm/PmhsMQcZNsBFFn1kZXU4xOVzwXWVrZNOFAqGigjwd5/1B
	 WPqVobfp9p/9JUYYPkDo7+wgSuH7hhpq7xN1OOwmhN4jgj6HhUWf80cP7JTGXcMVhKFZC
	 5Im6mN2+C9bDG50X91aWgkglpThgcDEGQRQP4RTCCiF2Y8B6knxW3pTy1+m0MT2mCbN5O
	 1xG+2yOVRf2d4CuMKZf52YQVYLnlhEGcYOS0LOydTq/1l5YOXZV5pikQy3ncYy9XLNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UNMWI3By;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A17D606A325
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 17:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A17D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UNMWI3By
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ab8b4887d4so65907b6e.1
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 09:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796923552; x=1797528352; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjiSRR4Mdi62KY5CXcvJeTRvIt4eztw5MhiYy11pNGo=;
        b=UNMWI3ByF/eUV4WnqxhubWglLx85J5jKyZeQdxDwEHX2EMcVP8SvL8cfQZCD+/GzL4
         ez/SolKXB3BG4eGb6OGcBJFsZADnsyPSJSJ7tnezR0VwHd9cRerTgHUr1Z7ggqZrkTvo
         WZb6DGJuSYnJ2LPcQL9CpL5Y9mR0pLObpNATVajgwijHBFxk/kV+ZwIBmLBjBCv//nzg
         UC8YS7TT8safM6LdS7UeHAG776MY9IzS5r1er9Q1XL11PQmRti4EgajWZ58MfIyxnnZ1
         rTGgdh9oBF/jmURK9m7xfFX/9s05V54gDTebos58gL/Ae9VinFAFKqoHLiHlN4XZPxCR
         kRBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923552; x=1797528352;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjiSRR4Mdi62KY5CXcvJeTRvIt4eztw5MhiYy11pNGo=;
        b=VX/J32SrtHnCedfw0ldd9EcgDA1vq7TcrJxowZifl3STWRDm9+4rd45RXQPBjyjGTh
         cJ3zyzzOJFrPxC2SF8SPUxYJS0Vr9rs4/gcwKKEojKRV+f2BB/yzhzcdRMn0AiV0x6cT
         WGW2aYfL+KDpM6tsInZ3aXSOqTl06FadDzZw9kxj/W4DYM6yhqMMGVh9MOkCjdrxf68o
         +B1vQLIn9ff6f/3eeFIwKRsdaXmEpmTtfG6i50X8KAu5RvHVQ4M9oeWLtdpTd5DO4TC1
         LuW7Fg/PmEWhM3N8dl1nL66WVOtC+ZIWRs9t1pi8dczL9+zQfcOJPTIHcyRoH3Ah3d5D
         mCfA==
X-Forwarded-Encrypted: i=1; AL+hErGpSRWq0i+yNUiZrEjkaS63gNF1GF7IZeW5b7uQ7HnT+qnwMR3Be4oyRULMfp7jPI8JfYFJ9eTEx1w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9nX8f6nMFBHhajNNwIXQZi7CnwjGz7ZQVtlQ0PRFIKJo6PZao
	oSSi6Yq15nKbsFgsPmHXkkhpyU2TpuJNx1C35/s4Rl4GuNTG5LRe3zZhCSesLRFx0590b06ZDzr
	KsBtT34tNhdvwtbd/y5+O9ck54z7ww3egpw==
X-Received: from jacnm29.prod.google.com ([2002:a05:6638:e2dd:b0:624:4228:1418])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:178a:b0:57e:c958:59a0 with SMTP id 5614622812f47-57f93f4ff40mr6418906b6e.46.1796923552291;
 Thu, 10 Dec 2026 09:25:52 -0800 (PST)
Date: Thu, 10 Dec 2026 17:25:51 +0000
In-Reply-To: <20261210123117.53988-1-jorge.barnaby@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210122521.17130-1-jorge.barnaby@gmail.com> <20261210123117.53988-1-jorge.barnaby@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210172551.3450634-1-rathodpriyank@google.com>
Subject: Re: [PATCH 1/1] PCI/ASPM: Release a bridge's link state when the
 bridge is removed
From: Priyank Rathod <rathodpriyank@google.com>
To: Jorge Barnaby <jorge.barnaby@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Daniel Stodden <dns@arista.com>, Krzysztof Wilczynski <kwilczynski@kernel.org>, 
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Thu, 10 Dec 2026 07:31:17 -0500, Jorge Barnaby wrote:
> Reap the bridge's own link state in pci_remove_bus_device(), after its
> children are gone and before its bus is released.  At that point the
> bridge is still valid, so the link state cannot outlive its pdev however
> it was left behind; log it, because reaching the hook means the normal
> function-0 path missed it.

A few observations on this approach:

1) Surviving hotplug bridges are not covered:

   Hotplug teardown (e.g., pciehp_unconfigure_device(), shpchp, acpiphp,
   or sysfs removal of child devices) calls pci_stop_and_remove_bus_device()
   on the devices below ctrl->pcie->port->subordinate, not on the Root
   Port or Switch Downstream Port itself.  Because pci_remove_bus_device()
   does not run for a surviving bridge, any link state left behind there
   will still remain on link_list with an empty subordinate bus and a
   freed link->downstream.  That would crash on a subsequent policy write
   (pcie_aspm_set_policy() -> pcie_config_aspm_link() dereferences
   link->downstream) and silently block ASPM/ClockPM initialization on the
   next hot-add (pcie_aspm_init_link_state() exits early when
   pdev->link_state is non-NULL).

2) Would handling the empty-bus fallback directly in
   pcie_aspm_exit_link_state() cover both cases?

   In pci_destroy_dev(), list_del(&dev->bus_list) already runs before
   pcie_aspm_exit_link_state(dev).  So when the last device on
   parent->subordinate is destroyed, list_empty(&parent->subordinate->devices)
   is true.  Checking:

     if (pdev != link->downstream && !list_empty(&parent->subordinate->devices))
         goto out;

   keeps the protection from commit cbf937dcadfd ("PCI/ASPM: Fix link
   state exit during switch upstream function removal") while function 0
   is still present, reaps leftover link states on both removed bridges
   and surviving hotplug bridges, and lets you log when the empty-bus
   fallback is taken (gating pcie_config_aspm_link(link, 0) on
   pdev == link->downstream so a stale link->downstream is never
   dereferenced).

3) Two smaller notes:

   - Unlike pcie_aspm_exit_link_state(), pcie_aspm_remove_bridge() omits
     pcie_config_aspm_link(link, 0) (unsafe if link->downstream is stale),
     so hardware ASPM/L1SS remains enabled if the bridge was removed via
     sysfs and later rescanned.

   - In pci_remove_bus_device(), &bus->devices is walked in forward
     order.  If an MFD on that bus ever had function 0 removed while a
     sibling function was itself a bridge, freeing parent_link when
     function 0 is destroyed leaves the sibling bridge's link->parent and
     link->root dangling when pcie_update_aspm_capable(root) /
     pcie_config_aspm_path(parent_link) runs afterward (pre-existing in
     pcie_aspm_exit_link_state() too, and mirrored here).

   - For the two candidate root causes mentioned in [PATCH 0/1]: on
     baremetal, pci_scan_slot() stops if function 0 is missing unless
     hypervisor_isolated_pci_functions() is true, and
     pci_scan_single_device() reuses an existing pci_dev via
     pci_get_slot(), so neither seems likely on a MacPro6,1.

   - checkpatch --strict warns about the missing Fixes: tag alongside
     Cc: stable@vger.kernel.org (likely cbf937dcadfd).

Thanks,
Priyank

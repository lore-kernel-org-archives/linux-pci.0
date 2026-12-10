Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906908;
	b=XBFdtCkS3RZgc6mSoCLuxYOlFuUXQXP21dS/PS9L+356NYDm4b6oaSCcHe60+4GOEHcb
	 ZuHDgWKP3z5o6ZWbGBHcJT+a5amGE6Uffz07Ee94rhWajqI50wYRQqRPsy4QtKwjPLl93
	 1ZaRl1A2/cHcfCO0b/uq4qSyvE+guDw+m3KBcb1VEARXBdZ8hkIFsa1EqiA8IwYnuIxt4
	 2ABGHBMfedCEZ5Xmy2Tmv4RMKqyxLW7GEqNhIy3shASo5xukUHJ4NSBRDReCiof8e9HsF
	 eP0q2+S/3TsqTjyJzkH8nbSvBv7b9m5hVjyYjAx2vthWZ9WEQ/puK44t73Qr3qgPvBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zH0KIOPTuJjdQLjgZcb8JwMZSAqJ+fjAef7sQmkkm0I=;
	b=e3FE7kVIKsYekIpcqAQR8CCF40PVksc/8JJUy4lA6a9pP+UQIETlzpXqEtdfc8WrKV4m
	 4l17+DO96x2hr5asatLt5YuZnMHG+3Y0U20PcWO7WpP81ku/ZUM1YsT05CmKJe1oAtI3Q
	 0PHeo9sRUeK893c4EAP1x7xlMKuOz+dEU/y3dRMlUANP2+0nlhTcsM3ZFwVRFzybOVrIp
	 VSNxEdzutALwDCDTtfnjctZFpWcWI5KYuOawR5C1v4WnWi953oVeiNKYY5IgM1OQxTQjX
	 6JXDbtF2PONZMu9toxF3IjJUzkTep6hZ32Q1cQKwi83fQozRikB9k01t6RT6eS/jn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6un0EX0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192B9606A684
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 12:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6un0EX0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE0D1F00A07;
	Thu, 10 Dec 2026 12:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906907;
	bh=zH0KIOPTuJjdQLjgZcb8JwMZSAqJ+fjAef7sQmkkm0I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=P6un0EX0loo82qyumSCs2DATDkwXML/XJ8i+XFQr8/OLkMExt9lrl0dIT7frBJkLQ
	 sModcVXouZzVVJ0TvGRXNQdGiH8QPucjsVZw8eRSZwLL3jxV1cHb58riU1wG1xxtEb
	 4M2S8yBly9iAyl+Fdl7FKy8uXRsuVms+ld1rxUqDibddoDx96SdixZkCKzBk0faUBS
	 aFR7eMJWH27nhmOEf/YfQ+6bR/9o3pFtBroauHUOh7lqFhPRPHzDUlRInhQfjelJYr
	 hmqwlQNWzanwReJWzSg2aiMDwEWMMac5xsnMkWPAe02DD+YFMKV5+qbEwmos9Rn0Zq
	 1bd2XlTfqbLMQ==
Message-ID: <sashiko-outbox-261087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] PCI/ASPM: Release a bridge's link state when the
 bridge is removed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jorge Barnaby" <jorge.barnaby@gmail.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261210123117.53988-1-jorge.barnaby@gmail.com>
References: <20261210122521.17130-1-jorge.barnaby@gmail.com>
 <20261210123117.53988-1-jorge.barnaby@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:48:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/ASPM: pcie_aspm_remove_bridge() misses surviving hotplug
  bridges
- [Low] PCI/ASPM: missing Fixes trailer for commit cbf937dcadfd
--

commit e5fce27906805d95f951b762c4f322e9028042b1
Author: Jorge Barnaby <jorge.barnaby@gmail.com>

> PCI/ASPM: Release a bridge's link state when the bridge is removed
>
> A pcie_link_state describes the link between a bridge and the bus below
> it.  It is released when the pci_dev of function 0 on that bus is
> removed: pcie_aspm_exit_link_state() matches the device against
> link->downstream.  If that never happens, the link state outlives the bus
> it describes.  It stays on the global link_list while the bridge is
> destroyed, and a later pcie_update_aspm_capable() walks it and
> dereferences link->pdev->subordinate after pci_remove_bus_device() has
> cleared the pointer.  That walk runs for every removal under the same
> root, so one leftover link state is enough to take the machine down.
>
> Reap the bridge's own link state in pci_remove_bus_device(), after its
> children are gone and before its bus is released.  At that point the
> bridge is still valid, so the link state cannot outlive its pdev however
> it was left behind; log it, because reaching the hook means the normal
> function-0 path missed it.
>
> Observed on a MacPro6,1 with an Apple Thunderbolt Display.  Hibernate
> (S4) is the only sleep state there; pciehp tears the display's bridge
> tree down after a resume and the box oopses in the pciehp IRQ thread:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000028
>   #PF: supervisor read access in kernel mode
>   CPU: 0 PID: 132 Comm: irq/46-pciehp
>   RIP: 0010:pcie_update_aspm_capable+0xae/0x120
>   Call Trace:
>    pcie_aspm_exit_link_state+0xfd/0x150
>    pci_remove_bus_device+0x112/0x170
>    pciehp_unconfigure_device+0x1a7/0x210
>    pciehp_disable_slot+0x66/0x100
>    pciehp_handle_presence_or_link_change+0x73/0x380
>    pciehp_ist+0x1bd/0x1d0
>   note: irq/46-pciehp[132] exited with irqs disabled
>   Fixing recursive fault but reboot is needed!
>
> The faulting instruction is the second loop of
> pcie_update_aspm_capable():
>
>   mov 0x0(%rbp),%rax     ; link
>   mov 0x18(%rax),%r13    ; link->pdev->subordinate =3D=3D NULL
>   mov 0x28(%r13),%rbx    ; &subordinate->devices  -> CR2 =3D 0x28
>
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Jorge Barnaby <jorge.barnaby@gmail.com>

[Severity: Low]
Commit cbf937dcadfd ("PCI/ASPM: Fix link state exit during switch upstream
function removal") introduced the pdev !=3D link->downstream check in
pcie_aspm_exit_link_state() without an empty-bus fallback.  Should this
include:

  Fixes: cbf937dcadfd ("PCI/ASPM: Fix link state exit during switch upstrea=
m function removal")

[ ... ]

> diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
> index e711ac1d4e38a..fc5724a4d4f95 100644
> --- a/drivers/pci/remove.c
> +++ b/drivers/pci/remove.c
> @@ -104,6 +104,7 @@ static void pci_remove_bus_device(struct pci_dev *dev)
>  					 &bus->devices, bus_list)
>  			pci_remove_bus_device(child);
> =20
> +		pcie_aspm_remove_bridge(dev);
>  		pci_remove_bus(bus);
>  		dev->subordinate =3D NULL;
>  	}

[Severity: Medium]
Does calling pcie_aspm_remove_bridge() here miss surviving hotplug bridges?

During hot-unplug, pciehp_unconfigure_device() only removes child devices
under the port's subordinate bus and never removes the surviving Root Port
or Downstream Port.  If pcie_aspm_exit_link_state() skips freeing
parent->link_state, the leftover pcie_link_state is never reaped.

It stays on link_list with a NULL or stale link->downstream, causing a NULL
pointer dereference or use-after-free in pcie_config_aspm_link() on later
ASPM policy or PM state changes.  It also blocks ASPM re-initialization on
future hot-add because pcie_aspm_init_link_state() sees pdev->link_state.

This also duplicates pcie_aspm_exit_link_state() behind a new cross-file
hook.  Freeing the link in pcie_aspm_exit_link_state() on an empty
subordinate bus (while calling pcie_config_aspm_link(link, 0) only when
pdev =3D=3D link->downstream) would handle both removed and surviving bridg=
es.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210122521.1713=
0-1-jorge.barnaby@gmail.com?part=3D1

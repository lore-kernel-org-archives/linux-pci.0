Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648812;
	b=jbzCM7YUwFVBLJ0B7f8ZDDOJEKFa69Sul2RfBGTq7M/dKMXk/DERsUlS0poYE4rlxC2Z
	 vn9+okK0RxFLqR/5UgGKQqMh5Z+miU063xGryzX1K5geINngyDwtBjiMsG1yOmXCj9MBW
	 xYS/KfX7B6+I4Ux5A2OLP5wspkxnjgVkiMKtgEjQ1du2eEZeAehfN8Nh+R0eASQ7PzM2M
	 ryR1oL1O6figyfDPcdb2g8NSkenZTUrGmLwMnsBEphkQaoxWQ+PsFkyvVPiTp6il6wiTc
	 iIL3uoA5MeRalQPKNh5SlFjASRvYpKGK/HXPgO9RQLch5TLaDJXuxcuIeI2GDaKTWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nXXPlnXPQSKsm/e7T309+D7sFydMlFxLEvhy1l6txgI=;
	b=tpEFri2HaVgjKzi7aBRdoaRSS3q/VFe5LPjC3w8u3Lb7jibr4EqRd/xHh+rODz+pp9fh
	 AOcg+hP8OM538/DTk4VuU6MGne/NOVmH57IlNv902g5Kn15cALfF7T25ZggnrBtysze9W
	 kqKo4KFOkYgEC2o0Vp67aTdgDtwINRoM+Rm1NXP6rjTUCehOEzLXhPiq+E1v8YNra7tOS
	 bf1Rm2JhvlhuuPvkPpAqF85qmjcQZowblFxy9wvzjOjoOeTO5c9wbGljoozDFsWGk9l6K
	 nAjpKYJpft7GXdE47500vdqe79/TYPiHsVSpzRcCtreX4nIl2bI/tL2FCicnoN5uoXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dt6eWvsM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D5F606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 13:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dt6eWvsM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9251F0093B;
	Mon,  7 Dec 2026 13:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648812;
	bh=nXXPlnXPQSKsm/e7T309+D7sFydMlFxLEvhy1l6txgI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dt6eWvsMiUO6EvaYnAa/I9smWGq/Pkoz+2LZQLiuxVqstvQ9WeZeIXU7baNHUJNxD
	 IZZYBeaIvQmYUNGaJx2deL5EvjCkPF0PdlL9KJLIxKAlu9G4plyXZgteUefDdQb0fr
	 3JzfTB8F6x8Se1Cbda2SQRwkCrgWbJclIm1IqSv5oG/uBhbxl7Lf+xs3lfHbu8om8F
	 LDRHefVkdlovGrCgFWY2Yf9Vjuoo6OsMT2CY5fNHew3K+U5VBUslNniHnosiR2/UCJ
	 wYNA2C0WU+1snTdg9B+FNZRXW+OsOIR/uy+Eg2ZJNFgQ6Ogy/lMzMniEavb8Cy2HS2
	 MNJzFGPAQWL4Q==
Message-ID: <sashiko-outbox-254094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/30] MIPS: SGI-IP27: pick the bridge DMA address
 form by mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <0382ee824325dddf051cdd3b7e413903f3ebd37b.1796598827.git.kaloz@kernel.org>
References: <cover.1796598827.git.kaloz@kernel.org>
 <0382ee824325dddf051cdd3b7e413903f3ebd37b.1796598827.git.kaloz@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:06:52 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] MIPS: PCI: forcing IOC3 to 32-bit DMA breaks ioc3-eth on
  XBridge and PIC
- [High] MIPS: SGI-IP27: uninitialized max_pfn wraps phys_to_dma() to
  0x7fffffff
- [High] net: ioc3-eth: ioc3_tx() leaks SWIOTLB bounce slots on TX
  completion
- [Medium] MIPS: PCI: dma_to_phys() misdecodes 64-bit addresses lacking
  PCI64_ATTR_BAR
- [Medium] MIPS: SGI-IP30: missing SWIOTLB and 2GB ZONE_DMA32 cap for
  bridge 32-bit DMA
- [Medium] MIPS: PCI: phys_to_dma() under-reports
  dma_get_required_mask() above 2GB
- [Low] MIPS: PCI: bridge_probe() drops __iomem qualifier in
  __raw_readq() cast
--

commit 5355fb3809cf2c3adb29de3bf219559c2c8f4628
Author: Imre Kaloz <kaloz@kernel.org>

MIPS: SGI-IP27: pick the bridge DMA address form by mask

This commit selects between the 64-bit direct-mapped DMA form (with bit 55
set on XBridge and PIC) and the 2GB 32-bit DMA window based on each PCI
device's DMA mask, and enables SWIOTLB and a 2GB ZONE_DMA32 cap on
SGI_IP27.

> diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
> index 226c971d14be6..818910b847051 100644
> --- a/arch/mips/Kconfig
> +++ b/arch/mips/Kconfig
> @@ -768,6 +768,7 @@ config SGI_IP27
>  	select NR_CPUS_DEFAULT_64
>  	select PCI_DRIVERS_GENERIC
>  	select PCI_XTALK_BRIDGE
> +	select SWIOTLB
>  	select SYS_HAS_CPU_R10000
>  	select SYS_SUPPORTS_64BIT_KERNEL
>  	select SYS_SUPPORTS_BIG_ENDIAN
> @@ -776,6 +777,7 @@ config SGI_IP27
>  	select WAR_R10000_LLSC
>  	select MIPS_L1_CACHE_SHIFT_7
>  	select NUMA
> +	select ZONE_DMA32

[Severity: Medium]
Does SGI_IP30 also need SWIOTLB and a 2GB ZONE_DMA32 cap to match the
shared bridge 32-bit DMA window?

SGI_IP30 selects PCI_XTALK_BRIDGE, so its devices use the same 2GB 32-bit
window in pci-xtalk-bridge.c, and its RAM starts at 512MB
(IP30_MEMORY_BASE).  On an IP30 with more than 1.5GB of RAM, physical
addresses reach past 2GB; without SWIOTLB, streaming mappings above 2GB
fail with DMA_MAPPING_ERROR, and with arch/mips/mm/init.c leaving
ZONE_DMA32 at 4GB, dma_alloc_coherent() can return NULL when pages come
from [2GB, 4GB).

[ ... ]

> diff --git a/arch/mips/pci/pci-xtalk-bridge.c b/arch/mips/pci/pci-xtalk-b=
ridge.c
> index 5ad4ae659d0d3..b0be8858849ab 100644
> --- a/arch/mips/pci/pci-xtalk-bridge.c
> +++ b/arch/mips/pci/pci-xtalk-bridge.c

[ ... ]

> +	if (pdev->dev.bus_dma_limit)
> +		return BRIDGE_DMA_DIRECT_BASE + paddr;
> +	if (bc->is_xbridge || bc->is_pic)
> +		return bc->baddr | PCI64_ATTR_SWAP | paddr;
> =20
>  	return bc->baddr + paddr;
>  }

[Severity: Medium]
Does returning BRIDGE_DMA_DIRECT_BASE + paddr for addresses past 2GB cause
dma_get_required_mask() to under-report the required mask?

pcibios_bus_add_device() sets bus_dma_limit to DMA_BIT_MASK(32) before
probe.  When a driver calls dma_get_required_mask() on a system with more
than 2GB of RAM, dma_direct_get_required_mask() passes the top physical
address to phys_to_dma(), which returns 0x80000000 + paddr instead of a
64-bit address with widget bits 63:60 set.

Drivers that pick an intermediate mask from dma_get_required_mask(), such
as ahd_linux_pci_dev_probe() in drivers/scsi/aic7xxx/aic79xx_osm_pci.c
requesting DMA_BIT_MASK(39), then stay pinned to bus_dma_limit =3D
DMA_BIT_MASK(32) in arch_dma_set_mask(), demoting DMA above 2GB to SWIOTLB
on IP27/IP35 or failing with DMA_MAPPING_ERROR on IP30.  Only using the
32-bit window form when paddr < BRIDGE_DMA_DIRECT_SIZE would let
dma_direct_get_required_mask() report DMA_BIT_MASK(64) once RAM exceeds
2GB.

>  phys_addr_t dma_to_phys(struct device *dev, dma_addr_t dma_addr)
>  {
> +	struct pci_dev *pdev =3D bridge_dma_pdev(dev);
> +	struct bridge_controller *bc;
> +
> +	if (!pdev)
> +		return dma_addr;
> +
> +	bc =3D BRIDGE_CONTROLLER(pdev->bus);
> +
> +	if (!(dma_addr & PCI64_ATTR_BAR))
> +		return dma_addr - BRIDGE_DMA_DIRECT_BASE;
> +	if (bc->is_xbridge || bc->is_pic)
> +		return dma_addr & ~(0x1ffUL << 55);
> +
>  	return dma_addr & ~(0xffUL << 56);
>  }

[Severity: Medium]
Can testing PCI64_ATTR_BAR here misdecode 64-bit direct DMA addresses that
use a different 64-bit attribute bit?

On classic Bridge systems where IOC3 still uses 64-bit direct DMA,
ioc3_start_xmit() in drivers/net/ethernet/sgi/ioc3-eth.c replaces
PCI64_ATTR_BAR with PCI64_ATTR_PREF via ioc3_map().  When ioc3_tx_unmap()
passes that address to dma_unmap_single(), dma_to_phys() takes the 32-bit
branch and leaves the upper widget and attribute bits set minus 2GB,
leaking SWIOTLB slots when swiotlb=3Dforce is active.  Checking whether the
upper 32 bits are zero instead of testing PCI64_ATTR_BAR would avoid
relying on a specific attribute bit.

[ ... ]

> +	if (mask =3D=3D DMA_BIT_MASK(64) &&
> +	    !((bc->is_xbridge || bc->is_pic) &&
> +	      pdev->vendor =3D=3D PCI_VENDOR_ID_SGI &&
> +	      (pdev->device =3D=3D PCI_DEVICE_ID_SGI_IOC3 ||
> +	       pdev->device =3D=3D PCI_DEVICE_ID_SGI_IOC4)))
> +		dev->bus_dma_limit =3D 0;
> +	else
> +		dev->bus_dma_limit =3D DMA_BIT_MASK(32);
> +}

[Severity: High]
Does forcing IOC3 onto the 32-bit window behind XBridge and PIC break
drivers/net/ethernet/sgi/ioc3-eth.c?

Even though ioc3_mfd_probe() sets a 64-bit DMA mask, keeping bus_dma_limit
at DMA_BIT_MASK(32) makes phys_to_dma() return 32-bit window addresses
(0x8xxxxxxx with zero upper 32 bits).  Under CONFIG_PCI_XTALK_BRIDGE,
ioc3_map() unconditionally ORs 64-bit attribute bits into those addresses:
ioc3_start() writes PCI64_ATTR_PREC into erbr_h/etbr_h, RX descriptors get
PCI64_ATTR_BAR, and TX descriptors get PCI64_ATTR_PREF, turning 32-bit
window addresses into malformed 64-bit addresses targeting widget 0.

When buffers above 2GB are bounced through SWIOTLB, two more failures
follow: ioc3_rx() polls rxb->w0 directly in skb->data without calling
dma_sync_single_for_cpu() first so RX stalls on bounced skbs, and
dma_to_phys() misdecodes the PCI64_ATTR_BAR/PCI64_ATTR_PREF-tagged
addresses on unmap, skipping RX copyback and leaking SWIOTLB slots.

[Severity: High]
Does keeping IOC3 on the 32-bit window with SWIOTLB enabled also expose a
SWIOTLB bounce-slot leak on every bounced TX packet in ioc3-eth?

ioc3_start_xmit() maps skbs larger than 104 bytes with dma_map_single(),
but on TX completion ioc3_tx() frees each skb via dev_consume_skb_irq()
without calling ioc3_tx_unmap() or dma_unmap_single().  On systems with
more than 2GB of RAM, normal TX traffic behind XBridge or PIC will
permanently leak bounce slots until the 64MB SWIOTLB pool is exhausted.

[ ... ]

> @@ -946,6 +1030,14 @@ static int bridge_probe(struct platform_device *pde=
v)
>  	bc->base =3D (struct bridge_regs *)bd->bridge_addr;
>  	bc->intr_addr =3D bd->intr_addr;
>  	bc->cpu_intr_offset =3D bd->cpu_intr_offset;
> +	bc->is_xbridge =3D bd->is_xbridge;
> +	bc->is_pic =3D bd->is_pic;
> +	if (bc->is_pic) {
> +		unsigned long stat =3D (unsigned long)&bc->base->b_wid_stat;
> +
> +		bc->is_pcix =3D __raw_readq((void *)(stat & ~7UL)) &
> +			      PIC_STAT_PCIX_ACTIVE;
> +	}

[Severity: Low]
Should the cast to __raw_readq() be (void __iomem *) rather than (void *)?
__raw_readq() takes const volatile void __iomem *, so dropping __iomem
triggers a sparse address-space warning.

[ ... ]

> diff --git a/arch/mips/sgi-ip27/ip27-memory.c b/arch/mips/sgi-ip27/ip27-m=
emory.c
> index 98184dfcd8c5f..a30248faefa2d 100644
> --- a/arch/mips/sgi-ip27/ip27-memory.c
> +++ b/arch/mips/sgi-ip27/ip27-memory.c

[ ... ]

> @@ -435,5 +437,21 @@ void __init prom_meminit(void)
> =20
>  void __init arch_zone_limits_init(unsigned long *max_zone_pfns)
>  {
> +	/* A bridge's 32-bit DMA window reaches only the first 2GB. */
> +	max_zone_pfns[ZONE_DMA32] =3D min(max_low_pfn, PFN_DOWN(SZ_2G));
>  	max_zone_pfns[ZONE_NORMAL] =3D max_low_pfn;
>  }

[Severity: High]
Does leaving max_pfn uninitialized on SGI_IP27 cause phys_to_dma() to wrap
around to 0x7fffffff in dma_direct_get_required_mask()?

prom_meminit() sets max_low_pfn without setting max_pfn, and IP27's
bootmem_init() skips initializing max_pfn as well, so max_pfn stays 0.
dma_direct_get_required_mask() then passes ((phys_addr_t)max_pfn <<
PAGE_SHIFT) - 1 (~0ULL) to phys_to_dma(), where adding
BRIDGE_DMA_DIRECT_BASE (0x80000000) for a device with bus_dma_limit set
wraps to 0x7fffffff.

As a result, drivers checking dma_get_required_mask() > DMA_BIT_MASK(32)
(such as mpt_attach() in drivers/message/fusion/mptbase.c) downgrade to
32-bit DMA, and dma_addressing_limited() evaluates false so
dma_direct_max_mapping_size() returns SIZE_MAX instead of
swiotlb_max_mapping_size(), leaving SCSI shost->max_sectors uncapped past
SWIOTLB's 256KB bounce limit.  dma_direct_supported() wraps the same way
and erroneously accepts DMA_BIT_MASK(31).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796598827.gi=
t.kaloz@kernel.org?part=3D14

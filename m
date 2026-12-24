Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139805;
	b=lY3iStjEiGa56RRB1UdKeUu5JNy17gixXI3kupGQ0jzSp2QVk3slqKz648G654PKZKTK
	 NKfb3T2uB3vEt96vbbbtH06wZ0NRfCXK6K0omFVMe8i4jn23x1zfcT/GmCJcXaze6aRmH
	 tvqIX9ic/508WyTBeuF7ZLLcZ4tfYhiiXnYHxL+cqanaQ5uf0LgfzHrYf507/hO9zmM4O
	 W7e/xKmYMrDOwE+4WxoX2j7iDjL6Ckw/+k8XjjvIdJjrcTO8MKZoxY942pYVCJ4SoLOux
	 sB7n4AzLBvDdt0jKY/1w3N/3th9jwAkj7zkfLTxjOJXjJRfVTzChBlnuAXhi4zf3vsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fch/bAxt1wgk/pCEIvzBzfajzXX6y8SSLUFwq/N78aA=;
	b=rMhQYTrRTe3XUFK49O90VXZhaCHAnkUXyR3oywBwj/sWsn4TGeI2G2slBon/pywnQ+Gy
	 xFa8sj8DMw+0UvUEel9FM2sALK5Wv8qWTx1iVu4BdKZRMCj+WPZbvusgMBEMNLqZJNMcD
	 bltDEFynkvhXlOw7ispmSyLP+P8cGKHJHg3jeOtC45/U8E60BR5Oojch9qcSJDvmwYzPY
	 /P3HFE68+bAOre0Bmqwt46z1D2ZoA9ek+thp/Lv7aD1/UCWgqFje0i64fXYTDEMvgICuJ
	 R9ASprwHmMLMKKwT1AY7+DlnFZagW1thZZmXHTTIxNunG5MYi750cyd4+AyipBkeQiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaaBsbW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D56606A31A;
	Thu, 24 Dec 2026 19:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaaBsbW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C2861F000D9;
	Thu, 24 Dec 2026 19:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139804;
	bh=Fch/bAxt1wgk/pCEIvzBzfajzXX6y8SSLUFwq/N78aA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gaaBsbW1znRK5TsRtqY+XqjM4KneCA/X6QNZ7ZdHlPw9PVHzCNx3lryYFYEITrINA
	 Fv1qoVDvuzJFo4b07yaBXoj3IDROtZrHqtbq7l6b8Cxra1aJ4BIZawut41Wk/DgZrx
	 fD/F+sdUFlg7Wdjes09uIKW081JQup2J1gHYjDEX4uXtg6NKPmlyRNBFU4MMQSny/5
	 RgPLxOwQ8+f7JOGz0ZD6x/eplzvWKUFgivghF4b7ckyoyOznmlq4VNRCYfK+VWWgPZ
	 EOWQNdZmvxld6HBvLc+BLNf/G+mKo1FMZGQ5chD4f85AGqh3I2mL6x7IEyaGZW/VM4
	 xJbWxHsbT29TQ==
Message-ID: <sashiko-outbox-287639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] misc: Add AMD PCIe FPGA endpoint driver using
 DT overlays
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devendar Gali" <devegali@amd.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224185051.160503-3-devegali@amd.com>
References: <20261224185051.160503-1-devegali@amd.com>
 <20261224185051.160503-3-devegali@amd.com>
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
Date: Thu, 24 Dec 2026 19:16:43 +0000

Thank you for your contribution! Sashiko AI review found 22 potential
issues to consider:
- [High] misc: private dma_map_ops shim gated on ARCH_HAS_DMA_OPS
- [High] misc: fwd_map_phys()/fwd_unmap_phys() force DMA_ATTR_MMIO on
  RAM mappings
- [High] misc: amd_pcie_fpga_overlay_fwd_alloc() fails under
  force_dma_unencrypted()
- [High] misc: unchecked xzb.out_pos reads uninitialized heap in
  apply_bram_compressed()
- [High] misc: enable_irq() uses dev_fwnode() instead of OF node,
  breaking ACPI IRQs
- [High] misc: enable_irq() omits IRQF_NO_THREAD for
  generic_handle_domain_irq()
- [High] misc: unauthenticated unconfined BAR1 DTBO applied to live
  device tree
- [High] misc: amd-pcie-fpga-overlay: dummy_irq_chip breaks MSI-X
  masking on leaf IRQs
- [Medium] misc: AMD_PCIE_FPGA_OVERLAY missing PCI_QUIRKS and PCI_MSI
  Kconfig deps
- [Medium] misc: amd_pcie_fpga_overlay_probe() binds and enables
  secondary PCI functions
- [Medium] misc: DMA forwarding shim ignores child masks/params,
  dma_supported, sg errnos
- [Medium] misc: amd_pcie_fpga_overlay_dma_notify() ID-only match and
  probe-fail leak
- [Medium] misc: missing dtbo_size lower bound in
  apply_bram_uncompressed()
- [Medium] misc: amd_pcie_fpga_overlay_apply_fdt() leaks overlay
  changeset on apply error
- [Medium] misc: probe() permanently maps full 128 MiB BAR1, defeating
  child WC mappings
- [Medium] misc: lockless refcount races around bus_register_notifier()
  for DMA forwarder
- [Medium] misc: amd-pcie-fpga-overlay: high-order devm_kmalloc() for
  BRAM DTBO buffers
- [Medium] misc: amd-pcie-fpga-overlay: unconditional DMA ops demote
  direct/sync paths
- [Medium] misc: amd-pcie-fpga-overlay: invalid compatibles, phandle,
  static MAC in dtso
- [Medium] misc: amd-pcie-fpga-overlay: simple-bus depopulates providers
  before consumers
- [Low] misc: remove out-of-tree LINUX_VERSION_CODE ifdefs and dead
  dma_map_ops code
- [Low] misc: temporary dtbo_buf retained in devres in
  apply_bram_uncompressed()
--

commit 16c60fb82134f62108fe7a2a7984839f8953e784
Author: Thippeswamy Havalige <thippeswamy.havalige@amd.com>

misc: Add AMD PCIe FPGA endpoint driver using DT overlays

This commit adds a PCI driver for AMD Versal PCIe FPGA endpoints that loads
a device tree overlay from BAR1 BRAM or an embedded fallback, registers PL
fixed-rate clocks and an MSI-X IRQ domain, populates child platform devices,
and installs forwarding dma_map_ops on child devices.

> diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
> index c40e89cc57243..b5cbb39d76ab4 100644
> --- a/drivers/misc/Kconfig
> +++ b/drivers/misc/Kconfig
> @@ -50,6 +50,35 @@ config AD525X_DPOT_SPI
>  	  To compile this driver as a module, choose M here: the
>  	  module will be called ad525x_dpot-spi.
> =20
> +config AMD_PCIE_FPGA_OVERLAY
> +	tristate "AMD PCIe FPGA Device Tree Overlay Support"
> +	depends on PCI
> +	depends on OF
> +	depends on OF_OVERLAY
> +	depends on PCI_DYNAMIC_OF_NODES
> +	depends on ARCH_HAS_DMA_OPS
> +	depends on COMMON_CLK
> +	select XZ_DEC

[Severity: Medium]
Should this Kconfig entry also depend on PCI_MSI and PCI_QUIRKS?

amd_pcie_fpga_overlay_enable_irq() allocates MSI-X vectors exclusively with
no INTx fallback, which fails unconditionally with -ENOSPC when
CONFIG_PCI_MSI is disabled.  On non-DT hosts, the endpoint's dynamic OF node
also relies on the of_pci_make_dev_node() fixup in drivers/pci/quirks.c,
which is compiled out when CONFIG_PCI_QUIRKS is disabled, causing probe to
fail with -ENODEV.

[ ... ]

> diff --git a/drivers/misc/amd_pcie_fpga_overlay.c b/drivers/misc/amd_pcie=
_fpga_overlay.c
> new file mode 100644
> index 0000000000000..f102aa22601ab
> --- /dev/null
> +++ b/drivers/misc/amd_pcie_fpga_overlay.c

[ ... ]

> +#include <linux/version.h>
> +#include <linux/xz.h>
> +
> +/*
> + * dma_map_ops compatibility matrix used by this module:
> + *   - >=3D 6.19: use .map_phys/.unmap_phys callbacks
> + *   - <  6.19: use .map_page/.unmap_page and .map_resource/.unmap_resou=
rce
> + */
> +#if KERNEL_VERSION(6, 19, 0) <=3D LINUX_VERSION_CODE
> +#define AMD_PCIE_FPGA_OVERLAY_HAS_DMA_MAP_PHYS
> +#endif

[Severity: Low]
In-tree drivers should target the current kernel API directly rather than
carrying LINUX_VERSION_CODE compatibility ifdefs.  The #else branches in
this file reference struct dma_map_ops members (.map_page, .unmap_page,
.map_resource, .unmap_resource) that no longer exist in mainline, and can be
removed along with linux/version.h and the out-of-tree module comments.

[ ... ]

> + * endpoint's (correct) IOMMU domain. This is the loadable-module equiva=
lent of
> + * the drivers/base/platform.c platform_dma_configure() change; the hard=
ware RID
> + * is unchanged and no IOMMU attach or group change is performed.
> + *
> + * This relies on set_dma_ops()/get_dma_ops(), which are only functional=
 when
> + * the architecture selects CONFIG_ARCH_HAS_DMA_OPS; the driver therefore
> + * depends on ARCH_HAS_DMA_OPS in Kconfig. On arm64 that is only selecte=
d with
> + * Xen, so a non-Xen build must instead rely on the in-tree
> + * drivers/base/platform.c platform_dma_configure() path.
> + */

[Severity: High]
Is installing a driver-private struct dma_map_ops shim via
linux/dma-map-ops.h and gating the driver on ARCH_HAS_DMA_OPS viable for an
upstream PCIe driver?

include/linux/dma-map-ops.h is exclusively for DMA-API implementations and
must not be used by device drivers.  Because x86 only selects
ARCH_HAS_DMA_OPS with GART_IOMMU or XEN, arm64 only selects it with XEN, and
riscv never selects it, this driver cannot even be built on standard modern
kernels.  The comment also directs non-Xen builds to a PCI-ancestor
forwarding path in platform_dma_configure() that does not exist in-tree.

> +static void *amd_pcie_fpga_overlay_fwd_alloc(struct device *dev, size_t =
size,
> +					     dma_addr_t *dma, gfp_t gfp,
> +					     unsigned long attrs)
> +{
> +	struct device *m =3D amd_pcie_fpga_overlay_dma_owner(dev);
> +
> +	return m ? dma_alloc_attrs(m, size, dma, gfp, attrs) : NULL;
> +}

[Severity: High]
Won't every coherent DMA allocation fail and return NULL when
force_dma_unencrypted() is true (such as on AMD SME/SEV or Intel TDX hosts)?

When a child calls dma_alloc_coherent(), the outer dma_alloc_attrs() sets
__DMA_ATTR_ALLOC_CC_SHARED in attrs before invoking ops->alloc().
Forwarding that modified attrs into a nested dma_alloc_attrs(m, ...) hits
the __DMA_ATTR_ALLOC_CC_SHARED rejection guard at the start of
dma_alloc_attrs() and immediately returns NULL.

[ ... ]

> +#ifdef AMD_PCIE_FPGA_OVERLAY_HAS_DMA_MAP_PHYS
> +static dma_addr_t amd_pcie_fpga_overlay_fwd_map_phys(struct device *dev,
> +						     phys_addr_t phys,
> +						     size_t size,
> +						     enum dma_data_direction dir,
> +						     unsigned long attrs)
> +{
> +	struct device *m =3D amd_pcie_fpga_overlay_dma_owner(dev);
> +
> +	if (!m)
> +		return DMA_MAPPING_ERROR;
> +
> +	return dma_map_resource(m, phys, size, dir, attrs);
> +}
> +
> +static void amd_pcie_fpga_overlay_fwd_unmap_phys(struct device *dev,
> +						 dma_addr_t dma,
> +						 size_t size,
> +						 enum dma_data_direction dir,
> +						 unsigned long attrs)
> +{
> +	struct device *m =3D amd_pcie_fpga_overlay_dma_owner(dev);
> +
> +	if (m)
> +		dma_unmap_resource(m, dma, size, dir, attrs);
> +}

[Severity: High]
Do these callbacks force DMA_ATTR_MMIO onto every normal streaming RAM
mapping?

dma_map_resource() and dma_unmap_resource() unconditionally OR DMA_ATTR_MMIO
into attrs before delegating to dma_map_phys() and dma_unmap_phys().  On
child RAM packet buffers, this maps RAM with IOMMU_MMIO instead of
IOMMU_CACHE, skips non-coherent CPU cache synchronization, fails under
swiotlb force-bounce, triggers DMA-API debug errors, and bypasses SWIOTLB
bounce-buffer isolation for untrusted PCIe devices.  Calling dma_map_phys()
and dma_unmap_phys() directly with the caller's original attrs avoids this.

[ ... ]

> +static int amd_pcie_fpga_overlay_fwd_map_sg(struct device *dev,
> +					    struct scatterlist *sg,
> +					    int nents,
> +					    enum dma_data_direction dir,
> +					    unsigned long attrs)
> +{
> +	struct device *m =3D amd_pcie_fpga_overlay_dma_owner(dev);
> +	int ret;
> +
> +	if (!m)
> +		return -EIO;
> +
> +	ret =3D dma_map_sg_attrs(m, sg, nents, dir, attrs);
> +
> +	return ret ? ret : -EIO;
> +}

[Severity: Medium]
Does forwarding directly to the PCIe owner lose per-child DMA constraints
and map_sg error codes?

dma_map_sg_attrs() collapses all negative errnos to 0, so returning -EIO
discards distinct errors such as -ENOMEM or -EINVAL in violation of the
struct dma_map_ops.map_sg contract.  Forwarding to owner also ignores
narrower child DMA masks and max_seg_size limits (such as xilinx_dma's
65535-byte xlnx,sg-length-width limit).  In addition, leaving
.dma_supported NULL makes dma_supported() return true even when the endpoint
fell back to 32-bit DMA, and amd_pcie_fpga_overlay_dma_notify() does not
propagate owner->dma_coherent, breaking DMA_ATTR_REQUIRE_COHERENT on
architectures with configurable coherency.

[ ... ]

> +	.sync_single_for_cpu	=3D amd_pcie_fpga_overlay_fwd_sync_single_for_cpu,
> +	.sync_single_for_device	=3D amd_pcie_fpga_overlay_fwd_sync_single_for_d=
evice,
> +	.sync_sg_for_cpu	=3D amd_pcie_fpga_overlay_fwd_sync_sg_for_cpu,
> +	.sync_sg_for_device	=3D amd_pcie_fpga_overlay_fwd_sync_sg_for_device,
> +	.get_required_mask	=3D amd_pcie_fpga_overlay_fwd_get_required_mask,
> +	.max_mapping_size	=3D amd_pcie_fpga_overlay_fwd_max_mapping_size,
> +};

[Severity: Medium]
Does unconditionally installing these custom ops with sync callbacks demote
hot-path DMA on Ethernet and MCDMA children?

Even when the PCIe owner uses direct or passthrough DMA, setting
dev->dma_ops disables dma_map_direct() and dma_need_unmap(), adding an
indirect call and a d->parent walk in amd_pcie_fpga_overlay_dma_owner() on
every mapping.  Because the sync_* callbacks are populated,
dma_setup_need_sync() also clears dev->dma_skip_sync when child drivers call
dma_set_mask_and_coherent(), forcing every dma_sync_* call out-of-line even
on cache-coherent systems.  Installing forwarding ops only when the owner
uses non-direct DMA, with a sync-less ops table when coherent, avoids this.

[ ... ]

> +static int amd_pcie_fpga_overlay_dma_notify(struct notifier_block *nb, u=
nsigned long action,
> +					    void *data)
> +{
> +	struct device *dev =3D data;
> +	struct device *owner;
> +
> +	/*
> +	 * On unbind, drop the forwarding ops we installed. The overlay children
> +	 * are normally destroyed wholesale by of_platform_depopulate(), but th=
is
> +	 * keeps things correct if a child is unbound and rebound in place (the
> +	 * core re-runs dma_configure and our BIND_DRIVER branch re-installs).
> +	 */
> +	if (action =3D=3D BUS_NOTIFY_UNBOUND_DRIVER) {
> +		if (get_dma_ops(dev) =3D=3D &amd_pcie_fpga_overlay_fwd_dma_ops)
> +			set_dma_ops(dev, NULL);
> +		return NOTIFY_OK;
> +	}
> +
> +	if (action !=3D BUS_NOTIFY_BIND_DRIVER)
> +		return NOTIFY_DONE;
> +
> +	if (device_iommu_mapped(dev))
> +		return NOTIFY_DONE;
> +
> +	owner =3D amd_pcie_fpga_overlay_dma_owner(dev);
> +	if (!owner || owner =3D=3D dev)
> +		return NOTIFY_DONE;
> +
> +	/* Only forward for descendants of an endpoint this driver binds. */
> +	if (!pci_match_id(amd_pcie_fpga_overlay_pci_ids, to_pci_dev(owner)))
> +		return NOTIFY_DONE;
> +
> +	set_dma_ops(dev, &amd_pcie_fpga_overlay_fwd_dma_ops);

[Severity: Medium]
Can matching only by pci_match_id() leave foreign devices with dangling
dev->dma_ops after module unload, and can failed child probes leak
forwarding ops?

If another 10ee:5720 endpoint or secondary function is bound to a different
driver that creates platform children, this notifier overwrites their
dev->dma_ops without checking owner->driver =3D=3D
&amd_pcie_fpga_overlay_driver.driver.  Unloading this module then frees
amd_pcie_fpga_overlay_fwd_dma_ops while those children still point to it,
causing a use-after-free on their next DMA call.

In addition, a failed or deferred child probe emits
BUS_NOTIFY_DRIVER_NOT_BOUND rather than BUS_NOTIFY_UNBOUND_DRIVER, leaving
dev->dma_ops set on the unbound device.  Clearing it must happen after
device_unbind_cleanup() runs dmam_* devres releases (for example via a devm
action).

[ ... ]

> +/* Refcount for notifier registration (supports multiple endpoints) */
> +static atomic_t amd_pcie_fpga_overlay_dma_nb_refcount =3D ATOMIC_INIT(0);
> +
> +static void amd_pcie_fpga_overlay_dma_forward_register(void)
> +{
> +	/* Register notifier on first endpoint; subsequent endpoints increment =
refcount */
> +	if (atomic_inc_return(&amd_pcie_fpga_overlay_dma_nb_refcount) =3D=3D 1)
> +		bus_register_notifier(&platform_bus_type, &amd_pcie_fpga_overlay_dma_n=
b);
> +}
> +
> +static void amd_pcie_fpga_overlay_dma_forward_unregister(void)
> +{
> +	/* Unregister notifier only when last endpoint is removed */
> +	if (atomic_dec_and_test(&amd_pcie_fpga_overlay_dma_nb_refcount))
> +		bus_unregister_notifier(&platform_bus_type, &amd_pcie_fpga_overlay_dma=
_nb);
> +}

[Severity: Medium]
Can concurrent probe and remove on multiple endpoints race on the lockless
refcount and leave the DMA notifier unregistered?

CPU0 (remove endpoint A)          CPU1 (probe endpoint B)
atomic_dec_and_test() -> 0
  (preempted)                     atomic_inc_return() -> 1
                                  bus_register_notifier()
                                    -> WARN(1) and -EEXIST (ignored)
bus_unregister_notifier()         <-- notifier gone while refcount =3D=3D 1

Endpoint B and any later endpoints then populate children without DMA
forwarding and fault under the IOMMU.  Two concurrent probes can also race
if endpoint B increments 1 -> 2 and populates children before endpoint A
finishes bus_register_notifier().  Serializing both with a mutex (and
checking bus_register_notifier()'s return value), or registering once at
module init, avoids both races.

[ ... ]

> +static int amd_pcie_fpga_overlay_irq_domain_map(struct irq_domain *d,
> +						unsigned int virq,
> +						irq_hw_number_t hw)
> +{
> +	irq_set_chip_and_handler(virq, &dummy_irq_chip, handle_simple_irq);
> +	return 0;
> +}

[Severity: High]
Doesn't attaching dummy_irq_chip and handle_simple_irq break hardware IRQ
masking for leaf peripheral drivers?

The overlay instantiates four i2c-xiic controllers that register threaded
IRQs with IRQF_ONESHOT, and xilinx_axienet calls disable_irq() on its TX/RX
interrupts.  Because dummy_irq_chip's mask and disable callbacks are no-ops,
the underlying PCIe MSI-X vector is never masked in hardware while threaded
handlers run or across disable_irq().  Providing an irq_chip whose
mask/unmask callbacks invoke pci_msi_mask_irq()/pci_msi_unmask_irq() (as in
drivers/misc/rp1/rp1_pci.c) fixes this.

[ ... ]

> +	fwnode =3D dev_fwnode(&pdev->dev);
> +	if (!fwnode)
> +		return -ENODEV;
> +
> +	ret =3D pci_alloc_irq_vectors(pdev, 1, AMD_PCIE_FPGA_OVERLAY_MAX_IRQS, =
flags);
> +	dev_dbg(&state->pdev->dev, "pci_alloc_irq_vectors(min=3D1 max=3D%d flag=
s=3D0x%x) ret=3D%d\n",
> +		AMD_PCIE_FPGA_OVERLAY_MAX_IRQS, flags, ret);
> +	if (ret < 0)
> +		return ret;
> +
> +	state->num_irqs =3D ret;
> +	state->irq_domain =3D irq_domain_create_linear(fwnode, state->num_irqs,
> +						     domain_ops, state);

[Severity: High]
Will child OF interrupt lookup fail on ACPI PCIe hosts because
dev_fwnode(&pdev->dev) returns the ACPI companion rather than the dynamic OF
node?

When of_pci_make_dev_node() calls device_add_of_node(&pdev->dev, np),
dev->fwnode stays pointing at the existing ACPI companion while dev->of_node
holds the new OF node.  Child interrupt resolution via
of_phandle_args_to_fwspec() matches against of_fwnode_handle(np) by pointer
equality, so every child IRQ lookup fails on ACPI systems.  Using
of_fwnode_handle(dev_of_node(&pdev->dev)) fixes the mismatch and also
rejects a missing OF node before allocating MSI-X vectors.

[ ... ]

> +		if (request_irq(entry->linux_irq, amd_pcie_fpga_overlay_irq_handler,
> +				0, pci_name(pdev), entry)) {

[Severity: High]
Shouldn't this request_irq() pass IRQF_NO_THREAD?

Without IRQF_NO_THREAD, CONFIG_PREEMPT_RT forces
amd_pcie_fpga_overlay_irq_handler() into irq_forced_thread_fn() with local
interrupts enabled.  Calling generic_handle_domain_irq() ->
handle_simple_irq() then acquires desc->lock with IRQs enabled (creating a
lockdep violation and deadlock hazard) and triggers
WARN_ONCE(!irqs_disabled()) in __handle_irq_event_percpu().  Passing
IRQF_NO_THREAD (or using generic_handle_domain_irq_safe()) keeps IRQ context
valid.

[ ... ]

> +	ret =3D of_overlay_fdt_apply(dtbo_start, dtbo_size, &id, target);
> +	dev_dbg(&state->pdev->dev,
> +		"of_overlay_fdt_apply(size=3D%zu) ret=3D%d ovcs_id=3D%d\n",
> +			dtbo_size, ret, id);
> +	if (ret) {
> +		dev_err(&state->pdev->dev, "of_overlay_fdt_apply(size=3D%zu) failed: %=
d\n",
> +			dtbo_size, ret);
> +		return ret;
> +	}
> +
> +	/* Only record the id on success; a failed apply leaves it as 0. */
> +	*ovcs_id =3D id;

[Severity: Medium]
Does this leak the overlay changeset when of_overlay_fdt_apply() fails
inside of_overlay_apply()?

Contrary to the comment, when of_overlay_apply() returns an error,
of_overlay_fdt_apply() leaves the changeset on ovcs_list and returns its
positive id so the caller can clean it up with of_overlay_remove(&id).
Discarding id here leaks the changeset and, on the BRAM-to-embedded fallback
in probe(), leaves a partially applied BRAM overlay underneath the embedded
overlay on the same target node.

[ ... ]

> +	dtbo_size =3D fdt_totalsize(&hdr);
> +	if (!dtbo_size || dtbo_size > AMD_PCIE_FPGA_OVERLAY_DTB_MAX_SIZE) {
> +		dev_warn(dev, "BAR1 DTBO has invalid size %zu (max %u)\n",
> +			 dtbo_size, AMD_PCIE_FPGA_OVERLAY_DTB_MAX_SIZE);
> +		return -EINVAL;
> +	}
> +
> +	if (AMD_PCIE_FPGA_OVERLAY_DTB_BAR_OFFSET + dtbo_size > state->bar1_len)=
 {
> +		dev_warn(dev, "BAR1 DTBO size %zu exceeds BAR1 length %pa\n",
> +			 dtbo_size, &state->bar1_len);
> +		return -EINVAL;
> +	}
> +
> +	dtbo_buf =3D devm_kmalloc(dev, dtbo_size, GFP_KERNEL);
> +	if (!dtbo_buf)
> +		return -ENOMEM;
> +
> +	memcpy_fromio(dtbo_buf, dtb_addr, dtbo_size);
> +	if (fdt_magic(dtbo_buf) !=3D FDT_MAGIC) {
> +		dev_warn(dev, "BAR1 DTBO magic changed while copying\n");
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can a malformed BRAM header with totalsize 1..3 cause fdt_magic(dtbo_buf) to
read uninitialized slab bytes beyond dtbo_size?

dtbo_size is never checked against sizeof(hdr), so devm_kmalloc() can
allocate 1..3 bytes and memcpy_fromio() only fills those bytes before
fdt_magic() reads 4 bytes from offset 0.  This path also re-checks
fdt_magic(dtbo_buf) after the MMIO copy, but does not verify that
fdt_totalsize(dtbo_buf) still matches dtbo_size.

> +	dev_info(dev, "loaded uncompressed DTBO from BAR1 BRAM (%zu bytes)\n",
> +		 dtbo_size);
> +	return amd_pcie_fpga_overlay_apply_fdt(state, dtbo_buf, dtbo_size,
> +					 &state->ovcs_embedded);
> +}

[Severity: Low]
Is dtbo_buf intentionally kept allocated in devres for the lifetime of the
device?

of_overlay_fdt_apply() makes its own copy of the FDT, so dtbo_buf is unused
after amd_pcie_fpga_overlay_apply_fdt() returns (and on the fdt_magic
mismatch fallback path).  Unlike amd_pcie_fpga_overlay_apply_bram_compresse=
d(),
this function never frees its bounce buffer, pinning up to a 64 KiB slab
allocation until unbind.

[ ... ]

> +	in_buf =3D devm_kmalloc(dev, in_len, GFP_KERNEL);
> +	if (!in_buf)
> +		return -ENOMEM;
> +	memcpy_fromio(in_buf, dtb_addr, in_len);
> +
> +	out_buf =3D devm_kmalloc(dev, AMD_PCIE_FPGA_OVERLAY_DTB_OUT_MAX, GFP_KE=
RNEL);
> +	if (!out_buf) {
> +		ret =3D -ENOMEM;
> +		goto out_free_in;
> +	}

[Severity: Medium]
Can these devm_kmalloc() calls trigger high-order allocation stalls or
spurious -ENOMEM fallbacks to the embedded overlay under memory
fragmentation?

devm_kmalloc() adds sizeof(struct devres) and rounds up to the next
power-of-two order, turning the 32 KiB in_buf (and dtbo_buf in
apply_bram_uncompressed()) into an order-4 (64 KiB) allocation and the
128 KiB out_buf into an order-6 (256 KiB) physically contiguous allocation,
both above PAGE_ALLOC_COSTLY_ORDER.  Neither buffer is DMA-mapped, so
kvmalloc()/kvfree() would avoid contiguous allocation failures.

[ ... ]

> +	/* Recover the real DTBO length from the decompressed FDT header. */
> +	if (fdt_magic(out_buf) !=3D FDT_MAGIC) {
> +		dev_warn(dev, "BAR1 xz payload is not an FDT\n");
> +		ret =3D -EINVAL;
> +		goto out_free_out;
> +	}
> +
> +	out_size =3D fdt_totalsize(out_buf);
> +	if (!out_size || out_size > AMD_PCIE_FPGA_OVERLAY_DTB_OUT_MAX) {
> +		dev_warn(dev, "BAR1 xz DTBO has invalid size %zu (max %u)\n",
> +			 out_size, AMD_PCIE_FPGA_OVERLAY_DTB_OUT_MAX);
> +		ret =3D -EINVAL;
> +		goto out_free_out;
> +	}
> +
> +	dev_info(dev, "loaded xz-compressed DTBO from BAR1 BRAM (%zu -> %zu byt=
es)\n",
> +		 xzb.in_pos, out_size);
> +
> +	ret =3D amd_pcie_fpga_overlay_apply_fdt(state, out_buf, out_size,
> +					      &state->ovcs_embedded);

[Severity: High]
Can a short xz stream in BRAM cause this to read up to 128 KiB of
uninitialized kernel heap memory and expose it via sysfs?

out_buf is allocated uninitialized with devm_kmalloc(), and xzb.out_pos is
never checked against sizeof(struct fdt_header) or out_size.  If an xz
payload decompresses to fewer bytes than its declared fdt_totalsize(),
of_overlay_fdt_apply() copies the uninitialized tail of out_buf into the
live device tree, where properties are exported under
/sys/firmware/devicetree with mode 0444.  Validating xzb.out_pos >=3D
sizeof(struct fdt_header) and sizeof(struct fdt_header) <=3D out_size <=3D
xzb.out_pos closes this.

[ ... ]

> +static int amd_pcie_fpga_overlay_apply_bram_dtbo(struct amd_pcie_fpga_ov=
erlay_state *state)
> +{
> +	int ret;
> +
> +	ret =3D amd_pcie_fpga_overlay_apply_bram_compressed(state);
> +	if (ret !=3D -ENOENT)
> +		return ret;
> +
> +	return amd_pcie_fpga_overlay_apply_bram_uncompressed(state);
> +}

[Severity: High]
Is it safe to automatically apply an unauthenticated, unconfined DT overlay
read directly from PCIe BAR1 MMIO to the live device tree?

Passing the endpoint's OF node as target_base to of_overlay_fdt_apply() does
not confine the overlay: any fragment with a phandle target bypasses
target_base in find_target(), and a fragment targeting the endpoint itself
can overwrite its ranges property.  A compromised FPGA or hostile PCIe
device matching 10ee:5720 can therefore attach nodes under the root or
another bus, instantiate arbitrary platform drivers at arbitrary host
physical addresses, and defeat IOMMU peripheral isolation and kernel
lockdown.

[ ... ]

> +static int amd_pcie_fpga_overlay_probe(struct pci_dev *pdev,
> +				       const struct pci_device_id *id)
> +{
> +	struct amd_pcie_fpga_overlay_state *state;
> +	int ret;
> +
> +	ret =3D pcim_enable_device(pdev);
> +	if (ret)
> +		return ret;
> +
> +	pci_set_master(pdev);
> +
> +	state =3D devm_kzalloc(&pdev->dev, sizeof(*state), GFP_KERNEL);
> +	if (!state)
> +		return -ENOMEM;
> +
> +	state->ovcs_embedded =3D -1;
> +	state->pdev =3D pdev;
> +	pci_set_drvdata(pdev, state);
> +
> +	dev_dbg(&pdev->dev, "probe for %04x:%04x fn=3D%u\n",
> +		pdev->vendor, pdev->device, PCI_FUNC(pdev->devfn));
> +
> +	/*
> +	 * Keep overlay application on function 0 for now. Other functions are
> +	 * intentionally bound as first-level PCI placeholders.
> +	 */
> +	if (PCI_FUNC(pdev->devfn) !=3D 0) {
> +		dev_dbg(&pdev->dev, "secondary function, skipping overlay apply\n");
> +		return 0;
> +	}

[Severity: Medium]
Why does probe() enable PCI decode and bus mastering and return 0 for
non-zero PCI functions instead of rejecting them with -ENODEV before
pcim_enable_device()?

Returning 0 claims secondary 10ee:5720 functions as no-op placeholders with
DMA bus mastering left enabled, preventing any intended driver from binding
to them.  This behavior is also not disclosed in the commit message, which
only describes probe of function 0.

> +	state->bar1_len =3D pci_resource_len(pdev, AMD_PCIE_FPGA_OVERLAY_DTB_BA=
R);
> +	if (state->bar1_len) {
> +		state->bar1 =3D pci_iomap(pdev, AMD_PCIE_FPGA_OVERLAY_DTB_BAR, 0);
> +		if (!state->bar1)
> +			dev_warn(&pdev->dev, "failed to iomap BAR1, using embedded DTBO fallb=
ack\n");
> +	}

[Severity: Medium]
Should BAR1 be mapped only for the 32 KiB BRAM window and unmapped before
populating child devices?

Mapping the full 128 MiB BAR1 with maxlen =3D 0 and holding it until remove=
()
wastes 128 MiB of vmalloc space and keeps an overlapping uncached PAT
reservation across all of BAR1.  On x86, this silently downgrades
write-combining mappings requested by child drivers (such as mmio-sram for
config_info_bram_ctrl) to UC_MINUS.

[ ... ]

> diff --git a/drivers/misc/amd_pcie_fpga_overlay.dtso b/drivers/misc/amd_p=
cie_fpga_overlay.dtso
> new file mode 100644
> index 0000000000000..181fe48d21894
> --- /dev/null
> +++ b/drivers/misc/amd_pcie_fpga_overlay.dtso

[ ... ]

> +				/*
> +				 * Ethernet cluster: nodes are otherwise ordered by base
> +				 * address, but each MAC's producers (its MCDMA engine and,
> +				 * for eth0, the pl_gpio0 MDIO reset / for xxv, eth_10g_gpio)
> +				 * are declared BEFORE the MAC that consumes them.
> +				 * of_platform_depopulate() tears nodes down in reverse DT
> +				 * order, so this guarantees each MAC is removed before its
> +				 * DMA/GPIO providers, preventing dmaengine/clk teardown WARNs
> +				 * and MMIO use-after-unmap on rmmod/unbind.
> +				 */

[Severity: Medium]
Does of_platform_depopulate() actually tear down the children of
pci-ep-bus@0 in reverse DT order?

of_platform_depopulate(&pdev->dev) only walks direct children of pdev in
reverse; when of_platform_device_destroy() recurses into the simple-bus
pci-ep-bus@0, it calls device_for_each_child() in forward order.  Providers
declared first are therefore removed before their consumers: axi_ethernet_0
and its MDIO bus (hosting eth1_phy) are torn down before axi_ethernet_1 even
with fw_devlink=3Don (phy-handle is not in of_supplier_bindings[]), and
MCDMA/GPIO providers are removed before MACs when fw_devlink is disabled or
permissive.

[ ... ]

> +				xxv_ethernet_0: ethernet@443c0000 {
> +					compatible =3D "xlnx,xxv-ethernet-1.0";
> +					reg =3D <0x0 0x443c0000 0x0 0x10000>;
> +					clocks =3D <&pl_xxv_clk>, <&pl_axi_clk>, <&pl_axi_clk>;
> +					clock-names =3D "rx_core", "drp", "s_axi";
> +					/* clock_stability-gpios =3D <&eth_10g_gpio 0 0>; */
> +					dmas =3D <&axi_mcdma_10g 0>, <&axi_mcdma_10g 16>;
> +					dma-names =3D "tx_chan0", "rx_chan0";
> +					xlnx,rxmem =3D <0x10000>;
> +					phy-mode =3D "10gbase-r";
> +					managed =3D "in-band-status";
> +					local-mac-address =3D [02 0a 23 00 00 02];
> +					label =3D "FPGA_QSFP0";
> +				};

[Severity: Medium]
Are these compatible strings, hardcoded phandle, and static MAC address
suitable for an upstream embedded overlay?

Neither "xlnx,xxv-ethernet-1.0" here nor "xlnx,axi-uartlite-rs485" on rs485
exists in any upstream driver or DT binding, so both nodes cannot bind.
Hardcoding local-mac-address in the shared fallback overlay also causes L2
MAC collisions across multiple endpoints or hosts, and axi_ethernet_1_mdio's
raw "phandle =3D <0x42>" property should be omitted so dtc allocates phandl=
es
from labels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224185051.1605=
03-1-devegali@amd.com?part=3D2

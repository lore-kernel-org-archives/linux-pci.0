Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677208;
	b=p1ojz+CT0I6pk/aHfNMB0LqMf/7JGvTKqzpY9AmPIbnqqtEV/gNhDi4kUnA+3n53L3le
	 QFIGeBlAlMMGB816NP6DE1k3uTRylGD90A2Em4jp5YaERBPS0c23juRojq/ra13Igrfr3
	 qbRZQguafTf08MJSFefKnkCQwQp4wekw8Vcz6FXTsggKV3I0Hv1vKPc8XQMmuQ07SksE/
	 HoW7/WU+gPCdbEwEsQz5D+8cUgKYuw8ALJwIpoBlG8Y/YAJlx9AUGfBuwQy7lghE3gHB/
	 ++l0a6r+Mj009+6gh3KswNcVEXsNJV7d8M8qg+WNc1x9PLaupUuDhqWYIqivIGKpkBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=tnI/KGkPltlFPti09vp3Ci233FBkMWTZIgk2VBX271s=;
	b=ibW5pfJu0hM7CzA231+eWNjI4NRgSJD7AsBaen1UXMW7IsErJRU9wO+oKT65PYeX+cGd
	 tCA00jO8poKzLgTVB3yTcdPGXdNpTJ88KLNNA3w99Gaok+1f6s7j7Mah5lUTyGAnAxE9Y
	 RsWkkLsNbr2x4Lgt2hLz90JdpfyIdQVBsy3gkb+DcYV8cCopVrTrf7ydyYcpw7OKOWp+Z
	 /ywBqt6i0teK/UU/Y4eJKKih+mvliU4Pvr/aCbWxF/Ef+frDh9zC5s/je975E4kZrsDhd
	 GbDYB/9rs5cUGV1vQX5TAjVJVwPlpjx5eOxv6BDLhKlU+mgiZRSoINjTkbjOnJxpAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7t7T0Gz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167C7606A339;
	Mon,  7 Dec 2026 21:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7t7T0Gz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC6791F0093B;
	Mon,  7 Dec 2026 21:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677207;
	bh=tnI/KGkPltlFPti09vp3Ci233FBkMWTZIgk2VBX271s=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=X7t7T0GzI2fL8zwvXW/+AB9Lh7ZjU3Jlp0Gjpa496D3iIUq3U8sq7GhmUTCZAQwt3
	 EPM1kI34YjBk0Qi8Jk8pgL4hPSxLeG9RAOKWe9Y+wsLmD9fWGl/gDUMW53jtWGdjWI
	 H+T9+nBIvJinyASoZe/n/l4pYe9AGr5STYkgeX/K65McZDrpqUbwtVp48lITRcTij2
	 sfeM5d09ynzSUpVvoAg+k6udPMUl28qKkV/z1yzc/kGCERqA5+byKweOl31W640m4+
	 j83MjCmSbsCQ0B3gV9txH/H+4cmG5GNSZvXD7IVoSVyGiV9MM9khfcIPvEJHr129MU
	 n9C/B+jDD8qvw==
From: Thomas Gleixner <tglx@kernel.org>
To: Han / =?utf-8?B?7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>, jim2101024@gmail.com,
 florian.fainelli@broadcom.com, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com,
 bcm-kernel-feedback-list@broadcom.com, robh@kernel.org,
 linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Inochi
 Amaoto <inochiama@gmail.com>, Radu Rendec <radu@rendec.net>, Chaoyong Zhou
 <zhouchaoyong@ruijie.com.cn>
Subject: [PATCH v3] PCI/MSI: Enforce power of two allocations for MSI
In-Reply-To: <87o6awkdw7.ffs@fw13>
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas>
 <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13>
 <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
 <87qzg2r6vg.ffs@fw13>
 <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
 <87jylrnu2x.ffs@fw13> <87wlpljfcw.ffs@fw13> <87o6awkdw7.ffs@fw13>
Date: Mon, 07 Dec 2026 22:00:04 +0100
Message-ID: <87ik14kdrf.ffs@fw13>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

PCI/MSI supports multiple interrupts. The hardware allows to enable up to
the maximum supported number in power of two steps. Quite some MSI parent
domains require power of two allocations for that as well.

Device drivers do not necessarily request a power of two aligned number of
interrupts and on teardown the PCI/MSI domain the core code frees the
interrupts one by one, which leaves the unused overallocated vectors stale
and unusable in the MSI parent domain.

PCI/MSI-X is not affected because it allocates vectors one by one and does
not have the MSI requirement of consecutive vectors which all are based on
a single MSI message where the device MSI mechanism indicates in the lower
bits which of the consecutive vectors to trigger.

Fix this by enforcing power of two allocations for multi-MSI. This requires
addinitional changes:

  - The affinity spreading must take the extra unused vectors into account
    and initialize their affinity mask with the default affinity mask.
    Otherwise the interrupt descriptor allocation which copies the masks
    would access the mask array out of bounds for the extra allocated
    vectors. This is handled in msi_alloc_desc() to confine the insanity to
    the MSI internals. The PCI/MSI core still creates the affinity
    descriptors based on the number of used vectors.

  - Free MSI vectors in bulk and not one by one to ensure that the
    allocated space is freed in one go.

    That ensures that power of two allocations in the MSI parent domains
    are freed in one go.

The downside is that this approach uses a bit more memory for the unused
vectors, but the upside is that these unused interrupts become the target
for a spurious interrupt on misbehaving hardware instead of triggering an
adjacent vector which is owned by some other device.

The extra allocations are unlikely to exhaust the vector space on CPUs
which provide a large space, e.g. the ARM[64] GIC variants. On vector space
constraint CPUs, e.g. x86, this is not a problem either because those do
not natively support multi-MSI. On such CPUs multi-MSI is only available
with interrupt remapping. Interrupt remapping itself is a memory table
which is sized to the maximum supported vectors of a device anyway. The
actual vector consumption of the overallocated interrupts is not an issue
because unrequested interrupts are remapped to a catch all spurious vector.

Fixes: 4615fbc3788d ("genirq/irqdomain: Don't try to free an interrupt that has no mapping")
Reported-by: Han Sangwoo <sangwoo.han@nearthlab.com>
Reported-by: Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
---
V3: Use the actual correct version of the change
V2: Use nvec and not nvec_alloc for memcpy() and make the
    affinity allocation depend on CONFIG_SMP. !SMP kernels hand in NULL
    because irq_calc_affinity_vectors() is a stub so the whole thing
    can be optimized out. - sashiko
---
 include/linux/msi.h    |   28 +++++++++++++++-------------
 kernel/irq/irqdomain.c |   13 +++++++++++++
 kernel/irq/msi.c       |   48 ++++++++++++++++++++++++++++++++++++++----------
 3 files changed, 66 insertions(+), 23 deletions(-)

--- a/include/linux/msi.h
+++ b/include/linux/msi.h
@@ -161,29 +161,32 @@ struct msi_desc_data {
 
 /**
  * struct msi_desc - Descriptor structure for MSI based interrupts
- * @irq:	The base interrupt number
- * @nvec_used:	The number of vectors used
- * @dev:	Pointer to the device which uses this descriptor
- * @msg:	The last set MSI message cached for reuse
- * @affinity:	Optional pointer to a cpu affinity mask for this descriptor
- * @iommu_msi_iova: Optional shifted IOVA from the IOMMU to override the msi_addr.
- *                  Only used if iommu_msi_shift != 0
- * @iommu_msi_shift: Indicates how many bits of the original address should be
- *                   preserved when using iommu_msi_iova.
+ * @irq:		The base interrupt number
+ * @nvec_used:		The number of vectors used
+ * @nvec_alloc:		The number of vectors allocated. pow2(@nvec_used) for PCI Multi-MSI
+ * @msi_index:		Index of the msi descriptor
+ * @dev:		Pointer to the device which uses this descriptor
+ * @msg:		The last set MSI message cached for reuse
+ * @affinity:		Optional pointer to a cpu affinity mask for this descriptor
+ * @iommu_msi_iova:	Optional shifted IOVA from the IOMMU to override the msi_addr.
+ *			Only used if iommu_msi_shift != 0
+ * @iommu_msi_shift:	Indicates how many bits of the original address should be
+ *			preserved when using iommu_msi_iova.
  * @sysfs_attrs:	Pointer to sysfs device attribute
  *
  * @write_msi_msg:	Callback that may be called when the MSI message
  *			address or data changes
  * @write_msi_msg_data:	Data parameter for the callback.
  *
- * @msi_index:	Index of the msi descriptor
- * @pci:	PCI specific msi descriptor data
- * @data:	Generic MSI descriptor data
+ * @pci:		PCI specific msi descriptor data
+ * @data:		Generic MSI descriptor data
  */
 struct msi_desc {
 	/* Shared device/bus type independent data */
 	unsigned int			irq;
 	unsigned int			nvec_used;
+	unsigned int			nvec_alloc;
+	u16				msi_index;
 	struct device			*dev;
 	struct msi_msg			msg;
 	struct irq_affinity_desc	*affinity;
@@ -198,7 +201,6 @@ struct msi_desc {
 	void (*write_msi_msg)(struct msi_desc *entry, void *data);
 	void *write_msi_msg_data;
 
-	u16				msi_index;
 	union {
 		struct pci_msi_desc	pci;
 		struct msi_desc_data	data;
--- a/kernel/irq/irqdomain.c
+++ b/kernel/irq/irqdomain.c
@@ -1614,6 +1614,19 @@ static void irq_domain_free_irqs_hierarc
 	if (!domain->ops->free)
 		return;
 
+	/*
+	 * MSI free() operations free the interrupts of each assigned MSI
+	 * descriptor. Except for PCI multi-MSI there is only one per MSI
+	 * descriptor. PCI multi-MSI free() can be done in bulk. If the domain
+	 * data exists for the first interrupt, then related interrupts must
+	 * have domain data as well.
+	 */
+	if (domain->flags & (IRQ_DOMAIN_FLAG_MSI_PARENT | IRQ_DOMAIN_FLAG_MSI_DEVICE)) {
+		if (irq_domain_get_irq_data(domain, irq_base))
+			domain->ops->free(domain, irq_base, nr_irqs);
+		return;
+	}
+
 	for (i = 0; i < nr_irqs; i++) {
 		if (irq_domain_get_irq_data(domain, irq_base + i))
 			domain->ops->free(domain, irq_base + i, 1);
--- a/kernel/irq/msi.c
+++ b/kernel/irq/msi.c
@@ -62,6 +62,28 @@ static inline int msi_sysfs_create_group
 static int msi_domain_prepare_irqs(struct irq_domain *domain, struct device *dev,
 				   int nvec, msi_alloc_info_t *arg);
 
+static bool msi_desc_alloc_affinity(struct msi_desc *desc, const struct irq_affinity_desc *affinity)
+{
+#ifdef CONFIG_SMP
+	if (!affinity)
+		return true;
+
+	/*
+	 * The caller initialized @affinity for @desc::nvec, but interrupt
+	 * descriptor allocation requires @desc::nvec_alloc size.
+	 */
+	desc->affinity = kcalloc(desc->nvec_alloc, sizeof(*desc->affinity), GFP_KERNEL);
+	if (!desc->affinity)
+		return false;
+
+	memcpy(desc->affinity, affinity, desc->nvec_used * sizeof(*desc->affinity));
+	/* Set the extra over-allocated affinities to default */
+	for (unsigned int i = desc->nvec_used; i < desc->nvec_alloc; i++)
+		cpumask_copy(&desc->affinity[i].mask, irq_default_affinity);
+#endif
+	return true;
+}
+
 /**
  * msi_alloc_desc - Allocate an initialized msi_desc
  * @dev:	Pointer to the device for which this is allocated
@@ -83,12 +105,13 @@ static struct msi_desc *msi_alloc_desc(s
 
 	desc->dev = dev;
 	desc->nvec_used = nvec;
-	if (affinity) {
-		desc->affinity = kmemdup_array(affinity, nvec, sizeof(*desc->affinity), GFP_KERNEL);
-		if (!desc->affinity) {
-			kfree(desc);
-			return NULL;
-		}
+
+	/* PCI Multi-MSI allocations must be power of two aligned */
+	desc->nvec_alloc = roundup_pow_of_two(nvec);
+
+	if (!msi_desc_alloc_affinity(desc, affinity)) {
+		kfree(desc);
+		return NULL;
 	}
 	return desc;
 }
@@ -1333,20 +1356,25 @@ static int __msi_domain_alloc_irqs(struc
 
 		ops->set_desc(&arg, desc);
 
-		virq = __irq_domain_alloc_irqs(domain, -1, desc->nvec_used,
+		virq = __irq_domain_alloc_irqs(domain, -1, desc->nvec_alloc,
 					       dev_to_node(dev), &arg, false,
 					       desc->affinity);
 		if (virq < 0)
 			return msi_handle_pci_fail(domain, desc, allocated);
 
-		for (i = 0; i < desc->nvec_used; i++) {
+		for (i = 0; i < desc->nvec_alloc; i++) {
 			irq_set_msi_desc_off(virq, i, desc);
 			irq_debugfs_copy_devname(virq + i, dev);
 			ret = msi_init_virq(domain, virq + i, vflags);
 			if (ret)
 				return ret;
 		}
+
 		if (info->flags & MSI_FLAG_DEV_SYSFS) {
+			/*
+			 * This only exposes desc->nvec_used and ignores the
+			 * overallocated MULTI-MSI ones.
+			 */
 			ret = msi_sysfs_populate_desc(dev, desc);
 			if (ret)
 				return ret;
@@ -1610,13 +1638,13 @@ static void __msi_domain_free_irqs(struc
 			continue;
 
 		/* Make sure all interrupts are deactivated */
-		for (i = 0; i < desc->nvec_used; i++) {
+		for (i = 0; i < desc->nvec_alloc; i++) {
 			irqd = irq_domain_get_irq_data(domain, desc->irq + i);
 			if (irqd && irqd_is_activated(irqd))
 				irq_domain_deactivate_irq(irqd);
 		}
 
-		irq_domain_free_irqs(desc->irq, desc->nvec_used);
+		irq_domain_free_irqs(desc->irq, desc->nvec_alloc);
 		if (info->flags & MSI_FLAG_DEV_SYSFS)
 			msi_sysfs_remove_desc(dev, desc);
 		desc->irq = 0;

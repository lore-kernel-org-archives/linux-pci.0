Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412652;
	b=UbMT5Q2LnAm9a28QiwTSO+OixvbDYGtD2/q9Q33ZNKuLn6RnlwqIOlf4Spzj7xUUmgWo
	 vZ6/P2Rmc1AjmQhO+DvX2Jr1u694l4fax+xAS33MZ5RGnSdBCwY4dMZ15EVY5rZYPxSUv
	 KdazBKJHQizXTAaL3tlP2oovYVs7ceO76ZCCpDBDpEPOgBJtXe9E+XY0odg4Wv/Gti5oF
	 kBM64QG6bOoaoyWG90MCHwfYWlibJEmCDzNsvF+n0TPXG07g4LM7uPQEJUtau+drSJQDO
	 jnJPqc1jy42hZZCXIZAn4Y+dcfYGY/mg9vcKRIRVC2CmaozOcOnSZT8nsO3e/PmqGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=laCeyxig+fZrxg4sVCXBLh2cVwBbcMWLxsDs9HSOK2E=;
	b=NwfswaHMHPHHP1WUpyb1GaUSet9UCCrfMV964RrQpx3yMw9Sah0OMOlJDrwXb+LFrmDg
	 eKREJpbVqRO4p/UsDTKdaDjx50jdSZhoHNpQA6AYdEhCjG6fatDlLSS+5f7+Y6aljXDMb
	 309ufOxI+3YOdtuIa0n7fLLH0ev/wqv4bBmPZ+FaoB1tA1JEfYDq8RXYMz3qrgHPWPhdd
	 GkG17VdW/bnpJNW3vHn2TgjQ21PO+dADovdoD8b5r7dgzkho/kltZCb7zQsH1p/39ch5h
	 rV8h2PpHdi7soZJNnvKTiLj4T12kxw1X6EUmCXvVBwXn+KgHw1vI8ckwLDsqu8t1irw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXp9r2Qp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54012606A31F
	for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 23:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXp9r2Qp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0A481F000DA;
	Sun, 27 Dec 2026 23:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412652;
	bh=laCeyxig+fZrxg4sVCXBLh2cVwBbcMWLxsDs9HSOK2E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MXp9r2QpxGZ5+ynytTi/JTKZHZ+J1vDmqyiU6/MK0TsCvBlJwQd7dKcn3gO7mgKk+
	 u8D1A2D9xCa+ZZPZkkwsvQV/BlKQi94faUcCKvWrqokm5EF08i9wDmPkdkd1tvldQA
	 wj/tlmBafYLXe/HlaNlvVbmSbu4Bhclw9suXpsn7k3kFGR+CHttQbZy9F42XeaGTcJ
	 HBm4Opb44glxEN5sxMe1M9T8y1gpqmpFEj3oM3IzIdLcxARLOvrEZ8E14HPrF3b+fA
	 NT9QR89MotjQr9sO489Yl0vYCcNj/Wtq/vTea+t+ybPFNhYkd+O4hYfP7uhIVi71aR
	 IXhcKvyDnguKw==
Message-ID: <sashiko-outbox-289848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] PCI: rzg3s-host: Support multiple MSI receive
 register groups
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>, linux-pci@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com
In-Reply-To: <20261227224658.152862-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261227224658.152862-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Sun, 27 Dec 2026 23:04:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] PCI: rzg3s-host: non-power-of-two multi-MSI leaks padding
  bits on free
- [Medium] PCI: rzg3s-host: missing barrier before
  READ_ONCE(msi->groups) in MSI ISR
- [Medium] PCI: rzg3s-host: unallocated MSI groups stay enabled while
  skipped in ISR
- [Low] PCI: rzg3s-host: GENMASK() UB and partial clear for nr_irqs > 32
- [Low] PCI: rzg3s-host: missing MMIO flush before updating msi->groups
--

commit 899d639a25d2f6243fe240a5f0c29a972f681880
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

PCI: rzg3s-host: Support multiple MSI receive register groups

This commit adds support for up to 16 MSI receive register groups on
RZ/G3E and RZ/V2H(P) SoCs, raising the MSI pool from 32 to 512 vectors.
It tracks active register groups in a bitmap so the MSI interrupt
handler only reads status registers for groups with allocated MSIs.

> diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/contr=
oller/pcie-rzg3s-host.c
> index aa0320371895c..f9a64ba635c09 100644
> --- a/drivers/pci/controller/pcie-rzg3s-host.c
> +++ b/drivers/pci/controller/pcie-rzg3s-host.c

[ ... ]

> @@ -625,23 +640,30 @@ static irqreturn_t rzg3s_pcie_msi_irq(int irq, void=
 *data)
>  	writel_relaxed(RZG3S_PCI_MSGRCVIS_MRI,
>  		       host->axi + RZG3S_PCI_MSGRCVIS);
> =20
> -	for (u8 reg_id =3D 0; reg_id < regs; reg_id++) {
> -		status =3D readl_relaxed(host->axi + RZG3S_PCI_MSIRS(reg_id));
> -		bitmap_write(bitmap, status, reg_id * RZG3S_PCI_MSI_INT_PER_REG,
> -			     RZG3S_PCI_MSI_INT_PER_REG);
> +	/*
> +	 * All groups share INTMSI_RC and there is no summary register. Only
> +	 * read the groups that have MSIs allocated, every MMIO read is a round
> +	 * trip to the controller and this runs once per MSI.
> +	 */
> +	groups =3D READ_ONCE(msi->groups);
> +	for_each_set_bit(group, &groups, host->data->num_groups) {
> +		status =3D readl_relaxed(host->axi + RZG3S_PCI_MSIRS(group));
> +		bitmap_write(bitmap, status, group * RZG3S_PCI_MSI_INT_PER_GROUP,
> +			     RZG3S_PCI_MSI_INT_PER_GROUP);
>  	}

[Severity: Medium]
Can an MSI from a newly allocated group be lost here because
READ_ONCE(msi->groups) is not ordered after the relaxed clears of
RZG3S_PCI_PINTRCVIS and RZG3S_PCI_MSGRCVIS?

On arm64, writel_relaxed() emits a bare str with no barrier, so the
normal-memory load of msi->groups can execute before the posted MMIO
clears reach the PCIe controller:

CPU0                              CPU1
                                  rzg3s_pcie_msi_irq()
                                    groups =3D READ_ONCE(msi->groups)
                                      (sees BIT(0) early)
rzg3s_pcie_msi_domain_alloc()
  WRITE_ONCE(msi->groups,
             BIT(0) | BIT(1))
endpoint fires group-1 MSI
  (latches MSIRS(1), MRI, MSI)
                                    writel_relaxed(PINTRCVIS_MSI)
                                    writel_relaxed(MSGRCVIS_MRI)
                                      <-- clears group-1 summary bits
                                    reads only MSIRS(0)
                                      <-- group-1 MSI is lost

Previously, reading MSIRS(0) unconditionally kept the ordering within
Device-nGnRnE accesses.  Reading back the cleared register and adding a
memory barrier before READ_ONCE(msi->groups) would ensure the summary
clears take effect before sampling msi->groups.

[ ... ]

> @@ -712,16 +734,48 @@ static struct irq_chip rzg3s_pcie_msi_bottom_chip =
=3D {
>  	.irq_compose_msi_msg	=3D rzg3s_pcie_irq_compose_msi_msg,
>  };
> =20
> +/* Must be called with msi->map_lock held */
> +static void rzg3s_pcie_msi_update_groups(struct rzg3s_pcie_msi *msi)
> +{
> +	struct rzg3s_pcie_host *host =3D rzg3s_msi_to_host(msi);
> +	unsigned long groups =3D 0;
> +
> +	for (unsigned int group =3D 0; group < host->data->num_groups; group++)=
 {
> +		if (bitmap_read(msi->map, group * RZG3S_PCI_MSI_INT_PER_GROUP,
> +				RZG3S_PCI_MSI_INT_PER_GROUP))
> +			__set_bit(group, &groups);
> +	}
> +
> +	WRITE_ONCE(msi->groups, groups);
> +}
> +
> +static void rzg3s_pcie_msi_clear_status(struct rzg3s_pcie_host *host,
> +					irq_hw_number_t hwirq,
> +					unsigned int order)
> +{
> +	unsigned int reg_bit =3D hwirq % RZG3S_PCI_MSI_INT_PER_GROUP;
> +	unsigned int group =3D hwirq / RZG3S_PCI_MSI_INT_PER_GROUP;
> +
> +	writel_relaxed(GENMASK(reg_bit + BIT(order) - 1, reg_bit),
> +		       host->axi + RZG3S_PCI_MSIRS(group));
> +}

[Severity: Low]
Can GENMASK(reg_bit + BIT(order) - 1, reg_bit) trigger undefined shift
behavior and leave spanned groups uncleared when nr_irqs exceeds 32?

With the bitmap expanded to 512 bits, bitmap_find_free_region() no
longer rejects order >=3D 6.  In pci_msi_vec_count(), a non-conforming
endpoint reporting reserved QMASK values 6 or 7 yields nr_irqs of 64 or
128, which passes order 6 or 7 into rzg3s_pcie_msi_clear_status().  For
order 7 (or order 6 on 32-bit), GENMASK() shifts by a negative count,
and only the first group's RZG3S_PCI_MSIRS register is written.

Rejecting nr_irqs > RZG3S_PCI_MSI_INT_PER_GROUP in
rzg3s_pcie_msi_domain_alloc() would avoid this.

>  static int rzg3s_pcie_msi_domain_alloc(struct irq_domain *domain,
>  				       unsigned int virq, unsigned int nr_irqs,
>  				       void *args)
>  {
>  	struct rzg3s_pcie_msi *msi =3D domain->host_data;
> +	struct rzg3s_pcie_host *host =3D rzg3s_msi_to_host(msi);
> +	unsigned int order =3D order_base_2(nr_irqs);
>  	int hwirq;
> =20
>  	scoped_guard(mutex, &msi->map_lock) {
> -		hwirq =3D bitmap_find_free_region(msi->map, RZG3S_PCI_MSI_INT_NR,
> -						order_base_2(nr_irqs));
> +		hwirq =3D bitmap_find_free_region(msi->map, rzg3s_pcie_get_num_msi(hos=
t),
> +						order);
> +		if (hwirq >=3D 0) {
> +			rzg3s_pcie_msi_clear_status(host, hwirq, order);
> +			rzg3s_pcie_msi_update_groups(msi);
> +		}
>  	}

[Severity: Low]
Should rzg3s_pcie_msi_clear_status() flush its writel_relaxed() before
rzg3s_pcie_msi_update_groups() updates msi->groups?

On arm64, the relaxed W1C write to RZG3S_PCI_MSIRS(group) is not ordered
ahead of WRITE_ONCE(msi->groups, groups) in normal memory.  Another CPU
running rzg3s_pcie_msi_irq() can observe the new group bit and read
RZG3S_PCI_MSIRS(group) before the clear reaches the controller, seeing
stale status bits.  The same ordering issue applies in
rzg3s_pcie_msi_domain_free().

Reading back RZG3S_PCI_MSIRS(group) with a barrier before updating
msi->groups ensures the clear completes first.

[ ... ]

> @@ -742,10 +796,19 @@ static void rzg3s_pcie_msi_domain_free(struct irq_d=
omain *domain,
>  {
>  	struct irq_data *d =3D irq_domain_get_irq_data(domain, virq);
>  	struct rzg3s_pcie_msi *msi =3D domain->host_data;
> +	struct rzg3s_pcie_host *host =3D rzg3s_msi_to_host(msi);
> +	unsigned int order =3D order_base_2(nr_irqs);
> =20
>  	guard(mutex)(&msi->map_lock);
> =20
> -	bitmap_release_region(msi->map, d->hwirq, order_base_2(nr_irqs));
> +	/*
> +	 * The MSI handler skips empty groups. Clear stale status (W1C) for
> +	 * the entire reserved region before releasing it, including any
> +	 * padding from rounding nr_irqs up to a power of two.
> +	 */
> +	rzg3s_pcie_msi_clear_status(host, d->hwirq, order);
> +	bitmap_release_region(msi->map, d->hwirq, order);
> +	rzg3s_pcie_msi_update_groups(msi);
>  }

[Severity: Medium]
Can rzg3s_pcie_msi_domain_free() actually clear and release the padding
bits from a non-power-of-two multi-MSI allocation?

When a driver requests a non-power-of-two vector count (such as 3),
__pci_enable_msi_range() passes the unrounded count through
desc.nvec_used.  rzg3s_pcie_msi_domain_alloc() reserves 4 bits in
msi->map via bitmap_find_free_region(), but only maps 3 virqs.  On
teardown, irq_domain_free_irqs_hierarchy() frees one virq at a time:

kernel/irq/irqdomain.c:irq_domain_free_irqs_hierarchy() {
    ...
	for (i =3D 0; i < nr_irqs; i++) {
		if (irq_domain_get_irq_data(domain, irq_base + i))
			domain->ops->free(domain, irq_base + i, 1);
	}
    ...
}

Because nr_irqs is always 1 here, order is always 0.  Each call clears
and releases only a single bit, so the padding hwirq is never cleared in
RZG3S_PCI_MSIRS(group), leaks permanently in msi->map, and keeps that
group bit permanently set in msi->groups.

[ ... ]

> @@ -811,10 +872,17 @@ static int rzg3s_pcie_msi_hw_setup(struct rzg3s_pci=
e_host *host)
>  		       RZG3S_PCI_MSIRCVWADRL_MSG_DATA_ENA,
>  		       host->axi + RZG3S_PCI_MSIRCVWADRL);
> =20
> -	/* Set MSI receive enable */
> -	for (u8 reg_id =3D 0; reg_id < regs; reg_id++) {
> +	/*
> +	 * With Message Data Enable set, an MSI is recorded in register group
> +	 * n when Message Data[31:5] matches the group's message data, at the
> +	 * status bit selected by Message Data[4:0]. The MSI data is the hwirq,
> +	 * so give group n the message data n * 32 and enable it.
> +	 */
> +	for (u8 group =3D 0; group < host->data->num_groups; group++) {
> +		writel_relaxed(FIELD_PREP(RZG3S_PCI_MSIRMD_DATA, group),
> +			       host->axi + RZG3S_PCI_MSIRMD(group));
>  		writel_relaxed(RZG3S_PCI_MSIRE_ENA,
> -			       host->axi + RZG3S_PCI_MSIRE(reg_id));
> +			       host->axi + RZG3S_PCI_MSIRE(group));
>  	}

[Severity: Medium]
Can an unallocated or freed MSI group still latch interrupts in hardware
while rzg3s_pcie_msi_irq() skips reading and clearing it?

All 16 groups are enabled here with RZG3S_PCI_MSIRE_ENA and their
RZG3S_PCI_MSIRM masks are never initialized to mask unallocated vectors.
If a late in-flight MSI arrives after a group is emptied and cleared in
msi->groups, or a misconfigured endpoint writes to an unallocated group,
the hardware latches a bit in RZG3S_PCI_MSIRS(group).

Because rzg3s_pcie_msi_irq() skips groups not in msi->groups while still
returning IRQ_HANDLED, that status bit is never cleared.  With the
controller MSI line configured as IRQ_TYPE_LEVEL_HIGH in devicetree, an
unmasked pending bit can keep the line asserted and trigger an interrupt
storm.  Enabling RZG3S_PCI_MSIRE(group) only while the group has active
MSIs (or masking RZG3S_PCI_MSIRM at setup and disabling the group before
clearing status on free) would keep hardware reception in sync with the
ISR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227224658.1528=
62-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D7

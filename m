Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180213;
	b=DW8wt/pRUUmZv30IwX6HgkGt0pk4FIxDFry/OLCbq7AnJpGl6rwAPhGyF/p2Q1/R/VbS
	 TtAfX2ahOS7mPWmsw5clj+mCm8j4Dhz/f2DBe5bQJHz3HkfanLyCPUvj6xBS7pO1+b0EG
	 yaxzOiE/2f9Dl0MPLaIwpcCyx00UJPRun0p2PhColNfHJds2OF3U9CTTWZdT0jAr+ZiOv
	 SVaLcrChLn7FyOhLbG9QU3+cu6MxJbzQ8vbQ/j/KVqpZD5+q5T8Zix4OouB6p8yVTjqfG
	 7vHq1MpsPdzng6+OMP1Eqbe5PLhscE0rKJMK4yNdR8TUXXpz5bfeJYqMgJXICk7rTAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kz72fkc9rU0YOVReNEGFnXKZsvK2zTy8SMquhIhKXA4=;
	b=KoMoPCDg5x+8B66S4rkZYJX3eFZ6jL/3L8BimhCKsxWOBYddIwe9nre22rezQyzXcORX
	 MGM5BGR6Qg+QuULYk0fw11wKb1kk4St8Vp/c6rcSh8XFOSPRPQxyq8gNDiYAxMJKAu0ah
	 IBLJ1UALD0XOCrau7oVeggtVcPsKmf0/ENJ1zuGDI/9LcdsuMDz+N6EgcHBMkvhRbuy02
	 /j5vllA/e00YnLZkSYLygDf4T9BA4d6mqebbitTcaPJXEum9i826Q4Iz0evTqVvaibcwM
	 /BuhgKUf6JyGpCjfvnEY2zd/Rg80cxpuAOjawfh9ggXCvcSY3jAodUD6VVOytyH0zwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsgo5PdF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A6C606A31D
	for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 16:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsgo5PdF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486F21F01562;
	Sun, 13 Dec 2026 16:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180213;
	bh=kz72fkc9rU0YOVReNEGFnXKZsvK2zTy8SMquhIhKXA4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bsgo5PdFFHDr4QHJIRgeD1gQlYFWwL2UXzEh6qLe/yZ7qsgQS6Sy1uIyjLw9bDiK5
	 TM+bsIPpb2tBkl/unNe0aJS8JBtjQS+qESQtEAy5D5r9BEuTvfKKO6cBivX1dxjc0j
	 1Z9N1GNH4RAnyi6JDSaHRTgiqcj1TKWhJodtpgZCb1pb1//gXudmC2txQBk2eadaDL
	 CoqjyWQDHYLJn4TioED9h9EgsIS5v5/dXJlyHhNsXRkCSifR6eiKI8e1exc2nBfPIK
	 qPbdAQgBWPNjOD4bs7S4/zTO75WlGaejsRonqaQQYvn2A+7BxE+dcNfuZHnvg8bTg+
	 NrSq13TI1fNcw==
Message-ID: <sashiko-outbox-266981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/11] PCI: dwc: Synchronise in-flight MSI handlers
 after clearing chained handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-pci@vger.kernel.org
In-Reply-To: <20261213162627.3282537-9-lee@kernel.org>
References: <20261213162627.3282537-1-lee@kernel.org>
 <20261213162627.3282537-9-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 16:43:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: dwc: dw_pcie_mask_msi() tears down chained IRQ before
  synchronize_rcu()
- [Medium] PCI: dwc: dw_pcie_mask_msi() leaves FastEOI GIC IRQs active
  in handle_bad_irq()
- [Medium] PCI: dwc: synchronize_rcu() misses redirected irq_work and
  threaded child MSIs
--

commit 342d976d149a867c04cacb468a60e8c60a108989
Author: Lee Jones <lee@kernel.org>

PCI: dwc: Synchronise in-flight MSI handlers after clearing chained handlers

This commit splits chained MSI teardown in dw_pcie_mask_msi() so that the
chained handlers are cleared first, synchronize_rcu() waits for in-flight
hardirq handlers, and the handler data is cleared afterwards.

> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/=
pci/controller/dwc/pcie-designware-host.c
> index 093e1f9b8bd42..321e1edd97d50 100644
> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
> @@ -238,11 +238,22 @@ EXPORT_SYMBOL_GPL(dw_pcie_allocate_msi_domains);
>   */
>  void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
>  {
> +	bool masked =3D false;
>  	u32 ctrl;
> =20
> +	for (ctrl =3D 0; ctrl < MAX_MSI_CTRLS; ctrl++) {
> +		if (pp->msi_irq[ctrl] > 0) {
> +			irq_set_chained_handler(pp->msi_irq[ctrl], NULL);
> +			masked =3D true;
> +		}
> +	}

[Severity: Medium]
Can an in-flight dw_chained_msi_isr() re-unmask the parent IRQ line or touch
the irqchip after runtime PM is dropped here?

irq_set_chained_handler(irq, NULL) calls __irq_do_set_handler(), which
masks the parent IRQ, drops its runtime PM reference via irq_chip_pm_put(),
and installs handle_bad_irq() before synchronize_rcu() runs:

CPU0                                CPU1
dw_chained_msi_isr()
  chained_irq_enter()
  dw_handle_msi_irq()
                                    dw_pcie_mask_msi()
                                      irq_set_chained_handler(..., NULL)
                                        mask_ack_irq()
                                        irq_chip_pm_put()
                                        desc->handle_irq =3D handle_bad_irq
                                      synchronize_rcu()
  chained_irq_exit()
    chip->irq_unmask()  <-- re-unmasks line under handle_bad_irq

On non-FastEOI parent irqchips without chip->irq_eoi (such as MIPS GIC or
i.MX IRQSTEER), chained_irq_exit() calls chip->irq_unmask() without
checking irqd_irq_disabled().  Any later MSI then hits handle_bad_irq(),
which never masks the line, risking an interrupt flood or level lockup.

On parent irqchips with runtime PM enabled, chained_irq_exit() also calls
chip->irq_eoi() or chip->irq_unmask() after irq_chip_pm_put() dropped the
PM reference, risking unclocked irqchip accesses.  Masking and syncing the
parent IRQ before detaching the chained handler avoids both races.

[Severity: Medium]
Does installing handle_bad_irq() before synchronizing leave FastEOI GIC
interrupts stuck active in hardware?

On ARM GICv2/GICv3, a parent MSI SPI acknowledged in hardware before
desc->handle_irq is loaded can race with irq_set_chained_handler(..., NULL):

CPU0                                CPU1
__gic_handle_irq()
  gic_read_iar()  /* SPI active */
                                    dw_pcie_mask_msi()
                                      irq_set_chained_handler(..., NULL)
                                        desc->handle_irq =3D handle_bad_irq
  generic_handle_domain_irq()
    handle_bad_irq()
      ack_bad_irq()  <-- no EOI or deactivation

Because generic_handle_domain_irq() returns 0 whenever the irq_desc exists,
__gic_handle_irq() skips gic_deactivate_unhandled(), and handle_bad_irq()
never calls chip->irq_eoi().  In EOImode=3D0 this wedges CPU0's running
priority at IRQ priority; in EOImode=3D1 the SPI remains stuck active in
GICD_IACTIVER.

Replacing synchronize_irq() with synchronize_rcu() also skips waiting for
hardware-in-flight interrupts via IRQCHIP_STATE_ACTIVE, so the parent IRQ
needs to be masked and synchronized while the chained handler is still
installed.

> =20
> +	if (masked)
> +		synchronize_rcu();

[Severity: Medium]
Will synchronize_rcu() miss SMP-redirected MSI irq_work and threaded child
MSI handlers?

Under CONFIG_SMP, dw_pci_msi_bottom_irq_chip enables IRQ redirection, so
dw_handle_msi_irq() can queue desc->redirect.work onto target_cpu and exit
hardirq immediately.  synchronize_rcu() does not run irq_work_sync() on
those child descriptors:

CPU0                                CPU1 (target_cpu)
dw_chained_msi_isr()
  demux_redirect_remote()
    irq_work_queue_on(..., CPU1)
/* exits hardirq */
qcom_pcie_shutdown()
  dw_pcie_mask_msi()
    synchronize_rcu()
  dw_pcie_suspend_noirq()
  pm_runtime_put_sync()
                                    irq_redirect_work()
                                      handle_irq_desc()  <-- unclocked acce=
ss

Similarly, synchronize_rcu() does not wait for desc->threads_active when
an endpoint uses a threaded MSI handler.

In qcom_pcie_shutdown(), PCI devices remain live while the controller
powers down clocks, PHY, and power domain.  Delayed redirected irq_work or
child MSI threads can then access unclocked PCIe BAR MMIO or DBI registers
(via dw_pci_bottom_unmask()), risking an SError or bus hang.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213162627.3282=
537-1-lee@kernel.org?part=3D8

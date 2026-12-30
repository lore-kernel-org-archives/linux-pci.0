Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615665;
	b=lGqV+JvImTLONo3oRlzFkTFvsqzrf8NOeBvgwD3wSX6Ntg96JMbcd9ytkSht7y1fpp7I
	 ezZaY19V4GLse4DEcvHaV6ZktKMZOR79++J8PmWSfR2CFlparYITbbvA/IDOZGDqPmZ1+
	 spgHz595p6KQWLHBPM/vGk5f6pbMol/c2sBC8vdScQQsx1kiI9kOInWLD3BNAeW1ICu9k
	 JINTjOWL6HplnwEIagf2GbIdBQC1PYO/M7bSDVPbN2/+AZD9ekYQTgik6if//kwYugqe5
	 5T934vR+ZrgL0ELL4gMGhgTOjkky9kvOdYxdq/LIzwuqCiiKLxhyKwBcvF/Y/+No2yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=gYC0d08eAKv/X29iIII5bWSIhNu/xWltnrLOshkzPWo=;
	b=meze598yYfEEaMe/SheJvKqdcAUTDmQIy5cWhBETm2C5ss0LUlG/fsXYPBsFAhk+QNH2
	 cso7z9Aw4CYGOOysGvnNunl6k1+KEmo+IRA3/fSzUodLSd1b1WFU0nLcpNUf06vGfW8xx
	 6qtc0XmWCFGHaJ/nps2TwUuP/5r8jHTVlOgM1EI0r2zXv3C/NoW1QkS0JgrOf4y1pmvN7
	 fv6AlQ0me620rgs2wIsPf+Lp0hvjDR9EkGLqWWAN2CFZfJ7kznU9Gbauh+IMUe2cX/AIw
	 eZoFBoWGNCu9/DdokZF+Baw3l7k/GWeggVznljpAVdvDCwE2MbuwodM10h+DG84I/FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENiaoY4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99940606A683;
	Wed, 30 Dec 2026 07:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENiaoY4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3CE1F000DA;
	Wed, 30 Dec 2026 07:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798615665;
	bh=gYC0d08eAKv/X29iIII5bWSIhNu/xWltnrLOshkzPWo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ENiaoY4I5jaBvlyCIgDv4ByweZ9Edcy4izZu/vvn/IH9Ye+eDA0tS2aXa2rVHtli/
	 bGObD+h/Bxxng0RyWJq5qgegZVc6BGTnoE6/SZXWJEMRYFXAuhE9ZOuwQF0POBqF9k
	 U8pMrmCNQUgkf9YIB3+cZ6WQWyDgQndSfENlZqsgybAdkfyDJak1y3mPBpJoG63wAQ
	 iy4TVmVYNvM+tgoxmrXLjh+7t3gW+QHdWUN25UT8QJ70XuRc6HhhpGHEV6A7ZncER2
	 +1WUFXINHmutJesKbTtIDPRNpYngxNeBM7mmtEqO6RwxcaLeAlz93/xbFr9u0Dcp3x
	 FR/exwC5HQNSA==
Date: Wed, 30 Dec 2026 12:57:32 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>, 
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v4 2/3] PCI: qcom: Implement .reset_root_port() for
 firmware-managed controllers
Message-ID: <azSqL-R-mMNv6nde@debian>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
 <20261222-pcie-controller-reset-v4-2-e95dc45e9ea2@oss.qualcomm.com>
 <sashiko-outbox-283276@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-283276@kernel.org>

On Mon, Dec 21, 2026 at 08:38:12PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] PCI: qcom: pm_runtime_force_suspend/resume misuse skips resume
>   in reset
> - [High] PCI: qcom: dw_pcie_mask_msi() races with in-flight MSI chained
>   ISR
> - [Medium] PCI: qcom: genpd_runtime_suspend() silently ignores power-off
>   failures
> - [Medium] PCI: dwc: dw_pcie_mask/unmask_msi() iterate MAX_MSI_CTRLS not
>   num_ctrls
> - [Medium] PCI: qcom: resume failure in fw reset causes duplicate
>   dw_pcie_mask_msi()
> - [Medium] PCI: qcom: unlocked qcom_pcie_fw_reset_root_port() races with
>   PM and shutdown
> - [Medium] PCI: qcom: lockless dw_pcie_msi_init() in fw reset races with
>   MSI masks
> - [Medium] PCI: qcom: child MSI mask/unmask writes DBI while controller
>   is off
> --
> 
> commit 5197e9cc3560234f6a706d4ce14f981cd3f2b920
> Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> 
> PCI: qcom: Implement .reset_root_port() for firmware-managed controllers
> 
> This commit adds a .reset_root_port() callback for firmware-managed
> Qualcomm PCIe controllers by power-cycling the controller via runtime PM
> while masking and reinitializing DWC MSIs.
> 
> > diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
> > index a890acd3ddb19..23acb564ae8ae 100644
> > --- a/drivers/pci/controller/dwc/pcie-qcom.c
> > +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> > @@ -1874,6 +1874,43 @@ static int qcom_pcie_set_max_opp(struct device *dev)
> >  	return ret;
> >  }
> >  
> > +/*
> > + * Reset for firmware-managed controllers: mask the MSI parent IRQ(s),
> > + * power-cycle via runtime PM, then reprogram DWC MSI registers and unmask
> > + * on resume.
> > + */
> > +static int qcom_pcie_fw_reset_root_port(struct pci_host_bridge *bridge,
> > +					struct pci_dev *pdev)
> > +{
> > +	struct pci_config_window *cfg = bridge->sysdata;
> > +	struct device *dev = bridge->dev.parent;
> > +	struct dw_pcie_rp *pp = cfg->priv;
> > +	int ret;
> 
> [Severity: Medium]
> Can qcom_pcie_fw_reset_root_port() race with qcom_pcie_shutdown(), system
> PM, or concurrent resets because it holds neither device_lock(dev) nor a
> controller mutex like pcie->reset_lock?
> 

Adding 'pcie->reset_lock' makes sense as in qcom_pcie_reset_root_port().

[...]

> [Severity: High]
> Can dw_pcie_mask_msi() cause a NULL pointer dereference in hardirq context
> or an unpowered DBI access when an MSI interrupt is already in flight?
> 

I think this shouldn't happen since synchronize_rcu() is added in
dw_pcie_mask_msi() for this very same purpose.

[...]

> [Severity: Medium]
> Does dw_pcie_mask_msi() prevent child MSI irq_chip callbacks from writing
> DBI registers while the controller is powered off?
> 

Hmm. dw_pcie_mask_msi() would only prevent the parent IRQ from firing, but the
existing irq_chip callbacks will be triggered during CPU migration.

> Detaching the parent chained handler does not block dw_pci_bottom_mask()
> or dw_pci_bottom_unmask(), which write PCIE_MSI_INTR0_MASK directly to
> pci->dbi_base.  While qcom_pcie_fw_reset_root_port() sleeps between
> pm_runtime_force_suspend() and pm_runtime_force_resume(), a concurrent CPU
> offline (migrate_one_irq() -> irq_shutdown_and_deactivate() ->
> dw_pci_bottom_mask()) or endpoint IRQ operation writes to powered-off DBI
> MMIO and can trigger an SError or external abort.
> 
> Gating DBI writes in dw_pci_bottom_mask()/dw_pci_bottom_unmask() under
> pp->lock while powered off, updating pp->irq_mask[] in memory for
> dw_pcie_msi_init() to flush on resume, would avoid this.
> 

I hate doing this, but we have no other choice I suppose. Add a new 'is_powered'
bool flag and use it to gate the DBI writes in irq_chip mask/unmasp callbacks.

> > +
> > +	ret = pm_runtime_force_suspend(dev);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to force runtime suspend for reset: %d\n", ret);
> > +		goto unmask_msi;
> > +	}
> 
> [Severity: Medium]
> Does checking the return value of pm_runtime_force_suspend() actually
> guarantee that the firmware power domain powered off and reset the
> controller?
> 
> On firmware-managed controllers, pm_runtime_force_suspend() calls
> genpd_runtime_suspend(), which invokes void genpd_power_off() and
> unconditionally returns 0 even if firmware rejects power-off or another
> genpd condition skips it.  pm_runtime_force_resume() -> genpd_power_on()
> then sees genpd_status_on_unlocked(genpd) is already true and returns 0
> immediately, reporting a successful reset to the PCI recovery core without
> ever resetting the hardware.
> 

I don't think this is a controller specific issue. So this can be ignored.

> > +
> > +	ret = pm_runtime_force_resume(dev);
> > +	if (ret) {
> > +		dev_err(dev, "Failed to force runtime resume after reset: %d\n", ret);
> > +		return ret;
> > +	}
> 
> [Severity: High]
> Can pm_runtime_force_resume() silently skip resuming the controller and
> return 0 here, leaving dw_pcie_msi_init() and pci_restore_state() to
> access powered-off DBI and ECAM registers?
> 
> pm_runtime_force_suspend() and pm_runtime_force_resume() are intended for
> system sleep, where device_prepare() holds an extra usage_count reference:
> 
> drivers/base/power/runtime.c:pm_runtime_need_not_resume() {
> 	return atomic_read(&dev->power.usage_count) <= 1 &&
> 		(atomic_read(&dev->power.child_count) == 0 ||
> 		 dev->power.ignore_children);
> }
> 
> Outside system sleep, qcom_pcie_probe() holds only a single usage_count
> reference (usage_count == 1).  When the Root Port and bridge->dev are
> runtime-suspended (child_count == 0) and a caller such as
> reset_subordinate_store() or pcie_do_recovery() on an empty subordinate
> bus invokes reset_root_port(), pm_runtime_force_suspend() sees
> pm_runtime_need_not_resume() as true, marks dev RPM_SUSPENDED, and leaves
> needs_force_resume false.  pm_runtime_force_resume() then returns 0
> without powering the controller back on, causing unpowered MMIO accesses
> (SError/external abort) and leaving dev wedged in RPM_SUSPENDED.  A retry
> after any failed resume hits the same skip because dev is already
> RPM_SUSPENDED.
> 
> Relying on pm_runtime_force_resume() also forces qcom_pcie_probe() to gate
> bridge->reset_root_port on CONFIG_PM_SLEEP, disabling runtime reset and
> AER recovery on CONFIG_PM=y, CONFIG_PM_SLEEP=n kernels.
> 

We are using _force variants because non-force variants will bail out if there
are active devices in the bus. But here, the driver has to reset the controller
irrespective of the device state.

The issue pointed out above is real though, but only happens when the whole
hierarchy is runtime suspended during the reset_root_port() callback and
CONFIG_AER is not enabled. When CONFIG_AER is enabled, pcie_do_recovery() does
pci_pm_runtime_get_sync() before triggering the reset_root_port() callback. Due
to this, child_count will not be 0. If the slot is empty, I don't see why the
callback will be triggered in the first place.

So this leaves only the pci_host_reset_root_port() path suffering from the
reported issue. But all of the firmware managed variants run with CONFIG_AER in
production devices, so we can safely ignore this issue. But worth adding a
comment before pm_runtime_force_suspend().

> [Severity: Medium]
> Does returning early when pm_runtime_force_resume() fails leave the MSI
> handlers detached without recording that state?
> 
> A later qcom_pcie_shutdown(), qcom_pci_free_msi(), or reset retry will
> call dw_pcie_mask_msi() a second time on already-detached IRQs.  Because
> __irq_do_set_handler() unconditionally calls irq_chip_pm_put() when
> clearing a chained handler, that second call underflows the parent irqchip
> PM reference count.
> 

If pm_runtime_force_resume() fails, many bad things will happen. Balancing
refcount alone will not improve anything. So we can ignore this comment too.

> > +
> > +	dw_pcie_msi_init(pp);
> 
> [Severity: Medium]
> Can calling dw_pcie_msi_init() at runtime without pp->lock race with
> dw_pci_bottom_mask() and dw_pci_bottom_unmask() on pp->irq_mask[] and
> PCIE_MSI_INTR0_MASK?
> 
> dw_pci_bottom_mask() and dw_pci_bottom_unmask() update pp->irq_mask[ctrl]
> and PCIE_MSI_INTR0_MASK under pp->lock, whereas dw_pcie_msi_init() reads
> pp->irq_mask[ctrl] and writes the register locklessly.  With active
> downstream MSI vectors, a concurrent unmask such as CPU online affinity
> restoration (irq_affinity_online_cpu() -> irq_startup_managed() ->
> dw_pci_bottom_unmask()) can interleave:
> 
> CPU0                              CPU1
> dw_pcie_msi_init(pp)
>   val = pp->irq_mask[ctrl]
>                                   dw_pci_bottom_unmask()
>                                     lock(&pp->lock)
>                                     pp->irq_mask[ctrl] &= ~BIT(bit)
>                                     dw_pcie_writel_dbi(..., irq_mask[ctrl])
>                                     unlock(&pp->lock)
>   dw_pcie_writel_dbi(..., val)    <-- overwrites with stale mask
> 
> This leaves the MSI vector masked in hardware while genirq records it as
> unmasked, causing lost interrupts or endpoint I/O hangs.  Taking
> guard(raw_spinlock_irqsave)(&pp->lock) in dw_pcie_msi_init() would close
> the race.
> 

Correct.

> > +
> > +unmask_msi:
> > +	if (pp->use_imsi_rx)
> > +		dw_pcie_unmask_msi(pp);
> > +
> > +	return ret;
> > +}
> 
> [Severity: Medium]
> Do dw_pcie_mask_msi() and dw_pcie_unmask_msi() iterate over MAX_MSI_CTRLS
> instead of num_ctrls and touch unconfigured MSI IRQs?
> 

Already reported in Patch 1 and I proposed the fix.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885492;
	b=34lNM5/8oEvrJ3LgmbuXnoiUoW1N3i1XX5QdqO6ENjztldmkSz9mmKFmvbtAXiDo+oCa
	 KSkCXMTyWiU4img/fBnZJnDpTnRa0KAmY7ra3fddfztrM0xsotTDEboqtC2VzBIiks1Ek
	 dbifs6PqG8vc2/YvUUepJoI++sF6rQYtdASdYL5sF9Z+zhWV8IA1HtGZxnrWRMnVn0Otu
	 MDUc68XCRiv4mKy5XPfpS5V/7jmH1LAD/WnFChnHpni0w9bA5AM0582uPF5mDxmvBcJy4
	 mzuwtJgu18pNGA0nVKpTm5gumZtfLP/Yc82TXlZCXeVGaPgprOtjyzP9mHhwL0+FcOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xNEJhfg7ZGrXN8lhkxXd0tcnB73dtVmIgVCkR3pXHRY=;
	b=az7rb8SfgX1VWYos5VpC//ofGt5WeDzL0YtbotuhxvOp2CjBY9ec86z7M91xJL3+agwC
	 0sp1V4b9cLC1Wcn/Vr5TL3fN0urKxI40Eq21sp8mvKE3cOvUjz7JGOBtLdwOxciXDTW7j
	 GgJHUacIn9jPb5tQc2GQfA4LLmFmKL8hpNbFBbhWYNo6juyB8RE36xJaa53/nl+lKgnki
	 MYTyLFqNuIajmxv+sQBTqFO0kg5bFTkqWkgC9DnnwiSR4RuPxZl43uMP2yUWQKVplf4CU
	 URKBWPAooT9K381ybaCuKT/I+/5oeY6UViMmGDGBmvziDYsMwRjHVd1R70LFCHEI6/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hoioyri7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1280606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hoioyri7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A9F1F000D9;
	Mon, 21 Dec 2026 20:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885492;
	bh=xNEJhfg7ZGrXN8lhkxXd0tcnB73dtVmIgVCkR3pXHRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hoioyri7IQ/IIOPpcXpNvyNT6peZ+tJAo/WaBnlsBNQOGLH9WsUiFYYMnisTS66WR
	 wcII1bwtVI/2jIl8Kxj8w4EUpu+6iTJe4GLokr/yvQ5GzDAT78vyr8rf2YbVtKisJ9
	 U/p8QU+otLvCj+W8jgJjmsZGAfm8SypN/AOW7oRim6KCMZzPEYD/Sbmavqseeftd3w
	 sfdnXepSKhmbs1gJO+IDomEmC3WP+qn6AbW8p9pcG1uTYJZX4KTIqZwk9ZNyD0sJ0c
	 cyn5hMnEBgN0opVDY7Ub2tKdYtLD0nfwMvAHTQ4TCLV3WRjQd+Qs/j9BLlwjn4dHn4
	 lAFt/f4Voz9iQ==
Message-ID: <sashiko-outbox-283276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] PCI: qcom: Implement .reset_root_port() for
 firmware-managed controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222-pcie-controller-reset-v4-2-e95dc45e9ea2@oss.qualcomm.com>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
 <20261222-pcie-controller-reset-v4-2-e95dc45e9ea2@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 20:38:12 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] PCI: qcom: pm_runtime_force_suspend/resume misuse skips resume
  in reset
- [High] PCI: qcom: dw_pcie_mask_msi() races with in-flight MSI chained
  ISR
- [Medium] PCI: qcom: genpd_runtime_suspend() silently ignores power-off
  failures
- [Medium] PCI: dwc: dw_pcie_mask/unmask_msi() iterate MAX_MSI_CTRLS not
  num_ctrls
- [Medium] PCI: qcom: resume failure in fw reset causes duplicate
  dw_pcie_mask_msi()
- [Medium] PCI: qcom: unlocked qcom_pcie_fw_reset_root_port() races with
  PM and shutdown
- [Medium] PCI: qcom: lockless dw_pcie_msi_init() in fw reset races with
  MSI masks
- [Medium] PCI: qcom: child MSI mask/unmask writes DBI while controller
  is off
--

commit 5197e9cc3560234f6a706d4ce14f981cd3f2b920
Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

PCI: qcom: Implement .reset_root_port() for firmware-managed controllers

This commit adds a .reset_root_port() callback for firmware-managed
Qualcomm PCIe controllers by power-cycling the controller via runtime PM
while masking and reinitializing DWC MSIs.

> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/control=
ler/dwc/pcie-qcom.c
> index a890acd3ddb19..23acb564ae8ae 100644
> --- a/drivers/pci/controller/dwc/pcie-qcom.c
> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> @@ -1874,6 +1874,43 @@ static int qcom_pcie_set_max_opp(struct device *de=
v)
>  	return ret;
>  }
> =20
> +/*
> + * Reset for firmware-managed controllers: mask the MSI parent IRQ(s),
> + * power-cycle via runtime PM, then reprogram DWC MSI registers and unma=
sk
> + * on resume.
> + */
> +static int qcom_pcie_fw_reset_root_port(struct pci_host_bridge *bridge,
> +					struct pci_dev *pdev)
> +{
> +	struct pci_config_window *cfg =3D bridge->sysdata;
> +	struct device *dev =3D bridge->dev.parent;
> +	struct dw_pcie_rp *pp =3D cfg->priv;
> +	int ret;

[Severity: Medium]
Can qcom_pcie_fw_reset_root_port() race with qcom_pcie_shutdown(), system
PM, or concurrent resets because it holds neither device_lock(dev) nor a
controller mutex like pcie->reset_lock?

device_shutdown() runs qcom_pcie_shutdown() under device_lock(dev) without
stopping AER recovery or sysfs resets:

CPU0                              CPU1
qcom_pcie_fw_reset_root_port()
  pm_runtime_force_suspend(dev)
                                  device_shutdown()
                                    device_lock(dev)
                                    qcom_pcie_shutdown()
                                      pm_runtime_put_sync(dev)
                                      pm_runtime_disable(dev)
  pm_runtime_force_resume(dev)
  dw_pcie_msi_init(pp)
  dw_pcie_unmask_msi(pp)          <-- re-powers and unmasks after shutdown

In the reverse order, if qcom_pcie_shutdown() suspends dev first, both
pm_runtime_force_suspend() and pm_runtime_force_resume() return 0 without
powering the controller back on, so dw_pcie_msi_init() writes powered-off
DBI registers.

Without device_lock(dev), the unlocked writes to needs_force_resume and
smart_suspend in pm_runtime_force_suspend()/pm_runtime_force_resume() also
race with locked updates to adjacent dev_pm_info bitfields (such as
disable_depth and runtime_auto).  In addition, concurrent resets via
pci_try_reset_function() can interleave suspend and MSI unmasking, and a
reset overlapping system suspend while genpd->prepared_count > 0 silently
skips genpd_power_off() and returns 0.

> +
> +	if (pp->use_imsi_rx)
> +		dw_pcie_mask_msi(pp);

[Severity: High]
Can dw_pcie_mask_msi() cause a NULL pointer dereference in hardirq context
or an unpowered DBI access when an MSI interrupt is already in flight?

dw_pcie_mask_msi() calls irq_set_chained_handler_and_data(irq, NULL, NULL),
which clears desc->irq_common_data.handler_data before masking the IRQ and
returns without waiting for an executing chained handler on another CPU.
Because dw_chained_msi_isr() runs without desc->lock:

CPU0                              CPU1 (<hardirq>)
                                  dw_chained_msi_isr(desc)
                                    chained_irq_enter(chip, desc)
dw_pcie_mask_msi(pp)
  irq_set_chained_handler_and_data(..., NULL, NULL)
    handler_data =3D NULL
                                    pp =3D irq_desc_get_handler_data(desc)
                                    dw_handle_msi_irq(pp)  <-- NULL deref

If CPU1 loads pp before CPU0 clears handler_data, CPU0 can still proceed
to pm_runtime_force_suspend() and power off the controller while CPU1
reads and writes DBI registers in dw_handle_msi_irq(), risking an SError
or external abort.

[Severity: Medium]
Does dw_pcie_mask_msi() prevent child MSI irq_chip callbacks from writing
DBI registers while the controller is powered off?

Detaching the parent chained handler does not block dw_pci_bottom_mask()
or dw_pci_bottom_unmask(), which write PCIE_MSI_INTR0_MASK directly to
pci->dbi_base.  While qcom_pcie_fw_reset_root_port() sleeps between
pm_runtime_force_suspend() and pm_runtime_force_resume(), a concurrent CPU
offline (migrate_one_irq() -> irq_shutdown_and_deactivate() ->
dw_pci_bottom_mask()) or endpoint IRQ operation writes to powered-off DBI
MMIO and can trigger an SError or external abort.

Gating DBI writes in dw_pci_bottom_mask()/dw_pci_bottom_unmask() under
pp->lock while powered off, updating pp->irq_mask[] in memory for
dw_pcie_msi_init() to flush on resume, would avoid this.

> +
> +	ret =3D pm_runtime_force_suspend(dev);
> +	if (ret) {
> +		dev_err(dev, "Failed to force runtime suspend for reset: %d\n", ret);
> +		goto unmask_msi;
> +	}

[Severity: Medium]
Does checking the return value of pm_runtime_force_suspend() actually
guarantee that the firmware power domain powered off and reset the
controller?

On firmware-managed controllers, pm_runtime_force_suspend() calls
genpd_runtime_suspend(), which invokes void genpd_power_off() and
unconditionally returns 0 even if firmware rejects power-off or another
genpd condition skips it.  pm_runtime_force_resume() -> genpd_power_on()
then sees genpd_status_on_unlocked(genpd) is already true and returns 0
immediately, reporting a successful reset to the PCI recovery core without
ever resetting the hardware.

> +
> +	ret =3D pm_runtime_force_resume(dev);
> +	if (ret) {
> +		dev_err(dev, "Failed to force runtime resume after reset: %d\n", ret);
> +		return ret;
> +	}

[Severity: High]
Can pm_runtime_force_resume() silently skip resuming the controller and
return 0 here, leaving dw_pcie_msi_init() and pci_restore_state() to
access powered-off DBI and ECAM registers?

pm_runtime_force_suspend() and pm_runtime_force_resume() are intended for
system sleep, where device_prepare() holds an extra usage_count reference:

drivers/base/power/runtime.c:pm_runtime_need_not_resume() {
	return atomic_read(&dev->power.usage_count) <=3D 1 &&
		(atomic_read(&dev->power.child_count) =3D=3D 0 ||
		 dev->power.ignore_children);
}

Outside system sleep, qcom_pcie_probe() holds only a single usage_count
reference (usage_count =3D=3D 1).  When the Root Port and bridge->dev are
runtime-suspended (child_count =3D=3D 0) and a caller such as
reset_subordinate_store() or pcie_do_recovery() on an empty subordinate
bus invokes reset_root_port(), pm_runtime_force_suspend() sees
pm_runtime_need_not_resume() as true, marks dev RPM_SUSPENDED, and leaves
needs_force_resume false.  pm_runtime_force_resume() then returns 0
without powering the controller back on, causing unpowered MMIO accesses
(SError/external abort) and leaving dev wedged in RPM_SUSPENDED.  A retry
after any failed resume hits the same skip because dev is already
RPM_SUSPENDED.

Relying on pm_runtime_force_resume() also forces qcom_pcie_probe() to gate
bridge->reset_root_port on CONFIG_PM_SLEEP, disabling runtime reset and
AER recovery on CONFIG_PM=3Dy, CONFIG_PM_SLEEP=3Dn kernels.

[Severity: Medium]
Does returning early when pm_runtime_force_resume() fails leave the MSI
handlers detached without recording that state?

A later qcom_pcie_shutdown(), qcom_pci_free_msi(), or reset retry will
call dw_pcie_mask_msi() a second time on already-detached IRQs.  Because
__irq_do_set_handler() unconditionally calls irq_chip_pm_put() when
clearing a chained handler, that second call underflows the parent irqchip
PM reference count.

> +
> +	dw_pcie_msi_init(pp);

[Severity: Medium]
Can calling dw_pcie_msi_init() at runtime without pp->lock race with
dw_pci_bottom_mask() and dw_pci_bottom_unmask() on pp->irq_mask[] and
PCIE_MSI_INTR0_MASK?

dw_pci_bottom_mask() and dw_pci_bottom_unmask() update pp->irq_mask[ctrl]
and PCIE_MSI_INTR0_MASK under pp->lock, whereas dw_pcie_msi_init() reads
pp->irq_mask[ctrl] and writes the register locklessly.  With active
downstream MSI vectors, a concurrent unmask such as CPU online affinity
restoration (irq_affinity_online_cpu() -> irq_startup_managed() ->
dw_pci_bottom_unmask()) can interleave:

CPU0                              CPU1
dw_pcie_msi_init(pp)
  val =3D pp->irq_mask[ctrl]
                                  dw_pci_bottom_unmask()
                                    lock(&pp->lock)
                                    pp->irq_mask[ctrl] &=3D ~BIT(bit)
                                    dw_pcie_writel_dbi(..., irq_mask[ctrl])
                                    unlock(&pp->lock)
  dw_pcie_writel_dbi(..., val)    <-- overwrites with stale mask

This leaves the MSI vector masked in hardware while genirq records it as
unmasked, causing lost interrupts or endpoint I/O hangs.  Taking
guard(raw_spinlock_irqsave)(&pp->lock) in dw_pcie_msi_init() would close
the race.

> +
> +unmask_msi:
> +	if (pp->use_imsi_rx)
> +		dw_pcie_unmask_msi(pp);
> +
> +	return ret;
> +}

[Severity: Medium]
Do dw_pcie_mask_msi() and dw_pcie_unmask_msi() iterate over MAX_MSI_CTRLS
instead of num_ctrls and touch unconfigured MSI IRQs?

qcom_pcie_ecam_host_init() sets pp->num_vectors =3D MSI_DEF_NUM_VECTORS (32,
so num_ctrls =3D=3D 1), and dw_pcie_msi_host_init() only attaches chained
handlers for ctrl < num_ctrls.  On qcom,pcie-sa8255p, which defines 8
level-triggered split MSI interrupts (msi0..msi7), dw_pcie_mask_msi()
makes 7 unmatched irq_chip_pm_put() calls on msi1..msi7, and
dw_pcie_unmask_msi() then attaches and starts those 7 unused IRQs even
though dw_pcie_msi_init() and dw_handle_msi_irq() ignore them, risking an
unhandled interrupt storm if any asserts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-pcie-contr=
oller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com?part=3D2

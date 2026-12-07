Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658991;
	b=h/1MvPF/j+rLdXa8xWeyeq7Gi//RNuYkehgoIQyW0flSXV47z/GOE2gYVkCWk5nlFTHk
	 xyVGL19CKPSMk2kaCfxDAzz+fHCpV+Q3ujU8lefA6afLNXcqd53rZv1O+uH+2ALhxemAb
	 Fee6LpwpOUPckDXf6HgM8tPY5mXM1EgSNvoUwUXDsH6dvXNryn9N+FopRopdTcSygFcDt
	 cwn8/LU5cytyDi4sIAwUmpWKEYgssyOydIlC5xS9mrEiWy5iHn2rrUkaNz7iuvHmTZcZ9
	 4Gkv6r8+PV+MP3bDBJ6/y5IeDt9I8f67HxuW1xED9XcE6MV0ksfi38yo4aWglflOzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2pf7b7ofGGe1qAW/v2Y0W4IUE74t0kdwO+7ObZdABKI=;
	b=qCBMpukRcnDhQoRtd4LJMvcmDVWKPDt5sJQbqU/p6WbRVBs77TiZ7+oVkwjRYrm3q4iR
	 GG11Y1WS02FiYBECTFk1ujL5JY5kZ7VDeQtUrFE+fLaSot9eGHk7onGKa0fs4P5yw2Z7n
	 YaB2NicX6ycK3MW0UciFmQZHcu2NERUVTT5uXSnFdlERM+PK7CQ9i+yEkL1/+vjrGDu6o
	 xQR7NIv4w9CuY39B56cb7PZL01250k7nVflWPde+O2aPOx5QrN0B4LP5GTmWGLkjdggX7
	 mwFJfk/y5mQiwjw1a7l+iqpk9TeHm8Ec3qLKNqC4fwm1W9me6ThwV6LtiafG9YoKrTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZyxPibfY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4A2606A31F
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 15:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZyxPibfY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 459341F0093B;
	Mon,  7 Dec 2026 15:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658991;
	bh=2pf7b7ofGGe1qAW/v2Y0W4IUE74t0kdwO+7ObZdABKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZyxPibfYP1L8r8MXdjVz++xjLx4UuP3hHYPTvw/PGdSm7hPuovF2Pu8mE2hI5McUV
	 dw35ufH4gLke6fvQsg3XpoS2MckO7fddryyW6EJhf0VgNPQZ6+241MSJOEo+ThIFPI
	 C6H5ZHxKsWQ/ocgAFFrJfRhaDYGoFWOSt20K9jPCcaWT7Q/jHp6TRNAv1M/pYt5tSs
	 RUHRvGFWveidJ/b4gIW2shHkpIl6c1X+2Ir6yltK11Ns60nAwipqh81FWexXVm58oU
	 qGto3vXPPI8X4BTRdD7m/XUWiJMY3w50w0cI8kPLfcLzx4WpbpAkOMB3HTtqf6vd0X
	 kK7DNywiTuJCA==
Message-ID: <sashiko-outbox-254409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] PCI: qcom: Implement .reset_root_port() for
 firmware-managed controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207-pcie-controller-reset-v3-1-1c9217745e70@oss.qualcomm.com>
References: <20261207-pcie-controller-reset-v3-0-1c9217745e70@oss.qualcomm.com>
 <20261207-pcie-controller-reset-v3-1-1c9217745e70@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:56:30 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] PCI: qcom: pm_runtime_force_suspend/resume misuse skips resume
  in reset
- [High] PCI: qcom: concurrent unpowered ECAM access during firmware
  reset
- [High] PCI: qcom: unmasked MSI IRQs can access powered-off DBI during
  reset
- [Medium] PCI: qcom: lockless dw_pcie_msi_init() in reset races with
  MSI mask updates
- [Medium] PCI: qcom: unlocked pm_runtime_force_suspend() in fw reset
  races with PM
- [Low] PCI: qcom: redundant cfg->priv duplicates drvdata in ECAM host
  init
--

commit 5fcd488f668f33ed9f1920aa4d7794b510b2757b
Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

PCI: qcom: Implement .reset_root_port() for firmware-managed controllers

This commit implements the reset_root_port() callback for firmware-managed
Qualcomm PCIe controllers by power-cycling the controller via
pm_runtime_force_suspend() and pm_runtime_force_resume(), then
reinitializing DWC MSI registers.

> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/control=
ler/dwc/pcie-qcom.c
> index a890acd3ddb19..c1e0ffa912e31 100644
> --- a/drivers/pci/controller/dwc/pcie-qcom.c
> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> @@ -1874,6 +1874,35 @@ static int qcom_pcie_set_max_opp(struct device *de=
v)
>  	return ret;
>  }
> =20
> +/*
> + * Reset for firmware-managed controllers: power-cycle via runtime PM and
> + * reprogram DWC MSI registers on resume.
> + */
> +static int qcom_pcie_fw_reset_root_port(struct pci_host_bridge *bridge,
> +					struct pci_dev *pdev)
> +{
> +	struct pci_config_window *cfg =3D bridge->sysdata;
> +	struct device *dev =3D bridge->dev.parent;
> +	struct dw_pcie_rp *pp =3D cfg->priv;
> +	int ret;
> +
> +	ret =3D pm_runtime_force_suspend(dev);
> +	if (ret) {
> +		dev_err(dev, "Failed to force runtime suspend for reset: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret =3D pm_runtime_force_resume(dev);
> +	if (ret) {
> +		dev_err(dev, "Failed to force runtime resume after reset: %d\n", ret);
> +		return ret;
> +	}

[Severity: High]
Can pm_runtime_force_resume() silently skip resuming the controller here?

pm_runtime_force_suspend() and pm_runtime_force_resume() are intended for
system sleep, where device_prepare() holds an extra usage_count reference.
Because qcom_pcie_probe() leaves usage_count at 1, once the Root Port
runtime-suspends (child_count =3D=3D 0), pm_runtime_need_not_resume() retur=
ns
true during a runtime reset such as a sysfs reset_subordinate write or
pcie_do_recovery() on an empty subordinate bus.

pm_runtime_force_suspend() then sets RPM_SUSPENDED without setting
needs_force_resume, so pm_runtime_force_resume() skips
genpd_runtime_resume() and returns 0 while the controller is still powered
off.  dw_pcie_msi_init() and the subsequent pci_restore_state() in
pcibios_reset_secondary_bus() then access powered-off DBI and ECAM
registers, causing an SError or external abort and leaving the device stuck
in RPM_SUSPENDED.

The same silent skip also happens on any retry after a failed
pm_runtime_force_resume(), because its error path marks the device
RPM_SUSPENDED and clears needs_force_resume.

In addition, genpd_runtime_suspend() calls void genpd_power_off(), which
silently ignores power-off failures, and gating bridge->reset_root_port on
CONFIG_PM_SLEEP disables runtime Root Port reset when CONFIG_PM=3Dy and
CONFIG_PM_SLEEP=3Dn.

[Severity: High]
Is anything preventing concurrent ECAM reads while the controller is powered
off?

When downstream PCI devices are active (child_count > 0),
pm_runtime_force_suspend() powers off the domain via
genpd_runtime_suspend() but leaves runtime_status and last_status at
RPM_ACTIVE.  In rpm_resume(), a device with disable_depth > 0 and both
statuses at RPM_ACTIVE returns 1 immediately:

CPU0                                   CPU1
qcom_pcie_fw_reset_root_port()
  pm_runtime_force_suspend(dev)
    genpd_runtime_suspend(dev)
    (power off; status still RPM_ACTIVE)
                                       current_link_speed_show()
                                         pci_config_pm_runtime_get()
                                           rpm_resume() -> returns 1
                                         pcie_capability_read_word()
                                           <-- unpowered ECAM read
  pm_runtime_force_resume(dev)

World-readable PCI sysfs attributes such as current_link_speed bypass
block_cfg_access and issue ECAM MMIO reads to the powered-off controller,
causing an SError or external abort.

[Severity: High]
Should the chained MSI parent IRQs be masked and synchronized before
powering off the controller?

On firmware-managed controllers without a DT msi-map (pp->use_imsi_rx is
true), qcom_pcie_fw_reset_root_port() runs in process context with
interrupts enabled, unlike suspend_noirq().  In qcom_pcie_shutdown(), this
driver calls dw_pcie_mask_msi() before powering down for the same reason:

qcom_pcie_fw_reset_root_port()
  pm_runtime_force_suspend(dev)
    genpd_runtime_suspend(dev)        (controller powered off)
  <hardirq>
    dw_chained_msi_isr()
      dw_handle_msi_irq()
        dw_pcie_readl_dbi(...)        <-- unpowered DBI read

A pending or spurious MSI parent interrupt, or a concurrent
dw_pci_bottom_mask() or dw_pci_bottom_unmask() call, will access
powered-off DBI registers and cause a bus error or SError.

[Severity: Medium]
Can calling pm_runtime_force_suspend() and pm_runtime_force_resume() without
device_lock(dev) race with other PM paths?

Both helpers write dev->power.needs_force_resume and
dev->power.smart_suspend without dev->power.lock.  In struct dev_pm_info,
needs_force_resume shares a byte with disable_depth, runtime_auto, and
request_pending, so unlocked read-modify-write updates can corrupt adjacent
PM flags:

CPU0                                   CPU1
qcom_pcie_fw_reset_root_port()
  pm_runtime_force_suspend(dev)
    needs_force_resume =3D true
    (unlocked RMW on dev->power byte)
                                       control_store()
                                         device_lock(dev)
                                         pm_runtime_allow(dev)
                                           lock(&dev->power.lock)
                                           runtime_auto =3D true
                                             <-- lost update / data race

During system suspend or resume when genpd->prepared_count > 0,
genpd_power_off() also returns early without powering off the domain, so
qcom_pcie_fw_reset_root_port() returns 0 without resetting the hardware.

Without locking &pdev->dev, a reset can also race with qcom_pcie_shutdown()
and re-power the controller and reprogram MSI enable registers after
shutdown has masked MSIs and disabled runtime PM.

> +
> +	dw_pcie_msi_init(pp);
> +
> +	return 0;
> +}

[Severity: Medium]
Can dw_pcie_msi_init() race with dw_pci_bottom_mask() or
dw_pci_bottom_unmask() on pp->irq_mask[]?

dw_pci_bottom_mask() and dw_pci_bottom_unmask() update pp->irq_mask[ctrl]
and PCIE_MSI_INTR0_MASK under pp->lock, while dw_pcie_msi_init() reads
pp->irq_mask[ctrl] and writes PCIE_MSI_INTR0_MASK without holding pp->lock.
Because qcom_pcie_fw_reset_root_port() runs at runtime with active MSI
vectors, a concurrent CPU hotplug IRQ migration or endpoint driver unmask
can interleave with it:

CPU0                                   CPU1
qcom_pcie_fw_reset_root_port()
  dw_pcie_msi_init(pp)
    read pp->irq_mask[ctrl] (bit B=3D1)
                                       dw_pci_bottom_unmask()
                                         lock(&pp->lock)
                                         pp->irq_mask[ctrl] &=3D ~BIT(B)
                                         dw_pcie_writel_dbi(...)
                                         unlock(&pp->lock)
    dw_pcie_writel_dbi(..., stale)
      <-- vector B re-masked in hw

Software then considers vector B unmasked while hardware leaves it masked,
causing lost interrupts or endpoint I/O hangs.  Acquiring
guard(raw_spinlock_irqsave)(&pp->lock) inside dw_pcie_msi_init() would
serialize the register write with mask updates.

[ ... ]

> @@ -2061,6 +2090,8 @@ static int qcom_pcie_ecam_host_init(struct pci_conf=
ig_window *cfg)
>  	/* Stash pcie so qcom_pcie_shutdown() can mask the MSI IRQ(s) later */
>  	platform_set_drvdata(to_platform_device(dev), pcie);
> =20
> +	cfg->priv =3D pp;
> +
>  	return devm_add_action_or_reset(dev, qcom_pci_free_msi, pp);
>  }

[Severity: Low]
This isn't a bug, but cfg->priv =3D pp duplicates
platform_set_drvdata(to_platform_device(dev), pcie) on the line above.
Retrieving pcie via dev_get_drvdata(dev) in qcom_pcie_fw_reset_root_port()
would match qcom_pcie_reset_root_port() and qcom_pcie_shutdown() and avoid
storing the pointer in two places.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-pcie-contr=
oller-reset-v3-0-1c9217745e70@oss.qualcomm.com?part=3D1

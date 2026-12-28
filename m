Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495425;
	b=YsEJWdrqZelUv/fFe5HGMd5StQIbqyh0Fd3kz1pdJGc+bwSAo3XhjEOB/kx2h/AV2G9J
	 uPRmkAKILe6CB1BydNh2mopObL75/QjpMQrXg62cHnLnBFT/YZslH8pStLVI3KKDTAzKM
	 hFt5WSeIulisjCBGcrxIJvKXSvkiqU5lH+9wNILYYPQe0deiDohiskntJQnmjZi+xDVBw
	 7ZqwGUpS6XqAhCLd13GBjUpecquhZk8GtYzbVAHDwDNRTCd2rrslIiqXYz9hJz4EO0RMg
	 yKntOZYgHRNjRGKtCtc4hIi+T+byCQKHN0v9Vot86WpqZpnw5/BbCdEJ3K6NVFk29eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=czl/RLV159dFBNzBHs26k3TrwquwuPJbgN8UxtCfQow=;
	b=3s/L3m8gLcYF6jb87v5yxDKxUX9Q7sImvE2ifNoA4nE42EaSkwO+tygzsCQJ5sVb4Ksa
	 IsbVEJ9MM02NBc/CICmRAaDWWV4zGNqAiesFEQpb10p/J37wtu1px9OqucLFByW528cHi
	 woIhS+jgNPYaNldZX2c8/CAu09MiySF62U74J56ecoVpTTGiO4R2EGp1qTkFwfrv+RLIs
	 0M6e5kDEIYxeeylNI6S9U5fAgLZZexE1GNemKQEzcXCssQ1DwYlNYWX9CBExmGAF/gxII
	 uD3C2vdeCF2UvciWdEcF6Xl5aBsJxwjh46iDZ9ZnbFHqrtPxmyDvGuXnjUi4pE/9/TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUwhSJ8t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46840606A31F;
	Mon, 28 Dec 2026 22:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUwhSJ8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02841F000DA;
	Mon, 28 Dec 2026 22:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798495424;
	bh=czl/RLV159dFBNzBHs26k3TrwquwuPJbgN8UxtCfQow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YUwhSJ8tzaH1WirCFd9Ry+9WDHu+RhTxdDZVXljKqzDTr7f1Z9DGJPdkRn5kFv7J9
	 RV9uNvhJchg+cM0d3XAEGoN44p22VUgT466EqYERYuEtWYLlh8u27Pih/eP780zmra
	 9CJnLZECTwF1IEcfvdYjVt7KBGLpcq4q5g9gLLFQ5F0xfhCAKSSmoaAHoql0SKO9ak
	 7sFxvfmkRsJFyEUFRg0imbVeTYtZn4kN2cdA4qeDHmfxVB1yMUTBK93LlJA7FceArq
	 gqSZDX2gyQTSNwmp+O3EZ4FWrNeG/ZfUVy4OPKGlVER7u1IxDP1q2laMHmpcIGulFp
	 eptDp1INfl8EQ==
Message-ID: <sashiko-outbox-290901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] PCI/portdrv: Refresh saved state after resuming
 port services
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: x86@kernel.org, linux-pci@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-1-d97ed5239f2a@kernel.org>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
 <20261228-amd-usb4-rp-no-msi-v3-1-d97ed5239f2a@kernel.org>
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
Date: Mon, 28 Dec 2026 22:03:44 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] PCI/portdrv: pci_save_state() races with pcie_pme_irq()
  clearing PMEIE
- [Medium] PCI/portdrv: pci_save_state() races with pciehp_ist()
  updating saved DEVCTL
- [Medium] PCI/portdrv: pci_save_state() races with aer_root_reset()
  clearing AER IRQ
- [Medium] PCI/portdrv: pci_save_state() captures cleared LTR_EN after
  D3cold resume
- [Medium] PCI/portdrv: pcie_port_device_runtime_resume() leaves
  state_saved set
- [Low] PCI/portdrv: Missing Fixes trailer for commit a2f1e22390ac
--

commit 8e656015b63828403812172f08feccc26c893565
Author: Mario Limonciello (AMD) <superm1@kernel.org>

> PCI/portdrv: Refresh saved state after resuming port services
>
> pcie_portdrv_probe() calls pci_save_state() once after registering port
> services so that error-recovery paths calling pci_restore_state() (such
> as pcie_portdrv_slot_reset() or host->reset_root_port()) restore the
> active D0 configuration.
>
> However, during runtime suspend and system suspend, port service drivers
> (pciehp, aer, dpc, and pcie_pme) disable their interrupts before the PCI
> core calls pci_save_state(). That overwrites the probe-time saved state
> with the suspended, interrupt-disabled register values, and portdrv never
> refreshes saved state after port services re-enable their interrupts on
> resume.
>
> Call pci_save_state() at the end of pcie_port_device_resume() and
> pcie_port_device_runtime_resume() when the port is back in D0 so that the
> saved state matches the active configuration. This is safe with respect to
> state_saved tracking because pci_pm_runtime_suspend() and pci_pm_freeze()
> unconditionally clear state_saved, and pci_pm_suspend()/pci_pm_poweroff()
> clear it whenever the device is not runtime-suspended.
>
> Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>

[Severity: Low]
This fixes a regression introduced by a2f1e22390ac ("PCI/ERR: Ensure error
recoverability at all times"), which removed the dev->state_saved check in
pci_restore_state() so suspend-time snapshots are re-applied after resume.
Should this include:

  Fixes: a2f1e22390ac ("PCI/ERR: Ensure error recoverability at all times")

> diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
> index f1beb440a3dce..97fc7e2402f4c 100644
> --- a/drivers/pci/pcie/portdrv.c
> +++ b/drivers/pci/pcie/portdrv.c
> @@ -416,7 +416,14 @@ static int pcie_port_device_resume_noirq(struct devi=
ce *dev)
>  static int pcie_port_device_resume(struct device *dev)
>  {
>  	size_t off =3D offsetof(struct pcie_port_service_driver, resume);
> -	return device_for_each_child(dev, &off, pcie_port_device_iter);
> +	struct pci_dev *pdev =3D to_pci_dev(dev);
> +	int ret;
> +
> +	ret =3D device_for_each_child(dev, &off, pcie_port_device_iter);
> +	if (!ret && pdev->current_state =3D=3D PCI_D0)
> +		pci_save_state(pdev);
> +
> +	return ret;
>  }

[Severity: Medium]
Can pci_save_state() here race with pcie_pme_irq() and snapshot
PCI_EXP_RTCTL with PCI_EXP_RTCTL_PMEIE cleared?

CPU0 (resume)                       CPU1 (PME IRQ / work)
pcie_port_device_resume()
  pcie_pme_resume()
    enables PCI_EXP_RTCTL_PMEIE
                                    <hardirq> pcie_pme_irq()
                                      pcie_pme_interrupt_enable(port, false)
                                      schedule_work(&data->work)
  pci_save_state(pdev)
    pci_save_pcie_state()
      reads PCI_EXP_RTCTL           <-- saves PMEIE=3D0
                                    pcie_pme_work_fn()
                                      pcie_pme_interrupt_enable(port, true)

pcie_pme_irq() clears PCI_EXP_RTCTL_PMEIE and defers re-enabling it to
pcie_pme_work_fn().  pci_save_state() reads PCI_EXP_RTCTL without
synchronizing with data->lock or data->work, so a PME arriving during resume
(or runtime resume in pcie_port_device_runtime_resume()) leaves PMEIE=3D0 in
saved_cap_space.

Since pcie_pme_driver has no slot_reset callback, a later error-recovery
pci_restore_state() would silently disable native PME interrupts on the
port.

[Severity: Medium]
Is there a data race on save_state->cap.data[0] between pci_save_state() and
pciehp_ist()?

CPU0 (system resume)                CPU1 (hotplug IRQ thread)
device_resume()
  device_lock(&pdev->dev)
  pcie_port_device_resume()
    pciehp_resume()
      pciehp_check_presence()
                                    pciehp_ist()
                                      ... -> pcie_set_mps()
                                        pcie_update_saved_devctl()
                                          RMW save_state->cap.data[0]
    pci_save_state(pdev)
      pci_save_pcie_state()
        writes save_state->cap.data[0]  <-- data race

pciehp_ist() does not acquire device_lock(&pdev->dev), and its
pci_config_pm_runtime_get(pdev) returns immediately during system resume
because pdev is already in PCI_D0.  A hotplug event during sleep can
therefore run pcie_update_saved_devctl() concurrently with
pci_save_pcie_state(), losing MPS updates to saved PCI_EXP_DEVCTL.

In the same window, pci_save_state() can also snapshot transient
PCI_EXP_SLTCTL values or partially updated bridge resource windows while
board_added() or remove_board() modifies them under ctrl->ctrl_lock and
pci_rescan_remove_lock.

[Severity: Medium]
What happens if an AER fatal error triggers aer_root_reset() while
pcie_port_device_resume() is running?

CPU0 (system resume)                CPU1 (AER recovery)
device_resume()
  device_lock(&root->dev)
  pcie_port_device_resume()
    aer_resume()
      enables AER root IRQs
                                    aer_isr() -> pcie_do_recovery()
                                      aer_root_reset()
                                        aer_disable_irq(root)
                                        pci_bus_error_reset(root)
                                          device_lock(&root->dev) (blocks)
    pci_save_state(root)
      pci_save_aer_state()
        reads PCI_ERR_ROOT_COMMAND  <-- saves 0

aer_root_reset() clears PCI_ERR_ROOT_COMMAND before pci_bus_error_reset()
blocks on device_lock(&root->dev) held by device_resume().  pci_save_state()
then snapshots PCI_ERR_ROOT_COMMAND as 0, so even after aer_root_reset()
re-enables AER interrupts in hardware, a subsequent pci_restore_state()
disables AER root error interrupts.

> @@ -436,7 +443,14 @@ static int pcie_port_device_runtime_suspend(struct d=
evice *dev)
>  static int pcie_port_device_runtime_resume(struct device *dev)
>  {
>  	size_t off =3D offsetof(struct pcie_port_service_driver, runtime_resume=
);
> -	return device_for_each_child(dev, &off, pcie_port_device_iter);
> +	struct pci_dev *pdev =3D to_pci_dev(dev);
> +	int ret;
> +
> +	ret =3D device_for_each_child(dev, &off, pcie_port_device_iter);
> +	if (!ret && pdev->current_state =3D=3D PCI_D0)
> +		pci_save_state(pdev);
> +
> +	return ret;
>  }
>  #endif /* PM */

[Severity: Medium]
After a D3cold runtime resume, does pci_save_state() overwrite saved
PCI_EXP_DEVCTL2 with PCI_EXP_DEVCTL2_LTR_EN cleared?

Downstream ports clear PCI_EXP_DEVCTL2_LTR_EN in hardware when the link goes
down.  In pci_pm_runtime_resume(), pci_pm_default_resume_early() restores
state before pci_pm_bridge_power_up_actions() trains the link, leaving
LTR_EN cleared when pcie_port_device_runtime_resume() calls
pci_save_state(pdev).  No child can run pci_bridge_reconfigure_ltr() until
the bridge exits RPM_RESUMING, and pci_bridge_reconfigure_ltr() only updates
hardware, not the bridge's saved state.

A subsequent reset or error-recovery pci_restore_state() on the port will
then restore LTR_EN=3D0, causing Unsupported Request AER errors when
downstream devices send LTR messages and blocking ASPM L1.2 / S0ix.  The
same occurs in pcie_port_device_resume() after D3cold system sleep if a
child skips resume via dev_pm_skip_resume().

[Severity: Medium]
Will setting pdev->state_saved in pcie_port_device_runtime_resume() cause
pci_pm_suspend_noirq_common() to skip pci_prepare_to_sleep()?

PCIe ports set DPM_FLAG_SMART_SUSPEND and DPM_FLAG_NO_DIRECT_COMPLETE.  When
a port is already runtime-suspended during pci_pm_suspend() (or
pci_pm_poweroff()), pci_dev->state_saved is not cleared and runtime PM stays
enabled until device_suspend_late() calls pm_runtime_disable().

If a non-freezable path such as pciehp_ist() -> pci_config_pm_runtime_get()
runtime-resumes the port in that window, pcie_port_device_runtime_resume()
sets pdev->state_saved =3D true while leaving the port active in PCI_D0.
pci_pm_suspend_noirq_common() then sees pci_dev->state_saved set, skips
pci_prepare_to_sleep(), and leaves the port and its parent bridge in PCI_D0
with skip_bus_pm set, blocking S0ix during suspend-to-idle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-amd-usb4-r=
p-no-msi-v3-0-d97ed5239f2a@kernel.org?part=3D1

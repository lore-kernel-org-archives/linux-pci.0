Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034821;
	b=Iuh+emjXCzFMR5zQCxZvfaP3caH6ItEwOacyHS6s4mw7DdkJ5oY1eDKXJu/ZRbtvHDRu
	 J58NGvlaH+eLsMEOMBrM3eEHkluyA52uq9kfAGDltX+Un6o4inG0RQ1pjzhCvixVToxON
	 vB1xv8xRpPPbFbuSPNRsftm/EvitbjELUX2CB1k9nQ62p/zB+hVMS9QRwuwHyh7KeBnm1
	 v/EaMsXzdZJIZV6YnOXrrayxjgacWzo0xVPiXaVtPiqfo6u4JivGfHkpw/GDqe92CrNWX
	 3IhbqLhcNKN+WV8aXqvwJoaYOWCVIOIB6hbCuryOA5smywk4qR2VhleBGp45akjjBOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BsyQPGsNjmM/lyDW0qGE03+7R9ohUn7nulQR/MnFu30=;
	b=N8OQO6XrDzVeqF/zavl5i7Q3+P1Z0FeTM8h3G3UaV8bUczPj4TK2MXBhhiAFZ+D/0lEl
	 VeoMzFEo29pWLTbD4qrwSpWxuvByEcP3DyqzxWmWlD68xIEaxCY02dtfFwP7aFLzPb/rL
	 cb5Y3TVn34X6VF6DLcoFUZATGqq51GTguJjGd9G7PduFifTls3SHKWwpwrnJxb5/sPN1J
	 m7BuW2ryAFUsGQs61HveQ6llYL/yHA55VnUEf9GoBWfvu+9Ony5r9LODyupeyN12mt1n0
	 FSjBO+JgmiZgIVKj1IDQHlvkqjNa0NsVWJvoxCTzkoQX68hVglexK0QdOf8ny/Xc3Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYyTT9lu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE10606A31F;
	Wed, 23 Dec 2026 14:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYyTT9lu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62C511F000DA;
	Wed, 23 Dec 2026 14:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034820;
	bh=BsyQPGsNjmM/lyDW0qGE03+7R9ohUn7nulQR/MnFu30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EYyTT9luEqB2ToXlB0d8xWlb5ih/KQz2VQ80K2vWx38tsi9JoJIBMqxL0cjLGHCWy
	 hIPZQXnDhWpI8mTyD5XkdnuSjUrxgSxB8ZkKk/G8Jk27es9wZ0xD254F7d7MV3B7Wb
	 YE5AglOf4s+RbsM6o0NJcV0HP/ujD8IJSZnO0LX28VIhQeh07iLvW3ED3E8aqw/7ts
	 LTdo2chE+cOUixIyLVlM1vcjdw44JOEzeaeAm95fmxwpZgwXq8LbGCv7q3rMQKqPNX
	 8sheZ05+g61GJnshiQmymL15m2t5DDg3zK+7q669qPgSBR7Kz/EOc9F0x9/UerBicp
	 hZf3f/Pwna7+Q==
Message-ID: <sashiko-outbox-286275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] PCI/PME: Allow quirks to disable PME interrupts
 while suspended
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <20261223-amd-usb4-rp-no-msi-v1-1-edf94f443358@kernel.org>
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
 <20261223-amd-usb4-rp-no-msi-v1-1-edf94f443358@kernel.org>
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
Date: Wed, 23 Dec 2026 14:06:59 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] PCI/PME: AB-BA deadlock in pcie_pme_runtime_suspend() via
  synchronize_irq()
- [Medium] PCI/PME: runtime resume clears noirq during suspend, breaking
  irq_wake
- [Medium] PCI/PME: pcie_pme_suspend() disables PMEIE even when Root
  Port stays in D0
- [Medium] PCI/PME: pcie_pme_runtime_suspend() races data->work with D3
  and drops PMEs
- [Medium] PCI/PME: pcie_pme_irq() lacks data->noirq check on shared
  IRQs in D3
- [Medium] PCI/PME: UAF of pcie_pme_service_data on sysfs unbind vs
  runtime PM
- [Low] PCI/PME: pcie_pme_runtime_suspend() persists PMEIE=3D0 in saved
  PCIe state
--

commit 5330a4d28a8960c6308f1822fd7cba9e531780e3
Author: Mario Limonciello (AMD) <superm1@kernel.org>

PCI/PME: Allow quirks to disable PME interrupts while suspended

This commit adds a per-device no_d3_pme_irq flag to struct pci_dev and
wires runtime_suspend and runtime_resume callbacks into pcie_pme_driver
so quirked Root Ports disable PMEIE and clear PCI_EXP_RTSTA_PME across
runtime and system suspend, then re-enable PMEIE on resume.

> diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
> index 4996cc4789f33..210824b387f57 100644
> --- a/drivers/pci/pcie/pme.c
> +++ b/drivers/pci/pcie/pme.c

[ ... ]

> @@ -396,6 +401,12 @@ static int pcie_pme_suspend(struct pcie_device *srv)
>  	bool wakeup;
>  	int ret;
> =20
> +	if (port->no_d3_pme_irq) {
> +		if (pcie_pme_disable_interrupt(port, data))
> +			synchronize_irq(srv->irq);
> +		return 0;
> +	}
> +

[Severity: Medium]
Will pcie_pme_suspend() break in-band PM_PME wakeup from suspend-to-idle
when the Root Port stays in D0?

pcie_pme_suspend() runs in dpm_suspend before pci_pm_suspend_noirq_common()
determines whether the Root Port actually leaves D0.  If a downstream
device stays in D0 and sets skip_bus_pm on the bridge, or if bridge_d3 is
cleared, the Root Port remains in D0 during s2idle, but PMEIE has already
been disabled and enable_irq_wake() was skipped.

A wakeup-enabled downstream device in D3hot under that port then loses
in-band PM_PME wakeup.

[ ... ]

> @@ -439,6 +450,36 @@ static int pcie_pme_resume(struct pcie_device *srv)
>  	return 0;
>  }
> =20
> +static int pcie_pme_runtime_suspend(struct pcie_device *srv)
> +{
> +	struct pcie_pme_service_data *data =3D get_service_data(srv);
> +	struct pci_dev *port =3D srv->port;
> +
> +	if (!port->no_d3_pme_irq)
> +		return 0;
> +
> +	if (pcie_pme_disable_interrupt(port, data))
> +		synchronize_irq(srv->irq);
> +
> +	return 0;
> +}

[Severity: High]
Can synchronize_irq() here cause an ABBA deadlock with pciehp_ist() during
runtime autosuspend?

PME and hotplug share the same MSI/MSI-X vector in
pcie_port_enable_irq_vec(), and PCIE_PORT_SERVICE_PME is registered before
PCIE_PORT_SERVICE_HP, so pcie_pme_runtime_suspend() runs before
pciehp_runtime_suspend() disables hotplug interrupts.  When a hotplug
interrupt wakes pciehp_ist() just as runtime autosuspend begins:

CPU0 (autosuspend worker)         CPU1 (pciehp_ist)
----                              ----
rpm_suspend(&port->dev)
  /* status =3D RPM_SUSPENDING */
                                  /* desc->threads_active > 0 */
  pcie_pme_runtime_suspend()
    synchronize_irq(srv->irq)
      wait_event(threads_active)
                                  pci_config_pm_runtime_get(port)
                                    pm_runtime_barrier(&port->dev)
                                      /* waits for RPM_SUSPENDING */

 *** DEADLOCK ***

The same deadlock applies to shared AER and DPC threaded handlers under
INTx fallback.  Since pcie_pme_probe() only registers a hardirq handler,
synchronize_hardirq() (or relying on data->lock and data->noirq) avoids
waiting on sibling services' IRQ threads.

[Severity: Medium]
What happens if data->work is queued or running when
pcie_pme_runtime_suspend() runs?

pcie_pme_runtime_suspend() returns 0 without draining data->work or
checking for a pending PME, and neither pcie_pme_irq() nor
pcie_pme_work_fn() holds a runtime PM reference on the Root Port.  If
pcie_pme_work_fn() has already dropped data->lock and is running
pcie_pme_handle_request():

CPU0 (autosuspend worker)         CPU1 (system_wq)
pcie_pme_runtime_suspend()        pcie_pme_work_fn()
                                    spin_unlock_irq(&data->lock)
  pcie_pme_disable_interrupt()
  synchronize_irq(srv->irq)
  return 0
pci_finish_runtime_suspend()      pcie_pme_handle_request()
  pci_set_low_power_state()         pci_check_pme_status()  <-- race

Both paths perform unlocked read-modify-writes on PCI_PM_CTRL, and
pci_check_pme_status() has no PCI_POSSIBLE_ERROR() guard against 0xffff
reads as the port enters D3.

Conversely, if pcie_pme_irq() queued data->work before pcie_pme_work_fn()
acquired data->lock, pcie_pme_disable_interrupt() clears PCI_EXP_RTSTA_PME
and sets data->noirq, causing pcie_pme_work_fn() to exit early and drop
the wakeup.

[Severity: Medium]
Does pcie_pme_irq() now touch config space on a runtime-suspended port
when a shared interrupt fires?

pcie_pme_runtime_suspend() sets data->noirq and lets the port enter D3
while sibling services sharing srv->irq (pciehp, bwctrl, or other INTx
devices) stay active, but pcie_pme_irq() never checks data->noirq before
reading PCI_EXP_RTSTA.

On a port in D3cold this performs an invalid config-space read.  In D3hot,
if a downstream PM_PME latches PCI_EXP_RTSTA_PME, every subsequent shared
interrupt writes PCI_EXP_RTCTL, schedules no-op data->work (which exits on
data->noirq without clearing PCI_EXP_RTSTA_PME), and returns IRQ_HANDLED,
defeating spurious-IRQ detection.  Checking data->noirq under data->lock
at the start of pcie_pme_irq() and returning IRQ_NONE avoids both.

[Severity: Low]
Does clearing PMEIE here leave a stale PMEIE=3D0 in dev->saved_cap_space?

pcie_pme_runtime_suspend() clears PCI_EXP_RTCTL_PMEIE before
pci_pm_runtime_suspend() calls pci_save_state(), overwriting the probe-time
saved PCI_EXP_RTCTL with PMEIE=3D0, and pcie_pme_runtime_resume() does not
refresh the saved state when re-enabling PMEIE.

Any reset or error-recovery path that calls pci_restore_state() without a
preceding pci_save_state() (such as pcie_portdrv_slot_reset() for an RCEC
or EEH-recovered port, or pcibios_reset_secondary_bus() via
host->reset_root_port()) then writes PMEIE=3D0 back to hardware while
data->noirq remains false, silently disabling PME interrupts.

> +
> +static int pcie_pme_runtime_resume(struct pcie_device *srv)
> +{
> +	struct pcie_pme_service_data *data =3D get_service_data(srv);
> +	struct pci_dev *port =3D srv->port;
> +
> +	guard(spinlock_irq)(&data->lock);
> +
> +	if (data->noirq) {
> +		pcie_clear_root_pme_status(port);
> +		pcie_pme_interrupt_enable(port, true);
> +		data->noirq =3D false;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can pcie_pme_runtime_resume() clear data->noirq during system suspend and
cause an unbalanced disable_irq_wake()?

pcie_portdrv_probe() sets DPM_FLAG_SMART_SUSPEND, so a runtime-suspended
Root Port stays RPM_SUSPENDED across pci_pm_suspend(), and runtime PM
remains enabled until device_suspend_late() (or throughout a suspend
abort).  If a consumer such as pci_config_pm_runtime_get() runtime-resumes
the port between pcie_pme_suspend() and pcie_pme_resume(),
pcie_pme_runtime_resume() clears data->noirq and re-enables PMEIE (even on
non-quirked ports, since it does not check port->no_d3_pme_irq).

pcie_pme_resume() then sees !data->noirq and calls disable_irq_wake()
without a matching enable_irq_wake(), triggering WARN(1) in
irq_set_irq_wake() or decrementing another shared driver's wake_depth.
For a no_d3_pme_irq port, pci_pm_suspend_noirq() also enters D3 with PMEIE
enabled.  Tracking irq_wake and runtime versus system suspend state
separately avoids both issues.

[ ... ]

> @@ -461,6 +502,8 @@ static struct pcie_port_service_driver pcie_pme_drive=
r =3D {
>  	.probe		=3D pcie_pme_probe,
>  	.suspend	=3D pcie_pme_suspend,
>  	.resume		=3D pcie_pme_resume,
> +	.runtime_suspend =3D pcie_pme_runtime_suspend,
> +	.runtime_resume	=3D pcie_pme_runtime_resume,
>  	.remove		=3D pcie_pme_remove,
>  };

[Severity: Medium]
Is there a use-after-free of data if pcie_pme_driver is unbound via sysfs
while parent runtime PM runs?

pcie_pme_driver does not set suppress_bind_attrs, and child pcie_device
uses pm_runtime_no_callbacks() without enabling runtime PM, so
__device_release_driver() does not pin the parent Root Port against
runtime PM.  Because pcie_port_device_iter() reads dev->driver without
holding device_lock(&srv->device):

CPU0 (sysfs unbind)               CPU1 (parent runtime PM)
__device_release_driver()
  pcie_pme_remove()
    kfree(data)
                                  pcie_port_device_iter()
                                    /* dev->driver still set */
                                    pcie_pme_runtime_resume()
                                      guard(spinlock_irq)(&data->lock)
                                        <-- use-after-free
  device_unbind_cleanup()
    dev->driver =3D NULL

Since pcie_pme_runtime_resume() dereferences data unconditionally, this
affects all PCIe Root Ports, not only those with no_d3_pme_irq set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-amd-usb4-r=
p-no-msi-v1-0-edf94f443358@kernel.org?part=3D1

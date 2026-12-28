Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495830;
	b=ui9T36CK6PGksvdpRmgSXq7kLNpO4ob2V9MBZ6//jbSRlOdPEb50HicAkfuGQCn6bfDK
	 VbqN0/GcGHOQ0I+H8ImtaAG491SENcVvy/bnkpEVteE4jfhIXh+I2l2plQQjOtuudkg0j
	 UOKQpQhs8UuYkPmN0Ry7DtMqj7whzBsnH92QG5ajx4SoaK0h7TkUa9I6bp+AMYsTcDlrf
	 NTShyJzQYdcQsfcgrZL/XKaXJMoom4woNON7YTRHDtQ0GANDOmNhSmAjkhDcpE3kmMl1E
	 jUH9L0pyfYVv0vWWLgGCvvPr2037XEkRH+4/pPWdVVmJ66Wdx0ZUetCgsSi6K7LuATA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6PoRHHb5m0F5T4C/0FhcxCIuMna6YiVFrhaTk55Dd2U=;
	b=WC+I6NSR4V/ttlO91wuMyGDI+6wj3sd2a8Xm6UFd9XE33IL5xueMh2t/Om/kATHZXUmY
	 94ni/B7TQQVoG0pGDk+/xxFuQfveNOk8PoGywRI9fI+hkJCv7mCHA1/Q7puYHGdycMWhS
	 XOIaXVvezppF3/D9/JgAkIIfTTXiKRrRWtVjYY/IwyGOsynFgPbu722Qp5iA+Yo3v81JA
	 Dv5fv/FdNJ56cOKDjuU2VTkw4oIPQ3rjcy5nh/Bx7n2MnYnOuy2XTiRMhcQZqCc/6/00+
	 8p9n/NhKgWiNmoM+m4Cs5aP8cEz6o0r4XIeJfBp8jsK0rzRympKPkpcRySsR4SLiM5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWPNfjB3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F7F606A31F;
	Mon, 28 Dec 2026 22:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWPNfjB3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D9561F000DD;
	Mon, 28 Dec 2026 22:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798495829;
	bh=6PoRHHb5m0F5T4C/0FhcxCIuMna6YiVFrhaTk55Dd2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fWPNfjB3jqt4ayaKnyNWR551ZfELTN3Xs1JgxRX1HUpzlbHBQEQR0dIEK4Jv9qdnO
	 AAVuyQ30hJx7yKHkuLVKx04K6JfxZS/JwQD8c+xdrbwK2VWWQIgsSyK2IGbyGRBnWz
	 jTABJbOsthHscr5iiKaWd41+JUZOw9Wh3++XMgzkMZTeBJJ7fTE2h+tFRKGG74FWc0
	 BR9CI+4mLebt3lPGejlKxQI9PBc2wUt2EQmWkrt/GF2zlgv4MmrM9yzjVoIJ7MUDll
	 UigT38NATEKSgPPClYEcttlcnFDaUm5+No2HufKiZHuYyRlWpxQL79paukp3w6aYiM
	 cnhLisqJ8C/mg==
Message-ID: <sashiko-outbox-290903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] PCI/PME: Allow quirks to disable PME interrupts
 while suspended
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: x86@kernel.org, linux-pci@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-2-d97ed5239f2a@kernel.org>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
 <20261228-amd-usb4-rp-no-msi-v3-2-d97ed5239f2a@kernel.org>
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
Date: Mon, 28 Dec 2026 22:10:29 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] PCI/PME: deferred PMEIE re-enable causes pci_save_state() to
  save PMEIE=3D0
- [Medium] PCI/PME: pcie_pme_d3_abort() schedules unfreezable work in
  suspend_noirq
- [Medium] PCI/PME: pcie_pme_suspend() skips suspend work when PMEIE
  remained enabled
- [Medium] PCI/PME: pcie_pme_reenable_interrupt() drops PMEs with port
  Requester ID
- [Medium] PCI/PME: unlocked pci_save_state()/pci_restore_pcie_state()
  race with PME IRQ
- [Medium] PCI/PME: redundant pcie_clear_root_pme_status() drops PMEs on
  runtime suspend
- [Medium] PCI/PME: pcie_pme_runtime_resume() re-enables PMEIE without
  checking PCI_D0
- [Medium] PCI/PME: pcie_pme_suspend_noirq() drops pending wakeup PMEs
  and cancels work
- [Medium] PCI/PME: mid-suspend runtime resume breaks state_saved and
  irq_wake handling
- [Low] PCI/PME: undisclosed sysfs bind/unbind removal via
  suppress_bind_attrs
- [Low] PCI/portdrv: missing pm_sleep_ptr() and pm_ptr() in
  pcie_portdrv_pm_ops
--

commit 7c6631b41109ab4878c5cd337bc368cdae8f31f2
Author: Mario Limonciello (AMD) <superm1@kernel.org>

PCI/PME: Allow quirks to disable PME interrupts while suspended

This commit adds a per-device no_d3_pme_irq flag to struct pci_dev along
with noirq and runtime PM callbacks in pcie_pme_driver so quirked Root
Ports disable PMEIE and clear PCI_EXP_RTSTA_PME across D3 transitions and
re-enable them on resume or D3 abort.

> diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
> index 2748ca22e9cf2..ea824e705d086 100644
> --- a/drivers/pci/pci-driver.c
> +++ b/drivers/pci/pci-driver.c
> @@ -842,8 +842,12 @@ static bool pci_pm_suspend_noirq_common(struct pci_d=
ev *pci_dev)
>  		 * it needs to stay in D0, so check skip_bus_pm to avoid
>  		 * putting it into a low-power state in that case.
>  		 */
> -		if (!pci_dev->skip_bus_pm && pci_power_manageable(pci_dev))
> +		if (!pci_dev->skip_bus_pm && pci_power_manageable(pci_dev)) {
>  			pci_prepare_to_sleep(pci_dev);
> +			if (pci_dev->no_d3_pme_irq &&
> +			    pci_dev->current_state =3D=3D PCI_D0)
> +				pcie_pme_d3_abort(pci_dev);
> +		}
>  	}

[Severity: Medium]
Can pcie_pme_d3_abort() schedule unfreezable work here during
dpm_suspend_noirq?

If pci_prepare_to_sleep() leaves the port in PCI_D0 while a downstream
PME is latched in PCI_EXP_RTSTA, pcie_pme_reenable_interrupt() queues
data->work on system_percpu_wq after pcie_pme_suspend_noirq() already
ran cancel_work_sync().  Because downstream children have already
completed suspend_noirq and runtime PM is disabled, pcie_pme_work_fn()
can access config space of suspended children and race with
pci_save_state(port) as the system enters sleep.

[ ... ]

> diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
> index 56c22e416788d..b21d42ee49e12 100644
> --- a/drivers/pci/pcie/pme.c
> +++ b/drivers/pci/pcie/pme.c

[ ... ]

> +static void pcie_pme_reenable_interrupt(struct pci_dev *port,
> +					struct pcie_pme_service_data *data)
> +{
> +	u32 rtsta;
> +
> +	lockdep_assert_held(&data->lock);
> +
> +	pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
> +	if (!PCI_POSSIBLE_ERROR(rtsta) && (rtsta & PCI_EXP_RTSTA_PME)) {
> +		u16 req_id =3D FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta);
> +
> +		if (req_id !=3D pci_dev_id(port) ||
> +		    (rtsta & PCI_EXP_RTSTA_PENDING)) {
> +			if (req_id =3D=3D pci_dev_id(port))
> +				pcie_clear_root_pme_status(port);

[Severity: Medium]
As reported by Priyank Rathod on v1 [1], does this still drop PMEs whose
Requester ID matches pci_dev_id(port)?

As pcie_pme_handle_request() notes, a Root Port can report a downstream
non-PCIe device's PME using its own Requester ID (PCIe Base Spec Rev. 2.0,
Section 6.1.9), and pcie_pme_d3_abort() can also see a genuine Root Port
self-PME without a prior pci_pme_restore().  Clearing PCI_EXP_RTSTA_PME
here when PCI_EXP_RTSTA_PENDING is set, or falling through to clear it
without scheduling data->work when PENDING is clear, discards those
wakeup events.

> +			data->noirq =3D false;
> +			data->d3_noirq =3D false;
> +			schedule_work(&data->work);
> +			return;
> +		}
> +	}

[Severity: Medium]
When this takes the deferred-work path, won't the caller's immediate
pci_save_state() snapshot PCI_EXP_RTCTL with PMEIE=3D0?

All three callers (pcie_pme_d3_abort(), pcie_port_device_resume(), and
pcie_port_device_runtime_resume()) call pci_save_state() right after
pcie_pme_reenable_interrupt() returns, before pcie_pme_work_fn() runs to
re-enable PMEIE.  On the next pci_restore_state() (such as runtime resume
after a D3 abort, or during error recovery), hardware PMEIE is overwritten
back to 0 while data->noirq and data->d3_noirq are already false,
permanently silencing native PME interrupts.

[ ... ]

> +void pcie_pme_d3_abort(struct pci_dev *port)
> +{
> +	struct device *dev;
> +	struct pcie_pme_service_data *data;
> +	bool reenabled =3D false;
> +
> +	dev =3D pcie_port_find_device(port, PCIE_PORT_SERVICE_PME);
> +	if (!dev)
> +		return;
> +
> +	data =3D get_service_data(to_pcie_device(dev));
> +
> +	scoped_guard(spinlock_irq, &data->lock) {
> +		if (data->d3_noirq) {
> +			pcie_pme_reenable_interrupt(port, data);
> +			reenabled =3D true;
> +		}
> +	}
> +
> +	if (reenabled)
> +		pci_save_state(port);
> +}

[Severity: Medium]
Can pci_save_state(port) here race with pcie_pme_irq(), and can a later
pci_restore_pcie_state() clobber live PCI_EXP_RTCTL updates?

  CPU0                              CPU1
  pcie_pme_d3_abort()
    pcie_pme_reenable_interrupt()
      PMEIE =3D 1, d3_noirq =3D false
    spin_unlock_irq(&data->lock)
                                    pcie_pme_irq()
                                      PMEIE =3D 0
                                      schedule_work(&data->work)
    pci_save_state(port)            <-- snapshots PMEIE=3D0
  ...
  pci_pm_runtime_resume()
    pci_restore_pcie_state()        <-- writes PMEIE=3D0 unlocked

Because pci_pm_runtime_suspend() still returns 0 after pcie_pme_d3_abort(),
the port is marked RPM_SUSPENDED while live PME interrupts are active.
On the next runtime resume, pci_restore_pcie_state() writes PCI_EXP_RTCTL
without data->lock or dev->pcie_cap_lock, either permanently clearing
PMEIE (since data->d3_noirq is already false) or racing with concurrent
pcie_pme_irq()/pcie_pme_work_fn() RMW updates.

[ ... ]

> @@ -418,6 +487,9 @@ static int pcie_pme_suspend(struct pcie_device *srv)
>  	bool wakeup;
>  	int ret;
> =20
> +	if (port->no_d3_pme_irq && dev_pm_skip_suspend(&port->dev))
> +		return 0;

[Severity: Medium]
Should this check data->d3_noirq before returning early?

A no_d3_pme_irq port can be runtime-suspended with PMEIE still enabled
and data->d3_noirq false, for example if runtime suspend targeted a state
shallower than PCI_D3hot or stayed in PCI_D0 via pcie_pme_d3_abort().
If system suspend then sees pci_dev_need_resume() return false,
dev_pm_skip_suspend() stays true and pcie_pme_suspend() skips both
enable_irq_wake() (breaking native PME wakeup) and
pcie_pme_disable_interrupt() (leaving PMEIE enabled when wakeup is off).

[ ... ]

> +static int pcie_pme_suspend_noirq(struct pcie_device *srv)
> +{
> +	struct pcie_pme_service_data *data =3D get_service_data(srv);
> +	struct pci_dev *port =3D srv->port;
> +
> +	if (!port->no_d3_pme_irq || port->skip_bus_pm ||
> +	    !pci_power_manageable(port))
> +		return 0;
> +
> +	if (pci_target_state(port, device_may_wakeup(&port->dev)) < PCI_D3hot)
> +		return 0;

[Severity: Medium]
What happens if a smart-suspended Root Port runtime-resumes between
device_suspend() and device_suspend_late()?

Because runtime PM stays enabled until device_suspend_late() calls
pm_runtime_disable(), an unfreezable handler such as aer_recover_work_func()
or pciehp_ist() can runtime-resume the port after pcie_pme_suspend()
returned early without calling enable_irq_wake().  That runtime resume
runs pcie_port_device_runtime_resume() -> pci_save_state(), leaving
port->state_saved true while the port is in PCI_D0.

pcie_pme_suspend_noirq() then disables PMEIE without checking
port->state_saved, and pci_pm_suspend_noirq_common() skips both
pci_prepare_to_sleep() and pcie_pme_d3_abort() because state_saved is
already true, leaving the port in PCI_D0 across system sleep with PMEIE
disabled and srv->irq unarmed for wakeup.

> +	if (pcie_pme_disable_interrupt(port, data, true)) {
> +		synchronize_hardirq(srv->irq);
> +		cancel_work_sync(&data->work);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can this silently drop a pending system wakeup PME that arrived between
pcie_pme_suspend() and suspend_device_irqs()?

When wakeup is enabled, pcie_pme_suspend() leaves PMEIE enabled.  If a
downstream device sends PM_PME before suspend_device_irqs() sets
IRQD_WAKEUP_ARMED, pcie_pme_irq() disables PMEIE and defers
pci_wakeup_event() to data->work.  Unconditionally clearing
PCI_EXP_RTSTA_PME and canceling data->work here discards that wakeup
event instead of aborting suspend.

[ ... ]

> +		pcie_pme_interrupt_enable(port, false);
> +		pcie_capability_read_dword(port, PCI_EXP_RTSTA, &rtsta);
> +		if (!PCI_POSSIBLE_ERROR(rtsta) && (rtsta & PCI_EXP_RTSTA_PME)) {
> +			pcie_pme_interrupt_enable(port, true);
> +			pm_runtime_mark_last_busy(&port->dev);
> +			return -EBUSY;
> +		}
> +
> +		pcie_clear_root_pme_status(port);

[Severity: Medium]
Can this pcie_clear_root_pme_status() silently discard a PME that arrives
just after reading PCI_EXP_RTSTA?

PCI_EXP_RTSTA_PME was already observed as 0 above (and
PCI_EXP_RTSTA_PENDING was not checked).  Writing RW1C PCI_EXP_RTSTA_PME
again while PMEIE is disabled clears any PME that latches in the window
between the read and the write instead of aborting runtime suspend or
leaving it latched for resume.

[ ... ]

> +static int pcie_pme_runtime_resume(struct pcie_device *srv)
> +{
> +	struct pcie_pme_service_data *data =3D get_service_data(srv);
> +	struct pci_dev *port =3D srv->port;
> +
> +	if (!port->no_d3_pme_irq)
> +		return 0;
> +
> +	guard(spinlock_irq)(&data->lock);
> +
> +	if (data->d3_noirq)
> +		pcie_pme_reenable_interrupt(port, data);
> +
> +	return 0;
> +}

[Severity: Medium]
Should pcie_pme_runtime_resume() check port->current_state =3D=3D PCI_D0
before calling pcie_pme_reenable_interrupt(), like pcie_pme_resume() does?

pci_pm_power_up_and_verify_state() returns void, so if power-up fails and
the port remains in PCI_D3hot or PCI_D3cold, this still runs and writes
PMEIE=3D1 in D3hot or clears data->noirq in D3cold.

[ ... ]

> @@ -481,9 +635,17 @@ static struct pcie_port_service_driver pcie_pme_driv=
er =3D {
>  	.service	=3D PCIE_PORT_SERVICE_PME,
> =20
>  	.probe		=3D pcie_pme_probe,
> +#ifdef CONFIG_PM_SLEEP
>  	.suspend	=3D pcie_pme_suspend,
> +	.suspend_noirq	=3D pcie_pme_suspend_noirq,
>  	.resume		=3D pcie_pme_resume,
> +#endif
> +	.runtime_suspend =3D pcie_pme_runtime_suspend,
> +	.runtime_resume	=3D pcie_pme_runtime_resume,
>  	.remove		=3D pcie_pme_remove,
> +	.driver		=3D {
> +		.suppress_bind_attrs =3D true,
> +	},
>  };

[Severity: Low]
Setting suppress_bind_attrs =3D true removes the userspace
/sys/bus/pci_express/drivers/pcie_pme/{bind,unbind} sysfs attributes
without mention in the commit message.  Should this sysfs change be
explained in the commit description?

> diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
> index 97fc7e2402f4c..527e72e4e963f 100644
> --- a/drivers/pci/pcie/portdrv.c
> +++ b/drivers/pci/pcie/portdrv.c

[ ... ]

> @@ -664,11 +671,13 @@ static int pcie_port_runtime_idle(struct device *de=
v)
> =20
>  static const struct dev_pm_ops pcie_portdrv_pm_ops =3D {
>  	.suspend	=3D pcie_port_device_suspend,
> +	.suspend_noirq	=3D pcie_port_device_suspend_noirq,
>  	.resume_noirq	=3D pcie_port_device_resume_noirq,
>  	.resume		=3D pcie_port_device_resume,
>  	.freeze		=3D pcie_port_device_suspend,
>  	.thaw		=3D pcie_port_device_resume,
>  	.poweroff	=3D pcie_port_device_suspend,
> +	.poweroff_noirq	=3D pcie_port_device_suspend_noirq,
>  	.restore_noirq	=3D pcie_port_device_resume_noirq,
>  	.restore	=3D pcie_port_device_resume,
>  	.runtime_suspend =3D pcie_port_runtime_suspend,

[Severity: Low]
Should the system sleep callbacks in pcie_portdrv_pm_ops (including the
new suspend_noirq and poweroff_noirq entries) be wrapped with
pm_sleep_ptr(), and pcie_portdriver.driver.pm assigned with
pm_ptr(&pcie_portdrv_pm_ops), so sleep callbacks can be dropped when
CONFIG_PM_SLEEP is disabled?

[1] https://lore.kernel.org/r/20261228183443.3159005-1-rathodpriyank@google=
.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-amd-usb4-r=
p-no-msi-v3-0-d97ed5239f2a@kernel.org?part=3D2

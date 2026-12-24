Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080979;
	b=HRvvHEIG6ohDGln/YkoqSI5y/YFDgqE8rkQlgb8QZi9UqycEwnvXMMjRkGBsnzjR4FcB
	 uy9IbS85qHFslA+9s4sI0lxIZXoBGup1dKR5ctx7SR1BUyQISzl7dnLaKU9I4U+WceL5V
	 hc7SfFteR4sRflpSxQ/FrEfGgHk2Q9osXTEqG4kjC84fQFoTwjjkdNlRs6URLhXDTL78O
	 vIz/c8cEtAet8O9KU9JySolO7+JqoRdVeDhuvuN/Q1E2sTcK9LvBqcLjm8k3tRwhaiECW
	 2rlL86x12ba9T9cD1mtRbNxOJVQkPvxcN5u/G3KI2Z5/nrpz/yzGudjsJuP1wIAjkRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bLOHA1azCkhJpgLYzaard+9tUGBmb57vMNWCaamTvMw=;
	b=maKxLq+OCFtj2EuZGSKqDfsOo3MczQXzQQw0lCR349oMx4oi7SNUEr6JBRdRo0B0Q2ng
	 UbU6WhlcNZFXD9Mm5RmiQVVb8baP3OqGlrkrw7CAgEo41mgTlmKHaEhpuImObCnkZhyDT
	 uf+zRRKxjX6Ue8JHSSnU221LTDsTyr+ENaNj03rYJkGwN/NT2FBTUJEr4dedgnbEUxm8H
	 /SdvRalmxWQY3DoskuhBSUJthMy0DCwKFHPhP3BeHRFjl/UXUOz2rCMIXYYnNj7i3RWgA
	 aFrndlqFhDEB4UHtaVEidsqHF+iejkfXZ/qIaojU3h4B2I713ZRBZ8g+/3wGo7yuCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf4C+S7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09416606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 02:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf4C+S7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C291D1F000D9;
	Thu, 24 Dec 2026 02:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080978;
	bh=bLOHA1azCkhJpgLYzaard+9tUGBmb57vMNWCaamTvMw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Pf4C+S7THRI32i3RyL9v7JmowiAtjRmChu23QjNvyOuVpVpqola46SHBUSrjzQuos
	 I6FMkEfplAzsDX8OzTOS0o7mtUWCMhTDyUDF/FlVnkPDfNV+DMIkvheQyG7Gg0Wz0W
	 6XBi4jyYTAgFIx4hcVMiW/EwKYqZxosnf+r+wwvc4HUg7pYKxWWJ34b1Gbhf7r+Th3
	 2I8IK2jL/sGmtUP5BQc4DIqVoDYCh+kvCG03YDbRWxTX+67K35X178u1uS6521RYGc
	 j4Z3wxFE5aw3MPhbq8WbdGXRSYIyO+F9oYgnHwAM+1Fke3fDKFHfk3peH0NZFKkc+8
	 wgluLJH2mO8xA==
Message-ID: <sashiko-outbox-286784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: pciehp: Avoid false device replacement on empty
 slots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kun An" <ankun@uniontech.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261224024222.1638187-1-ankun@uniontech.com>
References: <20261224024222.1638187-1-ankun@uniontech.com>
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
Date: Thu, 24 Dec 2026 02:56:18 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] PCI: pciehp: pciehp_device_replaced() misses cards inserted
  during sleep
- [Medium] PCI: pciehp: device_enumerated ignores non-Function-0 devices
  on resume
- [Medium] PCI: pciehp: ctrl->device_enumerated drifts on sysfs remove
  and disable
- [Medium] PCI: pciehp: commit message misstates pci_get_slot() and
  masks root cause
- [Medium] PCI: pciehp: data race and TOCTOU on device_enumerated during
  resume
--

commit d331190bf22971f9fd3a4d88b9653fb16c6c135b
Author: Kun An <ankun@uniontech.com>

PCI: pciehp: Avoid false device replacement on empty slots

This commit adds a device_enumerated flag to struct controller so
pciehp_device_replaced() only reports a replacement on a NULL
pci_get_slot() result when Function 0 was previously enumerated.

> commit 9d573d19547b ("PCI: pciehp: Detect device replacement during system
> sleep") assumes that ON_STATE guarantees an enumerated Function 0 and
> treats pci_get_slot() returning NULL as proof that the device was replaced
> during sleep.  Because ON_STATE can be entered without an enumerated
> device, the check is ambiguous: pci_get_slot() can return NULL for a slot
> that never had an enumerated pci_dev, yet pciehp_device_replaced() returns
> true and pciehp_resume_noirq() synthesizes a PDC.  The patch therefore
> cannot distinguish a slot which never enumerated a device from one whose
> device was removed or replaced during sleep, and misclassifies the former
> as a replacement.

[Severity: Medium]
Is this description of pci_get_slot() accurate?

pci_get_slot() only walks the in-memory bus->devices list without probing
hardware.  When an enumerated device is physically removed or replaced
during sleep, its struct pci_dev is still on subordinate->devices during
pciehp_resume_noirq(), so pci_get_slot() returns non-NULL and detection
happens in the config-space and DSN checks rather than the !pdev branch.

Working around pciehp_device_replaced() instead of fixing
__pciehp_enable_slot()'s "Already enabled" path also leaves empty powered
slots in ON_STATE, so inserting a card at runtime still hits ON_STATE in
pciehp_handle_presence_or_link_change(), falsely logs "Link Down", and
runs pciehp_disable_slot() on a non-existent device.

> diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pcieh=
p_hpc.c
> index 4c62140a3cb44..00c0298723e79 100644
> --- a/drivers/pci/hotplug/pciehp_hpc.c
> +++ b/drivers/pci/hotplug/pciehp_hpc.c
> @@ -574,7 +574,7 @@ bool pciehp_device_replaced(struct controller *ctrl)
> =20
>  	pdev =3D pci_get_slot(ctrl->pcie->port->subordinate, PCI_DEVFN(0, 0));
>  	if (!pdev)
> -		return true;
> +		return ctrl->device_enumerated;
> =20
>  	if (pci_read_config_dword(pdev, PCI_VENDOR_ID, &reg) ||
>  	    reg !=3D (pdev->vendor | (pdev->device << 16)) ||

[Severity: High]
Can returning ctrl->device_enumerated here drop a hot-add event when a card
is inserted during sleep into an empty powered slot?

When an empty slot entered ON_STATE via __pciehp_enable_slot()'s "Already
enabled" path with device_enumerated =3D=3D 0 and a card is inserted during=
 S3
or S4 sleep, pciehp_resume_noirq() clears the hardware PDC and DLLSC bits
and calls pciehp_device_replaced().  Returning false skips synthesizing PDC,
and pciehp_check_presence() in pciehp_resume() does nothing because the
slot is already in ON_STATE with occupied > 0, leaving the new device
permanently unenumerated.

The same regression affects pciehp_ignore_link_change(), which drops a
hot-add occurring during an ignored DPC or Secondary Bus Reset window on
an unenumerated ON_STATE slot.

[ ... ]

> @@ -1086,8 +1086,10 @@ struct controller *pcie_init(struct pcie_device *d=
ev)
>  	}
> =20
>  	pdev =3D pci_get_slot(subordinate, PCI_DEVFN(0, 0));
> -	if (pdev)
> +	if (pdev) {
>  		ctrl->dsn =3D pci_get_dsn(pdev);
> +		ctrl->device_enumerated =3D 1;
> +	}
>  	pci_dev_put(pdev);
> =20
>  	return ctrl;

[Severity: Medium]
Does checking only PCI_DEVFN(0, 0) miss slots that have non-Function-0
devices without Function 0?

pcie_init() enters ON_STATE whenever subordinate->devices is non-empty,
and pciehp_configure_device() can succeed with non-zero functions alone
when hypervisor_isolated_pci_functions() is true (or Function 0 of a
multifunction card was removed via sysfs before probe).  Both paths leave
ctrl->device_enumerated at 0, so pciehp_device_replaced() returns false on
resume instead of marking the remaining functions disconnected and
synthesizing PDC, leaving drivers on Functions 1..7 bound to a swapped
device.

> diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pcieh=
p_pci.c
> index 65e50bee1a8c0..76bbc460c105a 100644
> --- a/drivers/pci/hotplug/pciehp_pci.c
> +++ b/drivers/pci/hotplug/pciehp_pci.c

[ ... ]

> @@ -137,5 +140,6 @@ void pciehp_unconfigure_device(struct controller *ctr=
l, bool presence)
>  		pci_dev_put(dev);
>  	}
> =20
> +	ctrl->device_enumerated =3D 0;
>  	pci_unlock_rescan_remove();
>  }

[Severity: Medium]
Can ctrl->device_enumerated stay stuck at 1 if Function 0 is removed
without going through pciehp_unconfigure_device()?

Removing Function 0 via /sys/bus/pci/devices/<dev>/remove calls
pci_stop_and_remove_bus_device_locked() directly, and
__pciehp_disable_slot() skips remove_board() when slot power already reads
off, while pciehp_disable_slot() still transitions to OFF_STATE.  In both
cases ctrl->device_enumerated remains 1 on an empty subordinate bus,
re-triggering false device replacement and spurious PDC on later resume.

[Severity: Medium]
Can pciehp_resume_noirq() race with pciehp_unconfigure_device() on the
ctrl->device_enumerated bitfield?

CPU0                              CPU1
pciehp_resume_noirq()             button_work (non-freezable)
  state =3D=3D BLINKINGOFF_STATE        pciehp_request(ctrl, DISABLE_SLOT)
                                      irq_wake_thread()
                                  pciehp_ist()
                                    pciehp_unconfigure_device()
                                      pci_stop_and_remove_bus_device(dev)
  pciehp_device_replaced()
    pci_get_slot() -> NULL
    ctrl->device_enumerated =3D=3D 1  <-- data race / false replacement
  pciehp_request(ctrl, PDC)
                                      ctrl->device_enumerated =3D 0

suspend_enter() re-enables IRQs and secondary CPUs before
dpm_resume_noirq(), and irq_wake_thread() wakes pciehp_ist() without
checking IRQS_SUSPENDED (pciehp_poll() in poll mode is also
non-freezable).  Because pciehp_resume_noirq() calls
pciehp_device_replaced() without state_lock, reset_lock, or
pci_rescan_remove_lock, plain bitfield reads of ctrl->device_enumerated
race with plain writes in pciehp_configure_device() and
pciehp_unconfigure_device().

Clearing ctrl->device_enumerated only after
pci_stop_and_remove_bus_device() unlinks Function 0 also opens a TOCTOU
window where pciehp_device_replaced() sees pci_get_slot() =3D=3D NULL while
device_enumerated is still 1, synthesizing a spurious PDC that can
re-enable a slot being safely disabled via the Attention Button.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224024222.1638=
187-1-ankun@uniontech.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906253;
	b=nMacIu0AFU5yamgtq8MjAp5xkGxuvt5Ci1EtghVgSd0G/X6seiA0GjOwMaL1PtwucQGK
	 SqU0YKDsBecG/XyF+pCO1WCKKCaf4FueH7+MHFrd7sIC5UF+wfpVRv3Ob7SpjKUL9hmpx
	 vfIoPwKysQ2sFm2Ar0nORtm3mYuSn0Vef2AuahWtAoquxOXkDkvEEH57MJq33w4OfsZlV
	 v7xJv9RM5A2zUbqAM1se01FfdlMWwrkOXRQIxlN31mJjrSStgkHHBStFETECcx7o6oBl4
	 HwEW/qzHJ/Rgdao1zCMdANb8ZA4Yqq3jauajHYb7C/KSq3WKjsh3ikqAF6svTvS2ovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ehuCHlpxqFihDblwgPMQBFvAC17bHC9aB4Boo6Qv954=;
	b=DDVUFUNQ4gGEnQQAswTsDiqqUDcf4FUXc1c99yXVnHqcstmGj9CIkT7KjSzZ8CgUZzfW
	 WCKYuq8UPY9E+AwvLut8mQG4724/agCLMQtq2cYzOGOlA3vrqKZtOfL+e8BHAVLVxIjW5
	 d1MrthBNb2OgMadW6tMFVakSXwlyshV9sX7rICY6QMI+P+1sPRRDEneTvKZbbObo8VkwL
	 yO+8fjbUViSdx5vIavlSko0ZmSmCq9pywBQrxWwDgbrFGfivJvbknnAb0srea3k7lEBeK
	 4V39fiBX2BxNsXnofIZDk0ctrPOJgX9VYjy6uyqPcFkgIX7WfYUBvbMQqdVx4k6cJ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyR7amQz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F026606A31F
	for <linux-pci@vger.kernel.org>; Sat,  2 Jan 2027 16:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyR7amQz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1383C1F000CA;
	Sat,  2 Jan 2027 16:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798906253;
	bh=ehuCHlpxqFihDblwgPMQBFvAC17bHC9aB4Boo6Qv954=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JyR7amQz8vnl1357EHs+0heF00OdPqJ0JF8Cjz8W0KmiiTOVqr+X4Ip+IHzgVhDZr
	 FHU8i0xscHMoNdJ3wEZEgvq/p8v5LbETA5X10t9hs+UK7ptXXUGSKH/e10mX5QVEBX
	 uS0OI+PrAAuSJd3rWSf3D+MuKcjpcLuAv6cewrg8NQNwyrx5LkCh5BwCH5kuYH7R1z
	 8QcPfAzp6gHji0WsBANq5p0fQ65U3m+R9lq4grpbsASzPdgPsQaOWHhF8DOzTJtM2H
	 ZpH+Ih4+iA+lHqgeYexlPmIZQH/4jGbbpu5mrFWP3N6YvA/NHZSjpQbiOTmII++LBW
	 gdy/D9qyuSO8w==
Message-ID: <sashiko-outbox-295617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: pciehp: Don't add devices while the port is
 being suspended
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hugo Sales" <hugo@hsal.es>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20270102-pciehp-no-hotadd-in-suspend-v2-1-33be6b7d35c5@hsal.es>
References: <20270102-pciehp-no-hotadd-in-suspend-v2-1-33be6b7d35c5@hsal.es>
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
Date: Sat, 02 Jan 2027 16:10:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] PCI: pciehp: pciehp_complete() unconditionally triggers PDC
  on OFF_STATE slots
- [Medium] PCI: pciehp: pciehp_complete() PDC races with in-flight
  pciehp_ist() on resume
- [Medium] PCI: pciehp: 20s wait in pciehp_prepare() risks dpm_watchdog
  panic and stalls
- [Low] PCI: pciehp: data race between READ_ONCE(ctrl->state) and plain
  state writes
--

commit b7d7b26835225370b0d3e19994ff4e90a4da5927
Author: Hugo Sales <hugo@hsal.es>

PCI: pciehp: Don't add devices while the port is being suspended

This commit adds ->prepare() and ->complete() callbacks for PCIe port
services so pciehp ignores newly inserted cards during system suspend,
waits up to 20 seconds for an in-progress hot-add, and re-checks the
slot on completion.

> diff --git a/drivers/pci/hotplug/pciehp_core.c b/drivers/pci/hotplug/pcie=
hp_core.c
> index a25fbd9954247..2a5aa3ef91f35 100644
> --- a/drivers/pci/hotplug/pciehp_core.c
> +++ b/drivers/pci/hotplug/pciehp_core.c
> @@ -272,6 +272,54 @@ static void pciehp_disable_interrupt(struct pcie_dev=
ice *dev)
>  }
> =20
>  #ifdef CONFIG_PM_SLEEP
> +static int pciehp_complete(struct pcie_device *dev)
> +{
> +	struct controller *ctrl =3D get_service_data(dev);
> +
> +	mutex_lock(&ctrl->state_lock);
> +	ctrl->no_hotadd =3D false;
> +
> +	/* Have the IRQ thread check for a card that it ignored */
> +	if (ctrl->state =3D=3D OFF_STATE)
> +		pciehp_request(ctrl, PCI_EXP_SLTSTA_PDC);
> +
> +	mutex_unlock(&ctrl->state_lock);
> +
> +	return 0;
> +}

[Severity: Medium]
Can unconditionally queuing PCI_EXP_SLTSTA_PDC for every OFF_STATE slot
here power on slots that were intentionally left off, and wake idle
hotplug ports on every resume?

On an aborted suspend, device_resume() skips pciehp_resume() when the
port was not suspended, but dpm_complete() still runs pciehp_complete().
An occupied slot that was turned off via sysfs or an Attention Button
(or is awaiting an Attention Button press) then receives a synthetic PDC
and gets powered on and enumerated.

For empty OFF_STATE slots, this also wakes pciehp_ist() on every resume
and aborted suspend, running synchronize_hardirq() and config reads for
each port and synchronously runtime-resuming idle PCI_D3cold ports and
their parent bridges via pci_config_pm_runtime_get().

Recording in pciehp_handle_presence_or_link_change() whether a hot-add
was actually ignored while ctrl->no_hotadd was set, and only calling
pciehp_request() in pciehp_complete() when that flag is set, would avoid
both regressions.

[Severity: Medium]
Can pciehp_complete() race with an in-flight pciehp_ist() queued by
pciehp_resume() or pciehp_resume_noirq() and cause the newly added card
to be immediately surprise-removed?

CPU0                            CPU1
pciehp_resume()
  pciehp_check_presence()
    pciehp_request(..., PDC)
                                pciehp_ist()
                                  atomic_xchg(&ctrl->pending_events, 0)
                                  pciehp_handle_presence_or_link_change()
pciehp_complete()
  mutex_lock(&ctrl->state_lock)
  ctrl->no_hotadd =3D false
  pciehp_request(..., PDC)
  mutex_unlock(&ctrl->state_lock)
                                    mutex_lock(&ctrl->state_lock)
                                    /* no_hotadd is false, OFF_STATE */
                                    pciehp_enable_slot() -> ON_STATE
                                pciehp_ist()  /* re-entered for 2nd PDC */
                                  pciehp_handle_presence_or_link_change()
                                    pciehp_disable_slot()
                                      <-- surprise-removes new card

Because pciehp_ist() clears ctrl->pending_events before acquiring
ctrl->state_lock (and, for a card replaced during sleep, before
pciehp_disable_slot() returns to OFF_STATE), pciehp_complete() can clear
ctrl->no_hotadd and queue a second PCI_EXP_SLTSTA_PDC in that window.

The first run then enables the slot to ON_STATE, and the second run
treats the stale PDC as a surprise removal, disconnecting, power-cycling,
and re-enumerating the device.

[ ... ]

> +static int pciehp_prepare(struct pcie_device *dev)
> +{
> +	struct controller *ctrl =3D get_service_data(dev);
> +
> +	mutex_lock(&ctrl->state_lock);
> +	ctrl->no_hotadd =3D true;
> +	mutex_unlock(&ctrl->state_lock);
> +
> +	/*
> +	 * Don't wait forever, error recovery can block adding the card while it
> +	 * waits for the port's device_lock, which the PM core holds here
> +	 */
> +	if (wait_event_timeout(ctrl->requester,
> +			       READ_ONCE(ctrl->state) !=3D POWERON_STATE,
> +			       20 * HZ)) {
> +		return 0;
> +	}

[Severity: Low]
Is there a data race between the lockless READ_ONCE(ctrl->state) here
and the plain writes to ctrl->state in pciehp_ctrl.c?

pciehp_enable_slot() and pciehp_handle_presence_or_link_change() write
ctrl->state without WRITE_ONCE(), which is a data race under
CONFIG_KCSAN_STRICT and contradicts the @state_lock kernel-doc in
pciehp.h.  Using WRITE_ONCE() for ctrl->state writes would fix it.

[Severity: Medium]
Can waiting up to 20 seconds here trigger a dpm_watchdog panic when
PCIe error recovery collides with an active hot-add?

device_prepare() arms dpm_watchdog_set() and holds device_lock() across
->prepare() while dpm_prepare() blocks probing serially.  When
pcie_do_recovery() holds pci_bus_sem waiting for device_lock(&port->dev)
and pciehp_enable_slot() waits on pci_bus_sem, this stalls for 20s.

CONFIG_DPM_WATCHDOG_TIMEOUT allows timeouts down to 1 second (and is
tunable via sysctl), so on systems with a timeout of 20 seconds or less,
dpm_watchdog_handler() calls panic() before the wait expires.  This wait
also ignores pm_wakeup_pending(), so wakeup events cannot abort it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-pciehp-no-=
hotadd-in-suspend-v2-1-33be6b7d35c5@hsal.es?part=3D1

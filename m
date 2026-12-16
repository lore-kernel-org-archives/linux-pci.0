Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423102;
	b=jC/tuwzbksecFiinJKTRNijYvDA5zEzobhDk5mcGKpRjewOW8a9Gt7NX8VNIjDsPGxWz
	 y0QYoXKYijWnLyMZKTZiiq6/zqTw+pYgWjnaiferPrnK/GB78CHGx2UZBBPQDDxtagYoe
	 EpOrrWV5tgjf1c3qxZVPwkqtC97a5igESksZnpCmoB6FVTTW4jy5xUV+MU7jY66Py1i9u
	 70Pdm6UDRI/iEggXzypjgs776jDeu4o964OiovKdFotyVrfDCK5mXVwgDF7KDlXXF2hr7
	 s1EZ7OiayVXjzrIGcJaqI2ozC6acdf3qlpABieZeVENdKVPglQd+sIMbRSChKu93lug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N/wNWmR61VPqKVd0hGuYM9tY3E+Yg/hve395yQ1RKuY=;
	b=2sIAwvphPC0R6dkUIdTt5ltiKzV66kWICEFizyenLfpRnc51F+F9std5qvCvoWDQCEpx
	 b1/EDcvy5xT2A2GIdutFtSr4XBjdZ0IVezwk8Folbg7w3JfiUEPz0+uL+FYCUTvKj6s3o
	 GFNOE55JzZKkshtjdH+SA2nWZsl7mLHw7NIM9c3w4/oK46WSzej3VWONomgqlVfTWXFu8
	 mMSvWGRtJrAu7+H4v9u/W/K5VbpY1lzdrdBL5vJZAcBJgjNtVtVtpZG9GfE1Y/MwK1Usz
	 SCQMyXjmcRN3Y8dhmNBKVGjJd/mwU1VOnPScxjCGgpkPzZ2He7kcfypnR6SwXajKQ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm4tKWDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63A5606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 12:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm4tKWDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307171F01562;
	Wed, 16 Dec 2026 12:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423102;
	bh=N/wNWmR61VPqKVd0hGuYM9tY3E+Yg/hve395yQ1RKuY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rm4tKWDCXoSj0I4pYNRYZXcTm1Vt1aEKcQgDBSlEFY/NyyM6LnF9oWaktjOHeF0qm
	 m6AeJEoJbcqYkHVXEhNLo800g0yDtomcqAZjbjgeVgMAsKvxQ5Pk6VduGMSogXfa/k
	 zZj0Ral4B6+wFAdA3ndHphzgYnW4fdH2X12LXXOyCTMVoa+mxtdSz/cueUPVyRxA+O
	 K9/s9wJVJ4j3Yz6pSCr1m/2glK4fs+hxc1BDhXqCy+qnlxv7euPA5ZlzznasE9Yn7+
	 B9shcm0/4dOusrx6/ZXrjST2HAh68UCg9/zjDGpcmSbVv7LJaVO3F70Ef0uMasKDJN
	 rIZssXpdhJIUA==
Message-ID: <sashiko-outbox-272981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] PCI: pciehp: Handle hotplug ports that are
 temporarily inaccessible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216115906.103709-2-paul.cercueil@bootlin.com>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
 <20261216115906.103709-2-paul.cercueil@bootlin.com>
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
Date: Wed, 16 Dec 2026 12:11:41 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] PCI: pciehp: 1000ms shared IRQ stall and teardown hang on dead
  ports
- [High] PCI: pciehp: RERUN_ISR wiped in pciehp_ist() leaks
  disable_irq_nosync()
- [High] PCI: pciehp: pciehp_check_presence() bypasses ignore_hotplug
  and OFF_STATE
- [Medium] PCI: pciehp: early goto out in pciehp_ist() strands
  pending_events
- [Medium] PCI: pciehp: in_hardirq() check breaks recovery under forced
  IRQ threads
- [Medium] PCI: pciehp: MSI re-read failure in pciehp_isr() drops
  cleared events
- [Medium] PCI: pciehp: reset recovery misses link-down with PDS=3D1 and
  device swap
- [Low] PCI: pciehp: off-by-one final sleep in
  pciehp_wait_for_port_access()
--

commit 6ce0e8c3571d23735c6c020d95d7f012b50d90d8
Author: Paul Cercueil <paul.cercueil@bootlin.com>

PCI: pciehp: Handle hotplug ports that are temporarily inaccessible

This commit defers PCI_EXP_SLTSTA reads to the IRQ thread when a hotplug
port returns an error or 0xffff in pciehp_isr(), polls for the port to
become accessible again, and re-checks slot presence if a controller reset
cleared the event bits.

> diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pcieh=
p_hpc.c
> index 4c62140a3cb44..d804e5bda77ef 100644
> --- a/drivers/pci/hotplug/pciehp_hpc.c
> +++ b/drivers/pci/hotplug/pciehp_hpc.c

[ ... ]

> @@ -651,11 +652,23 @@ static irqreturn_t pciehp_isr(int irq, void *dev_id)
>  	}
> =20
>  read_status:
> -	pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &status);
> -	if (PCI_POSSIBLE_ERROR(status)) {
> +	ret =3D pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &status);
> +	if (ret || PCI_POSSIBLE_ERROR(status)) {
>  		ctrl_info(ctrl, "%s: no response from device\n", __func__);
>  		if (parent)
>  			pm_runtime_put(parent);
> +
> +		if (in_hardirq()) {
> +			/*
> +			 * The port might be inaccessible; this can happen on
> +			 * link down. Wake up the thread to wait until the
> +			 * controller is back up.
> +			 */
> +			disable_irq_nosync(irq);
> +			atomic_or(RERUN_ISR, &ctrl->pending_events);
> +			return IRQ_WAKE_THREAD;
> +		}
> +
>  		return IRQ_NONE;
>  	}

[Severity: High]
Can masking an IRQF_SHARED interrupt here stall sibling devices and
surprise-removal teardown for 1000 ms per interrupt on dead ports?

Hotplug shares its MSI/MSI-X vector with PME and BWCTRL, and INTx fallback
shares one IRQ with sibling devices.  When a port is permanently removed or
marked disconnected by pciehp_unconfigure_device(), pci_read_config_word()
returns PCIBIOS_DEVICE_NOT_FOUND without checking hardware, yet this path
disables the shared IRQ and sleeps for the full 1000 ms timeout in
pciehp_wait_for_port_access().

During surprise removal of a multi-port switch, pciehp_unconfigure_device()
marks all downstream ports disconnected and then calls free_irq() ->
__synchronize_irq() sequentially under pci_lock_rescan_remove(), stalling
teardown for up to 1000 ms per port.  Checking pci_dev_is_disconnected(pdev)
would avoid polling already-disconnected ports.

On timeout, pciehp_ist() also returns IRQ_HANDLED instead of IRQ_NONE,
which suppresses spurious-IRQ storm detection in note_interrupt().

[Severity: Medium]
Does the in_hardirq() guard prevent this retry path from ever running under
forced IRQ threads or poll mode?

pciehp_request_irq() does not pass IRQF_NO_THREAD, so under
CONFIG_PREEMPT_RT or the threadirqs boot option, genirq runs pciehp_isr()
in irq_forced_thread_fn() where hardirq_count() is zero.  pciehp_poll()
also calls pciehp_isr() from a kthread, so in_hardirq() is false there too.

Passing an explicit flag or helper to distinguish initial delivery from the
pciehp_ist() rerun (while still skipping disable_irq_nosync() in poll mode)
would handle both cases.

[Severity: Medium]
In MSI mode, can a failure on the second read_status iteration drop Slot
Status events that were already cleared on the first iteration?

On iteration 1, pciehp_isr() accumulates event bits in local events,
latches ctrl->power_fault_detected, W1C-clears PCI_EXP_SLTSTA, and loops
back to read_status.  If the re-read then fails with a non-zero ret or
0xffff, returning here discards those cleared events, leaving ctrl->queue
unwoken for PCI_EXP_SLTSTA_CC (causing a pcie_wait_cmd() timeout) and
ctrl->power_fault_detected latched.

> @@ -725,6 +738,23 @@ static irqreturn_t pciehp_isr(int irq, void *dev_id)
>  	return IRQ_WAKE_THREAD;
>  }
> =20
> +static bool pciehp_wait_for_port_access(struct pci_dev *pdev)
> +{
> +	int timeout_ms =3D PCIE_LINK_RETRAIN_TIMEOUT_MS;
> +	u16 status;
> +	int ret;
> +
> +	do {
> +		ret =3D pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &status);
> +		if (!ret && !PCI_POSSIBLE_ERROR(status))
> +			return true;
> +		msleep(20);
> +		timeout_ms -=3D 20;
> +	} while (timeout_ms > 0);
> +
> +	return false;
> +}

[Severity: Low]
Does this loop waste a final 20 ms sleep without re-reading PCI_EXP_SLTSTA?

When timeout_ms reaches 20 and the read fails, the loop sleeps 20 ms while
the shared IRQ is still masked and then returns false without checking
whether the port recovered during that interval.  Counting fixed msleep(20)
decrements instead of a jiffies deadline (or read_poll_timeout()) also
overshoots PCIE_LINK_RETRAIN_TIMEOUT_MS on coarse HZ configurations.

> @@ -737,10 +767,25 @@ static irqreturn_t pciehp_ist(int irq, void *dev_id)
> =20
>  	/* rerun pciehp_isr() if the port was inaccessible on interrupt */
>  	if (atomic_fetch_and(~RERUN_ISR, &ctrl->pending_events) & RERUN_ISR) {
> +		/* The port may be temporarily inaccessible during link down. */
> +		if (!pciehp_wait_for_port_access(pdev)) {
> +			ctrl_info(ctrl, "%s: port inaccessible\n", __func__);
> +			enable_irq(irq);
> +			ret =3D IRQ_HANDLED;
> +			goto out;
> +		}

[Severity: Medium]
Can jumping straight to out here strand concurrently queued pending_events
and hang pciehp_sysfs_disable_slot() forever?

pciehp_ist() clears only RERUN_ISR before taking goto out (both on timeout
and on the ret !=3D IRQ_WAKE_THREAD path below), skipping the
atomic_xchg(&ctrl->pending_events, 0) call that drains other bits:

CPU0 (sysfs)                      CPU1 (hardirq / pciehp_ist)
pciehp_sysfs_disable_slot()
  pciehp_request(..., DISABLE_SLOT)
    atomic_or(DISABLE_SLOT, ...)
                                  pciehp_isr()
                                    atomic_or(RERUN_ISR, ...)
                                    return IRQ_WAKE_THREAD
    irq_wake_thread()             /* coalesced into IRQTF_RUNTHREAD */
  wait_event(ctrl->requester, ...)
                                  pciehp_ist()
                                    atomic_fetch_and(~RERUN_ISR, ...)
                                    !pciehp_wait_for_port_access()
                                    goto out;  <-- DISABLE_SLOT stranded
  <-- hangs forever

Because __irq_wake_thread() coalesces wakeups into a single IRQTF_RUNTHREAD
bit, pciehp_ist() does not run again, and the sysfs caller blocks forever
in uninterruptible wait_event() waiting for pending_events to become zero.

>  		ret =3D pciehp_isr(irq, dev_id);
>  		enable_irq(irq);
> -		if (ret !=3D IRQ_WAKE_THREAD)
> +		if (ret !=3D IRQ_WAKE_THREAD) {
> +			/*
> +			 * The controller reset may have cleared the event bits
> +			 * while the port was inaccessible. Check presence to
> +			 * catch any link change that occurred in the meantime.
> +			 */
> +			pciehp_check_presence(ctrl);
>  			goto out;
> +		}
>  	}

[Severity: High]
Does calling pciehp_check_presence() unconditionally here bypass
pdev->ignore_hotplug, disabled HPIE, and OFF_STATE?

This RERUN_ISR block also runs for the existing runtime-suspended parent
path.  When pdev->ignore_hotplug is set, pciehp_isr() intentionally
suppresses the event and returns IRQ_HANDLED, which is !=3D IRQ_WAKE_THREAD;
pciehp_check_presence() ignores pdev->ignore_hotplug and queues
PCI_EXP_SLTSTA_PDC anyway, tearing down the device.

The same happens if HPIE was cleared during suspend (pciehp_isr() returns
IRQ_NONE), or on a shared or Command Completed interrupt when a card is
seated in an administratively powered-off slot (OFF_STATE) or during the
5-second cancel window (BLINKINGON_STATE), causing the slot to power on
spontaneously.

In addition, when a controller reset cleared the event bits and
pciehp_check_presence() successfully queues PCI_EXP_SLTSTA_PDC, jumping to
out still returns ret =3D=3D IRQ_NONE to genirq.

[Severity: Medium]
Can relying solely on pciehp_check_presence() miss a link-down with PDS=3D1
or a device swap during the inaccessible window?

pciehp_check_presence() calls pciehp_card_present_or_link_active(), which
returns 1 immediately whenever PCI_EXP_SLTSTA_PDS is set without checking
link-active or pciehp_device_replaced().  If the link went down while PDS
stayed 1, or if a different device was swapped into an ON_STATE slot during
the up-to-1000 ms reset window, pciehp_check_presence() does nothing,
leaving stale drivers and live IOMMU DMA mappings attached.

>  	synchronize_hardirq(irq);

[Severity: High]
Can a concurrent hardirq leak disable_irq_nosync() and permanently disable
the shared IRQ line?

Previously, RERUN_ISR was only set when !pm_runtime_active(parent), which
could not happen while pciehp_ist() held a runtime PM reference on parent.
With the new path in pciehp_isr(), a hardirq can now call
disable_irq_nosync(irq) and set RERUN_ISR while parent is active and
pciehp_ist() is already past the RERUN_ISR check:

CPU0 (pciehp_ist)                 CPU1 (<hardirq>)
atomic_fetch_and(~RERUN_ISR, ...)
                                  pciehp_isr()
                                    disable_irq_nosync(irq)
                                    atomic_or(RERUN_ISR, ...)
                                    return IRQ_WAKE_THREAD
synchronize_hardirq(irq)
atomic_xchg(&ctrl->pending_events, 0)  <-- clears RERUN_ISR
  <-- desc->depth stays non-zero; IRQ disabled forever

The later event-handling code never checks events & RERUN_ISR and never
calls enable_irq(irq), so the shared IRQ stays masked for pciehp and all
sharing devices until reboot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216115906.1037=
09-1-paul.cercueil@bootlin.com?part=3D1

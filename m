Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462805;
	b=YGREXQvxfpmOZOFd6uCunO9g/czvzHqKdCKE0Md+oTWjCuKYBErJ8z4E7G9VD85UyQN3
	 z/mwIGPWWDsdQS2ZPGr6nPPTuZ5yxoUjH8c1JPsklOwgBMfshhYJFRbrVO8zQHs4wf/Co
	 FmyBEbKrBzGCnfq/yjtvP+H50Zv7MrEJcQMSbwGtKPqfuQ5RyrmJQHamie7nNbhi/Q3TP
	 M2q3cieID5hhnVaZ1nWC7gLRMIOMNgYetP8p/G3XDi0Jxy4J1NasMml5HCDWnX0Rk/NoY
	 5SGjma7dPIiGWzJhb4oD9o/hqiVGxIftKf8U0lpHtmLOYGZbvsTNme6fntUGNMshGOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7jsomdp1Irxg5DYUT9qAXc2dWxV18IwsjqKfz8x/+Xw=;
	b=i2Cs+idu8f5hva6I/DuFxuDxrbcfgfC/lSiQMwAd0WiFI52IZEl+ayHczMb2atFbCa1z
	 LbB8cM4d6iwPvgwEb8Q78Hq1fTqzSOQzY1Rk9otgfbxCu1KGtuXoWP+Ehd8ZlFnvrSr3G
	 +PvMGRVN1fSVbBZYj/dxQBUGjEk8KyQ50YEFcKICLK7vPlNdtp57FflsRZOzfLaI/yEaP
	 a5uf3rfZDBBUnprYgv9xth3PpqueGGdzWYIMoUZbZG658Pso5tNempXqut0x8XGecTa4o
	 WQRUVvMcIsrw3ukGe+m59nMrzIMniA9LLelxMPMc2ffY6GsRlWlz9UO74NytHRxHzVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giIdngHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40263606A686
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 13:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giIdngHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98551F000DA;
	Mon, 28 Dec 2026 13:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462804;
	bh=7jsomdp1Irxg5DYUT9qAXc2dWxV18IwsjqKfz8x/+Xw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=giIdngHURaqMkHq97vpGqwsFHHRNcuZoioaJkgCko+8hbhavOZuJqjJjOLb4qMRn2
	 N7+rVTWpcJNMkFQ+sR4F0LemaBPNgNIA2XnnOHNtfKAPUfJl4fG7MTcyiPO8ZT47JY
	 dP/G3xXZ4EHRaqU2nbBen1NFyBSU5yb8qGjA/Y2CY5rcWP4FLkUn07svwa1Ui3BVis
	 pazQX/bCS+zDOhxDuv2BFs3kC3xScWyNtUpLhBzrQCkro04sIzlCxi33jjUSsNtJkd
	 BDQSQ299nJSteztsdNWZg7vQlKxYXolSkiTp5rRsvNp239FYcEUyyKdl/ANS7nQg7X
	 SLYouzjI3X6cA==
Message-ID: <sashiko-outbox-290401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] PCI: pciehp: Fix empty-bus link wait and
 teardown events on slot reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Zhu" <zhujia.zj@bytedance.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261228124405.16736-2-zhujia.zj@bytedance.com>
References: <20261228124405.16736-1-zhujia.zj@bytedance.com>
 <20261228124405.16736-2-zhujia.zj@bytedance.com>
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
Date: Mon, 28 Dec 2026 13:00:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] PCI: pciehp: pciehp_reset_slot() clears POWEROFF_STATE events
  before link up
- [Medium] PCI: pciehp: TOCTOU on subordinate->devices list and ignored
  link-wait error
- [Medium] PCI: pciehp: pciehp_reset_slot() ignores pcie_wait_for_link()
  failure
- [Medium] PCI: pciehp: pciehp_reset_slot() omits RRS readiness wait on
  empty bus
--

commit 82b4a76b689fef2c6a3a1f3c59a57d426dea5d81
Author: Jia Zhu <zhujia.zj@bytedance.com>

PCI: pciehp: Fix empty-bus link wait and teardown events on slot reset

This commit updates pciehp_reset_slot() to wait for link activation and
refresh cur_bus_speed when an active slot's subordinate device list is
empty, and to directly clear DLLSC and PDC events when a slot reset runs
during POWEROFF_STATE.

> diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pcieh=
p_hpc.c
> index 4c62140a3cb44..62c27d1d65018 100644
> --- a/drivers/pci/hotplug/pciehp_hpc.c
> +++ b/drivers/pci/hotplug/pciehp_hpc.c

[ ... ]

> @@ -947,11 +949,50 @@ int pciehp_reset_slot(struct hotplug_slot *hotplug_=
slot, bool probe)

[ ... ]

>  	rc =3D pci_bridge_secondary_bus_reset(ctrl->pcie->port);
> +	if (!rc && link_up) {
> +		down_read(&pci_bus_sem);
> +		empty =3D !pdev->subordinate ||
> +			list_empty(&pdev->subordinate->devices);
> +		up_read(&pci_bus_sem);

[Severity: Medium]
Can re-checking list_empty(&pdev->subordinate->devices) in a separate
pci_bus_sem critical section race with concurrent device removal or
rescan?

pci_bridge_wait_for_secondary_bus() drops pci_bus_sem before sleeping,
and pci_destroy_dev() unlinks the last device without holding
ctrl->reset_lock or device_lock:

CPU0                              CPU1
pciehp_reset_slot()
  pci_bridge_wait_for_secondary_bus()
    /* devices non-empty; sleeps */
                                  pci_destroy_dev()
                                    list_del(&dev->bus_list)
  list_empty(...->devices) =3D=3D true
  pcie_wait_for_link()            <-- redundant 120-1100 ms wait

Conversely, if subordinate->devices was empty during
pci_bridge_wait_for_secondary_bus() and a concurrent pci_rescan_bus()
adds a device before this check, empty is false and neither path waits
for the link or updates cur_bus_speed.

> +		if (empty && pcie_wait_for_link(pdev, true) &&
> +		    pdev->subordinate)
> +			pcie_update_link_speed(pdev->subordinate,
> +					       PCIE_LINK_RETRAIN);
> +	}

[Severity: Medium]
Should pciehp_reset_slot() propagate an error when pcie_wait_for_link()
fails?

If the link fails to retrain on an empty subordinate bus, the branch is
skipped, leaving pdev->subordinate->cur_bus_speed stale and returning
rc =3D=3D 0.  Callers such as aer_root_reset() then report
PCI_ERS_RESULT_RECOVERED instead of PCI_ERS_RESULT_DISCONNECT, unlike on
a non-empty bus where pci_bridge_wait_for_secondary_bus() returns an
error.

Returning a non-ENOTTY error such as -ETIMEDOUT would report the failure
without causing pci_reset_bus_function() to fall back to an unguarded
pci_parent_bus_reset().

[Severity: Medium]
Is waiting only for pcie_wait_for_link() sufficient before
pciehp_unconfigure_device() accesses PCI_COMMAND?

pcie_wait_for_link() only waits for DLLLA plus the 100 ms Trhfa delay,
without polling PCI_VENDOR_ID for Configuration Request Retry Status
(RRS) exit as pci_bridge_wait_for_secondary_bus() does via
pci_dev_wait().  When pciehp_unconfigure_device() reacquires reset_lock
and performs a PCI_COMMAND read-modify-write while the device is still
returning RRS, pci_read_config_word() can return 0xffff and write back
corrupted command bits (0xfefb) or fail to quiesce the device.

Could this follow pcie_wait_for_link() with pci_bus_check_dev(), as
pciehp_check_link_status() does?

> -	pci_hp_unignore_link_change(pdev);
> +	/*
> +	 * pciehp_ist() only ignores spurious link changes in ON_STATE.
> +	 * If the slot is powering off, discard the reset-induced events
> +	 * directly so they do not re-enable a slot without POWER_CTRL()
> +	 * once ctrl->state reaches OFF_STATE.
> +	 */
> +	if (state !=3D POWEROFF_STATE) {
> +		pci_hp_unignore_link_change(pdev);
> +	} else {
> +		u16 events =3D PCI_EXP_SLTSTA_DLLSC;
> +
> +		if (!ctrl->inband_presence_disabled)
> +			events |=3D PCI_EXP_SLTSTA_PDC;
> +
> +		pcie_capability_write_word(pdev, PCI_EXP_SLTSTA, events);
> +		if (!pciehp_poll_mode)
> +			synchronize_hardirq(ctrl->pcie->irq);
> +		atomic_and(~events, &ctrl->pending_events);
> +	}

[Severity: Medium]
Can this clear PCI_EXP_SLTSTA and ctrl->pending_events while the link is
still retraining?

While pciehp_unconfigure_device() is unbinding drivers,
subordinate->devices is still non-empty.  If all remaining devices on
the bus have d3cold_delay =3D=3D 0 (for example via ACPI _DSM in
pci_acpi_optimize_delay()), pci_bridge_wait_for_secondary_bus() returns
0 immediately without waiting for DLLLA, and pciehp_reset_slot() also
skips pcie_wait_for_link() because empty is false:

CPU0 (pciehp_ist)                 CPU1 (SBR caller)
pciehp_unconfigure_device()
  up_read(&ctrl->reset_lock)
  pci_stop_and_remove_bus_device()
    /* unbinding; bus non-empty */
                                  pciehp_reset_slot()
                                    pci_bridge_secondary_bus_reset()
                                      /* d3cold_delay =3D=3D 0: no wait */
                                    /* empty =3D=3D false: no wait */
                                    clear SLTSTA & pending_events
                                    up_write(&ctrl->reset_lock)
  /* link finishes training up -> ISR queues DLLSC/PDC */
  down_read(&ctrl->reset_lock)
ctrl->state =3D OFF_STATE
pciehp_ist()
  /* re-enables disabled !POWER_CTRL() slot */  <-- spurious re-enable

The same gap occurs if pci_bridge_secondary_bus_reset() returns a
non-zero rc while link training finishes slightly later.  In addition,
pciehp_unconfigure_device() may re-acquire reset_lock and touch
PCI_COMMAND before the link is active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228124405.1673=
6-1-zhujia.zj@bytedance.com?part=3D1

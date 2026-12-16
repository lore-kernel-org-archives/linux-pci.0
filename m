Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423508;
	b=3cToKMMbvNyaEiYVE1Mo5jkBnn6JQJ+osMzsLCrMOMJwHhplQ6H0RM4Sp+TGsc85hQRg
	 GY1fa2oxLl5W566oX/TNM0fqeUvsPvHrWQT/DiMJGh2m1kWO+KPfCeO/LCG+Cp3UIcwr/
	 SNA3pjhST9TZJ6tLjS0BAZND4UVQaB+KuX7kJH7iXbhNZZZMoUc5gtK7kr7+8g5Z2oDTi
	 TeNi3CHq6FntOxK1YFA4cxCGQYEN/M9wWrkSyT7cDsOUd2Vj6JRSeCfLIp7+s1UH1OC6d
	 Q33+Pc7vJKYzPDLdd50pp+/RH5qETuDH/M1ztOJSROHeWDc2SWfKDj6u5zEKwYpQs5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BngL/MgM4HRw1ImLIJMhzrGiI7XYvE6aN526bWJsX34=;
	b=k6Ge4xE8EV2+ahxHDryvfYRU9TWJEaDeUezfx2z00ilzgLuG6ue7HodAhwYylOr9BSwV
	 pbHZbpkM2W0H6y7OhepNfweKxcueNHvNdo+KRA4/c1/KkkvOPy2iH9zI6wh9QV4wnOJIs
	 eeHkyofJQRc30Og2tiTApzUi0VMOca0z729cuf0eSQPPmB3I3SLfy2rIQk7wLgWw9Ushh
	 G8OugdRYEKtQFQjmp4NCkPcJPSLU3QUAKRO3Hhz0vSH+dZ5OqQFACUDNjmNUtCwcoVuCY
	 ydeEoFd1N3a+2HI7RDCtO3rsk/R5WE1GJ4Hz3D2sAER+0uOZ3Qq9YV8iC+VuXexmkFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bL2m1Tc2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42902606A320
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 12:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bL2m1Tc2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDBCA1F00936;
	Wed, 16 Dec 2026 12:18:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423507;
	bh=BngL/MgM4HRw1ImLIJMhzrGiI7XYvE6aN526bWJsX34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bL2m1Tc2p/vpLuX4mZyuH0kMFtTezE2N9bRJCOnFFAjw/KCqSPoVxKNbeTsqluzS8
	 oZQIYaXgXDDMgoZOYH5gLQnddp1Q8Xnt4lVCST4ZRIExNHDgr+DSZBKafhvnRS6Clx
	 I5o0f2EXhiEpU89QZG6RD/VuYF7EOeEn2Jn7SoEDw+zpKOe1PDtkjrBo8EOaDLSgvF
	 S1B3Q0kwyga4bFsUu5QbOu76GBgmorh9FWEHk39HUf9hn03AbbRHfAT0PV0KWTv4vt
	 rsE7hYMEyZExE9SQpmIPk4/4eH8NtHHcdi/k8fY/7jfadlyAfJjVqYsSHczIcempYO
	 BVHldlUBDalYA==
Message-ID: <sashiko-outbox-273000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] PCI: pciehp: Re-enable notifications after slot
 reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216115906.103709-3-paul.cercueil@bootlin.com>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
 <20261216115906.103709-3-paul.cercueil@bootlin.com>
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
Date: Wed, 16 Dec 2026 12:18:27 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] PCI: pciehp: missing cmd_busy sync and SLTSTA clear in
  pciehp_reset_slot()
- [High] PCI: pciehp: async pcie_enable_notification() races with
  unignore_link_change()
- [Medium] PCI: pciehp: reset workaround leaves stale saved state across
  sibling paths
- [Medium] PCI: pciehp: pciehp_reset_slot() enables IRQs when
  notification_enabled is 0
- [Medium] PCI: pciehp: pciehp_reset_slot() enables IRQs without runtime
  PM protection
- [Medium] PCI: pciehp: pciehp_reset_slot() accesses DBI config after
  failed port reset
- [Low] PCI: pciehp: missing Fixes trailer referencing commit
  3fc686d550f6
--

commit 6aef573e01ba91f69161020aee58acacbd62cfe1
Author: Paul Cercueil <paul.cercueil@bootlin.com>

> PCI: pciehp: Re-enable notifications after slot reset
>
> pci_restore_state() after a Root Port reset can restore a stale Slot
> Control value captured while hotplug interrupts were disabled, for
> example during runtime suspend.  Unlike pciehp_resume(), the slot reset
> path did not re-apply the notification enables, so subsequent hotplug
> events such as card insertion were never signaled.
>
> Re-apply the notification enables after the secondary bus reset, before
> unignoring link changes.
>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>

[Severity: Low]
This fixes a bug introduced when pcibios_reset_secondary_bus() started
calling pci_restore_state() after a platform-specific Root Port reset.
Should this include:

  Fixes: 3fc686d550f6 ("PCI/ERR: Add support for resetting the Root Ports i=
n a platform-specific way")

> diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pcieh=
p_hpc.c
> index d804e5bda77ef..9cab3dd5aa43e 100644
> --- a/drivers/pci/hotplug/pciehp_hpc.c
> +++ b/drivers/pci/hotplug/pciehp_hpc.c
> @@ -996,6 +996,13 @@ int pciehp_reset_slot(struct hotplug_slot *hotplug_s=
lot, bool probe)
> =20
>  	rc =3D pci_bridge_secondary_bus_reset(ctrl->pcie->port);
> =20
> +	/*
> +	 * The reset may have restored a stale Slot Control state (e.g. saved
> +	 * while hotplug interrupts were disabled during runtime suspend).
> +	 * Re-apply the current notification enables, like pciehp_resume().
> +	 */
> +	pcie_enable_notification(ctrl);

[Severity: High]
Can calling pcie_enable_notification() directly here leave MSI hotplug
interrupts permanently suppressed or break Slot Control command tracking?

When host->reset_root_port() runs, pcibios_reset_secondary_bus() calls
pci_restore_state() -> pci_restore_pcie_state(), which writes PCI_EXP_SLTCTL
directly with HPIE cleared without updating ctrl->cmd_busy,
ctrl->cmd_started, or ctrl->slot_ctrl.  While HPIE is 0, hardware can latch
PCI_EXP_SLTSTA_CC, DLLSC, or PDC; in MSI mode, all enabled PCI_EXP_SLTSTA
bits must be zero before a new MSI is sent, so re-enabling notifications
without clearing PCI_EXP_SLTSTA first can wedge future hotplug interrupts.

In addition, if ctrl->cmd_busy is 0 on an empty bus (where
pci_bridge_wait_for_secondary_bus() returns immediately), pcie_wait_cmd()
does not wait for pci_restore_state()'s write to finish, and a stale latched
CC bit can prematurely clear ctrl->cmd_busy for the new command.

Conversely, if an earlier asynchronous write left ctrl->cmd_busy set with
HPIE and CCIE cached in ctrl->slot_ctrl, pcie_wait_cmd() sleeps in
wait_event_timeout() and stalls for 1 second because hardware HPIE is 0.
Unlike pciehp_runtime_resume(), omitting pciehp_check_presence() also drops
removals that occurred while HPIE was disabled.

[Severity: Medium]
Does re-applying notifications only in pciehp_reset_slot() leave stale saved
Slot Control state broken for slot power and sibling reset paths?

pcie_enable_notification() only updates the notification enable bits.  On a
power-controlled slot (POWER_CTRL(ctrl)) that was powered off while empty
before pci_save_state(), pci_restore_state() still writes stale PCC=3DPWR_O=
FF
and indicator bits back to hardware when resetting a later-inserted card,
cutting power to the occupied slot.

Sibling reset paths that bypass pciehp_reset_slot() (such as
pci_parent_bus_reset(), pci_bus_reset(), pci_try_reset_bus(), and
pcie_portdrv_slot_reset()) also restore the same stale PCI_EXP_SLTCTL and
leave hotplug or other port service enables disabled.  Refreshing the saved
state on portdrv resume, or updating saved Slot Control when PCI_EXP_SLTCTL
changes, would address all Slot Control bits, port services, and reset paths
together.

[Severity: Medium]
Can pciehp_reset_slot() re-enable hotplug interrupts after
pcie_shutdown_notification() has already freed the IRQ?

pciehp_remove() calls pcie_shutdown_notification() before cleanup_slot() ->
pci_destroy_slot() blocks on pci_slot_mutex:

CPU0                              CPU1
pciehp_reset_slot()
  pci_bridge_secondary_bus_reset()
                                  pciehp_remove()
                                    pcie_shutdown_notification()
                                      pciehp_free_irq()
                                    cleanup_slot()
                                      ... (waits on pci_slot_mutex)
  pcie_enable_notification()  <-- enables HPIE/CCIE with no IRQ handler

The same window exists in pciehp_probe(), where init_slot() exposes
->reset_slot before pcie_init_notification() requests the IRQ.  Leaving
hardware interrupts enabled with no handler registered risks unhandled
interrupts or shared IRQ disablement.

[Severity: Medium]
Should pciehp_reset_slot() hold a runtime PM reference on the bridge before
calling pcie_enable_notification()?

Callers such as reset_subordinate_store() -> pci_try_reset_bridge() on an
empty hotplug slot reach pciehp_reset_slot() without pm_runtime_get_sync()
on the bridge.  pcie_enable_notification() can therefore run while the
bridge is runtime-suspended in D3, or race into pci_pm_runtime_suspend()
after pciehp_runtime_suspend() -> pcie_disable_interrupt() drops
ctrl->ctrl_lock and before pci_finish_runtime_suspend().

That leaves HPIE and DLLSCE set in hardware and in ctrl->slot_ctrl while the
bridge is in D3, defeating the HPIE guard in pciehp_isr() and allowing
spurious hotplug interrupts or PMEs.

[Severity: Medium]
Could pcie_enable_notification() perform an unclocked DBI MMIO read when
host->reset_root_port() fails on an empty slot?

If rockchip_pcie_rc_reset_root_port() or qcom_pcie_reset_root_port() fails,
it returns with controller clocks and PHY disabled (or reset asserted).
pcibios_reset_secondary_bus() logs the error and skips pci_restore_state(),
but returns void so the failure is swallowed, and
pci_bridge_wait_for_secondary_bus() returns 0 immediately on an empty slot
without touching config space.

pcie_enable_notification() -> pcie_do_write_cmd() ->
pcie_capability_read_word() then executes an unguarded readw() on
pci->dbi_base via dw_pcie_own_conf_map_bus(), which can trigger an ARM64
SError / Synchronous External Abort or bus hang before PCI_POSSIBLE_ERROR()
is checked.  Propagating host->reset_root_port() failure from
pcibios_reset_secondary_bus() (or guarding DBI accesses / marking the Root
Port disconnected on failure) is needed here, as gating only on !rc would
still miss empty slots and skip re-enabling on normal -ENOTTY hot-unplugs.

> +
>  	pci_hp_unignore_link_change(pdev);

[Severity: High]
Can the asynchronous write in pcie_enable_notification() race with
pci_hp_unignore_link_change() and trigger a spurious surprise removal?

CPU0                            CPU1
pciehp_reset_slot()
  pci_hp_ignore_link_change()
  dw_pcie_stop_link() (HPIE=3D1)
                                pciehp_isr() (DLLSC) -> pciehp_ist()
                                  pci_hp_spurious_link_change()
                                    wait_event(!PCI_LINK_CHANGING)
  pci_restore_state() (HPIE=3D0)
  (link comes up, latches DLLSC)
  pcie_enable_notification()
    pcie_write_cmd_nowait()
  pci_hp_unignore_link_change()
                                  clears PCI_LINK_CHANGED, exits
                                <hardirq> pciehp_isr() (CC + DLLSC)
                                  queues uncleared DLLSC
                                pciehp_ist()
                                  pciehp_disable_slot(..., SURPRISE_REMOVAL)
                                    <-- spurious unplug

Because pcie_enable_notification() returns without clearing PCI_EXP_SLTSTA
or waiting for Command Completed, pciehp_ist() can wake and consume the
single PCI_LINK_CHANGED bit before the Slot Control write completes.  When
the delayed CC interrupt arrives, pciehp_isr() harvests the uncleared
reset DLLSC bit and wakes pciehp_ist() again, tearing down the active
just-reset device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216115906.1037=
09-1-paul.cercueil@bootlin.com?part=3D2

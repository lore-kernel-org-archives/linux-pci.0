Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907767;
	b=N5zi+0Pa7FG7RflpVWs/12lVziXwOj/ieAiy5Kl7ly+xaWl9iJx8cvkF4K6VQ5uPy/iL
	 dmwrs0xXgDEHfsKow96aGYg1wRqmZu/NpJmeQJ/6lUcrsU4TOhDNYj/Y+qUUsBZjoTLic
	 BmXsBQ5tFIGLK/kiH6GmxXcolGAB+YoyhGEj7YdJuS+XBzwY60Fr1+P4fYx8j1h7zhnLN
	 69cvpylvAGYAbhDf3mq3UsOwh98PxC1tS4pAYi5YSJgHWWO1QiXwqZE7BW0P/KXDshPPE
	 pPGIYZufusBoD/V4qHo2I0aCDq9OhXsyezKfP5q63QDOKv5EQtFqqTRUwk4UNP9zJdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lcr5iL2dL4/NMhDV8mxvpN9+47qBgvEti7+N4rKlKy8=;
	b=xUbhlAUftvtQV9uDAD4FTgV/NRr6xI4Yx5TI2qItcfL/7FMZ9kOfykPDfCpE7xmG/DG3
	 6J+SlQW9+iiPm6LArBavCRzZZduFyGRKJYX5858aoUVKellxMBrIikOibeJJwbSJzeuPG
	 tRNNRMivtCeF3l5K6AQVsT4VwbBjrnVG71knSQXaJ7brbUnBt5MYVFFnI9Wk+oy7C5Sg7
	 FW2QjBLDMYr/EuPlZXlabsS3U77U/Y7doSX7Kn3uFyxrSYFCYOas6+OtN2r3LI0ZBe/2h
	 WC1D+OfE0vL/0gWcrlHn0zDYPOZK+NNiXvC3McyacQ/E+lFROTrmqmm2cZwHYx28JDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+Z5lCoK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B109606A31A;
	Tue, 22 Dec 2026 02:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+Z5lCoK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060131F000D9;
	Tue, 22 Dec 2026 02:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797907767;
	bh=lcr5iL2dL4/NMhDV8mxvpN9+47qBgvEti7+N4rKlKy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N+Z5lCoKQK/UM04K6bFETHcEaG2Ud6d3Ed/iww6v9UaYg/k+MuNZb29fB2YMCLGru
	 xAwVLxivWWId+Z9dGcMvFoDpgrPA6Fy8BIJG6l1dtYsv4bt3D7Jxs0Wy2AcBzbNDSe
	 MXBa3e18RpV8GPh9U/jRicpCPO8kw03zjLq6QwzpQLqIH7xtSihPCDx+iMnkG1pHcm
	 CTHirVCjatSGM1trJNcpEENUxQOtKcDQl1RVMEEVjS7rqa4EFLYvqqDwgrY1o5fmdn
	 XsmhMgESKO2rMBfJJ5xu5jIyPbrJuMHyqvgbuPUXp9ldS2L8FUp1d6Kvlu6iFtFjox
	 3A5/4dDbmAmDQ==
Message-ID: <sashiko-outbox-283646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] PCI: Block IOMMU activity during slot and bus
 resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>, linux-pci@vger.kernel.org
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <c3e6c556cc881fed77b4867a05298f80d18ed911.1797906038.git.jiangtianfeng@linux.alibaba.com>
References: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
 <cover.1797906038.git.jiangtianfeng@linux.alibaba.com>
 <c3e6c556cc881fed77b4867a05298f80d18ed911.1797906038.git.jiangtianfeng@linux.alibaba.com>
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
Date: Tue, 22 Dec 2026 02:49:26 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] PCI: unconditional SR-IOV rejection breaks non-IOMMU/non-ATS
  bus/slot resets
- [High] pci: AB-BA deadlocks from pci_rescan_remove_lock in bus/bridge
  reset
- [Medium] PCI: reset probe APIs mismatch SR-IOV rejection and mask
  -ENOTTY errors
- [Medium] PCI: pciehp: dropping reset_lock before pci_scan_slot() races
  with bus reset
- [Medium] pci: NULL deref of slot->bus in pci_try_reset_slot() before
  NULL check
- [Medium] pci: pci_dev_restore() re-enables device before
  pci_dev_reset_iommu_done()
- [Medium] pci: single-pass restore unblocks IOMMU and runs reset_done()
  prematurely
- [Medium] pci: PowerNV placeholder slots bypass SR-IOV check and IOMMU
  blocking
- [Medium] pci: unlocked bus and device list walks in reset IOMMU
  helpers
- [Medium] pci: TOCTOU between SR-IOV check and trylock races SR-IOV
  enable/disable
- [Medium] pci: global pci_rescan_remove_lock serializes sleeping
  bus/slot resets
- [Low] pci: misuse of mutex_get_owner() for recursive lock and wrong
  quirk comment
--

commit fae7c6329f6fafdc5385c71de3776c8dbe488212
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

PCI: Block IOMMU activity during slot and bus resets

This commit prepares and unblocks IOMMU state around PCI slot and bus
resets, acquires pci_rescan_remove_lock across the reset sequence, and
rejects resets covering enabled SR-IOV configurations with -EOPNOTSUPP.

> diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pcieh=
p_pci.c
> index 65e50bee1a8c0..9f42cb2191507 100644
> --- a/drivers/pci/hotplug/pciehp_pci.c
> +++ b/drivers/pci/hotplug/pciehp_pci.c
> @@ -21,6 +21,14 @@
>  #include "../pci.h"
>  #include "pciehp.h"
> =20
> +static void pciehp_lock_rescan_remove(struct controller *ctrl)
> +{
> +	/* Establish rescan_remove -> reset_lock ordering before waiting. */
> +	up_read(&ctrl->reset_lock);
> +	pci_lock_rescan_remove();
> +	down_read_nested(&ctrl->reset_lock, ctrl->depth);
> +}
> +
>  /**
>   * pciehp_configure_device() - enumerate PCI devices below a hotplug bri=
dge
>   * @ctrl: PCIe hotplug controller
> @@ -36,7 +44,7 @@ int pciehp_configure_device(struct controller *ctrl)
>  	struct pci_bus *parent =3D bridge->subordinate;
>  	int num, ret =3D 0;
> =20
> -	pci_lock_rescan_remove();
> +	pciehp_lock_rescan_remove(ctrl);
> =20
>  	dev =3D pci_get_slot(parent, PCI_DEVFN(0, 0));

[Severity: Medium]
Can dropping ctrl->reset_lock in pciehp_lock_rescan_remove() race with a
concurrent bridge or slot reset and break hot-add enumeration?

board_added() checks link readiness in pciehp_check_link_status() before
calling pciehp_configure_device().  Because parent->devices is still empty
until pci_scan_slot() runs, a reset hitting this window skips the link wait:

CPU0 (pciehp_ist)                 CPU1 (bridge/slot reset)
board_added()
  pciehp_check_link_status()
  pciehp_configure_device()
    up_read(&ctrl->reset_lock)
                                  pciehp_reset_slot()
                                    down_write_nested(&ctrl->reset_lock)
                                    pci_bridge_secondary_bus_reset()
                                      pci_bridge_wait_for_secondary_bus()
                                        /* parent->devices empty: returns 0=
 */
                                    up_write(&ctrl->reset_lock)
    pci_lock_rescan_remove()
    down_read_nested(&ctrl->reset_lock)
    pci_scan_slot()  <-- returns 0, link not ready

pci_configure_device() then returns -ENODEV and board_added() powers off
the newly inserted slot via set_slot_off().

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..f376e4eab66e5 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5168,12 +5168,14 @@ static void pci_dev_save_and_disable(struct pci_d=
ev *dev)
>  	pci_write_config_word(dev, PCI_COMMAND, PCI_COMMAND_INTX_DISABLE);
>  }
> =20
> -static void pci_dev_restore(struct pci_dev *dev)
> +static void pci_dev_restore(struct pci_dev *dev, bool do_iommu)
>  {
>  	const struct pci_error_handlers *err_handler =3D
>  			dev->driver ? dev->driver->err_handler : NULL;
> =20
>  	pci_restore_state(dev);
> +	if (do_iommu)
> +		pci_dev_reset_iommu_done(dev);

[Severity: Medium]
Should pci_dev_reset_iommu_done() run before pci_restore_state() rather
than after it?

pci_restore_state() re-enables PASID, PRI, PCI_COMMAND (including Bus
Master), MSI/MSI-X, and on Intel VT-d Scalable Mode (where
device_block_translation() leaves dev->ats_enabled set) ATS as well, all
while the device is still attached to group->blocking_domain.  This inverts
the ordering used by single-device resets such as pcie_flr() and risks
IOMMU translation faults or AER errors if the device issues traffic before
pci_dev_reset_iommu_done() restores its domains.

[ ... ]

> @@ -5565,15 +5567,18 @@ static void pci_bus_save_and_disable_locked(struc=
t pci_bus *bus)
>   * for the entire tree.  Parent bridges need to be restored before we can
>   * get to subordinate devices.
>   */
> -static void pci_bus_restore_locked(struct pci_bus *bus)
> +static void pci_bus_restore_locked(struct pci_bus *bus, struct pci_dev *=
last,
> +				   bool *do_iommu)
>  {
>  	struct pci_dev *dev;
> =20
>  	list_for_each_entry(dev, &bus->devices, bus_list) {
> -		pci_dev_restore(dev);
> +		pci_dev_restore(dev, *do_iommu);
> +		if (dev =3D=3D last)
> +			*do_iommu =3D false;
>  		if (dev->subordinate) {
>  			pci_bridge_wait_for_secondary_bus(dev, "bus reset");
> -			pci_bus_restore_locked(dev->subordinate);
> +			pci_bus_restore_locked(dev->subordinate, last, do_iommu);
>  		}
>  	}
>  }

[Severity: Medium]
Does restoring, unblocking IOMMU, and calling err_handler->reset_done() in
a single pass break multi-device iommu_group recovery in
pci_bus_restore_locked() and pci_slot_restore_locked()?

When multiple devices share an iommu_group, pci_dev_restore() invokes
reset_done() on the first device while group->recovery_cnt is still
non-zero for remaining siblings or subordinate devices, causing IOMMU
domain or PASID/SVA attach/replace calls to fail with -EBUSY (potentially
across pci_bridge_wait_for_secondary_bus() sleeps).  For DMA-aliased
siblings, pci_dev_reset_iommu_done() also warns and prematurely unblocks
the shared RID before the sibling is restored.

[ ... ]

> +static bool pci_bus_reset_iommu_supported(struct pci_bus *bus,
> +					  struct pci_slot *slot)
> +{
> +	struct pci_bus *child;
> +	struct pci_dev *dev;
> +
> +	lockdep_assert_held(&pci_rescan_remove_lock);
> +	list_for_each_entry(child, &bus->children, node) {
> +		if (child->self)
> +			continue;
> +		if (!slot)
> +			return false;
> +		list_for_each_entry(dev, &child->devices, bus_list) {
> +			if (pci_physfn(dev)->slot =3D=3D slot)
> +				return false;
> +		}
> +	}
> +	list_for_each_entry(dev, &bus->devices, bus_list) {
> +		if (slot && dev->slot !=3D slot)
> +			continue;
> +		if (dev->is_virtfn || pci_num_vf(dev))
> +			return false;
> +		if (dev->subordinate &&
> +		    !pci_bus_reset_iommu_supported(dev->subordinate, NULL))
> +			return false;
> +	}
> +	return true;
> +}

[Severity: High]
Does pci_bus_reset_iommu_supported() regress bus and slot resets on SR-IOV
systems where IOMMU reset blocking does not apply?

pci_dev_reset_iommu_prepare() and pci_dev_reset_iommu_done() are no-ops
when CONFIG_IOMMU_API is disabled or when a device lacks ATS or an attached
IOMMU (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev)).
Unconditionally returning false for any VF, PF with enabled VFs, or virtual
child bus breaks existing callers such as mlx5_pci_reset_bus() with
-EOPNOTSUPP even when no IOMMU blocking would run.

[Severity: Medium]
Can walking bus->children, child->devices, and bus->devices here (and in
pci_bus_reset_iommu_prepare()) without pci_bus_sem cause a use-after-free?

pci_disable_sriov() is called without pci_rescan_remove_lock in drivers
such as ixgbe (for example from ixgbe_remove() during rmmod or driver
unbind), and it unlinks and frees virtual child buses and VFs under
pci_bus_sem:

CPU0 (bus/slot reset)             CPU1 (rmmod / driver unbind)
pci_lock_rescan_remove()
pci_bus_reset_iommu_supported()
  list_for_each_entry(child, ...)
                                  ixgbe_remove()
                                    pci_disable_sriov()
                                      ...
                                        pci_remove_bus(child)
                                          down_write(&pci_bus_sem)
                                          list_del(&child->node)
                                          up_write(&pci_bus_sem)
                                          device_unregister(&child->dev)
  child->self  <-- use-after-free

The same race applies to virtfn struct pci_dev entries freed via
pci_destroy_dev(), and to reading pci_num_vf(dev) without PF device_lock.

> +static int pci_bus_reset_iommu_prepare(struct pci_bus *bus,
> +				       struct pci_slot *slot,
> +				       struct pci_dev **last)
> +{
> +	struct pci_dev *dev;
> +	int rc;
> +
> +	lockdep_assert_held(&pci_rescan_remove_lock);
> +	list_for_each_entry(dev, &bus->devices, bus_list) {
> +		if (slot && dev->slot !=3D slot)
> +			continue;
> +		rc =3D pci_dev_reset_iommu_prepare(dev);
> +		if (rc)
> +			return rc;
> +		*last =3D dev;
> +		if (dev->subordinate) {
> +			rc =3D pci_bus_reset_iommu_prepare(dev->subordinate,
> +							 NULL, last);
> +			if (rc)
> +				return rc;
> +		}
> +	}
> +	return 0;
> +}

[Severity: Medium]
Do PowerNV placeholder slots bypass both pci_bus_reset_iommu_supported()
and pci_bus_reset_iommu_prepare()?

On PowerNV, pnv_php_alloc_slot() registers initially empty hotplug slots
with PCI_SLOT_PLACEHOLDER, which never matches in pci_dev_matches_slot(),
so hot-added devices keep dev->slot =3D=3D NULL.  When reset_subordinate re=
sets
such a bridge, the dev->slot !=3D slot filter skips every device on the bus
(leaving SR-IOV unchecked and last =3D=3D NULL), after which
pnv_php_reset_slot() runs pci_bridge_secondary_bus_reset() across the whole
bus with IOMMU unblocked.

[ ... ]

> @@ -5664,17 +5726,27 @@ EXPORT_SYMBOL_GPL(pci_probe_reset_slot);
>   */
>  static int pci_try_reset_slot(struct pci_slot *slot)
>  {
> +	struct pci_dev *last =3D NULL;
> +	bool do_iommu;
>  	int rc;
> =20
> +	lockdep_assert_held(&pci_rescan_remove_lock);
> +	if (!pci_bus_reset_iommu_supported(slot->bus, slot))
> +		return -EOPNOTSUPP;
>  	rc =3D pci_slot_reset(slot, PCI_RESET_PROBE);
>  	if (rc)
>  		return rc;

[Severity: Medium]
Can pci_try_reset_slot() trigger a NULL pointer dereference on slot->bus?

pci_reset_bus() reads pdev->slot twice without pci_slot_mutex or
pci_bus_sem, while concurrent hotplug slot teardown clears dev->slot under
those locks without taking pci_rescan_remove_lock:

CPU0 (pci_reset_bus)              CPU1 (hotplug slot teardown)
pci_probe_reset_slot(pdev->slot)
                                  pci_destroy_slot(slot)
                                    pci_slot_release()
                                      down_read(&pci_bus_sem)
                                      dev->slot =3D NULL
                                      up_read(&pci_bus_sem)
pci_try_reset_slot(pdev->slot)
  pci_bus_reset_iommu_supported(
    slot->bus, ...)  <-- NULL deref

Previously, pci_slot_reset() checked !slot before dereferencing it.

[Severity: Medium]
Should pci_probe_reset_slot() and pci_probe_reset_bus() reflect the SR-IOV
rejection, and should the probe check run before
pci_bus_reset_iommu_supported()?

Because pci_probe_reset_slot() and pci_probe_reset_bus() still return 0 on
SR-IOV topologies, callers like vfio_pci_dev_set_resettable() advertise
hot-reset support to userspace only to fail with -EOPNOTSUPP at reset time.
In addition, running pci_bus_reset_iommu_supported() before probing
resettability in pci_try_reset_slot(), pci_try_reset_bus(), and
pci_reset_bridge() changes the error for non-resettable buses or slots with
SR-IOV devices from -ENOTTY to -EOPNOTSUPP.

[ ... ]

> @@ -5711,17 +5783,26 @@ static int pci_bus_reset(struct pci_bus *bus, boo=
l probe)
>   */
>  static int pci_try_reset_bus(struct pci_bus *bus)
>  {
> +	struct pci_dev *last =3D NULL;
> +	bool do_iommu;
>  	int rc;
> =20
> +	lockdep_assert_held(&pci_rescan_remove_lock);
> +	if (!pci_bus_reset_iommu_supported(bus, NULL))
> +		return -EOPNOTSUPP;
>  	rc =3D pci_bus_reset(bus, PCI_RESET_PROBE);
>  	if (rc)
>  		return rc;
> =20
>  	if (pci_bus_trylock(bus)) {
>  		pci_bus_save_and_disable_locked(bus);
> -		might_sleep();
> -		rc =3D pci_bridge_secondary_bus_reset(bus->self);
> -		pci_bus_restore_locked(bus);
> +		rc =3D pci_bus_reset_iommu_prepare(bus, NULL, &last);
> +		do_iommu =3D last;
> +		if (!rc) {
> +			might_sleep();
> +			rc =3D pci_bridge_secondary_bus_reset(bus->self);
> +		}
> +		pci_bus_restore_locked(bus, last, &do_iommu);
>  		pci_bus_unlock(bus);
>  	} else
>  		rc =3D -EAGAIN;

[Severity: Medium]
Can a concurrent pci_enable_sriov() or pci_disable_sriov() race the gap
between pci_bus_reset_iommu_supported() and pci_bus_trylock()?

Drivers such as ixgbe call pci_enable_sriov() during probe without holding
pci_rescan_remove_lock, so VFs can appear before device_lock is acquired:

CPU0 (pci_try_reset_bus)          CPU1 (ixgbe_probe)
pci_bus_reset_iommu_supported()
  /* no VFs yet, returns true */
                                  pci_enable_sriov()
                                    sriov_add_vfs()
                                    iov->num_VFs =3D nr_virtfn
                                  /* releases PF device_lock */
pci_bus_trylock(bus)
  /* succeeds; virtual-bus VFs
     left unlocked and unblocked */
pci_bridge_secondary_bus_reset()  <-- resets active VFs

Similarly, ixgbe_set_interrupt_capability() calls pci_disable_sriov()
without pci_rescan_remove_lock or device_lock, which can trigger
iommu_release_device() during prepare/restore (use-after-free on
dev->iommu_group) or unlink last and break last/do_iommu pairing.  The same
check-then-trylock window exists in pci_try_reset_slot() and
pci_reset_bridge().

[ ... ]

> @@ -5788,9 +5885,22 @@ int pci_bus_error_reset(struct pci_dev *bridge)
>  }
>  EXPORT_SYMBOL_GPL(pci_bus_error_reset);
> =20
> +static bool pci_rescan_remove_held_by_current(void)
> +{
> +	return mutex_get_owner(&pci_rescan_remove_lock) =3D=3D (unsigned long)c=
urrent;
> +}
> +
>  int pci_try_reset_bridge(struct pci_dev *bridge)
>  {
> -	return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
> +	int rc;
> +
> +	/* FINAL quirks can call back here while their caller holds this mutex.=
 */
> +	if (pci_rescan_remove_held_by_current())
> +		return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
> +	pci_lock_rescan_remove();
> +	rc =3D pci_reset_bridge(bridge, PCI_RESET_RESTORE);
> +	pci_unlock_rescan_remove();
> +	return rc;
>  }

[Severity: Low]
Can explicit locked and unlocked helpers be used instead of emulating a
recursive mutex with mutex_get_owner()?

mutex_get_owner() is a diagnostic helper intended for hung_task, and
repurposing it here also forced adding a CONFIG_PREEMPT_RT stub in
kernel/locking/rtmutex_api.c.  Also, the comment in pci_try_reset_bridge()
is inaccurate: its only caller is reset_subordinate_store(), whereas the
FINAL quirk (quirk_reset_lenovo_thinkpad_p50_nvgpu()) calls
pci_reset_bus().

> @@ -5813,8 +5923,16 @@ EXPORT_SYMBOL_GPL(pci_probe_reset_bus);
>   */
>  int pci_reset_bus(struct pci_dev *pdev)
>  {
> -	return (!pci_probe_reset_slot(pdev->slot)) ?
> +	bool need_unlock =3D !pci_rescan_remove_held_by_current();
> +	int rc;
> +
> +	if (need_unlock)
> +		pci_lock_rescan_remove();
> +	rc =3D (!pci_probe_reset_slot(pdev->slot)) ?
>  	    pci_try_reset_slot(pdev->slot) : pci_try_reset_bus(pdev->bus);
> +	if (need_unlock)
> +		pci_unlock_rescan_remove();
> +	return rc;
>  }

[Severity: High]
Does acquiring pci_rescan_remove_lock inside pci_reset_bus() and
pci_try_reset_bridge() introduce ABBA deadlocks with existing callers?

Hot-unplugging or removing an open VFIO PCI device deterministically
deadlocks because removal holds pci_rescan_remove_lock while waiting for
userspace to close the fd in vfio_unregister_group_dev(), and closing the
fd calls pci_reset_bus() under dev_set->lock before completing
device->comp:

CPU0                              CPU1
----                              ----
lock(&pci_rescan_remove_lock)
                                  lock(&dev_set->lock)
lock(&dev_set->lock)
                                  lock(&pci_rescan_remove_lock)

 *** DEADLOCK ***

CPU0: pci_stop_and_remove_bus_device_locked() -> vfio_pci_remove() ->
      vfio_release_device_set()
CPU1: vfio_device_fops_release() -> vfio_pci_core_disable() ->
      vfio_pci_dev_set_try_reset() -> pci_reset_bus()

The same lock-order inversion affects sysfs kn->active
(reset_subordinate_store() and lpfc_board_mode_store()), driver workqueues
and devlink->lock (r8169 rtl_task() and mlx5 fw_reset), and device_lock
(vmd_probe() -> vmd_enable_domain()).

[Severity: Medium]
Does holding the global pci_rescan_remove_lock across sleeping bus and slot
resets serialize unrelated PCI hierarchies?

pci_bridge_wait_for_secondary_bus() sleeps 100 ms to 1100 ms per healthy
bridge and up to 60 s in pci_dev_wait() for an unresponsive device.
Independent resets on disjoint buses (such as concurrent VFIO hot-resets or
multi-VMD probes) now serialize in O(N) time, and a single slow device
stalls all unrelated PCI hotplug, SR-IOV, and sysfs rescan/remove
operations system-wide.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797906038.gi=
t.jiangtianfeng@linux.alibaba.com?part=3D1

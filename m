Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939252;
	b=VlffZOxkHAm/g0kvsSho7gad1FQeawn+kDPluk668AGoKThvT5rtenXLM4ehahxyPOs6
	 f5KvjMviemLhiajvHfMxc+ndmSkuihVcfoxZMSCyGm94fmfzt2eCtncqZcVdtIHw72MwL
	 IFxjBmt3NKlVLqIt4ubWfDOG/cB5VYiu8zfxjxdgQT3cLlTELbXyQc0n5ctiIQa8OcNvw
	 wK0a44gGiUkytYp/wB0vBiBJSYLFJxxHtNf1V/fLGONlKyatm7uyJ3/5aJTU87Nf9Uxf6
	 aXwNIOLF7jy5p/a/jq8NZ0P6/E/GIr0jed9HC3KQduhHLStWa5eS2nnH6JO+4WDzxGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BMTpHLb+cM6sqhwtR4548LP/JdQ9eKFtwr2Whut0trs=;
	b=b4ZKtlE6n51hJY2ijXFwiArIuU/HseiuaPTnQxB7b749e+FYYnfYewA+TChj0sCRtXto
	 rhHERzKGoeh/bncPWP5UnGnXDHfaxCPlfkEWTpp2TCgiZKPWVq2b2YuPQ5T0GSeqo3wID
	 i8smHR1TiiXxtEwCGEVmhlitacl3LJKhgzIhk/nqqY4UZ+TebKoAUPgOIGyt30r2/A75f
	 ML89XHq5tbWmeW/be6FLC2ocOK128nkra+AUNL+979PQYGAEF7NRE4mHrPtg2qZXqPA59
	 1BVpqGTG14jUiZkfKoS8S5gYDZA18F8gDGSktVZEIeVnImJgtAhN44UvpK2KSXhwQqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g47H2qDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADAD606A333
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 11:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g47H2qDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3E561F000D9;
	Tue, 22 Dec 2026 11:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939252;
	bh=BMTpHLb+cM6sqhwtR4548LP/JdQ9eKFtwr2Whut0trs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g47H2qDtt7oHWH/JZ3uIKazOemZGgpd+kGKUWLAoQNsKxAz+Fln6xW5erRaXoLmM6
	 B5h/S107XnUH3sveGO6LbFmH4HWUzuLo6jjGO7ldopxob6+x+OrYikGFU8BeBce7jb
	 cDvAdWtEmQ24iigWBUrQKBt0ugXi+XuB/HPybnPGNghhOew4G2I8IQnEbVtS9xyg+0
	 XoBmLDlBgp2NzrNvwOUU2L1iaRjbZrot01uGhZX/7aStnttaDNNs8FXRFyiTSrykld
	 WozMBg+w5Go11fHY8SovW8285+51NMCueKUCFlY0TeWWss7q+8F3nMyYVZQIyOUE1E
	 UsxaP0hFH/j4A==
Message-ID: <sashiko-outbox-284203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: hotplug: Assign bridge windows when rescanning
 non-hotplug bridges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Loy" <loy.christoph@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222111803.35010-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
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
Date: Tue, 22 Dec 2026 11:34:12 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] PCI: acpiphp: bridge window failure tears down parent and
  sibling windows
- [Medium] PCI: acpiphp: unconditional bridge reprogramming disrupts
  active bridges
- [Medium] PCI: acpiphp: child BAR failure tears down active bridge and
  leaks regions
- [Medium] PCI: acpiphp: missing runtime PM ref races bridge setup with
  runtime suspend
- [Low] PCI: acpiphp: per-bridge window assignment fragments sibling
  bridge alignment
--

commit aa4b4f49c2b3f6032976346ae0373cbc00ae96db
Author: Christoph Loy <loy.christoph@gmail.com>

PCI: hotplug: Assign bridge windows when rescanning non-hotplug bridges

This patch replaces pci_bus_size_bridges() and pci_bus_assign_resources()
on dev->subordinate in acpiphp_native_scan_bridge() with
pci_assign_unassigned_bridge_resources(dev) so that a previously empty
non-hotplug bridge also gets its own bridge windows allocated and
programmed.

> diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acp=
iphp_glue.c
> index 78e3effbb32d2..1f55690fad743 100644
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -465,8 +465,17 @@ static void acpiphp_native_scan_bridge(struct pci_de=
v *bridge)
>  		max =3D pci_scan_bridge(bus, dev, max, 1);
>  		if (dev->subordinate) {
>  			pcibios_resource_survey_bus(dev->subordinate);
> -			pci_bus_size_bridges(dev->subordinate);
> -			pci_bus_assign_resources(dev->subordinate);
> +
> +			/*
> +			 * The non-hotplug bridge may have been empty during an
> +			 * earlier scan, in which case its bridge windows are
> +			 * not assigned yet (e.g. the Thunderbolt NHI appearing
> +			 * after the root port was already hot-added).  Assign
> +			 * resources for the bridge itself and everything below
> +			 * it so the bridge windows are allocated and programmed
> +			 * as well, not just the devices behind them.
> +			 */
> +			pci_assign_unassigned_bridge_resources(dev);

[Severity: High]
What happens if dev's own bridge window fails to fit in the parent
bridge's window?

On Thunderbolt switches, pci_bus_distribute_available_resources() often
gives all remaining parent window space to hotplug sibling ports on initial
scan.  If allocating dev's window then fails on round 1, fail_res->dev is
dev itself and fail_res->dev->bus is the non-root bus bridge->subordinate.

pci_prepare_next_assign_round(..., whole_subtree) then runs
pci_bus_release_bridge_resources() on bridge->subordinate, hardware-disabli=
ng
bridge and every sibling bridge behind it, and detaching bound drivers'
request_mem_region() resources so __release_region() leaks them on unbind.

Round 2 only reassigns dev->subordinate and dev, never bridge or its
siblings, leaving the parent switch port and all active sibling subtrees
permanently disabled.

[Severity: Medium]
Does calling pci_assign_unassigned_bridge_resources(dev) unconditionally
disrupt already-active non-hotplug bridges on the bus?

Unlike pciehp and shpchp, which only call it when an empty slot gains a
new device, acpiphp_native_scan_bridge() runs it for every non-hotplug
bridge on every ACPI Notify rescan (contrary to the commit message's claim
that only the bridge that gained a child is assigned).

__pci_bridge_assign_resources() unconditionally calls pci_setup_bridge(),
which writes 0 to PCI_PREF_LIMIT_UPPER32 in pci_setup_bridge_mmio_pref()
and 0x0000ffff to PCI_IO_BASE_UPPER16 in pci_setup_bridge_io(), briefly
closing live >4 GB prefetchable MMIO and 32-bit I/O windows in hardware.

__pci_setup_bridge() also overwrites PCI_BRIDGE_CONTROL with stale
bus->bridge_ctl, clobbering runtime changes such as PCI_BRIDGE_CTL_VGA
from pci_set_vga_state().  Finally, pci_reenable_device() and
pci_set_master() enable bus mastering even on still-empty bridges.

[Severity: Medium]
Can a failed child BAR allocation behind an already-active non-hotplug
bridge tear down its live window?

Previously, pci_bus_assign_resources(dev->subordinate) passed fail_head as
NULL and left existing windows alone.  Now, any unassigned child resource
that fails on round 1 (such as an optional ROM or SR-IOV BAR) is added to
fail_head by __assign_resources_sorted().

pci_prepare_next_assign_round(..., whole_subtree) then calls
pci_bridge_release_resources() on dev, disabling its active window in
hardware and detaching live sibling BARs and bound drivers'
request_mem_region() resources so __release_region() leaks them on unbind.

Round 2 then either relocates active BARs out from under bound drivers'
ioremap() mappings, or zeroes them via reset_resource() and leaves the
bridge window disabled if round 2 also fails.  This is why
pci_rescan_bus_bridge_resize() requires child devices to be removed first.

[Severity: Medium]
Is dev protected against runtime suspend while
pci_assign_unassigned_bridge_resources(dev) is running?

acpiphp_check_bridge() only holds pm_runtime_get_sync() on the root port,
and pci_scan_bridge_extend() drops pm_runtime_put(&dev->dev) before
returning without marking last_busy.  For a pcieport bridge with bridge_d3
enabled and child_count =3D=3D 0, pm_wq can run pci_pm_runtime_suspend():

CPU0                                  CPU1 (pm_wq)
pci_scan_bridge()
  pm_runtime_put(&dev->dev)
pci_assign_unassigned_bridge_resources()
  pci_setup_bridge()
    write PCI_PREF_LIMIT_UPPER32 =3D 0
                                      pci_pm_runtime_suspend()
                                        pci_save_state()  <-- torn window
                                        pci_finish_runtime_suspend()
  pci_reenable_device()
    pci_set_power_state(PCI_D0)       <-- D0 while RPM_SUSPENDED

pci_pm_runtime_suspend() runs without pci_lock_rescan_remove(), so it can
snapshot torn windows into saved_config_space[] or drop config writes in
D3cold.  Holding pm_runtime_get_sync(&dev->dev) across the call, as
pciehp_enable_slot() does, would prevent this.

[Severity: Low]
Could assigning each non-hotplug bridge's windows immediately inside the
for_each_pci_bridge() loop fragment alignment for later siblings?

If two previously empty non-hotplug bridges gain children in one rescan
and a smaller-alignment bridge precedes a larger-alignment one in a tight
aligned hole, assigning in bus-list order can misalign the remaining space
and fail the second bridge's window allocation.

Standard two-phase assignment (as in pci_assign_unassigned_bus_resources())
sizes all subordinate bridges first and then assigns windows in descending
alignment order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111803.3501=
0-1-loy.christoph@gmail.com?part=3D1

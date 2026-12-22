Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928550;
	b=KAadFwrxgQJcF8mSpL+lz4y0wDsvX9MlgPtWIhYhZWH45kxqsFP/R3Xui+AcWEAuZoTs
	 lUCAysk7cxmAghA4zVEUuPMzehQRntHMC0yg8G9aVMF8l9vU6PT44Pfv2YI/U1KV/nnfM
	 W9jYzGmMsP3aYJxr/b5j9J998XEkLMhTrejzJOoknPkGq4dN54RzMC3ffsPZk+Y7ftN9F
	 5JaAU9XgEWfc0A1pZsjWtcgzG/odvlnRivvoo6efivJaCXW5RBzKWZTo8EbFVaodV2Rm0
	 xKw5G4OwcDQjZRENrEqVwJGhXBLaj28PZVuwP7DH2ORopKTAtpc1I7cE9cAnOaye5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B0cl11wU1CS5RG/V5zw1lxe7ygeOu5/gXaYwT6Nxoc0=;
	b=L5ONTgmJ5us6si49bikVCkr9blU0E63a4KzZ1sNqCtFFnZAMrJZCGgQ8lHwIMQsSEoZk
	 aMRlaPq43uz2MrFoOrDz1uFre51OCQoniISplbc1mm50M8/C/peuWGJnksXwYq7sEuehW
	 puGezcn1hFQBQo9phJOz2IGpo3koTAmljMjR/PPwSi35JYYC29hWe6zejUhM83kBzQ6v8
	 WemFTBykHYegZdx/y1HRK64Ic1x/dxXpaqakAMlp35EF8AoBGDA+BvYkonQkFxgemb/LH
	 AQ+91IGTBoaTdPFJDcA+WqguLQpjMgZENArU5T5ibUUAiZH1dcWxyelNCL9lHUdfbLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f24YLo9S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A77606A333
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 08:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f24YLo9S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45BE91F000D9;
	Tue, 22 Dec 2026 08:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928550;
	bh=B0cl11wU1CS5RG/V5zw1lxe7ygeOu5/gXaYwT6Nxoc0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f24YLo9SA7gvgUltQ1OnlMzyaWsAShYStI1DvxDflpCyojWbzUuSzgUwMwb0PgTkv
	 9vFbbDZi3i8Reh266bY7lTiQH3kIlwZmZKvek9swnq/vYYtTlyeoEJtdGnVvP141cL
	 dRF1tDStZLxw5M+NUw6SyGrMM5PVfCI9aO+y84Lhvtn+TKmHmh63wYsIIHnt/1gZ0Z
	 M0J+B7fY4bOC5RbsZoJ4Bbi2xhi2veApshU/OX46NP8AYSrjRCbBAVpNwrrBYl63r3
	 W3qkyBUL/J87RAs1M081Bq3QVYd4SYQ+dyWSmhwVRUuSh/UylJRG89ZHQJjY7Glj4R
	 I1ZWx+15CHGzw==
Message-ID: <sashiko-outbox-284002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] PCI: Allow larger read requests on eligible
 pcie_bus_perf paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kai-Heng Feng" <kaihengf@nvidia.com>
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261222081254.35582-3-kaihengf@nvidia.com>
References: <20261222081254.35582-1-kaihengf@nvidia.com>
 <20261222081254.35582-3-kaihengf@nvidia.com>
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
Date: Tue, 22 Dec 2026 08:35:49 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] pci: __pcie_mf_mps() reads sibling DEVCTL without
  pci_cfg_access_lock()
- [Medium] pci: pcie_mf_mps() trylock contention silently downgrades
  MRRS to 128B
- [Medium] pci: __pcie_mf_mps() clamps isolated non-zero functions to
  128B MRRS
- [Medium] PCI: pcie_bus_configure_mps() reads raw MPS instead of
  effective ARI MPS
- [Medium] PCI: pcie_bus_configure_settings() races with
  pcie_set_readrq() on DEVCTL
- [Medium] pci: pcie_mrrs_path_limit() skips sibling checks when
  multifunction is 0
--

commit de8be9f03e305288771be96cea8786849eb65c6a
Author: Kai-Heng Feng <kaihengf@nvidia.com>

PCI: Allow larger read requests on eligible pcie_bus_perf paths

This commit allows PCIe performance mode (pci=3Dpcie_bus_perf) to raise MRRS
up to 4096 bytes when every receiver on the path can accept the largest
Completion the Root Port may send, splitting bus configuration into
separate MPS and MRRS passes and applying the same path-limit logic to
pcie_set_readrq().

Link: https://lore.kernel.org/linux-pci/20180123174821.GF5317@bhelgaas-glap=
top.roam.corp.google.com/
Link: https://lore.kernel.org/linux-pci/20260814134547.23148-1-kaihengf@nvi=
dia.com/
Link: https://lore.kernel.org/linux-pci/20260814140037.AF41C1F000E9@smtp.ke=
rnel.org/

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 1f02fc1000dcc..c4deda8162163 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c

[ ... ]

> @@ -5978,6 +5968,190 @@ int pcie_read_mps(struct pci_dev *dev)
>  	return mps <=3D pcie_supported_mps(dev) ? mps : 0;
>  }
> =20
> +/*
> + * An ARI receiver may be limited by its own MPSS or Function 0's
> + * configured MPS. A conventional multifunction device may use any
> + * Function's MPS to transmit or receive (PCIe r6.0, sec 2.2.2).
> + * Bound a conventional receiver by the smallest configured MPS and a
> + * transmitter by the largest supported MPS, accounting for possible
> + * later MPS changes.
> + */
> +static int __pcie_mf_mps(struct pci_dev *dev, int mps, bool tx)
> +{
> +	struct pci_bus *bus =3D dev->bus;
> +	u8 seen =3D BIT(PCI_FUNC(dev->devfn));
> +	int slot =3D PCI_SLOT(dev->devfn);
> +	struct pci_dev *fn;
> +	int i;
> +
> +	lockdep_assert_held(&pci_bus_sem);
> +
> +	if (pci_ari_enabled(bus)) {
> +		list_for_each_entry(fn, &bus->devices, bus_list)
> +			if (!fn->devfn && pci_is_pcie(fn) && !fn->is_virtfn)
> +				return min(pcie_supported_mps(dev),
> +					   pcie_read_mps(fn));
> +		return 0;
> +	}
> +
> +	list_for_each_entry(fn, &bus->devices, bus_list) {
> +		int other;
> +
> +		if (fn =3D=3D dev || PCI_SLOT(fn->devfn) !=3D slot)
> +			continue;
> +		seen |=3D BIT(PCI_FUNC(fn->devfn));
> +
> +		/* A VF shares its PF's MPS and has no MPS of its own. */
> +		if (fn->is_virtfn) {
> +			struct pci_dev *pf =3D pci_physfn(fn);
> +
> +			if (!pf || !pf->is_physfn || pf->bus !=3D bus ||
> +			    PCI_SLOT(pf->devfn) !=3D slot)
> +				return 0;
> +			continue;
> +		}
> +
> +		if (!pci_is_pcie(fn)) {
> +			/* A conventional Host Bridge has no PCIe MPS. */
> +			if (tx && (fn->class >> 8) =3D=3D PCI_CLASS_BRIDGE_HOST)
> +				continue;
> +			return 0;
> +		}
> +		other =3D tx ? pcie_supported_mps(fn) : pcie_read_mps(fn);
> +		if (!other)
> +			return 0;
> +		mps =3D tx ? max(mps, other) : min(mps, other);
> +	}

[Severity: Medium]
Can __pcie_mf_mps() read a sibling function's PCI_EXP_DEVCTL while that
sibling is in an FLR or SR-IOV config blackout window?

pcie_read_mps() uses pci_bus_read_config_word(), which does not check
block_cfg_access or take pci_cfg_access_lock().  Concurrent sibling resets
such as VFIO FLR (or sriov_enable()/sriov_disable()) hold
pci_cfg_access_lock(fn) without pci_bus_sem:

CPU0                              CPU1
vfio_exp_config_write(fn0)        pcie_set_readrq(fn1, 4096)
  pci_try_reset_function(fn0)       pcie_set_readrq_perf()
    pci_cfg_access_lock(fn0)          pcie_mf_mps()
    pcie_flr(fn0)                       down_read_trylock(&pci_bus_sem)
      write PCI_EXP_DEVCTL_BCR_FLR      __pcie_mf_mps()
      msleep(100)                         pcie_read_mps(fn0) <-- blackout

This issues a config read during the 100 ms FLR blackout window and can
read 0xffff or the transient 128-byte post-FLR default before state is
restored, silently clamping the active sibling's MRRS to 128 bytes.

> +	/* An unlisted Function can still receive traffic. */
> +	for (i =3D 0; i < 8; i++) {
> +		u32 id;
> +		int ret;
> +
> +		if (seen & BIT(i))
> +			continue;
> +		ret =3D pci_bus_read_config_dword(bus, PCI_DEVFN(slot, i),
> +						PCI_VENDOR_ID, &id);
> +		if (ret =3D=3D PCIBIOS_DEVICE_NOT_FOUND)
> +			continue;
> +		if (ret || !pci_empty_slot_id(id))
> +			return 0;
> +	}
> +	return seen & BIT(0) ? mps : 0;
> +}

[Severity: Medium]
Does returning 0 when Function 0 is absent regress MRRS on isolated
non-zero PCIe functions?

When hypervisor_isolated_pci_functions() is true (s390, LoongArch, and
Jailhouse), pci_scan_slot() probes non-zero functions without Function 0
and sets dev->multifunction =3D 1.  Even after the loop above confirms
Function 0 is absent, seen & BIT(0) is still 0, so pcie_mrrs_path_limit()
clamps MRRS to 128 bytes instead of keeping the device's MPS cap as
before.

> +static int pcie_mf_mps(struct pci_dev *dev, int mps, bool tx, bool bus_l=
ocked)
> +{
> +	if (bus_locked)
> +		return __pcie_mf_mps(dev, mps, tx);
> +
> +	/* A driver or a VFIO caller can already be walking the bus. */
> +	if (!down_read_trylock(&pci_bus_sem))
> +		return 0;
> +	mps =3D __pcie_mf_mps(dev, mps, tx);
> +	up_read(&pci_bus_sem);
> +	return mps;
> +}

[Severity: Medium]
If down_read_trylock(&pci_bus_sem) fails due to contention, should
pcie_mf_mps() really return 0 and clamp MRRS to 128 bytes?

Any unrelated pci_device_add() (such as hotplug or SR-IOV VF creation)
takes pci_bus_sem for writing, and down_read_trylock() fails whenever a
writer holds or is queued on the rwsem -- even if the caller already holds
a read lock, as in AER pcie_do_recovery() -> pci_walk_bridge() ->
qla2xxx_pci_slot_reset() -> pcie_set_readrq().

Conflating lock contention with an unsafe sibling MPS causes
pcie_set_readrq_perf() to program 128 bytes and return 0, so drivers never
retry; on hosts with no_inc_mrrs set, MRRS is then stuck at 128 bytes
permanently.

[ ... ]

> +			if (type =3D=3D PCI_EXP_TYPE_ROOT_PORT) {
> +				if (!allow_large || !pci_is_root_bus(pdev->bus))
> +					break;
> +
> +				/* Mixed MPS allows target-specific payloads. */
> +				if (pdev->multifunction)
> +					mps =3D pcie_mf_mps(pdev, pcie_supported_mps(pdev),
> +							  true, bus_locked);
> +				else if (pdev->devcap & PCI_EXP_DEVCAP_MIXED_MPS)
> +					mps =3D pcie_supported_mps(pdev);
> +				if (mps && mps <=3D limit)
> +					return 4096;
> +				break;
> +			}
> +
> +			if (type !=3D PCI_EXP_TYPE_UPSTREAM &&
> +			    type !=3D PCI_EXP_TYPE_DOWNSTREAM)
> +				return min(limit, mps);
> +		}
> +
> +		if (!pci_ari_enabled(pdev->bus) && pdev->multifunction) {
> +			mps =3D pcie_mf_mps(pdev, mps, false, bus_locked);
> +			if (!mps)
> +				return 128;
> +		}
> +		limit =3D min(limit, mps);
> +	}

[Severity: Medium]
Is pdev->multifunction reliable enough to gate the sibling checks in
pcie_mrrs_path_limit()?

Open Firmware PCI scanning in arch/powerpc/kernel/pci_of_scan.c and
arch/sparc/kernel/pci.c hardcodes dev->multifunction =3D 0 for all devices,
and direct pci_scan_single_device() callers such as octep_hp_enable_pdev()
bypass pci_scan_slot()'s multifunction override on non-zero functions
(where PCI_HEADER_TYPE_MFD is permitted to be 0).

When pdev->multifunction is 0 on a multifunction Root Port or endpoint,
pcie_mrrs_path_limit() skips pcie_mf_mps() and can raise MRRS to 4096
bytes despite a sibling Root Port with a larger MPSS or a sibling receiver
with a smaller MPS, risking Malformed TLP errors.

> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 6e7f683b6e16f..f4499fb9fceee 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c

[ ... ]

> +static int pcie_bus_configure_mps(struct pci_dev *dev, void *data)
> +{
> +	int mps, parent_mps;
> +
> +	/* MPS is reserved for VFs and comes from Function 0 for ARI. */
> +	if (!pci_is_pcie(dev) || dev->is_virtfn ||
> +	    (pci_ari_enabled(dev->bus) && dev->devfn))
> +		return 0;
> +
> +	mps =3D 128 << dev->pcie_mpss;
> +	if (pci_pcie_type(dev) !=3D PCI_EXP_TYPE_ROOT_PORT && dev->bus->self) {
> +		/* Walk top down to bound upstream TLPs by the parent's MPS. */
> +		parent_mps =3D pcie_read_mps(dev->bus->self);
> +		mps =3D min(mps, max(128, parent_mps));
> +	}

[Severity: Medium]
Should pcie_bus_configure_mps() use the parent's effective ARI MPS instead
of pcie_read_mps(dev->bus->self)?

Because this function skips writing PCI_EXP_DEVCTL_PAYLOAD for ARI
non-zero functions, an upstream bridge at a non-zero ARI function keeps
its reset-default, reserved, or stale local MPS while hardware uses
Function 0's MPS (as pcie_mrrs_path_limit() already accounts for via
pcie_effective_mps()).  Reading the raw local register can either throttle
downstream children to 128 bytes or program an MPS larger than the parent
bridge's effective receive MPS, risking Malformed TLPs on upstream writes.

[ ... ]

> @@ -3044,6 +3046,17 @@ void pcie_bus_configure_settings(struct pci_bus *b=
us)
>  		pci_walk_bus(bus, pcie_find_smpss, &smpss);
>  	}
> =20
> +	if (pcie_bus_config =3D=3D PCIE_BUS_PERFORMANCE) {
> +		guard(rwsem_read)(&pci_bus_sem);
> +		pcie_bus_configure_mps(bus->self, NULL);
> +		pci_walk_bus_locked(bus, pcie_bus_configure_mps, NULL);
> +
> +		/* Complete the MPS pass before inspecting receiver Functions. */
> +		pcie_write_mrrs(bus->self, NULL);
> +		pci_walk_bus_locked(bus, pcie_write_mrrs, NULL);
> +		return;
> +	}

[Severity: Medium]
Holding pci_bus_sem only for reading here does not exclude concurrent
pcie_set_readrq() callers -- can that race with the two-pass MPS/MRRS
update on PCI_EXP_DEVCTL?

Hotplug paths such as acpiphp enable_slot() call
pcie_bus_configure_settings() on a shared bus that may already have active
drivers or VFIO-assigned devices calling pcie_set_readrq() ->
pcie_set_readrq_perf(), which also takes pci_bus_sem only for reading.
Because pcie_capability_clear_and_set_word() on PCI_EXP_DEVCTL is
unlocked, concurrent RMW updates can clobber MPS after verification:

CPU0                              CPU1
enable_slot()                     vfio_exp_config_write()
  pcie_bus_configure_settings()     pcie_set_readrq()
    guard(rwsem_read)(&pci_bus_sem)   pcie_set_readrq_perf()
                                        read DEVCTL (old_mps)
    pcie_bus_configure_mps()
      pcie_set_mps(new_mps)
      verify pcie_read_mps()
                                        write DEVCTL (old_mps | new_mrrs)
                                          <-- reverts MPS to old_mps

In addition, CPU1 can inspect partially configured mid-Pass-1 MPS values
and widen MRRS beyond the final receiver MPS, and concurrent VFIO config
writes to PCI_EXP_DEVCTL can race unsynchronized inside
pcie_program_mrrs_range().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222081254.3558=
2-1-kaihengf@nvidia.com?part=3D3

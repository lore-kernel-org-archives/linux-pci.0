Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658862;
	b=mH5g6Ni61e9CoS7qyg7CcR1wWe3JKTulBNJ45FRF7pyzzh+FSKEUPWB82h655hRvuHLs
	 7b5S0BW0QSS/pOo5d8qnURo6gSFLIUdy3d9yST9+1bsy2BLQTduUgMc89zt4yH+bM8B7A
	 f8JOyFMcTgFh1/cvVOBS0GVZVx7IwkXgB/fAbrQSXyTpg2vZWOMaP0BNzmDrY3k6ds/4q
	 U+4TI/nJ82QBg53fWNwGL4Ds1zPqt6f0Xmj/ocgc8CzjsDfzETjdlehy9EaubboJFBupL
	 MRyYANdnmT+ODUK6k2PyVKOZX6YFIWBoxh17/OuFgn/bTH8AtSXxAzKMBcxizFvPWWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vgj1ONN4fQrKKZ8ASuYGCwXPjvdAAXyGwFUoeWfyJqM=;
	b=jDyQwX5lieVA+JcEcCZsoZDxPw9/u0Sw/Dg8mYw4KXetbz2ktiYDQj25Y35KlJAYCbik
	 d6cLZlC7JGR9qrv9d/TnnGYHvuvOpGQHUHT9HSf4pv+sFSaYnggdv8xcX/QxRuB4p+XqB
	 heBPwLwUFLRKKQNWen8Q/1mneXyT8IIkkVChl/C1SHlt0tGeQBRMiGBrIWZDYz7TtIc3i
	 sRgvfmXGFXGQyPuy/Z3g30q4p+87jh7j8dh5P/3LqzEzXutgouRKwEp2L+viXwVEgmev9
	 3OSxY4ErVEvB3IOHVskS3983KN1DfZb32JGlp13PmXdRxlxRrL7G1VrhzdZDJz2+V+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knYjotNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1119606A31D;
	Mon,  7 Dec 2026 15:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knYjotNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650F41F0093B;
	Mon,  7 Dec 2026 15:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658862;
	bh=vgj1ONN4fQrKKZ8ASuYGCwXPjvdAAXyGwFUoeWfyJqM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=knYjotNwDaGRJGAIwI12PUclmfJT5Yf4gkYhRYjq56+0brkQeYZJY7H58aLxrD8Ar
	 KnOUsne/NEtrcWVwp29ulo5Q5hItUN8EKBENIkx2Xc6KG8ZwKNumjvZVLya7S84CC4
	 MchbWbaaTucMhg0zCqyjiz5IWw2e78Y22J69HxTyLgwjAi0X5fOf/iRtV8rSF5LTpI
	 c6LVUQ+EgosExrWZsmq7QB3+OyoxUSQnvqTzO0DzxHTIGNyZIACQTEdy6hb7Jfbutj
	 dFAbebl5L8cfHVP60qDDY1nHna00G+ifvOEC/fzuNYHz+XruJGX1LlXSiUN7ZQtvrb
	 zMetN1XywPWYw==
Message-ID: <sashiko-outbox-254404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 12/14] vfio/pci: Add IV-ST TPH policy and
 TPH_PROGRAM batch programming support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: kvm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-13-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
 <20261207114818.44003-13-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:54:22 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] vfio/pci: vfio_tph_st_table_clear() disables TPH on MSI-X ST
  devices
- [Medium] vfio/pci: vfio_msi_disable() leaves stale tph_st_data causing
  TPH disable
- [Medium] vfio/pci: enabling IV-ST TPH in D3hot desyncs PCI_TPH_CTRL on
  D0 restore
- [Medium] vfio/pci: vfio_tph_config_write() drops ST mode written while
  disabled
- [Medium] vfio/pci: unbatched ST clear loops multiply PCI config ops
  and lock hold
- [Medium] vfio/pci: vfio_tph_config_write() enables TPH before clearing
  ST table
- [Medium] vfio/pci: cpuhp offline races with runtime resume leaving
  stale ST tags
- [Medium] vfio/pci: reset and SR-IOV D0 transitions skip
  vfio_pci_core_tph_flush_st()
- [Medium] vfio/pci: system suspend/resume desyncs secondary-CPU
  tph_st_data
- [Medium] vfio/pci: missed deferred TPH ST clears on reset, FLR, and
  SR-IOV D0 paths
- [Medium] vfio/pci: tph_opt_in check before vfio_check_feature() breaks
  FEATURE_PROBE
- [Medium] vfio/pci: MSI-X BAR mmap bypasses TPH_PROGRAM ST mediation
  under IV-ST
- [Medium] vfio/pci: cpus_read_lock() held across uncached ACPI _DSM
  loop in TPH_PROGRAM
- [Medium] vfio/pci: stale MSI-X ST tracking and ignored
  pcie_tph_set_st_entry() errors
- [Medium] vfio/pci: vfio_pci_core_feature_tph_program() ignores active
  TPH req type
- [Low] vfio/pci: vfio_tph_vcap_rewrite() evaluates ACPI _DSM under
  NO-ST policy
- [Low] vfio/pci: unsynchronized plain accesses to vdev->tph_opt_in
- [Low] vfio/pci: missing CPU access control in
  vfio_pci_tph_resolve_st_tag()
- [Low] vfio/pci: vfio_pci_tph_dev_init() eagerly allocates unaccounted
  ST state
--

commit 75f4a0d87e687fb763f789ad33ea56bb00e46366
Author: Chengwen Feng <fengchengwen@huawei.com>

vfio/pci: Add IV-ST TPH policy and TPH_PROGRAM batch programming support

This commit adds the VFIO_PCI_TPH_POLICY_IV_ST policy, introduces the
VFIO_DEVICE_FEATURE_TPH_PROGRAM ioctl for batch programming architected
steering tag (ST) entries, and registers a per-device CPU hotplug offline
callback to clear ST entries bound to offlined CPUs.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index 38f747de82d85..1bff03c4f5efd 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -722,6 +722,7 @@ static void vfio_lock_and_set_power_state(struct vfio=
_pci_core_device *vdev,
>  	}
> =20
>  	vfio_pci_set_power_state(vdev, state);
> +	vfio_pci_core_tph_flush_st(vdev);
>  	if (__vfio_pci_memory_enabled(vdev))
>  		vfio_pci_dma_buf_move(vdev, false);
>  	up_write(&vdev->memory_lock);

[Severity: Medium]
Can enabling IV-ST TPH while a NoSoftRst- device is in PCI_D3hot desync
hardware PCI_TPH_CTRL from pdev->tph_mode when returning to PCI_D0?

When entering PCI_D3hot with TPH disabled, pci_save_tph_state() leaves the
saved PCI_TPH_CTRL at 0.  If userspace then enables PCI_TPH_ST_IV_MODE while
in PCI_D3hot, vfio_tph_st_table_clear() marks tph_st_data[] as
VFIO_TPH_ST_DATA_NEED_CLEAR.  On D0 transition, vfio_pci_set_power_state()
calls pci_restore_tph_state(), which writes the stale 0 to hardware
PCI_TPH_CTRL, and vfio_pci_core_tph_flush_st() then calls
pcie_tph_set_st_entry() -> set_ctrl_reg_req_en(), restoring only REQ_EN
while leaving MODE_SEL at 0 (PCI_TPH_ST_NS_MODE) even though pdev->tph_mode
reports PCI_TPH_ST_IV_MODE.

[Severity: Medium]
Does placing vfio_pci_core_tph_flush_st() here and in
vfio_pci_core_runtime_resume() miss other PCI_D3hot-to-PCI_D0 transitions?

vfio_pci_ioctl_reset(), vfio_pci_dev_set_hot_reset(), and
vfio_pci_core_sriov_configure() all call vfio_pci_set_power_state(vdev,
PCI_D0) without calling vfio_pci_core_tph_flush_st().  If a mapped CPU went
offline while the device was in PCI_D3hot, those paths restore the stale ST
entries from pm_save and leave them active in D0 hardware with tph_st_data[]
stuck at VFIO_TPH_ST_DATA_NEED_CLEAR.

[ ... ]

> @@ -1135,6 +1136,16 @@ static void vfio_tph_vcap_rewrite(struct vfio_pci_=
core_device *vdev, int pos)
>  		val &=3D ~PCI_TPH_CAP_EXT_TPH;
>  	}
> =20
> +	if (!pcie_tph_dsm_supported(pdev)) {
> +		/*
> +		 * Mask IV/DS mode, ST location and ST size fields if
> +		 * DSM is not supported. So userspace only sees NO-ST
> +		 * capability.
> +		 */
> +		val &=3D ~(PCI_TPH_CAP_ST_IV | PCI_TPH_CAP_ST_DS |
> +			 PCI_TPH_CAP_LOC_MASK | PCI_TPH_CAP_ST_MASK);
> +	}
> +
>  	if (vdev->tph_policy =3D=3D VFIO_PCI_TPH_POLICY_NO_ST) {
>  		/*
>  		 * NO-ST policy: mask IV/DS mode, ST location and ST size fields.

[Severity: Low]
Why call pcie_tph_dsm_supported() before checking whether vdev->tph_policy
is VFIO_PCI_TPH_POLICY_NO_ST?

Under the default NO-ST policy, the very next if block masks the exact same
bits, so evaluating ACPI _DSM via acpi_check_dsm() on every TPH-capable
device open is unnecessary work under the global ACPICA interpreter lock.

[ ... ]

> +static void vfio_tph_st_table_clear(struct vfio_pci_core_device *vdev,
> +				    bool clear_hw)
> +{
> +	struct pci_dev *pdev =3D vdev->pdev;
> +	int ret =3D 0;
> +	int i;
> +
> +	if (vdev->tph_st_data =3D=3D NULL)
> +		return;
> +
> +	if (!clear_hw) {
> +		for (i =3D 0; i < vdev->tph_st_size; i++)
> +			WRITE_ONCE(vdev->tph_st_data[i], 0);
> +		return;
> +	}
> +
> +	if (pdev->current_state !=3D PCI_D0) {
> +		for (i =3D 0; i < vdev->tph_st_size; i++)
> +			WRITE_ONCE(vdev->tph_st_data[i],
> +				VFIO_TPH_ST_DATA_NEED_CLEAR);
> +		return;
> +	}
> +	for (i =3D 0; i < vdev->tph_st_size; i++) {
> +		ret =3D pcie_tph_set_st_entry(pdev, i, 0);
> +		if (ret !=3D 0)
> +			break;
> +	}
> +	for (i =3D 0; i < vdev->tph_st_size; i++)
> +		WRITE_ONCE(vdev->tph_st_data[i], 0);
> +}

[Severity: High]
Will vfio_tph_st_table_clear() silently disable TPH on devices whose ST
table is in the MSI-X table (PCI_TPH_LOC_MSIX)?

For PCI_TPH_LOC_MSIX devices, vdev->tph_st_size is the full hardware
pci_msix_vec_count(pdev).  When userspace enables TPH via PCI_TPH_CTRL
before allocating MSI-X vectors (or allocates fewer than all hardware
vectors), pci_msix_write_tph_tag() returns -ENXIO:

drivers/pci/msi/msi.c:pci_msix_write_tph_tag() {
	...
	if (!pdev->msix_enabled)
		return -ENXIO;

	virq =3D msi_get_virq(&pdev->dev, index);
	if (!virq)
		return -ENXIO;
	...
}

pcie_tph_set_st_entries() treats any error as fatal, logs a pci_err(), and
calls pcie_disable_tph(pdev), while vfio_tph_st_table_clear() discards ret.
Subsequent VFIO_DEVICE_FEATURE_TPH_PROGRAM calls then fail with -EINVAL.

[Severity: Medium]
Can this loop, along with the similar loops in vfio_pci_tph_cpuhp_offline()
and vfio_pci_core_tph_flush_st(), batch ST clears using
pcie_tph_set_st_entries() instead of calling pcie_tph_set_st_entry() one
entry at a time?

Each single-entry pcie_tph_set_st_entry() call toggles PCI_TPH_CTRL off and
back on and re-reads the TPH capability, turning a 2048-entry clear into up
to 16384 PCI config transactions while holding vdev->memory_lock for write
(and global cpu_hotplug_lock during CPU offline).

[ ... ]

> @@ -1222,9 +1272,12 @@ static int vfio_tph_config_write(struct vfio_pci_c=
ore_device *vdev, int pos,
> =20
>  	if (req =3D=3D PCI_TPH_REQ_TPH_ONLY || req =3D=3D PCI_TPH_REQ_EXT_TPH) {
>  		pcie_disable_tph(pdev);
> -		pcie_enable_tph_ext(pdev, mode, req);
> +		ret =3D pcie_enable_tph_ext(pdev, mode, req);
> +		if (ret =3D=3D 0)
> +			vfio_tph_st_table_clear(vdev, true);
>  	} else if (req =3D=3D PCI_TPH_REQ_DISABLE) {
>  		pcie_disable_tph(pdev);
> +		vfio_tph_st_table_clear(vdev, false);
>  	}

[Severity: Medium]
Does calling pcie_enable_tph_ext() before vfio_tph_st_table_clear() expose
stale Steering Tags to active DMA?

pcie_enable_tph_ext() immediately sets PCI_TPH_CTRL_REQ_EN in hardware
before any ST entries are zeroed, and each iteration of
vfio_tph_st_table_clear() re-enables REQ_EN after clearing a single entry
while entries i + 1 .. tph_st_size - 1 still hold stale tags, violating the
PCIe requirement to program ST entries while TPH is disabled.

[Severity: Medium]
Does vfio_tph_config_write() drop ST Mode Select when userspace writes it
while TPH Requester Enable is 0?

If software configures PCI_TPH_CTRL in two steps (setting PCI_TPH_ST_IV_MODE
with req =3D=3D PCI_TPH_REQ_DISABLE, then setting REQ_EN in a second write)=
, the
first write calls pcie_disable_tph() and never persists the mode in
hardware.  On the next read or sub-dword write, vfio_tph_config_read() and
the initial vfio_user_config_read() in vfio_tph_config_write() read 0 from
hardware and overwrite vdev->vconfig, causing pcie_enable_tph_ext() to
activate PCI_TPH_ST_NS_MODE instead of PCI_TPH_ST_IV_MODE.

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index 429fced126f28..c576a8d5b1f7e 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c

[ ... ]

> +static int vfio_pci_tph_cpuhp_offline(unsigned int cpu, struct hlist_nod=
e *node)
> +{
> +	struct vfio_pci_core_device *vdev =3D
> +		hlist_entry(node, struct vfio_pci_core_device, tph_cpuhp_node);
> +	bool has_match =3D false;
> +	int i, ret;
> +	u64 entry;
> +	u16 cmd;
> +
> +	if (vdev->tph_st_data =3D=3D NULL)
> +		return 0;
> +
> +	for (i =3D 0; i < vdev->tph_st_size; i++) {
> +		entry =3D READ_ONCE(vdev->tph_st_data[i]);
> +		has_match =3D entry & VFIO_TPH_ST_DATA_MAPPED &&
> +			    (entry & VFIO_TPH_ST_DATA_CPUMASK) =3D=3D cpu;
> +		if (has_match)
> +			break;
> +	}
> +	if (!has_match)
> +		return 0;
> +
> +	ret =3D pm_runtime_get_if_active(&vdev->pdev->dev);
> +	if (ret > 0) {
> +		cmd =3D vfio_pci_memory_lock_and_enable(vdev);
> +		for (i =3D 0; i < vdev->tph_st_size; i++) {
> +			entry =3D READ_ONCE(vdev->tph_st_data[i]);
> +			has_match =3D entry & VFIO_TPH_ST_DATA_MAPPED &&
> +				    (entry & VFIO_TPH_ST_DATA_CPUMASK) =3D=3D cpu;
> +			if (!has_match)
> +				continue;
> +
> +			if (vdev->pdev->current_state =3D=3D PCI_D0) {
> +				pcie_tph_set_st_entry(vdev->pdev, i, 0);
> +				WRITE_ONCE(vdev->tph_st_data[i], 0);
> +			} else {
> +				WRITE_ONCE(vdev->tph_st_data[i],
> +					VFIO_TPH_ST_DATA_NEED_CLEAR);
> +			}
> +		}
> +		vfio_pci_memory_unlock_and_restore(vdev, cmd);
> +		pm_runtime_put(&vdev->pdev->dev);
> +	} else {
> +		down_write(&vdev->memory_lock);
> +		for (i =3D 0; i < vdev->tph_st_size; i++) {
> +			entry =3D READ_ONCE(vdev->tph_st_data[i]);
> +			has_match =3D entry & VFIO_TPH_ST_DATA_MAPPED &&
> +				    (entry & VFIO_TPH_ST_DATA_CPUMASK) =3D=3D cpu;
> +			if (!has_match)
> +				continue;
> +			WRITE_ONCE(vdev->tph_st_data[i],
> +				   VFIO_TPH_ST_DATA_NEED_CLEAR);
> +		}
> +		up_write(&vdev->memory_lock);
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Can vfio_pci_tph_cpuhp_offline() race with runtime resume and leave stale
offlined-CPU Steering Tags active in D0 hardware?

rpm_resume() keeps runtime_status at RPM_RESUMING until after
vfio_pci_core_runtime_resume() returns:

CPU0                                CPU1
rpm_resume()
  runtime_status =3D RPM_RESUMING
  vfio_pci_core_runtime_resume()
    down_write(&vdev->memory_lock)
    vfio_pci_core_tph_flush_st()
    up_write(&vdev->memory_lock)
                                    vfio_pci_tph_cpuhp_offline()
                                      pm_runtime_get_if_active() -> 0
                                      down_write(&vdev->memory_lock)
                                      tph_st_data[i] =3D NEED_CLEAR
                                      up_write(&vdev->memory_lock)
  runtime_status =3D RPM_ACTIVE       <-- stale ST left active in D0 hw

The same else branch is also taken when runtime PM is disabled
(pm_runtime_get_if_active() returns -EINVAL), where no runtime resume will
run to flush VFIO_TPH_ST_DATA_NEED_CLEAR.

[Severity: Medium]
Does system suspend/resume desync secondary-CPU entries in
vdev->tph_st_data[]?

During suspend, device_suspend_late() calls pm_runtime_disable(),
dpm_suspend_noirq() saves the active ST entries via pci_save_tph_state(),
and pm_sleep_disable_secondary_cpus() then offlines secondary CPUs.  In
vfio_pci_tph_cpuhp_offline(), pm_runtime_get_if_active() returns -EINVAL and
overwrites those VFIO_TPH_ST_DATA_MAPPED entries with
VFIO_TPH_ST_DATA_NEED_CLEAR.  On resume, pci_restore_tph_state() restores
the ST entries in hardware while vfio_pci_pm_ops has no system resume
callback, so those CPUs lose tracking for later hot-unplug and the next D0
flush will zero ST entries for still-online CPUs.

[Severity: Medium]
Can tearing down MSI-X vectors via VFIO_DEVICE_SET_IRQS leave stale entries
in vdev->tph_st_data[] that later cause vfio_pci_tph_cpuhp_offline() to
disable TPH?

vfio_msi_disable() frees all MSI-X vectors without clearing
vdev->tph_st_data[].  When a previously mapped CPU later goes offline,
pcie_tph_set_st_entry() fails with -ENXIO on the unallocated MSI-X vector
and calls pcie_disable_tph(pdev), while this function ignores the error and
only clears slot i, leaving remaining tph_st_data[] entries out of sync with
the disabled hardware state.

[ ... ]

> +void vfio_pci_core_tph_flush_st(struct vfio_pci_core_device *vdev)
> +{
> +	u16 cmd =3D 0;
> +	u64 entry;
> +	int i;
> +
> +	if (vdev->tph_st_data =3D=3D NULL)
> +		return;
> +
> +	for (i =3D 0; i < vdev->tph_st_size; i++) {
> +		entry =3D READ_ONCE(vdev->tph_st_data[i]);
> +		if (entry =3D=3D VFIO_TPH_ST_DATA_NEED_CLEAR)
> +			break;
> +	}
> +	if (i =3D=3D vdev->tph_st_size)
> +		return;
> +
> +	if (vdev->pdev->current_state !=3D PCI_D0)
> +		return;
> +
> +	pci_read_config_word(vdev->pdev, PCI_COMMAND, &cmd);
> +	if (!(cmd & PCI_COMMAND_MEMORY))
> +		pci_write_config_word(vdev->pdev, PCI_COMMAND,
> +				      cmd | PCI_COMMAND_MEMORY);
> +	for (i =3D 0; i < vdev->tph_st_size; i++) {
> +		entry =3D READ_ONCE(vdev->tph_st_data[i]);
> +		if (entry =3D=3D VFIO_TPH_ST_DATA_NEED_CLEAR) {
> +			pcie_tph_set_st_entry(vdev->pdev, i, 0);
> +			WRITE_ONCE(vdev->tph_st_data[i], 0);
> +		}
> +	}
> +	if (!(cmd & PCI_COMMAND_MEMORY))
> +		pci_write_config_word(vdev->pdev, PCI_COMMAND, cmd);
> +}

[Severity: Medium]
Should vfio_pci_core_tph_flush_st() and vfio_pci_tph_cpuhp_offline() check
the return value of pcie_tph_set_st_entry(), and should vfio_msi_disable()
clear vdev->tph_st_data[] on PCI_TPH_LOC_MSIX devices?

If userspace disables MSI-X or re-enables it with fewer vectors while TPH
remains active, vdev->tph_st_data[] retains stale CPU mappings for the freed
vectors.  When a deferred clear runs here (or on CPU offline),
pcie_tph_set_st_entry() hits -ENXIO, disables TPH across the entire device,
and because the error is ignored the loop continues and leaves entries for
other CPUs uncleared in vdev->tph_st_data[].

[ ... ]

> +static bool vfio_pci_tph_has_architected_st(struct vfio_pci_core_device =
*vdev)
> +{
> +	u32 loc =3D vdev->tph_vcap & PCI_TPH_CAP_LOC_MASK;
> +
> +	return (loc =3D=3D PCI_TPH_LOC_CAP || loc =3D=3D PCI_TPH_LOC_MSIX) &&
> +		vdev->tph_st_size > 0;
> +}

[Severity: Medium]
Does exposing IV-ST for PCI_TPH_LOC_MSIX devices allow userspace to bypass
VFIO_DEVICE_FEATURE_TPH_PROGRAM via MSI-X BAR mmap?

vfio_pci_core_mmap() still maps the MSI-X BAR writable to userspace
(VFIO_REGION_INFO_CAP_MSIX_MAPPABLE) without excluding MSI-X table pages.
Once IV-ST mode is enabled, userspace can write arbitrary 16-bit Steering
Tags directly into PCI_MSIX_ENTRY_CTRL_ST via MMIO stores, bypassing ACPI
_DSM validation, vdev->tph_st_data[] tracking, CPU-offline clearing, and the
kernel's cached msi_desc->pci.msix_ctrl.

> +static int vfio_pci_tph_dev_init(struct vfio_pci_core_device *vdev)
> +{
> +	bool has_arch_st;
> +	u32 st_size;
> +	int ret;
> +
> +	vdev->tph_opt_in =3D 0;
> +	vdev->tph_st_data =3D NULL;
> +	vdev->tph_st_size =3D vfio_pci_tph_get_st_table_size(vdev);
> +
> +	has_arch_st =3D vfio_pci_tph_has_architected_st(vdev);
> +	if (!has_arch_st)
> +		return 0;
> +
> +	st_size =3D vdev->tph_st_size;
> +	vdev->tph_st_data =3D kcalloc(st_size, sizeof(*vdev->tph_st_data),
> +				   GFP_KERNEL);
> +	if (vdev->tph_st_data =3D=3D NULL)
> +		return -ENOMEM;
> +
> +	ret =3D cpuhp_state_add_instance_nocalls(vfio_tph_cpuhp_state,
> +					       &vdev->tph_cpuhp_node);

[Severity: Low]
Should vdev->tph_st_data use GFP_KERNEL_ACCOUNT, and can allocation and
cpuhp registration be deferred until VFIO_DEVICE_FEATURE_TPH opt-in?

This allocates up to 16 KiB per open device without memcg accounting,
contrary to commit 0886196ca881 ("vfio: Use GFP_KERNEL_ACCOUNT for userspace
persistent allocations").  Registering a cpuhp instance on every open also
causes vfio_pci_tph_cpuhp_offline() to scan up to 2048 entries per device
under cpu_hotplug_lock even for devices that never opt into TPH.

[ ... ]

> +static int vfio_pci_tph_resolve_st_tag(struct pci_dev *pdev, u32 src_bit=
s,
> +				       u32 src_handle, bool extended, u16 *st)
> +{
> +	u8 req_type =3D extended ? PCI_TPH_REQ_EXT_TPH : PCI_TPH_REQ_TPH_ONLY;
> +	u32 cpu_srcs =3D VFIO_DEVICE_TPH_SRC_CPU_VOLATILE |
> +		       VFIO_DEVICE_TPH_SRC_CPU_PERSISTENT;
> +	int ret =3D 0;
> +
> +	if ((src_bits & cpu_srcs) &&
> +		(src_handle >=3D nr_cpu_ids || !cpu_online(src_handle))) {
> +		*st =3D 0;
> +		return -EINVAL;
> +	}

[Severity: Low]
Should vfio_pci_tph_resolve_st_tag() restrict which host CPUs an
unprivileged VFIO user can target?

Only checking nr_cpu_ids and cpu_online() lets a cpuset-restricted tenant
program Steering Tags targeting arbitrary host or co-tenant CPUs, enabling
cross-tenant cache injection and thrashing.  For comparison,
drivers/infiniband/core/uverbs_std_types_dmah.c checks
cpumask_test_cpu(dmah->cpu_id, current->cpus_ptr) (though VFIO would need to
account for multi-threaded VMMs where the emulator thread's affinity differs
from vCPU threads).

[ ... ]

> +static int vfio_pci_core_feature_tph_program(struct vfio_pci_core_device=
 *vdev,
> +			u32 flags,
> +			struct vfio_device_feature_tph_program __user *arg,
> +			size_t argsz)
> +{
> +	struct vfio_device_feature_tph_program program;
> +	u32 user_flags, src_mask, st_size;
> +	struct pci_dev *pdev =3D vdev->pdev;
> +	bool extended, stop_on_zero;
> +	u32 *src_handle =3D NULL;
> +	u16 *tags =3D NULL;
> +	int ret, i, k;
> +	u16 cmd;
> +
> +	if (!vdev->tph_opt_in ||
> +		!vfio_pci_tph_has_architected_st(vdev))
> +		return -EOPNOTSUPP;
> +
> +	ret =3D vfio_check_feature(flags, argsz, VFIO_DEVICE_FEATURE_SET,
> +				 sizeof(program));
> +	if (ret !=3D 1)
> +		return ret;

[Severity: Medium]
Does checking !vdev->tph_opt_in before vfio_check_feature() break
VFIO_DEVICE_FEATURE_PROBE?

Probing VFIO_DEVICE_FEATURE_TPH_PROGRAM before opting in via
VFIO_DEVICE_FEATURE_TPH SET returns -EOPNOTSUPP even on devices that support
architected ST programming, and probing with VFIO_DEVICE_FEATURE_GET returns
-EOPNOTSUPP instead of -EINVAL.  Moving the !vdev->tph_opt_in check after
vfio_check_feature() matches vfio_pci_core_feature_tph().

[Severity: Low]
Is there a data race on vdev->tph_opt_in between concurrent ioctl calls?

vfio_ioctl_device_feature() runs without a per-device lock, so the unlocked
write vdev->tph_opt_in =3D 1 in vfio_pci_core_feature_tph() races with plain
reads here and in vfio_tph_config_write().  Using WRITE_ONCE()/READ_ONCE()
would avoid KCSAN warnings.

[ ... ]

> +	cpus_read_lock();
> +
> +	for (i =3D 0; i < program.count; i++) {
> +		ret =3D vfio_pci_tph_resolve_st_tag(pdev, user_flags,
> +						  src_handle ? src_handle[i] : 0,
> +						  extended, &tags[i]);
> +		if (ret =3D=3D 0 && !(stop_on_zero && tags[i] =3D=3D 0))
> +			continue;
> +		if (!stop_on_zero) {
> +			cpus_read_unlock();
> +			goto out;
> +		}
> +		ret =3D 0;
> +		break;
> +	}
> +	if (i =3D=3D 0) {
> +		cpus_read_unlock();
> +		goto out;
> +	}
> +
> +	cmd =3D vfio_pci_memory_lock_and_enable(vdev);
> +	if (vdev->pdev->current_state !=3D PCI_D0) {
> +		ret =3D -EIO;
> +		vfio_pci_memory_unlock_and_restore(vdev, cmd);
> +		cpus_read_unlock();
> +		goto out;
> +	}
> +	if (pcie_tph_get_enabled_mode(vdev->pdev) <=3D PCI_TPH_ST_NS_MODE) {
> +		ret =3D -EINVAL;
> +		vfio_pci_memory_unlock_and_restore(vdev, cmd);
> +		cpus_read_unlock();
> +		goto out;
> +	}

[Severity: Medium]
Can holding global cpus_read_lock() across this uncached ACPI _DSM loop
stall CPU hotplug and other readers system-wide?

Each call to vfio_pci_tph_resolve_st_tag() -> tph_invoke_dsm() executes two
ACPI _DSM AML evaluations (acpi_check_dsm() and acpi_evaluate_dsm()), up to
4096 AML evaluations for a 2048-entry table without deduplicating repeated
CPU IDs.  Checking D0 state and enabled TPH mode before the loop and
deduplicating CPU lookups would avoid unnecessary AML work under
cpus_read_lock().

[Severity: Medium]
Should this check verify that the active TPH requester type matches
VFIO_DEVICE_TPH_EXTENDED under vdev->memory_lock?

VFIO_DEVICE_TPH_EXTENDED is validated only against static
pcie_ext_tph_supported(), and under vdev->memory_lock only
pcie_tph_get_enabled_mode() is checked.  If hardware is enabled in 8-bit
PCI_TPH_REQ_TPH_ONLY mode (or switches from EXT_TPH to TPH_ONLY concurrently
before memory_lock is acquired), 16-bit extended tags are written into the
ST table and silently truncated to their lower byte by hardware.

> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index 17c4ad490dc2c..1669753310a3f 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h

[ ... ]

> @@ -179,6 +185,7 @@ long vfio_pci_core_ioctl(struct vfio_device *core_vde=
v, unsigned int cmd,
>  		unsigned long arg);
>  int vfio_pci_core_ioctl_feature(struct vfio_device *device, u32 flags,
>  				void __user *arg, size_t argsz);
> +void vfio_pci_core_tph_flush_st(struct vfio_pci_core_device *vdev);
>  int vfio_pci_ioctl_get_region_info(struct vfio_device *core_vdev,
>  				   struct vfio_region_info *info,
>  				   struct vfio_info_cap *caps);

[Severity: Medium]
Should vfio_pci_core_tph_flush_st() be called from
vfio_pci_set_power_state() (and after FLR) and declared in
drivers/vfio/pci/vfio_pci_priv.h instead of this public header?

Calling vfio_pci_core_tph_flush_st() only in vfio_lock_and_set_power_state()
and vfio_pci_core_runtime_resume() misses D3-to-D0 transitions in
vfio_pci_ioctl_reset(), vfio_pci_dev_set_hot_reset(),
vfio_pci_core_sriov_configure(), and config-space FLR writes
(vfio_exp_config_write() / vfio_af_config_write()), leaving deferred
VFIO_TPH_ST_DATA_NEED_CLEAR entries unflushed in D0 hardware.  In addition,
vfio_pci_core_tph_flush_st() has no EXPORT_SYMBOL_GPL and is only used
internally within vfio_pci_core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com?part=3D12

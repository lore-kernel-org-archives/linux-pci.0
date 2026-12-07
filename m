Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656823;
	b=OULuQVo5arFf2aeFE6c4LhXGODvTfICNhLihn+RaOf/6XLtt36iUs6wd+2UjgVZwaAsy
	 H7VlHKMU7fg4jBPBVBA39C4AbKZsnwXIKpIuwuCmHWt1krhnChGXzEM3lml7RAq2xENVw
	 Qwo9ePsGJFQXhTJmLJfMXBWTDNCVXxYVESW/8tLZO76R8mixR3l+UOubRZOPPxOJnj3Nj
	 xMw3A0IQxK8FJgvRTYJJHk7GKYaM11FePmwVf6T4v8X6JwKlqVd7qCx1UyOd3VdT7GDTg
	 wdJJ2vfsDDEa7S0iNkkdycMQPbm4peql3j1f/zA16mzC2A1a6+mHc1oXv56TDX22BbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656823;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KXMakJNQhDmEl4gFGpMeaCnvM/yrjAPmor/eqZND2zU=;
	b=HhovprH+TkVZ57O9Fu7MLZNJaO3pPbLWB1Qbcov3lsQNuYuJ/zD6EcopWR15a0pUhpAC
	 b4kRw8bKtSkho6kwQtgSVahgGAqofiacns1zSTVyxCLiKbRNiczxgWXZ9E14AV0RJ0B29
	 BbCl6+hYXUVGem0QZCSU76OL17ynZReg+lIzpwBcKn9KSCDESx4bgrUiZK7IREHrSM/rA
	 Xx8equE9WWtABrJnEqKzgf/LgifafxZh6+6dEfTCcafoAUP8LoBQX/+F5hywFZQOEUZAe
	 5NXtNbOOdtLEyWLvRmxQMD9Itdskj615j4wKID5zGOZZ7tK+D3ukNG+sl1aclJcTm6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaM+S8aH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4389C606A685;
	Mon,  7 Dec 2026 15:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaM+S8aH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1611F0093B;
	Mon,  7 Dec 2026 15:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656823;
	bh=KXMakJNQhDmEl4gFGpMeaCnvM/yrjAPmor/eqZND2zU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LaM+S8aHAEV9g3JSVGADwTIqqR/1kMEBctpyVx+r2MIZIqcflLu0atBbX77L3/QCX
	 cVulsirQBWjobgDs9WzVDsw6Zxuw0pYzDfMfx3scHla8EIatvIYLoQdWS18dDRBYU3
	 E0vVhQkxmWtcY86HDwzq96ZqrpEfVg7cAr+RYlPuRSmWf1iJ0j7cuf/J8bZrKHL1wy
	 XXbNl11Fx/F7dTZtOt+hL3TiVtkTacACX5DgaNr6n7xlJYjwkf5PS5imm7P4/4GKIz
	 n3/SbfBNArKRSxnpuXs/f7SIfzTN1cAXLR5qRTDOU08eLLKQY8DM1+3tOZB/qxP5Uc
	 tG08knyYzEk0g==
Message-ID: <sashiko-outbox-254340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 11/14] vfio/pci: Add basic NO-ST TPH VFIO device
 feature support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: kvm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-12-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
 <20261207114818.44003-12-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:20:22 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] vfio/pci: vfio_tph_config_write() clobbers PCI_COMMAND via
  memory_lock helper
- [Medium] vfio/pci: vfio_tph_config_write() ignores config read errors
  and returns count
- [Medium] vfio/pci: vfio_tph_config_write() cannot disable pre-existing
  hardware TPH
- [Medium] vfio/pci: vfio_tph_config_write() races with PCI resets on
  TPH state
- [Medium] vfio/pci: VFIO_DEVICE_FEATURE_TPH ignores pci=3Dnotph and
  silently fails
- [Medium] vfio/pci: VFIO_DEVICE_FEATURE_TPH GET gated behind
  irreversible SET opt-in
- [Low] vfio/pci: data race on vdev->tph_opt_in across ioctl and config
  write
--

commit a2a4a0578d2eca2a91965dec60fcc81fb0e86609
Author: Chengwen Feng <fengchengwen@huawei.com>

vfio/pci: Add basic NO-ST TPH VFIO device feature support

This commit adds basic PCIe TPH support restricted to NO-ST mode, including
a tph_policy module parameter, virtualized TPH extended capability handling,
and the VFIO_DEVICE_FEATURE_TPH ioctl for opt-in and capability queries.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index 9914f3ac69aef..38f747de82d85 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c

[ ... ]

> +static int vfio_tph_config_write(struct vfio_pci_core_device *vdev, int =
pos,
> +				 int count, struct perm_bits *perm,
> +				 int offset, __le32 val)
> +{
> +	u16 start =3D vfio_find_cap_start(vdev, pos);
> +	struct pci_dev *pdev =3D vdev->pdev;
> +	u8 mode, org_mode, req, org_req;
> +	u32 org_ctrl, new_ctrl, cap;
> +	__le32 ctrl_val =3D 0;
> +	u16 cmd;
> +	int ret;
> +
> +	if (!vdev->tph_opt_in || offset >=3D PCI_TPH_BASE_SIZEOF ||
> +		offset < PCI_TPH_CTRL)
> +		return count;
> +
> +	cmd =3D vfio_pci_memory_lock_and_enable(vdev);

[Severity: High]
Can vfio_pci_memory_lock_and_enable() and vfio_pci_memory_unlock_and_restor=
e()
clobber concurrent PCI_COMMAND updates here?

vfio_tph_config_write() does not hold vdev->igate or vdev->irqlock, and
vfio_pci_memory_unlock_and_restore() unconditionally writes back the full
16-bit PCI_COMMAND snapshot even when PCI_COMMAND_MEMORY was already set:

CPU0 (vfio_tph_config_write)       CPU1 (<hardirq> vfio_intx_handler)
vfio_pci_memory_lock_and_enable()
  down_write(&vdev->memory_lock)
  pci_read_config_word(PCI_COMMAND)
                                   spin_lock(&vdev->irqlock)
                                   pci_check_and_mask_intx()
                                     sets PCI_COMMAND_INTX_DISABLE
                                     ctx->masked =3D true
                                   spin_unlock(&vdev->irqlock)
vfio_pci_memory_unlock_and_restore()
  pci_write_config_word(PCI_COMMAND, cmd)  <-- clears INTX_DISABLE

Clearing PCI_COMMAND_INTX_DISABLE while ctx->masked remains true unmasks an
asserted level-triggered INTx line, causing subsequent interrupts to return
IRQ_NONE and trigger an unhandled interrupt storm on a potentially shared
host IRQ line.

Restoring the stale word can also overwrite concurrent 1-byte writes to
PCI_COMMAND + 1 in vfio_basic_config_write(), which bypass vdev->memory_loc=
k.
In addition, vfio_pci_memory_lock_and_enable() forces PCI_COMMAND_MEMORY on
even when userspace has disabled memory decoding or transitioned the device
to D3hot, although vfio_tph_config_write() only accesses PCIe config space.

> +	/*
> +	 * Synchronize the CTRL value of the hardware to the virt. Otherwise,
> +	 * the value will be inconsistent when the device is reset.
> +	 */
> +	vfio_user_config_read(pdev, start + PCI_TPH_CTRL, &ctrl_val, 4);
> +	vfio_default_config_write(vdev, start + PCI_TPH_CTRL, 4, perm,
> +				  PCI_TPH_CTRL, ctrl_val);
> +	org_ctrl =3D le32_to_cpu(ctrl_val);
> +
> +	/* Do write operation to virt. */
> +	ret =3D vfio_default_config_write(vdev, pos, count, perm, offset, val);
> +	if (ret !=3D count)
> +		goto out;

[Severity: Medium]
Should the return value of vfio_user_config_read() be checked, and should
errors be propagated instead of returning count at out:?

On a PCI config read failure (for example during surprise hot-unplug or link
down), pci_user_read_config_dword() sets ctrl_val to 0xffffffff and returns=
 a
negative errno.  Writing that error response into vdev->vconfig seeds
org_ctrl and vconfig with MODE_SEL=3D7 and REQ_EN=3DPCI_TPH_REQ_EXT_TPH, so=
 a
partial 1-byte write to byte 0 can merge with it and trigger a spurious
pcie_enable_tph_ext() call.

When vfio_default_config_write() fails (ret !=3D count), jumping to out: al=
so
discards ret and returns count to userspace instead of the error code.

[ ... ]

> +	org_req =3D FIELD_GET(PCI_TPH_CTRL_REQ_EN_MASK, org_ctrl);
> +	org_mode =3D FIELD_GET(PCI_TPH_CTRL_MODE_SEL_MASK, org_ctrl);
> +	if (req =3D=3D org_req && mode =3D=3D org_mode)
> +		goto out; /* No change to requester type or ST mode. */
> +
> +	if (req =3D=3D PCI_TPH_REQ_TPH_ONLY || req =3D=3D PCI_TPH_REQ_EXT_TPH) {
> +		pcie_disable_tph(pdev);
> +		pcie_enable_tph_ext(pdev, mode, req);
> +	} else if (req =3D=3D PCI_TPH_REQ_DISABLE) {
> +		pcie_disable_tph(pdev);
> +	}

[Severity: Medium]
Can userspace disable hardware TPH if the device enters VFIO with
PCI_TPH_CTRL already enabled?

pci_tph_init() leaves pdev->tph_enabled at 0 without clearing hardware
PCI_TPH_CTRL, and pcie_disable_tph() returns early whenever
!pdev->tph_enabled.  On a device without working function reset, both
vfio_pci_core_enable() and a userspace write of PCI_TPH_REQ_DISABLE leave
hardware TPH stuck enabled, and the req =3D=3D org_req && mode =3D=3D org_m=
ode check
also prevents re-enabling to resync pdev->tph_enabled.

> +out:
> +	vfio_pci_memory_unlock_and_restore(vdev, cmd);
> +	return count;
> +}

[Severity: Medium]
Does vfio_tph_config_write() race with external PCI resets on pdev->tph_ena=
bled
and hardware PCI_TPH_CTRL?

vfio_tph_config_write() mutates pdev->tph_enabled and issues raw config
writes without holding pci_cfg_access_lock(pdev), while reset_store() ->
pci_reset_function() does not acquire vdev->memory_lock:

CPU0 (vfio_tph_config_write)       CPU1 (reset_store)
vfio_user_config_read()
                                   pci_reset_function()
                                     device_lock()
                                     pci_cfg_access_lock()
                                     pci_save_tph_state()
                                       sees tph_enabled =3D=3D 0, skips save
                                     __pci_reset_function_locked()
pcie_enable_tph_ext()
  writes PCI_TPH_CTRL during reset
  sets pdev->tph_enabled =3D 1
                                     pci_restore_tph_state()
                                       sees tph_enabled =3D=3D 1
                                       restores unsaved 0  <-- HW disabled

This allows raw PCI_TPH_CTRL and PCI_COMMAND writes during an active reset
and leaves pdev->tph_enabled out of sync with hardware.  Acquiring
pci_cfg_access_lock(pdev) around the TPH update would serialize against PCI
core resets.

[ ... ]

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index 919d400350c25..429fced126f28 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c

[ ... ]

> +static int vfio_pci_core_feature_tph(struct vfio_pci_core_device *vdev,
> +				     u32 flags,
> +				     struct vfio_device_feature_tph __user *arg,
> +				     size_t argsz)
> +{
> +	struct vfio_device_feature_tph tph;
> +	int ret;
> +
> +	if (!pcie_std_tph_supported(vdev->pdev))
> +		return -EOPNOTSUPP;

[Severity: Medium]
Should this also reject TPH when the host booted with pci=3Dnotph?

pci_tph_init() populates pdev->tph_max_type without checking
pci_tph_disabled, so pcie_std_tph_supported() still returns true under
pci=3Dnotph.  VFIO_DEVICE_FEATURE_TPH then allows PROBE, SET, and GET to
succeed and virtualized PCI_TPH_CAP still advertises TPH, while every
subsequent PCI_TPH_CTRL write calls pcie_enable_tph_ext(), which returns
-EINVAL that vfio_tph_config_write() discards, silently leaving TPH disable=
d.

> +	ret =3D vfio_check_feature(flags, argsz,
> +			VFIO_DEVICE_FEATURE_GET | VFIO_DEVICE_FEATURE_SET,
> +			sizeof(tph));
> +	if (ret !=3D 1)
> +		return ret;
> +
> +	if (copy_from_user(&tph, arg, sizeof(tph)))
> +		return -EFAULT;
> +
> +	if (flags & VFIO_DEVICE_FEATURE_SET) {
> +		if (tph.flags !=3D 0)
> +			return -EINVAL;
> +		vdev->tph_opt_in =3D 1;
> +		return 0;
> +	}

[Severity: Low]
Is there a data race on vdev->tph_opt_in between SET and concurrent GET or
PCI_TPH_CTRL writes?

vfio_device_fops_unl_ioctl() and vfio_device_fops_write() can run
concurrently on the same device fd without a shared lock, so this plain sto=
re
races with the plain loads on GET and in vfio_tph_config_write() and will
trigger KCSAN warnings.  Using WRITE_ONCE() and READ_ONCE() would avoid the
unmarked race.

> +	if (!vdev->tph_opt_in)
> +		return -EINVAL;
> +
> +	tph.flags =3D vfio_pci_tph_get_capability(vdev);
> +
> +	return copy_to_user(arg, &tph, sizeof(tph)) ? -EFAULT : 0;
> +}

[Severity: Medium]
Should VFIO_DEVICE_FEATURE_TPH GET be allowed before SET opt-in?

VFIO_DEVICE_FEATURE_TPH advertises GET support on PROBE, yet GET returns
-EINVAL until userspace performs the irreversible one-shot SET opt-in, which
immediately unlocks PCI_TPH_CTRL config-space writes for the lifetime of the
open fd.  Because vfio_pci_tph_get_capability() only reads static device
capabilities, gating GET behind SET locks into the UAPI that userspace cann=
ot
inspect VFIO-usable TPH capabilities before deciding whether to opt in.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com?part=3D11

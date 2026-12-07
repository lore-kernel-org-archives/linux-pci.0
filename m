Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660325;
	b=XU8kEbfKXgcbmbGUxm2lBrlrmBaumGkwyIwexcwyGXSPwhEe3MmntsXQd94gqQ4g2z5U
	 /5Km/EILWRlkg09vsDkNsH/nQeeqKCsUdxsztKTWrS0LyyaY0EVzqJz206jCvVU43xXfR
	 OO9IGDdC7o3evQ1i0UmoZd8chZHlEhEPYgJTgRGJ42ELqkPtIFrMoT9y3xDEQqjZ3ZHhh
	 aDk8mSWPcuG6Wb3odq4o5TyrLQea5bq+73kFZ2tcOpxt88NK1EjNlR1q6gNGZE+IZZPk3
	 lDkMjYYQ5JNZKAoy4I35r3phXxak3HPu8gj9uBcMqBnv+OInGX2dPrpB3nrFAF+HPUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mQFPwXSNk5VuI+ppfVyGSg2czj73+e0iDsuuRiZGP1E=;
	b=13bmM4liOtQooi5gPTqYAFHc71VS0c9GVuCvWh/YGCfgrumnC0umldb+EOl0OkAcBMpn
	 FFiLZGvS909W1B4sLcWFHtpt51np4kBcmxCglCSJy5meWGfzk0Bm1/TMS04xReVovrh9q
	 Z0z50cSJtissdy1QLyaql4tb8sAmF0QGHZPcV0ndVniuzEPYHHcsELNnOTLYEkWRE28d4
	 42kqKdaBj+tUdElNM5LEvUxCxqAfe0Vmbkc5t0ZYZT/qEGqvY+O5wPMdC21orJBwKlQkE
	 WRgCxQJclStsdgp6/7Ka70244sVW+zzOQiEd7sfzPHg0sZ79ZiKjG71P1uHtO6hjLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLK62k9P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA0F606A324;
	Mon,  7 Dec 2026 16:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLK62k9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCFE71F0093B;
	Mon,  7 Dec 2026 16:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660325;
	bh=mQFPwXSNk5VuI+ppfVyGSg2czj73+e0iDsuuRiZGP1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aLK62k9PuuRTQnfAFWSfrqiDNSDCgLGYzWycxx8tbe3p09wef4E2kq6u+R8iGqttI
	 aBV4iXN4CiAFZkPJttvUI/ZOTnxDP4r33QOnCzaKgylIOoOc45h2dpGiPyq3Pby8wl
	 FO9RDvm0nRgCzogWGH7RETuFNUQSnY1HepVIQuOMiFnZXb4YM2Rp1r6p0ef0OPk0Ol
	 PrhDE1czEbZdxirI7x9N80OpcRzRWENsUALA37Kf6K9sEUwzb+WLw1EeRn9LDSsdvJ
	 Bbpg2L4wUxjeDS872IgHE5GPBb6AcRU6cCc8gfoL+nS5CJ08M4u8D9fJgx5aNJ+rZj
	 01XvGmfhE6trA==
Message-ID: <sashiko-outbox-254454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 13/14] vfio/pci: Add DS-ST TPH policy and
 TPH_RESOLVE capability
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: kvm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-14-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
 <20261207114818.44003-14-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:18:44 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] vfio/pci: vfio_tph_config_write() disables TPH on MSI-X ST
  table devices
- [Medium] vfio/pci: vfio_tph_config_write() drops ST Mode Select when
  TPH is disabled
- [Medium] vfio/pci: resets re-enable PCI_TPH_CTRL in DS-ST mode after
  ST wipe
- [Medium] vfio/pci: TOCTOU race in vfio_pci_tph_cpuhp_offline() with
  runtime resume
- [Low] vfio/pci: unannotated data race on vdev->tph_opt_in across TPH
  ioctls
--

commit 1e255efe61323ed029cf830fd3e4371795446566
Author: Chengwen Feng <fengchengwen@huawei.com>

vfio/pci: Add DS-ST TPH policy and TPH_RESOLVE capability

This commit adds the DS-ST TPH policy level, relaxes the TPH control
register write check to permit DS-ST mode, and introduces the
VFIO_DEVICE_FEATURE_TPH_RESOLVE feature for resolving CPU steering tags.

> diff --git a/drivers/vfio/pci/vfio_pci.c b/drivers/vfio/pci/vfio_pci.c
> index 664775bb35268..0369069e7f6a2 100644
> --- a/drivers/vfio/pci/vfio_pci.c
> +++ b/drivers/vfio/pci/vfio_pci.c

[ ... ]

> @@ -74,7 +74,14 @@ module_param_cb(tph_policy, &tph_param_ops, &tph_polic=
y, 0644);
>  MODULE_PARM_DESC(tph_policy,
>  	"Global TPH policy level (0=3Ddefault No-ST):\n"
>  	"0 =3D No-ST mode: ST programming unavailable\n"
> -	"1 =3D Add IV-ST mode: ST programming supports NONE/CPU sources\n");
> +	"1 =3D Add IV-ST mode: ST programming supports NONE/CPU sources\n"
> +	"2 =3D Add DS-ST mode: RESOLVE returns ST for CPU sources;\n"
> +	"                    ST programming supports NONE/CPU sources\n"
> +	"    Note: In this 'Add DS-ST mode', device-specific ST tables are\n"
> +	"          not preserved across PCI resets, userspace must re-establish=
\n"
> +	"          ST state after reset. The kernel cannot validate these ST\n"
> +	"          entries, so this mode is not recommended for general\n"
> +	"          virtualization usecases.");

[Severity: Medium]
Does a runtime PCI reset or D3hot-to-D0 transition leave PCI_TPH_CTRL
re-enabled in DS-ST mode after the device-specific ST table is wiped?

Unlike vfio_pci_core_enable() and vfio_pci_core_disable(), runtime reset
paths such as vfio_pci_ioctl_reset(), FLR handlers, hot reset, and
vfio_pci_set_power_state() do not call pcie_disable_tph() before saving
state and resetting the device.  pci_save_tph_state() and
pci_restore_tph_state() then save and restore PCI_TPH_CTRL with TPH
Requester Enable active in DS-ST mode against cleared ST entries, and
userspace reprogramming those entries post-reset does so while TPH is
still enabled.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index 1bff03c4f5efd..a1c485ce3988c 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -1260,7 +1260,7 @@ static int vfio_tph_config_write(struct vfio_pci_co=
re_device *vdev, int pos,
>  	cap =3D vdev->tph_vcap;
>  	mode =3D FIELD_GET(PCI_TPH_CTRL_MODE_SEL_MASK, new_ctrl);
>  	req =3D FIELD_GET(PCI_TPH_CTRL_REQ_EN_MASK, new_ctrl);
> -	if (mode > PCI_TPH_ST_IV_MODE || !(cap & (1u << mode)) ||
> +	if (mode > PCI_TPH_ST_DS_MODE || !(cap & (1u << mode)) ||
>  		req =3D=3D 0x2 /* reserved */ ||
>  		(req =3D=3D PCI_TPH_REQ_EXT_TPH && !(cap & PCI_TPH_CAP_EXT_TPH)))
>  		goto out; /* Drop invalid or unsupported write value. */

[Severity: High]
Can enabling DS-ST or IV-ST mode here immediately disable TPH on devices
whose ST table is located in the MSI-X table?

After pcie_enable_tph_ext() succeeds, vfio_tph_config_write()
unconditionally calls vfio_tph_st_table_clear(vdev, true), which calls
pcie_tph_set_st_entry(pdev, i, 0) for every index up to
pci_msix_vec_count(pdev).  If MSI-X is not enabled (such as in a
polling-mode userspace driver) or fewer than all hardware MSI-X vectors
are allocated, pci_msix_write_tph_tag() returns -ENXIO.

pcie_tph_set_st_entries() then logs an unratelimited pci_err() and calls
pcie_disable_tph(pdev), turning TPH right back off in hardware while
vfio_tph_config_write() still returns success.  The same failure also
occurs on D0 return in vfio_pci_core_tph_flush_st() if TPH was enabled
while in a non-D0 state.

[Severity: Medium]
Will vfio_tph_config_write() lose the ST Mode Select bits if userspace
writes the mode while TPH Requester Enable is disabled?

When req is PCI_TPH_REQ_DISABLE, vfio_tph_config_write() calls
pcie_disable_tph(pdev), which returns early if already disabled or writes
0 to the entire hardware PCI_TPH_CTRL register.  Because
vfio_tph_config_read() reads hardware directly and vfio_tph_config_write()
reloads vdev->vconfig from hardware before merging the write, a two-step
or byte-wise sequence (setting mode first, then enabling REQ_EN) silently
reverts to NO-ST mode.

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index c576a8d5b1f7e..86c3f6ba5970f 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -1805,12 +1805,17 @@ static void vfio_pci_tph_dev_deinit(struct vfio_p=
ci_core_device *vdev)
>  static u32 vfio_pci_tph_get_capability(struct vfio_pci_core_device *vdev)
>  {
>  	bool has_arch_st;
> +	u32 cap =3D 0;
> =20
>  	has_arch_st =3D vfio_pci_tph_has_architected_st(vdev);
> -	if (!has_arch_st)
> -		return 0;
> +	if (has_arch_st)
> +		cap |=3D VFIO_DEVICE_TPH_CAP_PROG_ST_NONE |
> +		       VFIO_DEVICE_TPH_CAP_PROG_ST_CPU;
> =20
> -	return VFIO_DEVICE_TPH_CAP_PROG_ST_NONE | VFIO_DEVICE_TPH_CAP_PROG_ST_C=
PU;
> +	if (vdev->tph_vcap & PCI_TPH_CAP_ST_DS)
> +		cap |=3D VFIO_DEVICE_TPH_CAP_RESOLVE_CPU_ST;
> +
> +	return cap;
>  }

[Severity: Medium]
In the CPU hotplug offline path introduced by commit "vfio/pci: Add IV-ST
TPH policy and TPH_PROGRAM batch programming support", can
vfio_pci_tph_cpuhp_offline() race with vfio_pci_core_runtime_resume() and
leave a stale steering tag programmed in hardware?

CPU0                              CPU1
rpm_resume()
  __update_runtime_status(
      dev, RPM_RESUMING)
  vfio_pci_core_runtime_resume()
    down_write(&vdev->memory_lock)
    vfio_pci_core_tph_flush_st()
    up_write(&vdev->memory_lock)
                                  vfio_pci_tph_cpuhp_offline()
                                    pm_runtime_get_if_active() =3D=3D 0
                                    down_write(&vdev->memory_lock)
                                    tph_st_data[i] =3D NEED_CLEAR
                                    up_write(&vdev->memory_lock)
  __update_runtime_status(
      dev, RPM_ACTIVE)            <-- deferred clear never flushed

Because pm_runtime_get_if_active() returns 0 while runtime_status is still
RPM_RESUMING, vfio_pci_tph_cpuhp_offline() takes the else branch and marks
the entry with VFIO_TPH_ST_DATA_NEED_CLEAR instead of clearing it in
hardware.  Since vfio_pci_core_tph_flush_st() already ran before
rpm_resume() moved the device to RPM_ACTIVE, the offlined CPU's steering
tag stays programmed in hardware indefinitely while the device remains in
D0.

[ ... ]

> @@ -2008,6 +2014,50 @@ static int vfio_pci_core_feature_tph_program(struc=
t vfio_pci_core_device *vdev,
>  	return ret;
>  }
> =20
> +static int vfio_pci_core_feature_tph_resolve(struct vfio_pci_core_device=
 *vdev,
> +			u32 flags,
> +			struct vfio_device_feature_tph_resolve __user *arg,
> +			size_t argsz)
> +{
> +	struct vfio_device_feature_tph_resolve resolve;
> +	u32 user_flags, src_mask;
> +	bool extended;
> +	u16 tag =3D 0;
> +	int ret;
> +
> +	if (!vdev->tph_opt_in || !(vdev->tph_vcap & PCI_TPH_CAP_ST_DS))
> +		return -EOPNOTSUPP;

[Severity: Low]
Is there an unannotated data race on vdev->tph_opt_in here?

vfio_device_fops_unl_ioctl() does not serialize concurrent
VFIO_DEVICE_FEATURE ioctls on the same device fd, so this plain read can
race with vdev->tph_opt_in =3D 1 in vfio_pci_core_feature_tph() and trigger
KCSAN reports.  Using READ_ONCE() and WRITE_ONCE() across the tph_opt_in
accesses would avoid the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com?part=3D13

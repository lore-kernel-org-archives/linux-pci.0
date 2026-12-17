Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544736;
	b=aRFsE4uyIV77OMSzbmxhc3RnunqhyffTPGe9r1D1Fs00XvDEKldmZCdo2sTqxV8z0oLB
	 kFap9MlCLJaXbm3x9Od8sHo2UbiLeNJhCAJkphDo2d9mHtZaViF1nWnuyMvQFqsNE36kF
	 5CRoDgIr1Sf2NemiH8UnvPQvpseErj2hZPOr16Kbqus3ChGelYWV3Cr7nXMtKjDBKSZfE
	 1CQl0Zf5icy++tGci4fBBlBesj98TxtwZ12fejRRsIK+P5o7tmr5izcriBLj2wNoY7Duo
	 ow6aY21Cx2v58moAciix2XMpNmE7NhrLYDDEiOOd1CeAvKrAMFqmVBYMbvzf39E6q+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=73Usio91F6m5UMByWu/zRuAF8TbBifmYUtrOSsO6qjE=;
	b=U87N+Eq9bdTxkjfVBCSQGUviecupy5nJb49QDmcl89iZ1tk6rUIoVwXNGqYChitc3tMy
	 +oVuS4U/R0i9KCjJdp5KQJnL+HoxMiThtbDwisNfdCiL3q8NaqTWBx7mJ3kAScNUh4+gk
	 cWxPee5fPWTdsQC74sx+LB+Xp8iMblyq56e6ormoW6SFUhvNYClLamCSU9QwB3fgwRy47
	 bStu1mFYKXFOApqdEIFX+oEP7eWYL2lrHvRXcUe0Onq1+VjX57Pbsgr2gV+kJz0oX5beH
	 q9N7PIIFOcYNWPTF7XkmP4faDSCZxh3JG8kXO57Cnf1g+c9P4y+Md67zyc5q2Gjvn1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C658S24W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA1E606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 21:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C658S24W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0BD1F000D9;
	Thu, 17 Dec 2026 21:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544735;
	bh=73Usio91F6m5UMByWu/zRuAF8TbBifmYUtrOSsO6qjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C658S24WBpw2y0eT+iVUhUU4pmfcOkRsggcYypHHD73SevyswVYt/npDbskQK9CFg
	 a9Z6TP4Pi0bajhJ4GYEqJpgAbbCER8kPSgKqvg9mQ6V23KX1QoVsTkmDJccuKn1UKb
	 jmnC93pLcNPT7XnL+gSP3hxMRPpOBgRac9mM7SeXQ50kr32TDS6dm4uCcvgE0EBkgw
	 Xh/gzY250IKsbBjeRGr9nMhlL5SXWyTb73b8ahhHC2DN4hF2CM8OEkCP8vvhYVAjEB
	 Hma1KjKEYrdCV9eVtsyZMfm3zhIqWRg75BsK05onCK9gRisOhwpUDsTJ0qNVMPj90y
	 YZAyKgU3ETadQ==
Message-ID: <sashiko-outbox-276299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/xe: Work around media 52-bit limitation on CRI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-mm@kvack.org, thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com, fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com, matthew.brost@intel.com
In-Reply-To: <20261216215837.89235-7-stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-7-stuart.summers@intel.com>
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
Date: Thu, 17 Dec 2026 21:58:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: xe_bo_move_dmabuf() leaves dangling xe_tt->sg on
  error
- [Medium] drm/xe: read_gmdid() VF media fallback runs noisy GuC
  bootstrap retries
- [Low] drm/xe: sysctrl_media_drop() orphans early-initialized media GT
  resources
--

commit e73a0c670229177594922b4441b5e86f9e0b70de
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Work around media 52-bit limitation on CRI

This commit disables media by default on Crescent Island due to its 46-bit
GPA limitation, and when media is enabled via configfs, clamps the device D=
MA
mask to 46 bits, rejects out-of-range dma-bufs, and coordinates media
defeature with the System Controller.  It also allows SR-IOV VFs to continue
without media if the PF has not enabled it.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe1..3d3070d3bfedf 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -888,6 +914,16 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_objec=
t *ttm_bo,
>  	if (IS_ERR(sg))
>  		return PTR_ERR(sg);
> =20
> +	/*
> +	 * Wa_22023247043: Make sure the incoming DMA addresses are within
> +	 * the target device supported width.
> +	 */
> +	ret =3D xe_bo_dmabuf_check_sg(xe, sg);
> +	if (ret) {
> +		dma_buf_unmap_sgt(attach, sg, DMA_BIDIRECTIONAL);
> +		return ret;
> +	}
> +
>  	ttm_bo->sg =3D sg;
>  	xe_tt->sg =3D sg;

[Severity: Medium]
Can this error path leave a dangling pointer in xe_tt->sg?

Earlier in xe_bo_move_dmabuf(), unmapping a prior attachment clears
ttm_bo->sg to NULL without clearing xe_tt->sg.  When a dynamic dma-buf
relocates above the 46-bit mask on re-validation, xe_bo_dmabuf_check_sg()
returns early with xe_tt->sg still pointing to the freed sg_table.

This violates the invariant in xe_bo_dma_unmap_pinned() and
xe_ttm_bo_delete_mem_notify() that both pointers are cleared together and
makes xe_bo_sg() return a freed pointer.  Both unmap paths in
xe_bo_move_dmabuf() should clear xe_tt->sg =3D NULL alongside ttm_bo->sg.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 1c1832f62e598..1b1c354e5bfad 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

[ ... ]

> @@ -673,8 +677,24 @@ static int read_gmdid(struct xe_device *xe, enum xe_=
gmdid_type type, u32 *ver, u
>  		xe_guc_comm_init_early(&gt->uc.guc);
> =20
>  		err =3D xe_gt_sriov_vf_bootstrap(gt);
> -		if (err)
> +		if (err) {
> +			/*
> +			 * The PF may have disabled media independently of this
> +			 * VF's own decision, leaving no media GuC to talk to.
> +			 * That only shows up as no reply at all; any other
> +			 * error means a GuC answered and is a real failure.
> +			 */
> +			if (type =3D=3D GMDID_MEDIA &&
> +			    (err =3D=3D -ETIMEDOUT || err =3D=3D -ENOLINK)) {
> +				drm_info(&xe->drm,
> +					 "media not available from PF (%pe), continuing without media\n",
> +					 ERR_PTR(err));
> +				xe->info.media_allowed =3D false;
> +				*ver =3D *revid =3D 0;
> +				return 0;
> +			}
>  			return err;
> +		}

[Severity: Medium]
Does falling back on -ETIMEDOUT / -ENOLINK here trigger the full GuC
bootstrap retry timeouts and spurious error telemetry during healthy VF
probes?

When a PF disables media (via configfs on any SR-IOV platform, or on CRI
when the PF drops media), a VF probing with media allowed runs
vf_reset_guc_state(), which retries guc_action_vf_reset() up to 10 times
on -ETIMEDOUT (>=3D 500 ms), or 3 waits plus 2 FLR sleeps (>=3D 662 ms) when
the reply reads 0.

Because sriov_add_vfs() probes VFs sequentially, that stall scales
linearly with num_vfs.  Each failed attempt also calls xe_log_err(),
logging up to 10 SIGID=3D104 errors and, on CRI where VFs keep
has_driver_cper set, emitting up to 10 recoverable CPER records.

Using a quiet single-attempt probe for optional GMDID_MEDIA detection
would avoid both the per-VF stall and the spurious fault telemetry.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysc=
trl.c
> index d362e8156fca2..33d836f9ce3a4 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c

[ ... ]

> +static void sysctrl_media_drop(struct xe_device *xe)
> +{
> +	struct xe_tile *tile;
> +	u8 id;
> +
> +	xe->info.media_allowed =3D false;
> +	xe->info.media_verx100 =3D 0;
> +	xe->info.media_name =3D "none";
> +
> +	for_each_tile(tile, xe, id) {
> +		if (!tile->media_gt)
> +			continue;
> +
> +		tile->media_gt =3D NULL;
> +		xe->info.gt_count--;
> +	}
> +}

[Severity: Low]
Does sysctrl_media_drop() leave early-initialized media GT resources
orphaned until driver unbind?

xe_sysctrl_media_probe() runs in xe_device_probe() after alloc_media_gt()
and xe_gt_init_early() have already created the media GT's three
WQ_MEM_RECLAIM ordered workqueues (ordered_wq, tlb_inval.job_wq, g2h_wq),
per-CPU stats, and SR-IOV PF metadata and relay mempool.

When ATS defeature fails on older firmware and sysctrl_media_drop() only
clears tile->media_gt, those workqueues, rescuer kthreads, and allocations
stay pinned for the lifetime of the bound device, and
xe_device_force_wake_stop() no longer visits the dropped GT on remove.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216215837.8923=
5-5-stuart.summers@intel.com?part=3D2

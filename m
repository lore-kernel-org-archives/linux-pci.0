Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716848;
	b=Rq8+2ZDuaRRZdE9RfuXkmL+GqEzeeh+deqofncWmbA25f03sCLClCCs+wi6ax6ZPMfJD
	 hxfl/0tCN8YQxVgNNeQfpWGJEqBz3eJGmuFJaV42XRubfo+LiXfMbgeAJEMoSZs7jW/uk
	 0iZb0dmbGh8/EAYAUlY3lB/2TV/UPAbZtaMh+Y2JZzLto5kHn+pxfHMWI3gGCuGcG2FkR
	 SO2iX3xXePMGwP13G9iD3wa3ZD1LjxPhK3w1RN5UU7D0nVOusxnJKBBtb0ofycOtK9/wP
	 8FK6MUclVZVcA0ZuoyzNuZ7lRWILFvviE96CemTkrGzNQ9IQxmthbJH4u8vkXHV2bpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qHZlGS7QTdZfu/wDFjAJD6Xwlt7lt5AepjimtkJjL3g=;
	b=I2i/mybiXtlxEERONTjEDCuVxKPHNqtiV23ppC3whua3URhiAdEVkbdxmOiRX9JBDr0G
	 D8PBGhBaIp0N7vmzkhH47FWWft1aM/ksw5RIKv1o/uiho38ZXvwXwWn+1oeogglicyb10
	 +PYDN2t2xJg5P+8NZ9yCKnhMaeB7rjlEraPOe8sGCoULmF2bROzjLdNRMwqQfSvzzG9zU
	 dNhZb1rbjOwhLWiCahHNTZDPMycUKdV/jtSr24iMdKf48mK+G/R+DMRTuaEsCzL+ctSme
	 o6WFyQQxDnllX2bTP9UBj9itb0sfTS47ETQIJKWEpRbnQ0GTEBa1x8LZa3JbU08Lt+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N37jw3/0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AB2606A32F
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 21:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N37jw3/0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8243E1F000D9;
	Sat, 19 Dec 2026 21:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716847;
	bh=qHZlGS7QTdZfu/wDFjAJD6Xwlt7lt5AepjimtkJjL3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N37jw3/0xYmuDhninRoTB6hREV5WqcvG1b4jPToIJqDc6MXnWULp61slU5rJaKuuq
	 xEwmhdwoUsyFZz7/RT61hHZJenyK4zEYLClva3A/JnpzVrhme4DAmxKB89a2tnMihZ
	 jwU/mB6kxbWR6OGRgvvzwCvWdVaYFEOTFvgl4/9WuhrwdgYQYlbhUishQjiku5lupy
	 YEA8Anms/v2epuxtJpPr/EgeBC76X9mPAIWXHpVWmvFClTlVHJgTMNuMpaLDkP/rkM
	 7EOO188aKIqwRygKTNhO/aSyYNN+NbsFT3Vf16ak2CXdlvXTyxAHVPg3cykudNZkVJ
	 bZjegCIk/deMA==
Message-ID: <sashiko-outbox-279841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/xe: Work around media 52-bit limitation on CRI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-mm@kvack.org, thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com, fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com, matthew.brost@intel.com, leonro@nvidia.com, logang@deltatee.com, jgg@ziepe.ca, lukas@wunner.de, m.szyprowski@samsung.com, robin.murphy@arm.com
In-Reply-To: <20261218214701.316110-9-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
 <20261218214701.316110-9-stuart.summers@intel.com>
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
Date: Sat, 19 Dec 2026 21:47:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: read_gmdid() VF media fallback runs noisy GuC
  bootstrap retries
- [Low] drm/xe: commit message omits -EREMOTEIO dma-buf rejection
- [Low] drm/xe: cri_media_addressable() calls internal use_dma_iommu()
  API
--

commit a4f655aa789c979e526e6e38c7658dea95268068
Author: Stuart Summers <stuart.summers@intel.com>

> drm/xe: Work around media 52-bit limitation on CRI
>
> CRI media only supports 46-bit GPA. With the IOMMU handing out IOVAs
> above 46 bits this shows up as ATS translation errors and a media
> GuC load failure.
>
> The workaround for this is broken into a couple of parts:
> 1) Media is now disabled by default on CRI. It can be enabled by
>    listing it in the gt_types_allowed configfs attribute.
> 2) When media is enabled, implement certain workarounds to
>    ensure compute performance remains optimal and media accesses
>    do not result in the above mentioned translation errors.
>
> The first part of the workaround means for the customers who are
> not interested in using media, they can retain the full 52-bit GPA
> range for a broader PCIe installation without worrying about any
> specific limitation to support the media workloads on this device.
>
> Additionally, to ensure power is not consumed by media in this
> configuration, a new interface is added between the KMD and the GFSP
> firmware to bring media down into a low power state.
>
> The second part of the workaround again is broken down into a few
> parts:
> 1) The whole device is restricted to 46-bit GPA.
> 2) Disable address translation in the media block alone to allow
>    faster translation for compute workloads with PCIe level address
>    translation enabled while ensuring host accesses beyond 46-bits
>    (e.g. coming from another 52-bit supporting device) are still
>    limited to 46-bits for the CRI media.
>
> Media needs every device DMA address to stay within 46 bits. With the
> IOMMU translating device DMA that is guaranteed by the IOVA allocator
> honoring the clamped mask. Without it, DMA addresses are host physical
> addresses, so media stays enabled only when the end of the host
> physical address space (iomem_resource.end) fits in 46 bits. This is
> the CPU physical address width rather than the extent of RAM, since
> MMIO and hot-added memory can sit above it. Host memory encryption
> (SME) adds the C-bit above that width to DMA addresses, so disable
> media in that case too.
>
> In order to disable address translation for media, a certain register
> programming which is not accessible from the host must be engaged. To
> facilitate this, an additional new interface is added between the KMD
> and the GFSP firmware to do this programming.
>
> A VF makes its own media decision but cannot see the PF's, so it may
> want media the PF has not brought up. The media GuC then never replies
> to the VF bootstrap, so treat that as media being absent and continue
> without it rather than failing probe.
>
> Wa_22023247043
>
> Fixes: 0305271b007d ("drm/xe/cri: Drop force_probe requirement")
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>
> Acked-by: Matt Roper <matthew.d.roper@intel.com>

[Severity: Low]
Should the commit message also mention the new -EREMOTEIO rejection for
imported dma-bufs?

In drivers/gpu/drm/xe/xe_bo.c, xe_bo_move_dmabuf() now calls
xe_bo_dmabuf_check_sg() and rejects imported dma-bufs with -EREMOTEIO
when any DMA segment exceeds the clamped 46-bit DMA mask while media is
allowed on CRI.  Since this is a userspace-visible behavioral change, it
should be documented in the commit log.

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
> =20
>  		val =3D xe_gt_sriov_vf_gmdid(gt);

[Severity: Medium]
Can treating -ETIMEDOUT and -ENOLINK from xe_gt_sriov_vf_bootstrap() as a
normal fallback cause long probe stalls and spurious fault telemetry when
the PF has disabled media?

This path is hit whenever a VF probes with media allowed while the PF has
no media GuC running (for example, default VFs on non-CRI SR-IOV
platforms when the PF disables media via configfs, or CRI when the PF
drops media via cri_media_addressable() or sysctrl_media_drop()).

xe_gt_sriov_vf_bootstrap() calls vf_reset_guc_state(), which retries
guc_action_vf_reset() up to 10 times on -ETIMEDOUT with 50 ms waits in
xe_guc_mmio_send_recv() (at least 500 ms per VF, or 662 ms when the
register reads back 0 and triggers FLR retries).  Because sriov_add_vfs()
probes VFs sequentially during pci_enable_sriov(), this stall scales
linearly with num_vfs.

Each failed attempt also calls xe_log_err(gt, GUC, ...), emitting up to
10 SIGID=3D104 (XE_SIGID_RUNTIME_FW) errors plus xe_gt_sriov_err() before
the benign drm_info() message.  On CRI VFs, vf_update_device_info() does
not clear xe->info.has_driver_cper, so each xe_log_err() also emits a
spurious CPER_SEV_RECOVERABLE record via xe_cper_emit() during a healthy
probe.

Using a quiet, single-attempt probe for optional GMDID_MEDIA detection
would avoid both the retry stall and the spurious error and CPER
telemetry.

[ ... ]

> +static bool cri_media_addressable(struct xe_device *xe)
> +{
> +	/*
> +	 * iomem_resource.end is only narrowed to the CPU physical address
> +	 * width on x86, so without the IOMMU, media is disabled elsewhere
> +	 * (e.g. arm64).
> +	 */
> +	u64 host_max_addr =3D iomem_resource.end;
> +
> +	if (use_dma_iommu(xe->drm.dev))
> +		return true;

[Severity: Low]
Should cri_media_addressable() avoid calling use_dma_iommu() from
linux/iommu-dma.h?

use_dma_iommu() is an internal DMA-mapping dispatch helper used only by
kernel/dma/, drivers/iommu/dma-iommu.c, and arch/x86/mm/mem_encrypt.c,
not a public driver API.  On platforms where an IOMMU translates DMA
through custom struct dma_map_ops rather than dma-iommu, it also returns
false and unnecessarily disables CRI media.

Could this use iommu_get_domain_for_dev() from linux/iommu.h and check
for IOMMU_DOMAIN_DMA or IOMMU_DOMAIN_DMA_FQ instead, as
amdgpu_device_is_iommu_dma() does?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218214701.3161=
10-6-stuart.summers@intel.com?part=3D3

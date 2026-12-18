Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579388;
	b=u3GLcyXPFVmuf1EAT7O5ypYtexOIggqlxzLtX1G4jqgmR5kl2q8JX4Z7HO2MbPuGfJ5l
	 pjHIZIW5ZyTwnuhQfT4TKrCIvKAczWgh8SauzJ5Rdeb7mRnOBvqGnU7Er4GVeiqqQkpzh
	 3NcoCtg4d14NaOFsuAG3JTQmqCwLH++pNZLfJerB39PPXva+Q8L0MZhhfD3C0QRAy7OOR
	 le3Y/hqeaEsKAx8duYfrtqqc2hS0UgDHa8NelpcscpregNu2JrbaTEfw7MmS7S7awM2Br
	 DG10iiKQRZjpf5LTdVSK2NJ9/weaOfDy2dDwiq2no2xyQdrmDfFwNbwsJRVIoHgEDYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579388;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fp1biLPfRiru7UYOXHJz4vDZQGqEva+Aa6UOGtlPeBs=;
	b=2tWodEv1niU9oBG568jTWohMZUCV6hK1UlEi8eGnHrxpIFeta1/Xtt7vyPEYJDyEEqNg
	 jFvbT78R2IfTOEYPsQBKPSWH8oNGjiJN7RcTusCvQ2LiFd6pa7XmUpIeYxgJgRKzrFRfv
	 XSSFBBPQru2AlSe5FHMKjKtzQ10bP3eaILVFMke88JfaiTOuIpNUPrvlmhCIBoODDoNJf
	 4Ycm4Neee05asUf1JRHonENnKhYtXFSeLwHilWEb1O3msl+KKrtRpUQ4MuAYpEsMTBXNd
	 3mt3ZJwVLbWZTmjh1WT65FDsJoRgwAbim2yyu05jefFdaej/L4Tq9+HplNmakhcGkbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI2nJQ+l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4917B606A334;
	Fri, 18 Dec 2026 07:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI2nJQ+l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB2A1F000D9;
	Fri, 18 Dec 2026 07:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579388;
	bh=fp1biLPfRiru7UYOXHJz4vDZQGqEva+Aa6UOGtlPeBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MI2nJQ+lqQGbBeWn5CD/pkzrYU7boMg9QOfeydTQmiVEnTEJNWLEsPNsipA/+oiQK
	 cqvgPlImR5sJP+Tw6+/WXaUzrqRisXYrvFHh8TnnG8B6+/tIg8X1zPVznirjJnjCCt
	 ozGfWzJyI0eq3Wxmw2WoWIARrRIIpthv2AeV9q8K08yc/foTVpSqQCz+WCL45l7lAa
	 63BdljLd535EXx3C07wyXQZ8Igj2JbAJpf1jNMlIlXXmYFpAezNGzoiAzeHl1CB7Qn
	 XR/IXVp8+cyp9S/hCw0SGiFY6+iOYFHX70puZCfBMXutlHbCoBwNFDUuMtuz798UoN
	 +NmSMsbVdJOhQ==
Message-ID: <sashiko-outbox-276925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/1] gpu: nova-core: add fwctl driver for firmware
 control interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <e5be492ba0eb44feeda12066ff5d10017fdb94e3.1797576992.git.alkumar@nvidia.com>
References: <cover.1797576992.git.alkumar@nvidia.com>
 <e5be492ba0eb44feeda12066ff5d10017fdb94e3.1797576992.git.alkumar@nvidia.com>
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
Date: Fri, 18 Dec 2026 07:36:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpu: nova-core: unconditional FWCTL=3Dy drops NOVA_CORE in
  allmodconfig
- [Low] fwctl: non-sequential FWCTL_DEVICE_TYPE_NOVA_CORE value 8 leaves
  UAPI gap
--

commit 7ab44bc07fdbfd3f6a6d05623f2c1b23763aa636
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: add fwctl driver for firmware control interface

This commit adds a fwctl driver to nova-core that forwards seven vGPU
management GMC API commands to the GSP in the configuration scope, along
with the new FWCTL_DEVICE_TYPE_NOVA_CORE device type and header.

> diff --git a/drivers/gpu/drm/nova/Kconfig b/drivers/gpu/drm/nova/Kconfig
> index ba16c74401f8f..0214c5662678c 100644
> --- a/drivers/gpu/drm/nova/Kconfig
> +++ b/drivers/gpu/drm/nova/Kconfig
> @@ -5,6 +5,7 @@ config DRM_NOVA
>  	depends on PCI
>  	depends on RUST
>  	depends on !CPU_BIG_ENDIAN
> +	depends on FWCTL=3Dy
>  	select AUXILIARY_BUS
>  	select NOVA_CORE
>  	default n
> diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconfig
> index 2e11e46c99c76..3431cac7f3ba1 100644
> --- a/drivers/gpu/nova-core/Kconfig
> +++ b/drivers/gpu/nova-core/Kconfig
> @@ -4,8 +4,10 @@ config NOVA_CORE
>  	depends on PCI
>  	depends on RUST
>  	depends on !CPU_BIG_ENDIAN
> +	depends on FWCTL=3Dy
>  	select AUXILIARY_BUS
>  	select GPU_BUDDY
> +	select RUST_FWCTL_ABSTRACTIONS
>  	select RUST_FW_LOADER_ABSTRACTIONS
>  	default n
>  	help

[Severity: Medium]
Does adding an unconditional depends on FWCTL=3Dy drop NOVA_CORE from
allmodconfig builds?

FWCTL is an optional tristate (default n), so make allmodconfig sets it to
m, failing depends on FWCTL=3Dy and silently disabling NOVA_CORE.  Configs
with FWCTL disabled or modular can also no longer build nova-core or
nova-drm, even though fwctl only exposes seven vGPU management commands.

Should fwctl support in nova-core be gated behind an optional Kconfig
option or a separate auxiliary driver instead?

[ ... ]

> diff --git a/include/uapi/fwctl/fwctl.h b/include/uapi/fwctl/fwctl.h
> index 2d6d4049c205c..0e336cbbeb6bd 100644
> --- a/include/uapi/fwctl/fwctl.h
> +++ b/include/uapi/fwctl/fwctl.h
> @@ -46,6 +46,7 @@ enum fwctl_device_type {
>  	FWCTL_DEVICE_TYPE_CXL =3D 2,
>  	FWCTL_DEVICE_TYPE_BNXT =3D 3,
>  	FWCTL_DEVICE_TYPE_PDS =3D 4,
> +	FWCTL_DEVICE_TYPE_NOVA_CORE =3D 8,
>  };
> =20
>  /**

[Severity: Low]
Why does FWCTL_DEVICE_TYPE_NOVA_CORE skip values 5, 6, and 7 after
FWCTL_DEVICE_TYPE_PDS =3D 4?

All existing entries in enum fwctl_device_type are sequential, and 5
through 7 are neither reserved nor documented.  Because this enum becomes
permanent userspace ABI once merged, an unexplained gap risks confusion or
collisions with future fwctl drivers; should this be 5 instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797576992.gi=
t.alkumar@nvidia.com?part=3D1

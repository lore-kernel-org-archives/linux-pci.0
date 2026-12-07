Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670146;
	b=ZDjS5OCcgScMY+hSdtGNKdCn/mmF3EcBvxBewWqLVNX5PwJwu3vSM3MO0IN9ncsIoP59
	 e51zhkPgbp562ovtpddKFMG+fj7nuggbAmTN1PJ3f3mOSlWjCmmD4LaGzMU0QyXzAlTpj
	 wSezgtUgaKet/gbz5EkgyE8hAenCkjfRWIrVaOsvrB3OWq6mNhhTPYI5yLjYsDQcTr6rL
	 LFvP/KsdC/ISk0dROnXdJS9pex3j7NFlnd8Yta+xQ1DhM0RrNwRWqf0xXyh0SwT0cSe12
	 gZpsrcI8yzzHAKbjtcYEuN2BH+9dFSFLWOuQxxo35LGEDEmK3vgzE6pPEV+S3igB1+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dVa92KPqmtkXbZ4WvhGfCWPAPSoyZrWm3vbeAXtenjY=;
	b=nYolLYWhkqkFXrZFw65cQESlvsERFDvVYq+LTy8UH8BAxTqQALwv7E3w3O4AT64VfrhG
	 8fIVGeHq1wxNGPrapvwvIj+y5MyamXnrmhalse+KkK+oUNZaYSK1UC9I+T+xg3V36upZY
	 DlqmA9AuNRHTbBJGsTiaaZ4o8qc63MOXnaKDzHGnPHKMoQ1a1KVAIm4s+puJSoCGFxhCi
	 xnRp3vPG4wLoArAq50QI/RsbBDy7q+aylegfbx2DOIBkq4zoMDye3S06Na7p+v9LK0+sm
	 9fGvI44QxmzgwnbUi4FaFpgQxHuzpNKWTwtodi54KEADE6dECVX6Esq45QdiYooTRZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB+MrHyV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7148F606A32F;
	Mon,  7 Dec 2026 19:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB+MrHyV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6A41F00936;
	Mon,  7 Dec 2026 19:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670146;
	bh=dVa92KPqmtkXbZ4WvhGfCWPAPSoyZrWm3vbeAXtenjY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UB+MrHyVHQ1xXjJzD8Cq4gCpJUeVrqc8GLg4DKLtbB0U+mqW/JHOp53+DS3z64+9M
	 cOYZPRS2Co0fIWYydTvYZNjFU/B3TlZ58sqxNEvmcxTHf9ocRCIbBe6SUuT/mQBIXd
	 jYXBOi2iXSKxpDiVYrm/oHBMU6pm83R1WXuwH+iSAtr1+wcStbGzGz78+Mo/mpNYDS
	 eFeNPA51yTj5+3t9sNA2EjuOff0izHyiruEXJSAeqmjAoUqfr8v/4FdpAEZfSWqAwd
	 8xwFYffPtigcK+HK9qMoz1NC85kUYmj7u0lTV/pbxwFe7US+9PxIO70T1OjOhcxMUq
	 YLEdJWVqCUt2A==
Message-ID: <sashiko-outbox-254814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/34] gpu: nova-core: populate VF information in
 GSP_INIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <d8218646f43ae8ad09c575827db4202c24b79e5c.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <d8218646f43ae8ad09c575827db4202c24b79e5c.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:02:24 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: stale Errors docs on GspInitRequest::new() and
  GspInit::new()
--

commit d6ec8b62061b1e3fb013a37f0eb8606e102e28e1
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: populate VF information in GSP_INIT

This commit populates the VfInfo section of GspInitRequest from the PCI
SR-IOV extended capability when vGPU mode is enabled.

> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-=
core/gsp/fw/commands.rs
> index 1ed839f0eb155..6cfd6c48eac4b 100644
> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs

[ ... ]

> @@ -273,7 +318,7 @@ pub(crate) fn new(
>              host_arch: HostArch::host().into(),
>              bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
>              regkeys,
> -            vf_info: None,
> +            vf_info: Self::build_vf_info(dev, vgpu_state)?,
>          })
>      }
>  }

[Severity: Low]
Should the # Errors doc comments on GspInitRequest::new() and its wrapper
GspInit::new() in drivers/gpu/nova-core/gsp/commands/gmc.rs be updated to
mention ENODEV and EINVAL?

Both still document ENOMEM as the only error, while build_vf_info() can now
return ENODEV if the SR-IOV extended capability is absent or EINVAL if the
extended config space or VF BARs cannot be decoded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D1

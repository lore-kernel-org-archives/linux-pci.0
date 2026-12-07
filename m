Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684823;
	b=dnRnpoD+kqYgUryJQJnTtkeXWI7pT5cS3hB2lX7x76rVG3Wmh5Z8Yki1kBny1zRbW24Z
	 uhf3GBNH44t+GILEunq/eepaSQsCBao0zpnEg4x1KhHjv6ntFVf3yBTg/FKN7icW91gJF
	 cisRcp5HGW2botJLakGzLJXzbRe6ljXzNgCisSrJKrvNiqCrMU9k3AFUREqhwpzvg3w62
	 kPy1hfFGLn/P4ze/VB77FJ4vsGDBFYV38WUG30xtDloEa12gWl5zKtfmhKKAuA8dKnDnf
	 65E059qIUUfXyccA0GKHykMR/KDTUuucisKpy/75cRy7t8Hzo8+BqLb/PJMTZtYGQYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684823;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=GABBpojMYSBAGfWf0DjRpJQfwOVGAZYpYaTngc5/7k4=;
	b=yP/ygvPmwP2+ALW40A3XlIFwvJpiGD7Xc5h8eGjpBkC+Jt3CIqtpQ6uca823xxhu/Glg
	 8uxfexnhyCtjnKZUIqNvVaoOngYz/v27rXhpXnZt+pE3dgmljUU+Seh0qpO2hRXdzk6mm
	 vwvD+IjTyLuD9eZk1s348Fe4p9cpKzrri/HXmBtGPDHI4h5wrXSpM2I5jlM2al+9Nrz44
	 DdSFq5RoGNGbBJLj5j0mvKiAAfzFA1algYdFJpXqBtHS++1anK2BKv4dg4AZ6vk0j/8dP
	 LadNp1ugLAv3ef9xfrXYjcC+fB+9U57I7q5Ib6XRzZ9D935cEmY1Vq92SqZVqYuM4hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obTZo42A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14498606A32F;
	Mon,  7 Dec 2026 23:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obTZo42A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C403B1F00936;
	Mon,  7 Dec 2026 23:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684822;
	bh=GABBpojMYSBAGfWf0DjRpJQfwOVGAZYpYaTngc5/7k4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=obTZo42AaapEh5ILrXBL56mNvwIu/Aej7UCyC0E1cG2HDDfHj8jzn4nK8VP5nxNAN
	 PcSMtJAkkRVE4W0tbQyi2mZJDBUDE8PaWbNYInSGYt8SUrW8+giSP1J0SrPj18UJJY
	 s12NgAwhV/BaCSilNra9+aZDY8+Fw9rlB3gFD+EIo639aRb2CQXbnMXx9JlNCzmuXC
	 PioUWV6XFzCcBg2MWDPTL6Rx1Jjblg09B2uiCHmle2vNAYTUUEUa2EaBufmBhncs2u
	 SzHo4L3ytY+N0LDSkcbq17Ow0GSINWuEb9vYYY9h70boXU9DpDx58LPdVNUXQnexuA
	 PSud4EVFL2TEw==
Message-ID: <sashiko-outbox-255356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 21/34] gpu: nova-core: vgpu: query VF assignments and
 properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <680d00238288b8929c924c267bf8cbc45b025b50.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <680d00238288b8929c924c267bf8cbc45b025b50.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:07:00 +0000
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
- [Low] gpu: nova-core: stray pub(crate) widening of gsp::fw::r000_00
--

commit 3b5d14657231359e0b34fff72c48815f504060a5
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: vgpu: query VF assignments and properties

This commit adds firmware command helpers to query the vGPU type assigned
to a VF by DBDF and to fetch and NVKV-decode the corresponding vGPU
properties.

> diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/=
fw.rs
> index 7a2a45192c9a2..0ea27cb547b48 100644
> --- a/drivers/gpu/nova-core/gsp/fw.rs
> +++ b/drivers/gpu/nova-core/gsp/fw.rs
> @@ -2,7 +2,7 @@
>  // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & =
AFFILIATES. All rights reserved.
> =20
>  pub(crate) mod commands;
> -mod r000_00;
> +pub(crate) mod r000_00;
> =20
>  // Alias to avoid repeating the version number with every use.
>  use r000_00 as bindings;

[Severity: Low]
Is widening r000_00 to pub(crate) needed here?  No code outside
drivers/gpu/nova-core/gsp/fw.rs references gsp::fw::r000_00, and gsp::fw
itself remains private to crate::gsp so vgpu cannot access it anyway.

drivers/gpu/nova-core/gsp/fw/r000_00.rs documents that the raw bindgen
bindings must only be used through the parent gsp::fw module, so this
looks like a stray change that breaks that encapsulation boundary.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D21

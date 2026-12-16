Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384406;
	b=zm7aYJdWaoJQi+gBgntYlyRrlKyYTgxIAKED+0oFrVCje5eqnanfg8tTCjPNusdLkhtR
	 nh0Uuvh6Ttp6EI6CpHNhjDwUvpaDYvdcw6CcCLocpmxRP2WKP4SnjBYJbNjNdsaKwaj4H
	 6KZu16AlHPlOf7AIAMj6L/JBFG2mGHmmCax8L0pJRo6x9DvI9FYLHi6GaBELug6eKodc8
	 wHC+acZVRJKuhvVLjrkW7enxUUijkdORyrqQjvKJB5RYcpDUBvByCbwnCKZOPrnfEjQN9
	 bAf12prvHWYERXuDI7JCgC/TSw7y9Jr/VdSVUfqK1ahrYMGhCpFxpXuSZOD5WZDfsfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FvINUSIbOe0yKrAjGo21lEOpd3DfzTvHS6FLpFiOWcw=;
	b=PJK6uMQp2aDC7ZWedh7zRMemmchcI+i7s9f48BxhKApAucc+XpYFoWt6mCEHZuFRURHQ
	 TMR8/Hgj5FRsbytcKXpwCLs3nzZdyO9RO1E8sYwzcXkmxSsaWk2SDAnSsbNdR8CAKFqAh
	 nczQHvCUN+Z7qON336qjhYE0mHP05HreCG4rjQ5LnAWw185Wu/Az6E3so2+bncno2ulPs
	 x2fWbOVzXu1XbeEOaoBMV7GKrK3NrUTKQnVETHJ/MBip6xQ+VUuj4+6lhSjd8/y9/7dJ+
	 YkX/juARn0ffEPmqiPq/bjrBXT0TZCcwwfGQ6sgK8/LV5lVsEE5ZjIq5h1aBjiI5nkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqIY0HFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25081606A31D;
	Wed, 16 Dec 2026 01:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqIY0HFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16061F01562;
	Wed, 16 Dec 2026 01:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384405;
	bh=FvINUSIbOe0yKrAjGo21lEOpd3DfzTvHS6FLpFiOWcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RqIY0HFGSHoKpwqc6HSTMEKJYBxvXPwivGdN9pBsSNydNFbWhwCAQEecbeu44+0Im
	 51ZUolix2du8uFFQdcSmUQsdGJ6PksQBypZrenS1yt/2e6r37wU2u0RP85Fs4knHaM
	 yO715Bz5+UQRe3AoBgMNnD+PJfE7IJMMAHjf9aFHniL/gg+oQrVocut3N5sDUeIykh
	 UsMZ1etszhlhno+oBZdM6nqYAN5nItB+P24aZuitpKQ3Di+IhjMzg/AdAxVr4bKgVK
	 6ScUB0SaJF5DgNTjmGcDjGmHAv7B5ohC2RfUmqmBOQGfKf0FUOxfbkHpt3S8r+UrU2
	 eFrP79CG+UiqA==
Message-ID: <sashiko-outbox-271782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/8] rust: vfio: add PCI variant driver abstractions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Song" <xinmengs@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, "Liam
 R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, "Lorenzo Stoakes" <ljs@kernel.org>
In-Reply-To: <20261215012447.2730289-7-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
 <20261215012447.2730289-7-xinmengs@nvidia.com>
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
Date: Wed, 16 Dec 2026 01:26:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vfio/pci: RUST_VFIO_PCI_ABSTRACTIONS depends on promptless
  VFIO_PCI_CORE=3Dy
--

commit e8742d918f6a6b0e712a7a1c324dbafe348972ac
Author: Danilo Krummrich <dakr@kernel.org>

rust: vfio: add PCI variant driver abstractions

This commit adds Rust abstractions for writing VFIO PCI variant drivers
using vfio-pci-core, including Operations, Device, Registration, I/O
callback helpers, and DMA buffer export support.

> diff --git a/drivers/vfio/pci/Kconfig b/drivers/vfio/pci/Kconfig
> index 296bf01e185ec..e108804524e32 100644
> --- a/drivers/vfio/pci/Kconfig
> +++ b/drivers/vfio/pci/Kconfig
> @@ -7,6 +7,16 @@ config VFIO_PCI_CORE
>  	select VFIO_VIRQFD
>  	select IRQ_BYPASS_MANAGER
> =20
> +config RUST_VFIO_PCI_ABSTRACTIONS
> +	bool "Rust VFIO PCI abstractions"
> +	depends on RUST_VFIO_ABSTRACTIONS && VFIO_PCI_CORE=3Dy
> +	help
> +	  This enables the Rust abstractions for writing VFIO PCI variant
> +	  drivers using the VFIO PCI core API. Say Y here if you want to
> +	  build such a driver, even as a module.
> +
> +	  If you don't know what to do here, say N.

[Severity: Medium]
Does depending on VFIO_PCI_CORE=3Dy leave RUST_VFIO_PCI_ABSTRACTIONS hidden
and unselectable?

VFIO_PCI_CORE has no prompt and is only enabled when selected by a driver.
When VFIO_PCI=3Dm or VFIO_PCI=3Dn with no built-in C variant driver,
VFIO_PCI_CORE cannot be set to y, leaving RUST_VFIO_PCI_ABSTRACTIONS
unselectable even for modular Rust variant drivers.

Should this depend on RUST_VFIO_ABSTRACTIONS and select VFIO_PCI_CORE
instead, so enabling this bool forces VFIO_PCI_CORE=3Dy?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215012447.2730=
289-1-xinmengs@nvidia.com?part=3D6

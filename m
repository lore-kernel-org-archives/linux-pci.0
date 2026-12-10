Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946303;
	b=whYox2Vct9Eb3pnKrcZQ4URwtyQ4y0qW8Sz7chqg5TmoqVSriAQ9kBJFdp6rOKhVa9Az
	 tmFAeSlSExzi7oh1XKtNtcgfavyFnOPgCnHN0Dob/VE3KCZPrWL2N4LJJ9CFAKEw3qM0K
	 qGIJLHQTPriwdSxJposNPDkyqT3E87zgGACaX6IwOHvs60xA8t5aEJk3kikH2MVbOxvKw
	 z2rpeu0DyHtRIaa0WI+oEbSW19XekIZIgPf3rMfwTaLd1QbXWMM9biM0bCjIoevoSmXW0
	 CxmRG3TZbNcIv3szlobVOEsST4EAbPaBRPTl3lSEbUQOJhjmCyPZfZfPmQxnp/eRPYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946303;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:References:
	 In-Reply-To;
	bh=nRWTd2INAKZ5ZLTve5+ylXcCaThaaVMnkNlT8p0cyLE=;
	b=jp95rQOx/OViR9CwTYdkKzXoNEp7nqhBimm0O/L8zP3A5LhglFn8EKfu3ASkjut5iwH7
	 qK09o5zbyp6wzmgU7o9vKVWdIqngJy3byQG8gBT5eSfx92Rt0tt+sc1UIyZiD/PU9f/LL
	 KOwKRZh2ZW3+l2tovXbcKX3dVzorqofvrne371sSL3O59BlyIz3JpZ3mBrFWHixyudGUI
	 76ifXDGvNNQdAr5CjiBECeeYEZabqioyjmiXexB+X5IfpNu0JQiGawmPcl9/Nt5MKoNMr
	 O9Wv0e7XQIEUjHCGCguA8ZZuVHH1YX5kPdgyGpqyRmolNbg7Ba6yXX72uJC1dzPoDXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N95gm+5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15847606A31A;
	Thu, 10 Dec 2026 23:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N95gm+5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8531F0092B;
	Thu, 10 Dec 2026 23:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946302;
	bh=nRWTd2INAKZ5ZLTve5+ylXcCaThaaVMnkNlT8p0cyLE=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=N95gm+5c7er1HmCjbYVcJLFmVrxDV2FOroUPWkU23bnuoqxSMwPsTtJpTM+B32juY
	 M2fb+MN11Gq5r19I0jlY8QMe0dpy94ZZXh0WhgHBb+3bKB+55UB2TFSE0NctP60j0S
	 W0jLJ+VVaWB6tLg9yp2cy7uZn52YmNEKerCLTj21Mb7PMpczkWvtcD1Hxoo8/ik1ft
	 EZZco2kNTlEPWrz1+TCf4k/nQU6EDs1SrMa8UhHEt214uk/uDMINFGbrE95wbvcsHe
	 bEqgLrHW241RunoYHjGo3G1eF6flgsf2hjJy90guUsi9I9KbpKPn9Fg3kdIWAN0Hw9
	 eizMtvnQbFrzA==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 00:44:53 +0100
Message-Id: <DNHGAQY4DNC5.3160IK87MIZDJ@kernel.org>
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v6 7/7] rust: vfio: pci: add Operations::bar_len()
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-8-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-8-xinmengs@nvidia.com>

On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> +    #[optional]
> +    fn bar_len<'res>(
> +        _reg_data: &Self::RegistrationData<'res>,
> +        _open_data: Pin<&Self::OpenData<'_, 'res>>,
> +        _bar: u32,

IIUC, this is already guaranteed to be < PCI_STD_NUM_BARS, so it would be n=
ice
to capture this invariant with a new type, maybe pci::StandardBarIndex in
pci/io.rs with a re-export from pci.rs.  It can have both an unsafe constru=
ctor
and a fallible safe constructor that checks the range.

> +/// Returns the size of BAR `bar` as userspace sees it: the size from [`=
Operations::bar_len`],
> +/// capped at the size of the PCI resource, or else the size of the reso=
urce.
> +///
> +/// # Safety
> +///
> +/// `vdev` must belong to a registered `Device<T>` whose open data exist=
s and is not destroyed
> +/// before return, and `bar` must be the index of a standard BAR.
> +unsafe fn presented_bar_len<T: Operations>(
> +    vdev: *mut bindings::vfio_pci_core_device,
> +    bar: c_int,
> +) -> bindings::resource_size_t {

I think the function can be safe, consider this signature.

	impl<T: Operations> Device<T, DataQuery> {
	    fn presented_bar_len(&self, bar: pci::StandardBarIndex) -> ResourceSiz=
e {}
	}

> +    // SAFETY: `vdev` is a live `vfio_pci_core_device`, whose `pdev` is =
the device bound to
> +    // this driver, and `bar` is one of its standard BARs.
> +    let physical =3D unsafe { bindings::pci_resource_len((*vdev).pdev, b=
ar) };

If we add

	impl<T: Operations, Ctx: DeviceContext> Device<T, Ctx> {
	    fn pci_device(&self) -> &pci::Device {}
	}

this just becomes

	vdev.pci_device().resource_len()

Thanks,
Danilo

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454095;
	b=Jx3itDW31M8AWs+GAtVPTV0etzCENKNvJ9YZ28OJwvWeKO7chvN1cRmN3943KtnX5dYp
	 8wh7CHwmuol4e/H1PC1sf7kWRbjha700DhNHVvigHrhDGoCiO/KULcenTZ0ZRXCoQJ/of
	 ySQXe88MlhOl9gFHUYfjE9EDTkC6nKslAQR34NjQjTcD1JKAu1SPqF0DRxNqwDch6WUTA
	 gh2rjKSNJ8GeBojse7Uyqw1YlMCtzGiJCVd8QQVxAbOmSQV7OTWodgh3bASAwRahiJ9OW
	 2sM1wKuWc5Hpf0xCB3wy5j6prOLJN5CKDSRHxS9u1ToU0t7LbIla+FyxLZEQoQQEVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454095;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=OKos0lgWzS6Gt3Ze8e8cHkoBxqakPuIBURO7emNSe8U=;
	b=pJYJlsZFK+Gj2/eaZHY6n+W7I1KrVi8AhuHiZ/gwX9t3JJG1AQQINa8ukNoucK/GsiKK
	 id7mSf5IP2zbCIP89Nn4hB8lZRNrkl87+KNUJf7KWQyi1KWbY7SzQhhFT0J4hFKObtJ6V
	 pgFKSrNyX2AuWLHb+qw1ZLBbz0eYCd5LP0Dyy3GaykrqQmr71gqNfa24Vjak8iX116z3s
	 6IEgOcvhmg9PWXx++HvpHXMWXa/OW7xNnQvlr91etkpSImnXGUlRp5rMdxs/IL+ZMmOhE
	 BR3xlBdkvQ9Ks8i3VaEGN5YWoMrHlwItF8JjTn/jKPVmAK7TiUMKOQyLYO7Q0L2oFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRmKUZzs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC26606A329;
	Wed, 16 Dec 2026 20:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRmKUZzs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026341F00936;
	Wed, 16 Dec 2026 20:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454095;
	bh=OKos0lgWzS6Gt3Ze8e8cHkoBxqakPuIBURO7emNSe8U=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=IRmKUZzsBFtFPOMKzOGTi/eyE9qpc8m9sFNQanwT9SlMSPuhrTrZZuM0p2+VqAEJR
	 TIE5xTNj/9u0XZtUG0LCJxti3G2KmGoxSw2WH8NUrtAKTDmO38vHf2FvdVnzp0utu5
	 YhYHKWevTaBB8DcGbttxJlLP7Dq0VDEzZZk2hoZJcuO6BRHipF9aeM7JTps0T4KwI7
	 xiAPc5cCcH8Nm/K0ne3HkaQpW6oSYaJ4rzaFVseIiyiYWpJl9YN6/zMWyU/5urjq2R
	 De+Pir0QARDJw/eSLrFUmxxF7OyGJHTMHX4EM+V99ipaDjm1ijb6YF7Gal4wvlv1DP
	 4tKH+8aYr9tRw==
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
Date: Wed, 16 Dec 2026 21:48:05 +0100
Message-Id: <DNMGANF4EAH5.17YNEI1ZWS6F5@kernel.org>
Subject: Re: [PATCH v7 7/8] rust: pci: add StandardBarIndex and
 Device::from_raw()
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
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
 <20261215012447.2730289-8-xinmengs@nvidia.com>
In-Reply-To: <20261215012447.2730289-8-xinmengs@nvidia.com>

On Tue Dec 15, 2026 at 2:24 AM CET, Simon Song wrote:
> The Rust VFIO PCI abstraction needs a checked type for standard BAR
> indices in its BAR length callback. It also needs to borrow a
> pci::Device from the struct pci_dev pointer that the VFIO PCI core
> keeps, to read the resource length.
>
> Add StandardBarIndex for indices below PCI_STD_NUM_BARS and
> Device::from_raw() to borrow a Device from a struct pci_dev pointer.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>
> ---
>  rust/kernel/pci.rs    | 16 +++++++++++++++-
>  rust/kernel/pci/io.rs | 29 +++++++++++++++++++++++++++++
>  2 files changed, 44 insertions(+), 1 deletion(-)
>
> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
> index 706e8d8907477..1cbd61353c7b5 100644
> --- a/rust/kernel/pci.rs
> +++ b/rust/kernel/pci.rs
> @@ -59,7 +59,8 @@
>      ConfigSpaceSize,
>      DevresBar,
>      Extended,
> -    Normal, //
> +    Normal,
> +    StandardBarIndex, //
>  };
>  pub use self::iov::{
>      SriovDisable,
> @@ -690,6 +691,19 @@ pub struct Device<Ctx: device::DeviceContext =3D dev=
ice::Normal>(
>  );
> =20
>  impl<Ctx: device::DeviceContext> Device<Ctx> {
> +    /// Creates a reference to a [`Device`] from a pointer to a `struct =
pci_dev`.
> +    ///
> +    /// # Safety
> +    ///
> +    /// `ptr` must point to a valid `struct pci_dev` whose reference cou=
nt remains nonzero
> +    /// throughout `'a`. The caller must uphold the guarantees of `Ctx` =
throughout `'a`.
> +    #[inline]
> +    pub unsafe fn from_raw<'a>(ptr: *mut bindings::pci_dev) -> &'a Self =
{
> +        // SAFETY: By the safety requirements, `ptr` is valid for `'a`, =
and `Self` is a
> +        // transparent wrapper of `struct pci_dev`.
> +        unsafe { &*ptr.cast() }
> +    }

This should be a separate patch.

I also think it would be nice to avoid having this function. I wonder if we=
 can
just do

      // SAFETY: The `IoContext` guarantees that the PCI device remains
      // registered and alive for the lifetime of this borrow.
      let dev =3D unsafe { device::Device::from_raw((*self.as_raw_vfio()).d=
ev) };

      // SAFETY: The VFIO device was allocated with the embedded struct
      // device of a PCI device.
      unsafe { device::AsBusDevice::from_device(dev) }

where usually AsBusDevice is used with a generic type, but vfio::pci::Devic=
e
obviously always has a parent pci::Device.

> +
>      #[inline]
>      fn as_raw(&self) -> *mut bindings::pci_dev {
>          self.0.get()
> diff --git a/rust/kernel/pci/io.rs b/rust/kernel/pci/io.rs
> index 953e16735c6ed..e4e6e36a99d24 100644
> --- a/rust/kernel/pci/io.rs
> +++ b/rust/kernel/pci/io.rs
> @@ -158,6 +158,35 @@ fn as_view(self) -> ConfigSpace<'a, T> {
>      }
>  }
> =20
> +/// The index of one of the standard BARs of a PCI device.
> +///
> +/// # Invariants
> +///
> +/// The index is less than `PCI_STD_NUM_BARS`.
> +#[derive(Clone, Copy, Debug, PartialEq, Eq)]
> +pub struct StandardBarIndex(u32);
> +
> +impl StandardBarIndex {
> +    /// Creates a standard BAR index.
> +    ///
> +    /// Returns [`EINVAL`] if `index` is at least `PCI_STD_NUM_BARS`.
> +    #[inline]
> +    pub const fn new(index: u32) -> Result<Self> {
> +        if index >=3D bindings::PCI_STD_NUM_BARS {
> +            return Err(EINVAL);
> +        }
> +
> +        // INVARIANT: `index` was checked above.
> +        Ok(Self(index))
> +    }
> +
> +    /// Returns the index as an integer.
> +    #[inline]
> +    pub const fn as_u32(self) -> u32 {

I'd rather name this into_raw(). Also, most PCI functions use int instead o=
f
unsigned int I think.

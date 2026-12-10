Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943692;
	b=v40mZX+VvQ6jJBG1P78ighvCRxl6zboc14p8chdwmlL1BYG0NixNR0F8UghaagSb7ZYF
	 PQMSUbelrNKAOxAMaCLaNzW33QrLra9k0XGYNUPzNJ2ULUl9YcHQF64MNNDBod49d/CYo
	 ed+teBmVuy/9sVVZFAmJHQlLXdFS1qI7xxKGkMO0YkCdhOoctS9/ROUzWns++DKRbq5ki
	 0wtXF6ZakUCjkO72qkoQFE1v0dNe5kAaYXp/NmFQJqjdfbKjU6xWEvpCpaBC1Uy/8brog
	 TQ7MO6pbSTkNgEX5f6C7VVw4aP4815qA/uUcFlhK8JdgEzIUP0TURqzUo/tcnw8trPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943692;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=egDrYaT9eKOwFAYV6hrYohc8Edsq9qir9RlAH6bHE3Q=;
	b=AeJCKTuKCbX0zCKvVQ1T+1JL/KjeISSWJEdFRCYq1pQPt8j7wNyJ4RZiRkQkLOU+lGQ8
	 ao1IJhznSOFZ6rRJQJfVnhWjm/RBWq8TemXsasGgICR5sR47zK3CepfyPhvtuS4tcXZyk
	 JvCMtTbj/+qWjHpdASTlF1R8FrBRbF/8TGN4ikSwxRV4kPDylUWLXKhkpgdiUYLMALR3Y
	 U0bt9DoQQwZgGv3wVuMfWR3qDXCREN8nzHgQgn/WAFa55cWmJ21OieAUluhsCniIu3Rs0
	 5PguaInB+WtBWg7fiIyInlm6ubQFSPSrGGt28OB29aglVvokOXHWlJ82FlZEoBOe03w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTtvLnXH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE87606A31A;
	Thu, 10 Dec 2026 23:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTtvLnXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841F41F0092B;
	Thu, 10 Dec 2026 23:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943692;
	bh=egDrYaT9eKOwFAYV6hrYohc8Edsq9qir9RlAH6bHE3Q=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=TTtvLnXHPT/L6hLVMTaAuSCMcxw9BBs2piNSpTKD9RR8peSsaCbMpIG9ok0N9wdBM
	 SwxOE2l4gIiQOxQX6R/vDSMqTdqWlt5J9RzZWwpAevD26RwctIdV8EpK55p6RD3UDC
	 nNTrhXNNICuM27OTfjL3LtnZoO8gF8KoGp/UDxe0RAM+YyBpNcqAKxxJfXayFoiMmA
	 p0kZVXKl74UCFtWBXw22XZ3Oz6aTY0FGWmoHXiPDD8L9NHooLBYqVXr9clGPuarUFU
	 uAB24VgQyD3UpXSonf3Bggj1+P0OLzmiDaCSP4AIUHWx9bX25gEeqHj9aGF0Y+wPUe
	 QPpN+xiyN2lsQ==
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
Date: Fri, 11 Dec 2026 00:01:22 +0100
Message-Id: <DNHFDFAPNFQ3.A06BYZA8L3S4@kernel.org>
Subject: Re: [PATCH v6 6/7] rust: vfio: add PCI variant driver abstractions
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
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-7-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-7-xinmengs@nvidia.com>

On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> +impl<'a, T: Operations> Registration<'a, T> {
> +    /// Allocate a VFIO PCI device for `pdev` and register it with its c=
allback data.
> +    ///
> +    /// Initialization fails with [`EINVAL`] if the PCI driver bound to =
`pdev` does not manage
> +    /// DMA ownership, or if it provides an SR-IOV configuration callbac=
k, which this abstraction
> +    /// does not support.
> +    ///
> +    /// # Safety
> +    ///
> +    /// The returned initializer must be run with `pdev`'s device lock h=
eld on the current

We can avoid this safety requirement, see below.

> +    /// thread. If initialization succeeds, the `Registration` must rema=
in in the bus device
> +    /// private data of the driver bound to `pdev` and be dropped with t=
hat lock held, during
> +    /// unbind or probe failure. It must not be leaked. Discarding the i=
nitializer without
> +    /// running it is permitted.

Please drop " Discarding the initializer without running it is permitted.",=
 it
is not a safety requirement.

> +    pub unsafe fn new<E>(
> +        pdev: &'a pci::Device<device::Core<'_>>,

If we name this lifetime we can use it to constrain the initializer.

> +        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
> +    ) -> impl PinInit<Self, Error>
> +    where
> +        Error: From<E>,
> +    {
> +        // Capture the bound reference without retaining `Core`'s callba=
ck brand. Running the
> +        // initializer still requires the lock stated in the safety cont=
ract.
> +        let pdev: &'a pci::Device<device::Bound> =3D pdev;

This is not needed, as we can capture the pci::Device<Core<'_>> in the
initializer.

With the diff below applied, this looks good to me!

diff --git a/rust/kernel/vfio/pci.rs b/rust/kernel/vfio/pci.rs
index 9da50b191a83..1915a482a3d2 100644
--- a/rust/kernel/vfio/pci.rs
+++ b/rust/kernel/vfio/pci.rs
@@ -853,22 +853,17 @@ impl<'a, T: Operations> Registration<'a, T> {
     ///
     /// # Safety
     ///
-    /// The returned initializer must be run with `pdev`'s device lock hel=
d on the current
-    /// thread. If initialization succeeds, the `Registration` must remain=
 in the bus device
-    /// private data of the driver bound to `pdev` and be dropped with tha=
t lock held, during
-    /// unbind or probe failure. It must not be leaked. Discarding the ini=
tializer without
-    /// running it is permitted.
-    pub unsafe fn new<E>(
-        pdev: &'a pci::Device<device::Core<'_>>,
-        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
-    ) -> impl PinInit<Self, Error>
+    /// If initialization succeeds, the `Registration` must remain in the =
bus device private data of
+    /// the driver bound to `pdev` and be dropped with that lock held, dur=
ing unbind or probe
+    /// failure. It must not be leaked.
+    pub unsafe fn new<'core, E, I>(
+        pdev: &'a pci::Device<device::Core<'core>>,
+        reg_data: I,
+    ) -> impl PinInit<Self, Error> + use<'a, 'core, E, I, T>
     where
+        I: PinInit<T::RegistrationData<'a>, E>,
         Error: From<E>,
     {
-        // Capture the bound reference without retaining `Core`'s callback=
 brand. Running the
-        // initializer still requires the lock stated in the safety contra=
ct.
-        let pdev: &'a pci::Device<device::Bound> =3D pdev;
-
         try_pin_init!(Self {
             dev: {
                 if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov=
_configure() {

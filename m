Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657607;
	b=U2Q9g5LH4U910Bx3l5V8OcZLCGz2VSziNZjVOlTEPrZLVMYZx02AwPi6rgWaTnlAmXJ5
	 1ECtH79uvmTxAqVyeSE+zzdKak2t0aQLZ0CgwB7G2Tjjub/RC+oij5yFR3iz7+X2cW/SJ
	 bvDYaOh2nzpD2gGeuT79NJGnloQwOWpy6L3XwMILfNlRs3FDiCk2vJ+0KWCu8kgw/6Nf8
	 80nJMWLD8FwX10i90SvSylFiRNlRaIRDR6c4e7SBXkHVjTqUDNLZnrSVyywRdt4fkSwTZ
	 eJ7u7tsmOjS/OB3JBqBuCToy8QP6aPM4w+Ae0XZS49bRUY8CR2sOXlTvzZ9f+qE/fOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657607;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=rKI+dkfgEw89BGPxcsmkwI3t8yXrBPXrHZEqYkw+SEI=;
	b=YOq7ckFt6aqsY91tkG6lzuMgjtmOinO97zPep699gyFps/DikXsEQhk/0I+ta7xP/TvB
	 s/BXOkgHJcjfOSjwPJMTe6PBIa76GOJ8s5JTfx1yLOSrKnvHEZa5Fi90mfnVElmpa7PLi
	 iOMLwsOTYcsCfNXEHF6tJ9Elve6YErQS5xq97DRvedmITux7h39TrjfYu57Eq++qbLND4
	 UYua0g5d0To0BzoFRpdgQW5udhRPUp+6IY8+YzjlTv/QJNJtEUYRsGpfc46zvNlA8IP8c
	 B1yDgTWd6xKhH5ZpOv7L6/IbYz6Z3jHGMbqoxPU6f0nkU8+CMneTHPg+0LaSGuqCB+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko7Xb3oC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AEB606A684;
	Mon,  7 Dec 2026 15:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko7Xb3oC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99CC11F00936;
	Mon,  7 Dec 2026 15:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657607;
	bh=rKI+dkfgEw89BGPxcsmkwI3t8yXrBPXrHZEqYkw+SEI=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=ko7Xb3oCmcEBYqoqjCGf2D6SL9XZNKHA+geEWkc6Ucy9/RDnwipwZnD53ax91Giid
	 h7S+BTn4WM/YUICmEptiHCCYQwp1hDawF7ssPzHg32USMVDCQS8PqRtDuIrFZ5N27g
	 eSSNxFrH+BuVBa+eiydb7e0zXusQLXvXz0OLU3Aol8Ba48PXUbtfG0Phg6w+2p7byj
	 GEzLtGeJtdLc6Y25g2zihh2lL9NKYy19v97hbxXt2uJKy5EslRdrVQJZoiCBZ9hVD7
	 MX9wvBBtd4MaFGapRrdLTUH/1s4HpKuM6eHWJgKDbfvaxiHLg/S1NAVDWXGSnYRLJY
	 KMs+73+aPjVZQ==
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
Date: Mon, 07 Dec 2026 16:33:17 +0100
Message-Id: <DNELYPQW9PSO.R54RDG8332UH@kernel.org>
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>,
 <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
 <a.hindborg@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
 <jhubbard@nvidia.com>, <ecourtney@nvidia.com>, <cjia@nvidia.com>,
 <smitra@nvidia.com>, <kjaju@nvidia.com>, <alkumar@nvidia.com>,
 <ankita@nvidia.com>, <aniketa@nvidia.com>, <kwankhede@nvidia.com>,
 <targupta@nvidia.com>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>, <zhiw@nvidia.com>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, "Lorenzo Stoakes"
 <ljs@kernel.org>
To: "Gary Guo" <gary@garyguo.net>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
 <DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net>
In-Reply-To: <DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net>

On Mon Dec 7, 2026 at 2:51 PM CET, Gary Guo wrote:
> On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
>> +/// The registration of a VFIO PCI variant device.
>> +///
>> +/// Owns both the VFIO device reference and the registration data, tyin=
g
>> +/// resource lifetimes to the PCI binding scope `'a`. The device is reg=
istered
>> +/// on construction and unregistered when the `Registration` is dropped=
.
>> +pub struct Registration<'a, T: Operations> {
>> +    dev: ARef<Device<T>>,
>> +    reg_data: Pin<KBox<T::RegistrationData<'a>>>,

This should just be T::RegistrationData<'a> and Registration should be
#[pin_data].

>> +impl<'a, T: Operations> Registration<'a, T> {
>> +    /// Allocate a VFIO PCI device for `pdev` and register it with its =
callback data.
>> +    ///
>> +    /// Returns [`EINVAL`] if the PCI driver bound to `pdev` does not m=
anage DMA ownership, or if
>> +    /// it provides an SR-IOV configuration callback, which this abstra=
ction does not support.
>> +    ///
>> +    /// # Safety
>> +    ///
>> +    /// The returned `Registration` must be stored in the bus device pr=
ivate data of the driver
>> +    /// bound to `pdev`, and must not be leaked: it has to be dropped w=
hile that driver is being
>> +    /// unbound from `pdev`, or when its probe fails.
>> +    pub unsafe fn new(
>> +        pdev: &'a pci::Device<device::Core<'_>>,
>> +        reg_data: impl PinInit<T::RegistrationData<'a>, Error>,

This could also be a generic error E.

>> +    ) -> Result<Self> {

This should return impl PinInit<Self, Error> where Error: From<E>.

>> +        if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_conf=
igure() {
>> +            return Err(EINVAL);
>> +        }
>> +
>> +        let dev =3D Device::<T>::new(pdev)?;
>> +
>> +        let reg_data: Pin<KBox<T::RegistrationData<'a>>> =3D KBox::pin_=
init(reg_data, GFP_KERNEL)?;
>
> Eh, why does this need to be boxed? Actually, why do we need to allocate
> separately at all? Couldn't `Device` just hold the registration data by i=
tself
> instead of having to hold a pointer?

Yeah, it shouldn't be boxed, but it also shouldn't live in Device. We do ac=
cess
T::RegistrationData via Registration (see below), plus the registration dat=
a's
lifetime is better represented by Registration having explicit ownership.

>> +    /// Prepare the variant driver's state for a PCI reset.
>> +    pub fn reset_prepare(&self) {
>> +        T::reset_prepare(&self.reg_data);
>> +    }
>> +
>> +    /// Complete the variant driver's state update after a PCI reset.
>> +    pub fn reset_done(&self) -> Result {
>> +        T::reset_done(&self.reg_data)
>> +    }
>> +
>> +    /// Signal the VFIO error interrupt and return the PCI recovery res=
ult.
>> +    pub fn error_detected(&self) -> pci::ErsResult {
>> +        // SAFETY: This owner keeps the initialized VFIO core device al=
ive.
>> +        let result =3D unsafe { bindings::vfio_pci_core_aer_err_detecte=
d(self.dev.as_raw()) };
>> +        // The VFIO PCI core only returns results `pci::ErsResult` repr=
esents.
>> +        pci::ErsResult::from_raw(result).unwrap_or(pci::ErsResult::None=
)
>> +    }
>> +}

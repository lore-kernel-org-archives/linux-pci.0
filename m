Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657114;
	b=hbBL0kbKUbxrScjOTUsmclLzNrmUoOLRypfozzPXbi/QhzN1TbtH6F6FqKrFJGKIleWC
	 IHaFhbMENBD5bONUZBYa89cGx/IwwHUrFBWA4EqMx+T8FsktD9PGCUGMNYUQestsDrkCM
	 m4UPK+JW+uNq+EbEHYTw4fVN6NfctK8wOxJerlZKHdcZzJP3DvDTL68zET4Qta6HvHOS+
	 syUC5xvDGdyS06vWyxhUZGF9X7sYNrGHyUyjdHwka9XaBcSY7PJJELd4ELvnPkrPkWX9P
	 8RrVYauhOHVGAR4U78YOn9KNNffanO6EsO0gfTaxG9V4QnxxFUdRg1jL9wSCaTcF/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657114;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=bF23IFBUQFUe/nk7wX8WhFvN4gX49fVXrsgwcxwBhLw=;
	b=qvMt3sDe9Q4NRagCi46Ef8Sh2OGiZGXX6Km++nlTtiuSh73zbIYrAfO2Bf07cRTe5Z9F
	 Ze0Qje3/NJ3QqzAFWXveoUrfPm7tsF/xWUMLvslGLiIsfw8206g4V1QkLJJrh8X7XAR1L
	 pCFl6gc27n8zwz9m+eZ0zowfs4IB9BUp89434QdMAsrq2V9EqeVWVMVgImG/R9R8+T1SI
	 Y0EpYk45u4ypxO2bX5k87RwtVnGI9DuiO1PbawOxm+MFZSqYHti9i4hbYjX95D6lC+3ia
	 x4wPUBwCWqM2bumjKPuIs8ybtvdIfJd9FQFPAarHVJXXMeau3SV/m5xgYY2oweHTEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYXZ9SiL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EBA606A680;
	Mon,  7 Dec 2026 15:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYXZ9SiL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9637A1F00936;
	Mon,  7 Dec 2026 15:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657114;
	bh=bF23IFBUQFUe/nk7wX8WhFvN4gX49fVXrsgwcxwBhLw=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=IYXZ9SiLa8pFTWZLYs6VkcX7SctHLREU7gtr9gzBpZCG6VqmRH/4WqcbQY2BO1+Um
	 v47O3IatloOAtCFCG6a2eYX/KLB6DxpF3InNUS+N0tBAoC/ZqNN+4GA9q1wGVNEG3Z
	 IyLRtGMOP+GVxJidR+uztCOiBr/8SBvxS0qrtkYZEcd4haHCrRX8NC45a9ViTNozPt
	 xhQRktErED7cXuUZ48xzBik7C45Z48QTT1frqgW6mSGTBcWZIFGr3qy4hKCn/2QpZd
	 QO+ieoeA4Pskgl5lY5SxGf6zzW8xrTx7EImfHKgQT++YSBPGy3dGCPM6ZdTPJ4zoak
	 FM40exHirz1GA==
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
Date: Mon, 07 Dec 2026 16:25:03 +0100
Message-Id: <DNELSF4CEQ1J.QYFLGJI7NZE9@kernel.org>
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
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
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-5-xinmengs@nvidia.com>

On Fri Dec 4, 2026 at 5:17 AM CET, Simon Song wrote:
> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
> index 078da469d98a..ae701027b101 100644
> --- a/rust/kernel/pci.rs
> +++ b/rust/kernel/pci.rs
> @@ -459,6 +459,19 @@ pub enum ErsResult {
>  }
> =20
>  impl ErsResult {
> +    #[cfg_attr(not(CONFIG_VFIO_PCI_CORE =3D "y"), expect(dead_code))]
> +    #[inline]
> +    pub(crate) fn from_raw(result: bindings::pci_ers_result_t) -> Option=
<Self> {
> +        match result {
> +            bindings::pci_ers_result_PCI_ERS_RESULT_NONE =3D> Some(Self:=
:None),
> +            bindings::pci_ers_result_PCI_ERS_RESULT_CAN_RECOVER =3D> Som=
e(Self::CanRecover),
> +            bindings::pci_ers_result_PCI_ERS_RESULT_NEED_RESET =3D> Some=
(Self::NeedReset),
> +            bindings::pci_ers_result_PCI_ERS_RESULT_DISCONNECT =3D> Some=
(Self::Disconnect),
> +            bindings::pci_ers_result_PCI_ERS_RESULT_RECOVERED =3D> Some(=
Self::Recovered),
> +            _ =3D> None,
> +        }
> +    }
> +

This should be a separate patch.

Also, please just make the function public and document that it should only=
 be
used from PCI and VFIO core code. Once we have the new build system pub(cra=
te)
won't work for this anymore.

>      fn as_raw(self) -> bindings::pci_ers_result_t {
>          match self {
>              Self::None =3D> bindings::pci_ers_result_PCI_ERS_RESULT_NONE=
,
> @@ -813,6 +826,32 @@ pub fn domain_nr(&self) -> u32 {
>          // handle.
>          domain_nr as u32
>      }
> +
> +    /// Returns whether the bound driver manages DMA ownership.
> +    #[inline]
> +    pub fn driver_has_managed_dma(&self) -> bool {
> +        // SAFETY: The bound context keeps `dev.driver` valid and unchan=
ged.
> +        let driver =3D unsafe { (*self.as_ref().as_raw()).driver };
> +
> +        // SAFETY: The driver of a PCI device is embedded in a `struct p=
ci_driver`.
> +        let driver =3D unsafe { crate::container_of!(driver, bindings::p=
ci_driver, driver) };
> +
> +        // SAFETY: `driver` is valid and `driver_managed_dma` is immutab=
le while registered.
> +        unsafe { (*driver).driver_managed_dma }
> +    }
> +
> +    /// Returns whether the bound driver provides an SR-IOV configuratio=
n callback.
> +    #[inline]
> +    pub fn driver_has_sriov_configure(&self) -> bool {
> +        // SAFETY: The bound context keeps `dev.driver` valid and unchan=
ged.
> +        let driver =3D unsafe { (*self.as_ref().as_raw()).driver };
> +
> +        // SAFETY: The driver of a PCI device is embedded in a `struct p=
ci_driver`.
> +        let driver =3D unsafe { crate::container_of!(driver, bindings::p=
ci_driver, driver) };
> +
> +        // SAFETY: `driver` is valid and `sriov_configure` is immutable =
while registered.
> +        unsafe { (*driver).sriov_configure }.is_some()
> +    }
>  }

This should also be a seaparet patch.

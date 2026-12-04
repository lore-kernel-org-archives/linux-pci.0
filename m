Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410358;
	b=zOGnkO3uDFePA9R0+KiM+BeBsrOCUQiR9GGXaSyzKfZyU4YE3yK4K4Lu0DUlI/uQaKac
	 KVfGTsMukDtfNlBrKdxENXIHm73bY/VxBBbQfDqOicgz+x+7FUMaNbRu/do14+zjtTb/B
	 gcauwd1A4eEQLhuJN3UGoHFBzK2g2grBZYrpvCGY+/y9EL6lwbZr0D2L0O2JmiWGuv4AT
	 HXhdKKOSnByYSFdynu2qW/z9NdipLfWEbbZTQorVsCJCRPzwP/6YFWulu4ZhCygY/ReUS
	 Yfcf/USc+vV6IlYz5+7S9qY2lReeYpBchQUlOLDbK+vbFYqdPnNOmC1KqohVMTA4csg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410358;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=v1bS9kU61lFJ29SL8AM14RvvBpSbmR6zew1MgviZKFA=;
	b=xbHZpvID/Ojp3KRRr5GKauIChRg91UqLl38EqBqMUx9EqgUfxkv4Eh7esQp0uEd9hKdJ
	 Ie/qe/PSVXlKXU2p+XmpqlWUBngQm1i07QOgx6NYB2Nas+8knojld4+ox4I/kP7MT+H+V
	 EsHFh/F23HRKpL8rfJMWyjdWg06D1LYrT+Wz2p55PioSDT4/7idnziJoTu3Bw+2FXkVnA
	 kkDCWsJR+2HQoauNKlLIECcCsSNRPlyrFbaBHQO2g9VHHb2og9QJ5RjpOggsnW0pjNiuV
	 +GYHeu6IJqNdMhflJx25Bk7NLn7G/DBL0RXWaDiGLuGoyGwwC5FYDCEbeC2sjhEdABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC7N3Mt5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EBF606A322;
	Fri,  4 Dec 2026 18:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC7N3Mt5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55C131F0093B;
	Fri,  4 Dec 2026 18:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796410358;
	bh=v1bS9kU61lFJ29SL8AM14RvvBpSbmR6zew1MgviZKFA=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=SC7N3Mt5Q6BQx2+n0eHY0ey6xdhcATJNUz7jlzO+VBi1PwybWsj81tYyR39dbu8kp
	 27ESjSvrnbocyrr/YhuIHw9Umfwh3DUva9dT19tkDG7I7se8l1ItrY006RzJYhfMFx
	 m1bmwjnuqY3BvOLDfyWtiYLXqM81z/E+yYBO6h/fbpbnk+gfQ4J3QhybXzxTkeAap/
	 OkkbBOMZvxU9AK3dxRqppsXSt7i7Qn3IPzrRnCP5rfA6sd1uY0hMfk14bkeWruyH6z
	 tMQnQX5s9DYgvGv05su//iMDiKp1I+U9MSP1zqnBVII3ra35uH5/zwkus4AMUs/MA9
	 TIB23q9SVzT0g==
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
Date: Fri, 04 Dec 2026 19:52:27 +0100
Message-Id: <DNC6BKZKYHKY.HEJ7TQHDOU0P@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v6 11/34] gpu: nova-core: mm: add VramBlock
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <markus.probst@posteo.de>,
 <jhubbard@nvidia.com>, <apopple@nvidia.com>, <joelagnelf@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>
References: <cover.1796191007.git.alkumar@nvidia.com>
 <b7047e87a40b293572517c26bac148013f28a537.1796191007.git.alkumar@nvidia.com>
In-Reply-To: <b7047e87a40b293572517c26bac148013f28a537.1796191007.git.alkumar@nvidia.com>

On Wed Dec 2, 2026 at 9:28 AM CET, Alok Kumar wrote:
> +/// A physically contiguous VRAM allocation.
> +///
> +/// # Invariants
> +///
> +/// `range.start <=3D range.end`.
> +#[pin_data]
> +pub(crate) struct VramBlock {
> +    #[pin]
> +    _blocks: AllocatedBlocks,
> +    range: Range<u64>,
> +}
> +
> +impl VramBlock {
> +    /// Returns the range covered by this VRAM block.
> +    pub(crate) const fn range(&self) -> &Range<u64> {
> +        &self.range
> +    }
> +}
> +
> +impl GpuMm<'_> {
> +    /// Allocates an exact byte range relative to the buddy allocator's =
base.
> +    pub(crate) fn alloc_vram_range(

I think this should be VramBlock::new() and then GpuMm can call VramBlock::=
new()
in its alloc_vram_range() in its own module.

	impl VramBlock {
	    pub(crate) fn new(
	        buddy: &GpuBuddy,
	        range: Range<u64>,
	        align: Alignment,
	    ) -> impl PinInit<Self, Error> {
	    }
	}
=09
> +        &self,
> +        range: Range<u64>,
> +        align: Alignment,
> +    ) -> Result<impl PinInit<VramBlock, Error>> {

Please avoid Result<impl PinInit<_, Error>>, this can just be
impl PinInit<_, Error>.

> +        const PAGE_SIZE_ALIGN: Alignment =3D Alignment::new::<PAGE_SIZE>=
();
> +
> +        let align =3D if align > PAGE_SIZE_ALIGN {
> +            align
> +        } else {
> +            PAGE_SIZE_ALIGN
> +        };
> +        let size =3D range.end.checked_sub(range.start).ok_or(EINVAL)?;
> +        let buddy =3D self.buddy();
> +        let base =3D buddy.base_offset();
> +        let start =3D base.checked_add(range.start).ok_or(EOVERFLOW)?;
> +        let end =3D base.checked_add(range.end).ok_or(EOVERFLOW)?;
> +        if !start.is_multiple_of(u64::from_safe_cast(align.as_usize())) =
{
> +            return Err(EINVAL);
> +        }
> +
> +        let blocks =3D buddy.alloc_blocks(
> +            GpuBuddyAllocMode::Range(range),
> +            size,
> +            align,
> +            GpuBuddyAllocFlags::default(),
> +        );

You should be able to move the fallible calls above into the initializer.

> +        Ok(try_pin_init!(VramBlock {
> +            _blocks <- blocks,
> +            // INVARIANT: `range.start <=3D range.end` was checked above=
.
> +            range: start..end,
> +        }))
> +    }
> +}


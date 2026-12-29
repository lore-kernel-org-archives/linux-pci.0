Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581372;
	b=O7yUz21Tuw180TLpqsjLRmLkQLaXYXWghqePY5C3WNiQLEUj4HkNKrQv5fcwaC1Ihe3N
	 IgvWointdKeNQehVuqGrOMSZA9Cs9YFdS2+yZEkppjpvaXdRCc/snDpL5V/sacXKh3OWf
	 6TsIi87Crrq0fqDDG/aoHmYQAtBQJETIYSSv1rOlsM9/d0bChd2Je6QyGe5mkeevIQ/1Y
	 tej4TK+/2CRkItC2CL9cInci4RBTei6HUz6oYPStGggFsowU/SjSi9ROZmoHYOaD6WpjY
	 lOk976MvSF2xTo0SzeYNxrh4srQ3HhEsJKje+nJeQBUdPFMAOFzLqcu73A8mHYv0yGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581372;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9VS4e8Gd4JDkyzV+GRpIGdTvRWZj9l4GhgtVIuqGse0=;
	b=UmIqKmCtIx4TsY41aJP+O1XfOTbm5FtIkjcP77XJaKHF9kFXFdJ0Aubc1pKkH4eipkej
	 RoXhLI2MC882hZ7m+lG5+CAlvIWgGViixb7H8nm81PDechf4vlw6Da+pf8YgLAVjr2etx
	 +3pjBa5usJLJXppGX3XDccWCdR/mw8YivbXexYukCRS8ia8hdP5quYWpykoUOWeU+Pju3
	 P/1OcoT3VIv8MCG08hO2muW7uewVDKNuMo+XyhEo75VN4W43Py63UVAggle49RmtVaQ1e
	 RGySt0xLqFwRpw5Tg2bJJ0/MET/PydBTPji/d6l7XoficcO0h79gz8E/v3dCCSkkTMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/lZ6lYn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C93606A31F;
	Tue, 29 Dec 2026 21:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/lZ6lYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2741F000DA;
	Tue, 29 Dec 2026 21:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798581372;
	bh=9VS4e8Gd4JDkyzV+GRpIGdTvRWZj9l4GhgtVIuqGse0=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=X/lZ6lYnKqUwtSv80DJKCma+uM8+5n4cNhggazkPv0Sh07sr6zhxNdhxWOk8OlOxa
	 x0Z8X990/36Y5GOkXb4/TbwwFWn0S3wfO0f52kgA/rOUru8rkcewCthRN/UFyEZ5He
	 dMfdzzSmtKHj5fVpiCoXcW8YUyv0aq86eUSCnq9DGFZ2x1/YIl1LBDiupXEgEx1cdX
	 QNUexXu9XHjIGUApjEl6CYKNNpTGF3xuOk7QV9EBCfDANF9Qqyi+IYZ6OmZEcDA8qr
	 1pe23auxIkSZneRBEnwdWhgIYUdW50LalTK+qcqNdLWs9pUNaEwftzQgkaIW40+8cH
	 JA/zfwX9qAFBg==
Date: Tue, 29 Dec 2026 15:56:11 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Maurice Hieronymus <mhi@mailbox.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	John Hubbard <jhubbard@nvidia.com>,
	Lucas Costa <2000.costalucas@gmail.com>, linux-pci@vger.kernel.org,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v6 4/7] PCI: Add QEMU vendor ID
Message-ID: <20261229215611.GA394772@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-b4-rust-pci-edu-driver-v6-4-b865661fb8b2@mailbox.org>

On Mon, Dec 28, 2026 at 11:44:02PM +0100, Maurice Hieronymus wrote:
> QEMU's emulated PCI devices that predate its Red Hat vendor IDs (stdvga,
> bochs-display, edu) use vendor ID 0x1234. It is not registered with
> PCI-SIG, but it is a de-facto QEMU ID matched by more than one driver:
> `drivers/gpu/drm/tiny/bochs.c` open-codes it, and the Rust EDU sample
> needs it too.
> 
> Add `PCI_VENDOR_ID_QEMU` so these drivers can share the definition.
> 
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Suggested-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>

Acked-by: Bjorn Helgaas <bhelgaas@google.com>

> ---
>  include/linux/pci_ids.h | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
> index 0d02251843e3..6e9498a85dac 100644
> --- a/include/linux/pci_ids.h
> +++ b/include/linux/pci_ids.h
> @@ -1755,6 +1755,8 @@
>  #define PCI_DEVICE_ID_3DFX_VOODOO3	0x0005
>  #define PCI_DEVICE_ID_3DFX_VOODOO5	0x0009
>  
> +#define PCI_VENDOR_ID_QEMU		0x1234
> +
>  #define PCI_VENDOR_ID_AVM		0x1244
>  #define PCI_DEVICE_ID_AVM_B1		0x0700
>  #define PCI_DEVICE_ID_AVM_C4		0x0800
> 
> -- 
> 2.56.1
> 

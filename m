Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957210;
	b=HU1kHOUEheec7A3ZUwwULOi1w0SEoWLmYjfmUeiVjV/4LHDiUHTe2ARlGtMWlbuetvyf
	 EW3gWXXEHtkyHEFILP7p74joFL9E1usPoDp6r9PcnnbOJzP9N23OnLZjA0Whkte3OYBJ8
	 ZOtmpFY3qjwg+v36UwfWrklKN/FMr7MTwB5qkq89VzwkXKZfDvpp2HSZI6GHB/RhxqAjD
	 mQoz0cU6rJ85IPlpZMdANMYCTer/ometCVI69gAlSiP4IFGc8h4hVEyWaNkc7vxZOoZ/r
	 24ulki3008GrIFvCkHQ2+J9UIU1q8T01s8h6ZQzQKOn+oFyI5xERopAk2wpwnUlSfTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957210;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=Rg7KrA8P/11UupLz2gW5hq1w5uVf8e9ZN9+IUAmxN24=;
	b=E3gfxkW7LfLJ0BoSlStzwnlIJVal8uSXGYGCPEmFCFrxv3+DTZiH3+/copWlF3fA3zEd
	 +vjuqruVud9fKyVtc4l101Bq+VSWSPjWJ86mUnYW+9fZiWLsxHImLQDit1y1Oauqe858J
	 KiIfyavGo4i58CsFG9kxHUh06YCRVjqVGNQ2DYwptyma4rCv9ii9K6a3p9PqR4onIr/64
	 hMGaRnUqEbr7TOq4d1G8uKNPaU3azFLRrOvGCMTVHD20bEGk8ZpTn/dwZkTjl4+fM2BYD
	 TqKlRu0B/D6oTUhLuGMh+Exfvv5sh66ThdxUFfJNuBHoiA8odlYW+4BbqxWS9bupkzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXDqRldP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07813606A336;
	Tue, 22 Dec 2026 16:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXDqRldP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9286E1F000D9;
	Tue, 22 Dec 2026 16:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957209;
	bh=Rg7KrA8P/11UupLz2gW5hq1w5uVf8e9ZN9+IUAmxN24=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=NXDqRldPTBoFyDg8i6NSFflyAsrVuswXRPzdco+fjM3ml8DjGdXzIEZWQo+gbggSl
	 3yd+JVtL9D4dg818qIuaPY/2UUJD8c9Og2Mar1uHCiLvjNZPhaFnf6OsTwevXpdfrG
	 OdG3tINgp6fHkjAEGeFTEz09OVYGV+DYY9LKX9K2SwYDGeC4QkRuGO3ocGjLeAiN2K
	 AvgNIL7yPLLhbGnG1VU556Xk5xa9kswF++QPFS2suFiPhq42dd97i+s2cxRwgtLxjY
	 UhfdFigcCgej7FoAGovULmvY24GI2AKNVtmE62tY8D4+/6vsvopJu85QxsXPYqWnKF
	 CdAbjxYPM4Xvw==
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
Date: Tue, 22 Dec 2026 17:33:25 +0100
Message-Id: <DNREMXDGVVNX.2MO9ZGSRTBJKT@kernel.org>
Subject: Re: [PATCH] rust: pci: restore the adapter's remove callback
Cc: <bhelgaas@google.com>, <kwilczynski@kernel.org>, <ojeda@kernel.org>,
 <boqun@kernel.org>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
 <a.hindborg@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <acourbot@nvidia.com>,
 <work@onurozkan.dev>, <linux-pci@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: "Gary Guo" <gary@garyguo.net>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261220174130.1567383-1-dakr@kernel.org>
 <DNRD9076JC0N.1DFUPOAXE522C@garyguo.net>
In-Reply-To: <DNRD9076JC0N.1DFUPOAXE522C@garyguo.net>

On Tue Dec 22, 2026 at 4:28 PM CET, Gary Guo wrote:
> It looks like you need this for serdev too. I am building linux-next toda=
y and
> get a warning=20
>
>     warning: associated function `remove_callback` is never used
>        --> rust/kernel/serdev.rs:174:19
>         |
>     126 | impl<T: Driver> Adapter<T> {
>         | -------------------------- associated function in this implemen=
tation
>     ...
>     174 |     extern "C" fn remove_callback(sdev: *mut bindings::serdev_d=
evice) {
>         |                   ^^^^^^^^^^^^^^^
>         |
>         =3D note: `#[warn(dead_code)]` on by default
>
> and the the remove_callback `serdev_device_pause_rx`, which looks needed.

This is an incorrectly resolved merge conflict in linux-next; I did report =
it in
[1].

[1] https://lore.kernel.org/linux-next/DNPPLVQ5T61Y.15HGFYJZT0NGA@kernel.or=
g/

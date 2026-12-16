Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421797;
	b=tzUOAtIzFO2V8p5YJmkP66AoekBeHrlzZX2WH7bERw4hWK3mN1+z9/tewUStjKtbLZDD
	 JLflWqsSPYJzE/TtU30VxzaQs2BQnN6ev3X0PfwLlflg+OIFHH/utfBnpWkP2GHmRTnaR
	 V0pExx+YznpTkPnjGL03VPlj6UaZVMxTZ/Ti7IRksxoMOsWzbHGUXaE28INmrWq2nTPA7
	 GyG468BflsKX+e3D118JtcuhxZiU/3dtQfz/F79dbGRci5lRgJLF1MZNXNeuyxcezmHLj
	 Oy/269q9KQsBkk09blhDcnFkXfWwToMGACP7joS1f81FpqIt5R2f3vE8ufDQjLDkGlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WJRt8Bny91zVlRCuuN2bbH2NsEynv1rhAtK341Uyz2U=;
	b=n/YLbGv2HveW2oeyqIrMWic0WR4tIgvDQwH4wRQdtnLr/UNFjb9dsgINsY2nlhfaxCkR
	 HGaNHsFaYpc6MeVP12ut42Y29qSEaV9RXDaiREF6gPaTahywwtoLcX1xxDUSV0xuJK1aQ
	 G7+Bsu9mDF9wZtoDKypqM4GqHT1v36DUkvBjSzNsdUZOcfB0WrXTMPEL8xVUrlbG+tBF8
	 rVjS5ZBYkjOZbJTM8jCXZNDFL1CfDYhr7CfZaGOYWYI7X63Hmex6413U/esyQTKao3Hdc
	 6Cs/NeQS9VEF5K7KueYfy4Oe4mJnPes3uffsFtUONcc/fchPNqZP2n632dN258tf3fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMAoBpGb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618C6606A321;
	Wed, 16 Dec 2026 11:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMAoBpGb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C24D1F00936;
	Wed, 16 Dec 2026 11:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421797;
	bh=WJRt8Bny91zVlRCuuN2bbH2NsEynv1rhAtK341Uyz2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZMAoBpGbO/+LAxdppk/OuHSmFigD8FLJmmpI49E9IaGTt6ZxAdCxyK7ExsDF/pcOS
	 7SfXswdlA8645Xar2eEXxjiga6VOu4RTTExbzhtCZnHbgPEul9GNdmsQ0ySQZbQlck
	 IG3dcxvhqT0K+yjOsI2pDF5QTwtRag2JZWZ2EMSUVnL1hZCedKXZf+645vJHAfT9VS
	 TpjCzgpRH+4DsqDMwvALCPzCHtueEihlJMf4ifk4V38LJha0CdLKyrImH/v4CXzUFu
	 9Mn+P+sD5iA8kpOiOAlWIOElpiSd90+1p/RTjXqukv1tTX4kEu/gh9LmWjA2udL7Jm
	 DVWPLUifdR7yA==
Message-ID: <sashiko-outbox-272935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 2/5] rust: types: add Ownable/Owned types
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Hindborg" <a.hindborg@kernel.org>, "Danilo Krummrich" <dakr@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Lyude Paul" <lyude@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Christian Brauner" <brauner@kernel.org>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Dave Ertman" <david.m.ertman@intel.com>, "Leon
 Romanovsky" <leon@kernel.org>, "Paul Moore" <paul@paul-moore.com>, "Serge
 Hallyn" <sergeh@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan
 Kara" <jack@suse.cz>, "Igor Korotin" <igor.korotin@linux.dev>, "Viresh
 Kumar" <vireshk@kernel.org>, "Nishanth Menon" <nm@ti.com>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>, "Pavel
 Tikhomirov" <ptikhomirov@virtuozzo.com>, "Michal Wilczynski" <m.wilczynski@samsung.com>, "Ira
 Weiny" <iweiny@kernel.org>, "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>, "Johan
 Hovold" <johan@kernel.org>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Saeed
 Mahameed" <saeedm@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Jonathan
 Cameron" <jic23@kernel.org>, "Markus Probst" <markus.probst@posteo.de>
Cc: "Philipp Stanner" <phasta@kernel.org>, "Oliver Mangold" <oliver.mangold@pm.me>,
 =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@kernel.org>,
 =?utf-8?b?QmVub8OudCBkdSBHYXJyZWF1?= <benoit@dugarreau.fr>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, linux-serial@vger.kernel.org, "Asahi
 Lina" <lina+kernel@asahilina.net>, media-ci@linuxtv.org
In-Reply-To: <20261215-unique-ref-v24-2-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
 <20261215-unique-ref-v24-2-ceae387e3f20@kernel.org>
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
Date: Wed, 16 Dec 2026 11:49:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rust: owned: Owned<T> covariance allows UAF with coexisting
  references
--

commit f57cebe8df25d3673e8abff950d8f2557598e49b
Author: Asahi Lina <lina+kernel@asahilina.net>

rust: types: add Ownable/Owned types

This commit introduces the Ownable trait and Owned<T> unique owning pointer
type in rust/kernel/owned.rs and re-exports them from kernel::types.

Link: https://lore.kernel.org/all/20250202-rust-page-v1-1-e3170d7fe55e@asah=
ilina.net/

> diff --git a/rust/kernel/owned.rs b/rust/kernel/owned.rs
> new file mode 100644
> index 0000000000000..ce36322ee5d25
> --- /dev/null
> +++ b/rust/kernel/owned.rs
> @@ -0,0 +1,268 @@

[ ... ]

> +pub struct Owned<T: Ownable> {
> +    ptr: NonNull<T>,
> +}

[Severity: Medium]
Can Owned<T> being covariant in T allow a use-after-free in safe Rust when
coexisting references such as ARef<T> are permitted?

Because Owned<T> holds only NonNull<T>, it is covariant in T.  Ownable
allows a !Unpin type T to coexist with other handles like ARef<T> without
requiring T to be invariant, while Owned::as_pin_mut() hands out
Pin<&mut T> to safe code.

Consider a covariant !Unpin type Foo<'a> that allows ARef<Foo<'a>> to
coexist with Owned<Foo<'a>>, stores a &'a u8 via Pin<&mut Self>, and reads
Option<&'a u8> via &Self.

From a valid pair of Owned<Foo<'static>> and ARef<Foo<'static>>, safe code
can coerce the Owned handle to Owned<Foo<'local>>, store a reference to a
stack local through as_pin_mut(), and read it back via the ARef as
&'static u8 after the local leaves scope.

Making Owned<T> invariant in T (for example with PhantomData<*mut T>,
matching UnsafePinned<T>) or requiring T to be invariant whenever
coexisting references are allowed would close this soundness hole.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-unique-ref=
-v24-0-ceae387e3f20@kernel.org?part=3D2

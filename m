Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511893;
	b=gWt55c+Hs+Rt3M2SImm8jRlv4LwoT4IRqT8Vlkyve4n5Mt/E0Gjx12YhuT/UYd8mLVi1
	 mbYRG6xWatambzFTEPCH7jk+M36l8gSA/0WaVSioWNQ0HgxLgjp9c3sXdbSGBq4+fkBg9
	 Bl2mcMuCccwSQtTQJFSDN2xiJ+5fLR2FcevJ2T8psm7eoX3s8mo4Q+fVq3A1WIsgwj76x
	 gcmj9ffrIKH+eqXdJWUuH1kWWRrdS8JCDLlzHLi41aM/5P9xovYJGhPlK6n0DIxUn0nKw
	 8QprX9dnNahaxq86z4sU2LN6FdK7U1qFv7oVlNTmjN61bMpuedhp8iQBAwLG8tdVnzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511893;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=yM/nzBnVf+sowkybOtB+PxAmKSFDXLh6tUBUTtbaXQQ=;
	b=JsZueP2nMN3GLKDgQr//UeOUcp/mqLQePZzt4tCPbSVDh+lwHrQqTsFA9yXi2qDrmSkG
	 YqLZgSUhGqBkUwbm86amn5jDoYcvNVPa2tkGUYHaCV7W8cwmnsQbLkacBdYoMm70wfCmK
	 Lz4KBGMgBhu6TqrToE5zeCF39BwGewDgL2tHQBMsurDCTfPJ0Kr4ay6ftKS0eyC97Fzk9
	 B1uo+s+VXtP4DsK1RYnBi7R6khcqAn2+m+4WLremxq3rVcH3ozcC6mYxgnC1Sc79zjFxb
	 YA0WalXhsfLzpaG/EKC8JjGtjvScg3KqnbeVcmhkPpuI0sU7qfJqFtcm93s6IW+6Mtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hB12Fwg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC290606A322;
	Sat,  5 Dec 2026 23:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hB12Fwg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CD7E1F0092B;
	Sat,  5 Dec 2026 23:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796511892;
	bh=yM/nzBnVf+sowkybOtB+PxAmKSFDXLh6tUBUTtbaXQQ=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=hB12Fwg5Q6JaKfEo2UU55EwLqdPBVweAKx9N9keovwGfMRzOelM1ANS4/v9JeUdNC
	 Aub/RyKUAZvWGtHcnI++op+AHRudYJDY9jKnNRvQXtiKK0u8RvAf6mlQljmwNzWZ41
	 gcBe0um9ib4LoizqSdJnIDwaDSniSaRIPHuh0gf+0QD8DVFqnvqM2dEit8EXOCuhm1
	 8RK5vsUDmq7uvX2gPFsyCDERGgmFMcD563JfV4CmSrU2yBnzNUZcnk2skJQvi3yDk1
	 6tugese7nkLqtRZhhTo4i2ZO0SV6w8IcjsPH7dfqjWdgWAwNORuKZ1S/72WrzwOr/V
	 EsfuOOldpUahA==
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
Date: Sun, 06 Dec 2026 00:04:43 +0100
Message-Id: <DND6B9O7ZGHY.1SWL0VIRY2ZZU@kernel.org>
Subject: Re: [PATCH v3 7/9] rust: vfio: add PCI variant driver abstractions
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>,
 <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>
To: "Maurice" <mhi@mailbox.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261119215046.2892839-1-xinmengs@nvidia.com>
 <20261119215046.2892839-8-xinmengs@nvidia.com>
 <DN4P1UAAVP8G.2TUW0Q8UEQVCG@kernel.org>
 <DND68WYGTG91.3CLX14DX1QXDM@mailbox.org>
In-Reply-To: <DND68WYGTG91.3CLX14DX1QXDM@mailbox.org>

On Sun Dec 6, 2026 at 12:01 AM CET, Maurice wrote:
> Danilo, Simon: if neither of you plans to resend it, I'd be happy to pick=
 up
> your "rust: fs: add new type file::Offset" patch from last year [1].
>
> [1] https://lore.kernel.org/rust-for-linux/20251022143158.64475-2-dakr@ke=
rnel.org/

Please do, thanks!

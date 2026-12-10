Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943810;
	b=kbU0KVzgqUSA+URwZgNL5A/ZEwFvE70R8LpFhz1L3oFlpUf4vhTrUWQ61/lpj6fMnsLA
	 R0T3M1hHUTvf6qCk2/5b1M/9bEW0HhdRFSn4ZOM75cE1w5sxUHIvD5s420HBg/WNd+4cu
	 Vpim1qbA8RnRhOFyJbtWfJ1Ob4fFMfmLi8v4B2VEIxQxV6mJ8EL+aZ9Ht7VnctnJANQRp
	 vzSDkjZKoGco1+sHSG48uwnSuJ/TzoxjdIF7SOYhHKS+EyPOdKrgwzI+kVzYBVk3U9mR9
	 4afjTeiaD+yLT3AFn0p99U9SzCxbw+gTnu1m+5AFaaH8tek1zwJQWXde5yRfuceRW/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943810;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:References:
	 In-Reply-To;
	bh=vo3JZJSvfW5a84jgo20jrtHrDLWkmrdEo9TOP1O7w1A=;
	b=jdaxyXJSWrvh+ehaJOU1J6ABEiiI+/tyijtbwz2MaNNipEDzeyfamYBJfD45KP2Ac9zu
	 tULPYItoE7qYfsrQbeTuH4OUH9ryaKJUt4MQ+TDkY0kfGzxTmPMNys3LY+P1rdZ4wGuEr
	 8KYS3KUKMkUjz8eFmrcsqLG0loOVaUORMbWJnj0sxZjSX7gNVNqNCywY6ijp5XM8cRJ6p
	 Xk2OQk6ETdhTYpdeFdtM7XlXP1MdmTBAjF6Kz6J3RA1xdzdeyZ3dD9ZbpgRwaY8/Tt4Pa
	 XMEerc9T/l6XbpgLw/oh3Ll2sATievKQfAPYjmHi/LkxhJVMWXEDD+GVFzGBIZrRQzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SXg/LKv3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2335B606A31D;
	Thu, 10 Dec 2026 23:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXg/LKv3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0D571F00A04;
	Thu, 10 Dec 2026 23:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943810;
	bh=vo3JZJSvfW5a84jgo20jrtHrDLWkmrdEo9TOP1O7w1A=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=SXg/LKv3AtW5vLwFVfe5fkiH2B3UavLtFhclnVeq4XOOnD3HfRpYf1+ripiQvjGbX
	 oCLb7lbrpVtWdp1aoz0vzpZv6ethFIPcoLIgwxrM8rTVscl75TxZND17TC4rw4lqwa
	 mOrJkB+W+lmY6NDS3uKaJFZdF/lo1Jv9YaXvQy6GFjOX80cN8l5I93z3hwBFiH8810
	 9bGMwm1uL/Wtvny/kqh5XKbOKVJj3bhKncPPwzs09mPgSToV8e4hDkz9Nnn1P90SUi
	 FWBs0ZbBwcoYh8IPsXqHhLjdecTxbq+hVM68fJ7nMCGBMZvGc5g33FMcahFFmsCuCP
	 CG9NBBLvBjJbA==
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
Date: Fri, 11 Dec 2026 00:03:20 +0100
Message-Id: <DNHFEXQRDFEZ.2SSQB383PJ3VY@kernel.org>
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
Subject: Re: [PATCH v6 5/7] rust: pci: add checks on the driver bound to a
 device
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-6-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-6-xinmengs@nvidia.com>

On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> The Rust VFIO PCI abstraction has to refuse a device whose bound PCI
> driver does not manage DMA ownership by itself, or provides an SR-IOV
> configuration callback, which the abstraction does not support.
>
> Add Device::driver_has_managed_dma() and
> Device::driver_has_sriov_configure() for a bound PCI device.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Acked-by: Danilo Krummrich <dakr@kernel.org>

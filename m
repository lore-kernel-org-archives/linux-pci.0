Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656048;
	b=RI4UXPjVqoaeKb0QnmN5d1bkehB77JKX0EaU+V1edyM4VhNvnsdvdM7gz5Ls7iO4UJwH
	 knO0Hg9kKC8ZSGYB4rzZ/cWnmoKVxjP47BKdDxnFaT0qRtD+Sf23rTtW8yJG68aWTtXuf
	 OV2637va0EU7jwAiKUFA5zuHoNEySACQdNBh76rRLSDqUAPzz2VHJ8MM8qGiLJQNp/FKO
	 JL287AKCkwOWRoee5lC4Y6nCQO4c9N0pFG0EPeUuRQ0qvIaFDbUc6WZT0gf40rgVwc4nX
	 4MjIFroQBCx/uaJrxOeDG/qcx6V3VnCqcdUMzcO0mDjAUWIjkz/jHRE1zCpGkjn9EVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656048;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=+g4DY11IPdkGx+wb9a33qX98eVdWFJXbXtWadGV4/EM=;
	b=KeUAsPfup6M9WR7GoqkLgEOr3/1AInnxSRP0Gln46JVhDGEOY36gN19r4q1MTy0taLhr
	 K3f2iGv1hWVKKIjvuZ+1Sz0tN1oSz13JECelI238GsNd57JnAlpkPi5RJbQxzEMeby2s3
	 UqPhkfYGepu4U2eYGDrX/8IBsmA4ztT4EOk593rZuM+PbptLrPRiHlEVW+YDh+g/ecMoD
	 OMobFEMsobV1deOyi+F4jTi6yOn6CJla2eZvTG5NCh2DeFWndisWmmquyHFc/ftN3cO4m
	 +7TA6/tLJRu+uWre6m9fLXIgqHr7aOLnowMXUgQe9DxHKmYzW+aSM7haIHj3+fR/u+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdY3eksD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163B4606A33D;
	Mon,  7 Dec 2026 15:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdY3eksD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044DC1F00A11;
	Mon,  7 Dec 2026 15:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656047;
	bh=+g4DY11IPdkGx+wb9a33qX98eVdWFJXbXtWadGV4/EM=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=GdY3eksDPAsW2/s7lmTC8S0WjUV+UVH7bUo7GrjytU8YyEJ9yFuc3v23Y031p4m0E
	 wOPpazI44a8WbBGLhWyNaAqmdJ1U8FA81maELnhDjiw3b0WGoZljhTwWC6PpGmThyN
	 ghE7jdNwolc8pTwqIanve3IhVXNCD18uAf4zcvanuP1Ap/C+aQxdMBjPn6Gm1n6C8d
	 YFWaGnQl34Yg2RSm1ATzsONpaeo+HYXY1sL39i04CjJY4WExKIQ6LHJH0MsCNz4j4H
	 8srzPbKJpIQNo6mMzy1tim0VY4NnFf13djQUs6WCeT216OeZ94dcUKJR+rlYzj5yBm
	 d1D4gvF/rf5rA==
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
Date: Mon, 07 Dec 2026 16:07:17 +0100
Message-Id: <DNELET9VISOV.GUJMN7QUWBHX@kernel.org>
Subject: Re: [PATCH v5 3/4] rust: mm: add VmaRef::size() and VmaRef::pgoff()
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
 <20261204041727.4021092-4-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-4-xinmengs@nvidia.com>

On Fri Dec 4, 2026 at 5:17 AM CET, Simon Song wrote:
> The forthcoming VFIO PCI abstraction needs VMA page offsets and byte
> lengths for mapping bounds checks. Keeping these queries on VmaRef
> confines unsafe field access to the MM abstraction and avoids repeated
> length calculations in callers.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Acked-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Reviewed-by: Danilo Krummrich <dakr@kernel.org>

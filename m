Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655937;
	b=4hP0t2MeM4rI+YBTIC5g2P2rSNXaX/01VdvsfTRQoMqW5yeGWbtv9W6bgN8H01kGrBNf
	 3iNcOphAZULqm7Ev2f6BLb6/P62tmwPf6p1jAIsFTybLzSOCoG95CJAvvvfwf+nOA3D4a
	 mvEfKXjijU0qMuDh+0SsQsxxW3ExRlDZ8tu84fkACRFWiplWiPFsAZw4gpVkDTnFrXDLW
	 q1aMDVxmRrG38pY+FG3OxhEPTYXuNyRQYcP+XZUESHcJDIN/XU13GhCCity2QGg/gIutu
	 F8m0VRgkPM2xqfPaqvZJtPbPZtCOkpIiaBI8tgH2aGqh6ss7QngUQOm24Zjec5arnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655937;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=OHqZhD+curtmSReJGl4HRlBMnMZd9jlIGcMn2Vi8Wug=;
	b=xyMiAxdLP5vH7H70EKGu0AJgYrNXedwhUpcMthc3PtY5pzulCG0Q2Y+gyZy7hj9OnyqY
	 YZhMiByLa+Uk9DThXZ4lsDIb7rh/XtLIghLFPvne73SrqdCsriVYsQ1l8MIRNVDKbIaez
	 dXg6yTxf5ftlHTM9K3rb6tqvg8Qc9ZCmJ7BE/j35wCoEtPOsDcJyqwEstbceeaoBz2Isv
	 KPFbgfgz4I+HdiBlBZhfwEBwNda6JsUrK03fjMeWZqfs3KgH4zP48QquWQBauMssNMr7T
	 /iV3HwxRcQ0huBabfsuT3WDvmUVSpIb+TqupplrXKHo08XP06aflnP7xdR7v9gK1YzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdKvQZqo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12820606A321;
	Mon,  7 Dec 2026 15:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdKvQZqo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E4571F00A11;
	Mon,  7 Dec 2026 15:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655936;
	bh=OHqZhD+curtmSReJGl4HRlBMnMZd9jlIGcMn2Vi8Wug=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=BdKvQZqo6oSWOsXfeNVwI80Z4M77Kh/ym5YnZRcMarnHY7AtgzG9TfhQY9uQYh8vI
	 cAc8HnMSafUa5Fv8P4DFHSY9qJRvlP1PArzv2qICKZ57iUILXY48l1456fuGs88F5i
	 rKr4rYPzDUPeyJvtUM24+Tba9KObR57wlvpIs9NzDC7QE9iIA8igajDgWPyiec9Evb
	 dpInC8aFFkL30tFbsafcoE2kvPGQXtQoJHXLoScygdK962T+5ErbAKdv5zkiRbItQR
	 wStcueaK+nePg8cSmsJ5/JA32ZI6uxZYn6owufYXet2rxzzFIH3th5++yFC4+QcTq7
	 ToMlJncS4qPRg==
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
Date: Mon, 07 Dec 2026 16:05:26 +0100
Message-Id: <DNELDEE1SACX.222H35TE8YWEA@kernel.org>
Subject: Re: [PATCH v5 2/4] rust: vfio: add common VFIO device handling
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, "Zhi Wang" <zhiw@nvidia.com>,
 <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, "Lorenzo Stoakes"
 <ljs@kernel.org>
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-3-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-3-xinmengs@nvidia.com>

On Fri Dec 4, 2026 at 5:17 AM CET, Simon Song wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> A VFIO PCI device contains a VFIO device. Expose that relationship in
> Rust so common device handling is independent of PCI resources.
>
> Add vfio::DeviceBase, a C VFIO device structure followed by pointers to
> callback data, and vfio::Device, its alias for struct vfio_device. The
> data is registration data and data kept from the first successful open
> until the last close, which can borrow the former. Share reference
> counting and callback-data lifetime handling in vfio.
>
> The helpers are unused until the next patch adds the PCI abstraction.
>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Reviewed-by: Danilo Krummrich <dakr@kernel.org>

>  create mode 100644 rust/kernel/vfio.rs

This should come with an entry in MAINTAINERS.

> +        // SAFETY: By the same reasoning above, the open data is valid f=
or this callback.
> +        let open_data =3D unsafe { open_data.as_ref() };

Use ForeignOwnable via Pin<KBox<_>>::borrow()?

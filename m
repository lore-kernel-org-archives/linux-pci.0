Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278138;
	b=F6QBAoh0YxEbWyQKp4NETGWyXHNmDPqh+7vFnRvq4PDIwTHrsz2TpJictpQ0PkN/xMdK
	 EVpIeiKD1Ps6GQYptz264cMg4osND4Vm2GjlDgmx1elwuPr0Dt92ghSDKaMzlYRJHsB6f
	 tCnusUV9TPbf0Vu6OXUqH9r32whksaD8pI3O2JvLjNoEEPKdwCN3IYeRoO7wvhUI45Vnh
	 /SHGg4LGmC9771a4WuAjpMWgto4iQtPjKVUCJ4D/jnAmyJMMdDSKS5p9cW4VVS/1QdQU6
	 bTtsmYLOGjA1EBMD6k68CaP38BjaEC8PWFDZAw3CeGrAxIF8b0gFFI5FyaIkM/g3kTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8tL2G4D0ywQI/Lm5+ZzSdFEguatP1Xh2rVgnRuTRXyg=;
	b=r81R8DpHFL/K0zP3NR3kkHtnzyrJ+czzC9Pg8sCBCMLZWXQY8u8P+d4T5cIwAztxklYj
	 7Zv+9bPt2cWyW4tI+wG53LUks+IKxAuW72jyLR5lBvhF8Q9AGULNrzyTGG4rCeVynauBT
	 i7BcuW9IQBhFJ29Kpe23Xnkfza4Ofpz0g5ZPwreNL1ybuSN3z0cE9kdXCGDu4MO4U+fBo
	 MdyqZU/l+nrDpdROEtKpDXlAqA2KKy6adAoMWvL3sRJbQE9ggRGayUcLf5id+rOMgFVo0
	 n1k6yrCjT9n7GRJ9+H61ZTYtF0Kzg9GYdoZA1dxD7aufaZ0wVQI1a94U9qkLGje5EHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu3QCdwp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3644D606A321
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 19:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu3QCdwp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FAF51F00936;
	Mon, 14 Dec 2026 19:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278137;
	bh=8tL2G4D0ywQI/Lm5+ZzSdFEguatP1Xh2rVgnRuTRXyg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hu3QCdwpOmI2p+t77s/UDMcUNUjhPo/Z3njnBJ5Juy75vrHDLKQeQDgFy0Y/0lqho
	 eUT2jagF0UNKxqVbHAYhQewSFLcKnV/qJfxn2OfhPTbblKn9fhR9CKwgd5+d5TJO8Z
	 bmJUpJcjRZJhC5JVfI2rX5wcKz3AgnqHcgmT6G/6i+76OPT4JPdfO7yNhImWPIKwfE
	 VfB7zIumZuRaQuyuatbi9MUJjV8o//ltNrUepbCfbXGpeB0jSheMOCHrlAnv938ea2
	 q1Jc7dWMFK+mpSeb2EgxhKX2ws4YqAUs1BsFb69quzatTIUCav9aQCFdv/5xS+jHrJ
	 2lLYiDQUJikiw==
Message-ID: <sashiko-outbox-269389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/16] PCI: Keep the range of fixed resources when
 releasing them
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214193310.1954-16-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-16-ilpo.jarvinen@linux.intel.com>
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
Date: Mon, 14 Dec 2026 19:55:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: released fixed BARs omit IORESOURCE_UNSET, bypassing
  mapping guards
- [Low] PCI: preserved start on fixed BAR release can wrap in
  pci_resize_resource()
--

commit 45b5b55b9ed7f1aaa22e4f07420455740a24b3c0
Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

PCI: Keep the range of fixed resources when releasing them

This commit changes pci_resource_post_release() to return early for
IORESOURCE_PCI_FIXED resources, preserving their start/end range and
flags instead of zeroing the range and setting IORESOURCE_UNSET.

> diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
> index 17b0ecf44826f..effddf7ca252b 100644
> --- a/drivers/pci/setup-res.c
> +++ b/drivers/pci/setup-res.c
> @@ -492,6 +492,10 @@ static void pci_resource_post_release(struct pci_dev=
 *dev, int resno)
> =20
>  	pci_info(dev, "%s %pR: released\n", res_name, res);
> =20
> +	/* Keep the range so that the fixed resource can be claimed again */
> +	if (res->flags & IORESOURCE_PCI_FIXED)
> +		return;
> +
>  	res->end =3D resource_size(res) - 1;
>  	res->start =3D 0;
>  	res->flags |=3D IORESOURCE_UNSET;

[Severity: Medium]
Can omitting IORESOURCE_UNSET and keeping res->start non-zero here let
callers map a detached fixed resource?

__pci_do_resource_release_and_resize() releases sibling fixed BARs or ROMs
sharing the bridge window with a resized BAR.  When reclaiming a fixed
resource fails in pdev_assign_fixed_resources(), pci_resize_resource()
still returns 0 with res->parent left NULL.

Mapping helpers such as __pci_ioremap_resource() and pci_iomap_range()
check IORESOURCE_UNSET or !start instead of res->parent, so callers can
map a physical range that now belongs to another BAR or device.  For a
detached fixed ROM, pci_map_rom() similarly maps the unclaimed range.

[Severity: Low]
Does preserving a non-zero res->start break pci_resize_resource() when the
target BAR itself has IORESOURCE_PCI_FIXED set?

Neither pci_resize_resource() nor __pci_do_resource_release_and_resize()
rejects a fixed BAR.  After releasing resno, pci_resize_resource_set_size()
calls resource_set_size(res, res_size), which computes res->start +
res_size - 1 assuming res->start was zeroed.

With res->start kept non-zero, this mutates the fixed BAR's end address and
can wrap resource_size_t so res->end < res->start, leaving a detached,
corrupted resource after pci_resize_resource() returns 0.  Should
pci_resize_resource() reject IORESOURCE_PCI_FIXED resources up front?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193310.1954=
-1-ilpo.jarvinen@linux.intel.com?part=3D15

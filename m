Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455360;
	b=YCa50Tc8VtzsX4o51/CRybXC68wdpS60iTcXRVH/my9UW1tge9E0PZEuuyGou1MqdtLM
	 3ZSxToWboaDwdq1vOcC9hZjm0vAA22HJoW11kE2+/YWLJpNixx8KcKt6FjaddBEFHGU7X
	 Am6h8bVxJpMDkgzKan/fy9oG278H20QNUxREzSFqxOfagDDIvWVGNhEj+heUkzLgtqzI+
	 6/3WM7zzSAm5nQdH9aEDSvvcGf8Cg6mZVHKOn42YGmnm8FHSwmpp0NLYaBP46p2w5n3l9
	 Fh1A5idZo3uyw8k3GTguk4AvNJsmzsrDdnRmndIfgOgXS6M4pxzo35emmWI2Ox9p74w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455360;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PF5+mBmVYYz6AvnAHxX0egErSfU72ckUpZyu+8bQLjs=;
	b=KttyIWbq2zhjBaPLgpZYgUZ7iKcvQVlBe/uhncdCsOVMkR7iO8E0GRoR6SGOIlIk/U4P
	 chBYpTGd/BazHdQq58E9KmNxI3NLiu4Phi+JQj+toAfAOL6YIG8X5MBNVZpKlTzZAio64
	 7zYGAjwvfSJrjFVxu8EoUEdMLt8wSjK3oTJdTVNvN68+uIH9C2lVE1WDipTWn5v+YjwXb
	 kX1emZ0mKmxGbbsJxdIweJj4op51/SvRgFVjCXWtZZqERQcNMVU9WrK+bhM7Kv+qd/KIp
	 1H1BAIkk8JwwaBaF9yXmHiIgpT3J4TVvFK1mwB402/p0QCd8iL9/i0qjEN59fE2MfSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3QdlYvb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D51A606A6AF;
	Wed, 16 Dec 2026 21:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3QdlYvb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270851F00936;
	Wed, 16 Dec 2026 21:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455360;
	bh=PF5+mBmVYYz6AvnAHxX0egErSfU72ckUpZyu+8bQLjs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M3QdlYvbnV0IliFRSK/VV69x0k35wFzRle9SnSvquiGtiLXc/uX7s05/gD/NdResc
	 xsCihM/gIhwv3DuvqcTDm1naet2yhN8wu9dql9WCXvbrb6HitYdKx4QSF4GmBaobJj
	 /QS9AfIM1OptYbAFpYmbhh5VN4cSqlDLdZPJogLx99TFe79XKs2op1edLn84aD2ZQo
	 zhuHIJ9ggzhY+iVsqbHmGOMuwd8f31G4m4/MyfSuyv8wePgwa1G/mOtpIBIO0YgPd9
	 AqS5X0CBGGI/J+jLsPPJUR9R1APXOLpKWwMTtw2JsYmDup+20pjcsCYHsRkYPm78ub
	 zY/M/tR+nS0iA==
Message-ID: <sashiko-outbox-273897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] PCI: of: update PCI function ranges dynamically
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216205544.2437831-3-elder@riscstar.com>
References: <20261216205544.2437831-1-elder@riscstar.com>
 <20261216205544.2437831-3-elder@riscstar.com>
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
Date: Wed, 16 Dec 2026 21:09:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: of: commit message contradicts unconditional ranges
  overwrite
- [Medium] PCI: of: zero usable BARs installs empty 1:1 ranges property
- [Medium] PCI: of: of_update_property() leaks deadprops and breaks
  node/overlay teardown
--

commit e2a1185fc03225ae76c6bfde36d502530f6b1091
Author: Alex Elder <elder@kernel.org>

PCI: of: update PCI function ranges dynamically

This commit updates of_pci_make_dev_node() so that a PCI endpoint with a
pre-existing devicetree node and a "pci-ep-bus" child gets its ranges
property dynamically populated from the assigned BAR resources.

> The exception is that if a PCI function's ranges property already
> specifies a value (i.e., it's not just "ranges;"), that value
> is preserved rather than being updated.

[Severity: Medium]
Does this paragraph still match the code?

of_pci_make_dev_node() does not check whether ranges already has a value
and unconditionally calls of_pci_update_endpoint_node_ranges(),
overwriting any existing ranges property.  The leftover "Otherwise" in the
comment above that call has the same mismatch.

> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> index 03181e472f77b..48d2d249af8c9 100644
> --- a/drivers/pci/of.c
> +++ b/drivers/pci/of.c

[ ... ]

> @@ -742,20 +745,100 @@ void of_pci_remove_node(struct pci_dev *pdev)
>  	of_node_put(np);
>  }
> =20
> +/* Returns true if the ranges property was added or updated successfully=
 */
> +static bool of_pci_update_endpoint_node_ranges(struct pci_dev *pdev)
> +{
> +	struct device_node *np =3D pci_device_to_OF_node(pdev);
> +	struct property *prop;
> +	u32 *value;
> +	u32 size;
> +
> +	prop =3D kzalloc_obj(*prop);
> +	if (!prop)
> +		return false;
> +
> +	value =3D of_pci_build_prop_ranges(pdev, &size);
> +	if (!value)
> +		goto err_free_prop;
> +
> +	prop->name =3D kstrdup("ranges", GFP_KERNEL);
> +	if (!prop->name)
> +		goto err_free_value;
> +	prop->length =3D size * sizeof(u32);
> +	prop->value =3D value;

[Severity: Medium]
What happens here if the endpoint has no usable BARs (for example, when
BAR assignment fails and clears res->flags)?

of_pci_build_prop_ranges() still returns a non-NULL 192-byte buffer with
*count set to 0, so this installs a zero-length ranges property.
of_translate_one() treats empty ranges as a 1:1 identity mapping, silently
producing bogus addresses for a pci-ep-bus child.

Checking for !size and jumping to err_free_value would avoid both the
empty property and the unused allocation.

> +
> +	/* The property value needs to be in big-endian byte order */
> +	while (size--)
> +		cpu_to_be32s(value++);
> +
> +	/* of_update_property() consumes the allocated property */
> +	of_update_property(np, prop);

[Severity: Medium]
Does calling of_update_property() directly leak the previous ranges
property on PCI remove/rescan cycles?

of_pci_remove_node() returns early for static devicetree nodes without
OF_DYNAMIC, leaving stale BAR ranges attached.  On each re-enumeration,
__of_update_property() moves the prior ranges property onto np->deadprops,
where it is never freed since of_node_release() skips static nodes.

If the pre-existing node came from a devicetree overlay, replacing ranges
outside the overlay's changeset also breaks of_overlay_remove() (returning
-ENODEV in __of_remove_property() if the overlay added ranges, or
triggering unexpected-property errors in of_node_release()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216205544.2437=
831-1-elder@riscstar.com?part=3D2

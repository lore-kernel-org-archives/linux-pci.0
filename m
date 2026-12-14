Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277783;
	b=EJn/QMyh7024xHuL9s1WjOMy4AoLyRYF5bmDrZ2nLgv46YsJ0LKe0IKAT7wX3X4Iukpx
	 mgeF9GYdk8xfGYotopKx88Y+KFqVPY1AAppEbyo2Id81T6vnabkxBYM/xb/nBeWneNUz9
	 8Nja1HrXIjZldA87IhI6R8mqfmK+bn1PQlPXnakFsIgOUIZRPgKkUzMjtyFpJLvCwbL84
	 J2skxz1cBV+psVuPTGdHy7J3CXHCA/7PL7GBi5fb9Nz4Rsk1ral67qnoc4L3HJqGmQGbe
	 zQ+R/YFOYEXwmHohXCoJ8r7suHjbQ2TvN+TGzU2MP2KTnoI084fZ1SBGbCJ3n8GdOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277783;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RkjVeR/idLNyThom+wEAGvlYvBnJeYJ2SmRO08MjzZA=;
	b=1CMl0wLim9yefwrcpPcwMfPJIq8VKGS1YgZ4j6OJv0btX9zA5kUm/F6w0JsQcsH0b8YZ
	 CZvPAY9jbGmrMmcdAfg8+Zme3Mjy/7ew47ceOVSCiiyECp+xMsyjjfVioMerJ56vctVjn
	 QXcJMu3ALPk6hj4lU9g8dAzp7eEd4V15Mbk6Gq2Ry8ACUWZoyxYmElqziOpzwsU3yT6x2
	 6+cs3YJcqrsjhQH2e+dgU060yp6TrmZ3m2z850TqsdddIleHtjSHgpQb0BzPGAdl46Ut3
	 t9PHlIovLpcAqp+8cItNMYwFMqpbyyaIAqS+uir56s8/xkDfcRaDHw/lbyj2NHAr6Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXQ7+PDo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F380606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 19:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXQ7+PDo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7071F00936;
	Mon, 14 Dec 2026 19:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277783;
	bh=RkjVeR/idLNyThom+wEAGvlYvBnJeYJ2SmRO08MjzZA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZXQ7+PDozTNWLelXoW+oP2v0/m+kdqDSA3GM5dP+AOO8EAtAMT6NEcXb2b/eHM/yd
	 TP+78K9y68/00Q+EST9aXQVvdjieWtobAWKpyp1eEUXdGgDvElbHQBdfMr3Rgx2R0z
	 1+DR/FzuRQIfH4nGJHCglWemeXeeNA1p79BZBez0lCNeNVfJA+5GWSIzehIFLrbuMT
	 KSN9MYtRnS9vRn3wtFAKn6D2PQOyL8WJpAee/CUahYe+QOJYAkD/rSdMSN/fCXMfcB
	 C3taap0r+5QNkhjQ+Q7UsT1XRGs6hMJ8NdeTP/wWBnZM/hLFXCnq2/0Z76l3RlzmZS
	 /8uChYE0c8fhg==
Message-ID: <sashiko-outbox-269382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/16] PCI: Consistently use Header Type to detect
 bridge headers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214193310.1954-5-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-5-ilpo.jarvinen@linux.intel.com>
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
Date: Mon, 14 Dec 2026 19:49:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] PCI: Header Type bridge release conflicts with
  pdev_resources_assignable()
--

commit 9487e158e5c62b51376c8732107712863a99d4cc
Author: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

PCI: Consistently use Header Type to detect bridge headers

This commit converts pci_claim_bridge_resource(),
__pci_bridge_assign_resources(), and pci_bus_release_bridge_resources()
to detect bridges using hdr_type instead of the Class Code.

> diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
> index 70c7e59c55a0e..ec9a764e39483 100644
> --- a/drivers/pci/setup-bus.c
> +++ b/drivers/pci/setup-bus.c
> @@ -955,7 +955,7 @@ int pci_claim_bridge_resource(struct pci_dev *bridge,=
 int i)
>  	if (pci_claim_resource(bridge, i) =3D=3D 0)
>  		return 0;	/* Claimed the window */
> =20
> -	if ((bridge->class >> 8) !=3D PCI_CLASS_BRIDGE_PCI)
> +	if (bridge->hdr_type !=3D PCI_HEADER_TYPE_BRIDGE)
>  		return 0;
> =20
>  	if (i > PCI_BRIDGE_PREF_MEM_WINDOW)
> @@ -1651,12 +1651,12 @@ static void __pci_bridge_assign_resources(struct =
pci_dev *bridge,
> =20
>  	__pci_bus_assign_resources(b, add_list, fail_head);
> =20
> -	switch (bridge->class >> 8) {
> -	case PCI_CLASS_BRIDGE_PCI:
> +	switch (bridge->hdr_type) {
> +	case PCI_HEADER_TYPE_BRIDGE:
>  		pci_setup_bridge(b);
>  		break;
> =20
> -	case PCI_CLASS_BRIDGE_CARDBUS:
> +	case PCI_HEADER_TYPE_CARDBUS:
>  		pci_setup_cardbus_bridge(b);
>  		break;
> =20
> @@ -1716,7 +1716,7 @@ static void pci_bus_release_bridge_resources(struct=
 pci_bus *bus,
> =20
>  		is_leaf_bridge =3D false;
> =20
> -		if ((dev->class >> 8) !=3D PCI_CLASS_BRIDGE_PCI)
> +		if (dev->hdr_type !=3D PCI_HEADER_TYPE_BRIDGE)
>  			continue;
> =20
>  		if (rel_type !=3D whole_subtree)
> @@ -1733,7 +1733,7 @@ static void pci_bus_release_bridge_resources(struct=
 pci_bus *bus,
>  	if (pci_is_root_bus(bus))
>  		return;
> =20
> -	if ((bus->self->class >> 8) !=3D PCI_CLASS_BRIDGE_PCI)
> +	if (bus->self->hdr_type !=3D PCI_HEADER_TYPE_BRIDGE)
>  		return;
> =20
>  	if ((rel_type =3D=3D whole_subtree) || is_leaf_bridge)

[Severity: High]
Can this leave a Type 1 bridge window permanently disabled when the
bridge's Class Code is rejected by pdev_resources_assignable()?

pdev_resources_assignable() still filters solely by Class Code, returning
false for PCI_CLASS_BRIDGE_HOST, PCI_CLASS_NOT_DEFINED, and
firmware-enabled PCI_CLASS_SYSTEM_PIC regardless of hdr_type.

On an assignment retry, pci_bus_release_bridge_resources() now releases
and disables the bridge window in hardware, but pdev_sort_resources()
skips bus->self.  The window is never reassigned and downstream devices
are stranded.

When realloc_head is non-NULL on that retry, __pci_bus_size_bridges() can
also enqueue the released window onto realloc_head without
pdev_sort_resources() consuming it, hitting the
WARN_ON_ONCE(add_list && !list_empty(add_list)) check.

Similarly, __pci_bridge_assign_resources() now calls pci_setup_bridge()
and pci_claim_bridge_resource() can clip and reprogram windows via
pci_setup_one_bridge_window() on bridges whose resources
pdev_resources_assignable() refuses to manage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193310.1954=
-1-ilpo.jarvinen@linux.intel.com?part=3D4

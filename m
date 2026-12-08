Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706479;
	b=dd+aJVVEYZ3cC9/9B2B5Fj59bzSLjzDjx5tWa+We1/8YAbI61fUDs5JtmtQTkmu3376j
	 Cif8AJgnNoLrQXs8xRcRg/5iyJ2YCIQG+JtfijGI8uuRU41zXbG0+qaiJ50SKfvJUfiXU
	 bD/B5kjdpV3tlUnV0Nv7v/9LJFgQR47s4YkVGmmF3/nYK+ggHzxQvO0FFeei6Apslvyen
	 JK0eRXZvWwetjvUNTjVqV+yjmjd3KqGiRz9wnS2ESaHdw8sdhjKiGzVnzJMGch7qx4YSZ
	 4je2tWnZQD96ZxWn2RojBlEdoveptwqhS+3+H5JJF5lEnhCG4yJ/ZMxfOzC2d+YnCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vpufx4xJCSXBFV1tWEZ1H5h5MbQO0zXCE6xcYbwJ5nc=;
	b=Y91xfEamG4uH3Lmj9zG+N5rrhO5QBzkRM0pzro8h205KLUk1k7LR6vRJDllwbl7Tp/at
	 keZxXFkOxJMd2RePjRHkkqDWkzNkpu4QNzPqnkf+Wl9JZjxQ/cg4FeJZ3bhsN+J16OVYX
	 vTa8RbGrznP+cSgpkvQG9RiEd2ZafE6YuHg+05xMIDzqa9tBCAUUSZ1Sazv0NydxNm0WW
	 00OP7mfh8SRT7o70PfEtLv0XsmrghKnsncqhSbAd5I4CnsDWzP/0NNAplbt6IoigcwkdQ
	 MLMnTQsrElKMQvUovJWMNwGLDzNxa/epk3J0QHQssjQ7mVz9hhDsdp1q/hiR99ETkiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUYij2zk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537EB606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 05:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUYij2zk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA451F00936;
	Tue,  8 Dec 2026 05:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706478;
	bh=vpufx4xJCSXBFV1tWEZ1H5h5MbQO0zXCE6xcYbwJ5nc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PUYij2zkKV3At2JZpRhPMDAf9gr2XSdXD0WditKHw94m8UfGL+jBOSe5vbi8oqrL8
	 PELcXLGYlrdURqpl/88wm4m6vSanNt6+7XYpDuAIlhbqvWsGAGp1DEvTnmItZRN2iG
	 DrHNEWv4yrjPuGlbnVlx82cc7Ac48fEUg6ZiGQVR48cUp4w6Kc9XDCFBU4h9mUa7t2
	 dSkEgeOuGA863Oj8o/k2QTHecasOVuo0rwaok9nT+ueIkkoia2ngyFW1NGntb00nHw
	 16dc4AZl5fcV9owiPJaHGe9jdaViEqqIugbQhLRJdns3fdPOwb/xAsSIJKvtg8ZNMN
	 FUujDTvvbDZjQ==
Message-ID: <sashiko-outbox-255776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/13] PCI: Add pcibios_request_resource() hook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261208035054.2801415-5-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
 <20261208035054.2801415-5-hsyysy@163.com>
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
Date: Tue, 08 Dec 2026 05:07:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: assign_fixed_resource_on_bus() bypasses
  pcibios_request_resource()
--

commit a2efcb4398d7bb61d298a7c60d6fb359e94e2e23
Author: Yang Siyuan <hsyysy@163.com>

PCI: Add pcibios_request_resource() hook

This commit adds the weak pcibios_request_resource() hook and uses it in
pci_claim_resource() and pci_revert_fw_address() so architectures can
serialize reserved-aperture checks with resource insertion.

> diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
> index 376f09630a4ab..51fe5eeaa151b 100644
> --- a/drivers/pci/setup-res.c
> +++ b/drivers/pci/setup-res.c

[ ... ]

> @@ -200,12 +206,21 @@ resource_size_t __weak pcibios_retrieve_fw_addr(str=
uct pci_dev *dev, int idx)
>  	return 0;
>  }
> =20
> +int __weak pcibios_request_resource(int resno, struct resource *root,
> +				    struct resource *res,
> +				    struct resource **conflict)
> +{
> +	*conflict =3D request_resource_conflict(root, res);
> +	return *conflict ? -EBUSY : 0;
> +}

[Severity: Medium]
Should assign_fixed_resource_on_bus() in drivers/pci/setup-bus.c also use
pcibios_request_resource()?  Right now it calls request_resource() directly
for IORESOURCE_PCI_FIXED resources, bypassing both the reserved-aperture
check and the architecture's serialization lock.

On x86 boot, if an IORESOURCE_PCI_FIXED MMIO BAR overlaps an uninserted ECAM
aperture, pcibios_allocate_dev_resources() -> pci_claim_resource() rejects
it, sets IORESOURCE_UNSET, and preserves r->start and r->end with r->parent
left NULL.

Before late_initcall(pci_mmcfg_late_insert_resources) runs,
fs_initcall(pcibios_assign_resources) calls pdev_assign_fixed_resources() ->
assign_fixed_resource_on_bus().  Because pdev_assign_fixed_resources() does
not check IORESOURCE_UNSET, it calls request_resource() and claims the
rejected BAR into iomem_resource anyway.

On hotplug and rescan paths, the same bypass lets fixed MMIO BARs be claimed
without holding the architecture's serialization lock, allowing accesses ov=
er
a reserved aperture such as ECAM.

Passing the resource index from pdev_assign_fixed_resources() to
assign_fixed_resource_on_bus() and calling pcibios_request_resource() there
would close both gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035054.2801=
415-1-hsyysy@163.com?part=3D4

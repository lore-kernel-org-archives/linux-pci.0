Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084593;
	b=nh7d8Vpe6XHR18WaqTN+UGf0VUvyQ1CYpIWBlLE9TzJ0JdWdxRiHkL5rfHuPGOmD1es1
	 TA7qL6qIeAoTdGvnW8SNzFKATQtxvinIP4ZOxI2ZaFb7y6e/10++a+88hEXRs3Xm7H49i
	 Zou2bK7NF+B/ybsg22L+r92WafClGTzvWAFY7oSi+3bxP5SAS759/nCsqlYYY4AOcq1uy
	 /RTREq2dcxtXExYZSMiL+UdgnLTgiblh1q7CtiV5eGlDuEVR65/yBTZzyJZQ2SpXaJ9uH
	 BGTWCQZjzbsDq20JomCvrfnVji+Z/2k80LfzLxjMSKozB3cW3Th06Sutu4Ysu24DJ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084593;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=htbygHev94KXHqg2sjCutZAmEVJC7rlmCwzzLYkl9wU=;
	b=xoCC63RLpMSqFJsdq68ghvGlbrVmBG34grl+BI83d9GNmlOhfIyqo+IHZJKhKr+oMUtu
	 fRl3d5KQ7dpI59HgmvU1G4iqNXIJRAZ76Y8mXpkW8gZut8q6GCQEoqpvhA7wnaJX5IL0m
	 JizkkEoERg+8ECbPIZ3yLNJ4FoWpChAU54EpaM170+0fTdQHWvdP25qkSswr0v4zepMgX
	 ESeqwxDOgqS02h1ElpVad3AOI/EJodrfEyzagpFd75Z2Igj0fwuZWf3cisJBZWoVDSjic
	 HpVcE/jORGMVyQdmBtH14KG38mFKggt1c7l8GqfwZi4YokMpbEkRFhUh7r+q6gamMpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzQkEbA1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BB9606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 14:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzQkEbA1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8001F01562;
	Sat, 12 Dec 2026 14:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084593;
	bh=htbygHev94KXHqg2sjCutZAmEVJC7rlmCwzzLYkl9wU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XzQkEbA1MYuOOZxT56+He3WANRl2YPKqV/naCY9D5yGwxFm4t8NVJA7JlrDIhlOcB
	 CREIJ5HAhJdGeyH+ZTbInw2mK7NFeZ2NIiu7wTM9MqgYGzM5tGZnOQOBju2xjm41JQ
	 YMmTI++dLkfLUApX1pSzByO4Z6dkdQd2TKuDhsmgUaByoWV6YDUEN54J/c8D9/BVsy
	 cvNSCORR94KewwLio+zybevzGB8Tt/EQjoJGjR6kKibDihnt+puK4utEdoK/PkWPDK
	 K06qxkPTmGZbYOuay2BHDtHtqZe28VZ+Q2JIrlFUnGANo0H4iHtS6JDx79KDf5pcov
	 AXsPimKxQX45w==
Message-ID: <sashiko-outbox-265639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: cadence: Allocate ep->epf before publishing the
 EPC device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261212-b139-v2-v2-1-e2a51222052c@stu.pku.edu.cn>
References: <20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b139-v2-v2-1-e2a51222052c@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 14:09:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: cadence: cdns_pcie_ep_setup() locks internal EPC core mutex
  epc->lock
--

commit 3a91bf515cdb11ae345a2c37bb660df231eb7899
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

PCI: cadence: Allocate ep->epf before publishing the EPC device

This commit moves the max-functions property read and ep->epf allocation
ahead of devm_pci_epc_create() in cdns_pcie_ep_setup(), and wraps the
epc_set_drvdata() and epc->max_functions stores in epc->lock.

> diff --git a/drivers/pci/controller/cadence/pcie-cadence-ep.c b/drivers/p=
ci/controller/cadence/pcie-cadence-ep.c
> index a967f77622839..934cedd80c720 100644
> --- a/drivers/pci/controller/cadence/pcie-cadence-ep.c
> +++ b/drivers/pci/controller/cadence/pcie-cadence-ep.c

[ ... ]

> @@ -700,20 +702,23 @@ int cdns_pcie_ep_setup(struct cdns_pcie_ep *ep)
>  	/* Disable all but function 0 (anyway BIT(0) is hardwired to 1). */
>  	cdns_pcie_writel(pcie, CDNS_PCIE_LM_EP_FUNC_CFG, BIT(0));
> =20
> +	max_functions =3D 1;
> +	if (of_property_read_u8(np, "max-functions", &max_functions) < 0)
> +		max_functions =3D 1;
> +	ep->epf =3D devm_kzalloc_objs(dev, *ep->epf, max_functions);
> +	if (!ep->epf)
> +		return -ENOMEM;
> +
>  	epc =3D devm_pci_epc_create(dev, &cdns_pcie_epc_ops);
>  	if (IS_ERR(epc)) {
>  		dev_err(dev, "failed to create epc device\n");
>  		return PTR_ERR(epc);
>  	}
> =20
> +	mutex_lock(&epc->lock);
>  	epc_set_drvdata(epc, ep);
> -
> -	if (of_property_read_u8(np, "max-functions", &epc->max_functions) < 0)
> -		epc->max_functions =3D 1;
> -
> -	ep->epf =3D devm_kzalloc_objs(dev, *ep->epf, epc->max_functions);
> -	if (!ep->epf)
> -		return -ENOMEM;
> +	epc->max_functions =3D max_functions;
> +	mutex_unlock(&epc->lock);

[Severity: Low]
Should a controller driver acquire epc->lock directly?

epc->lock is an internal PCI EPC core mutex managed exclusively inside
drivers/pci/endpoint/pci-epc-core.c, and no other controller driver locks
it.  Reaching into it here couples the Cadence driver to EPC core locking
internals instead of fixing the publish-before-init ordering in the core.

Also, the commit message states that every epc_ops callback runs under
epc->lock, but pci_epc_mem_map() invokes epc->ops->align_addr() without
holding it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b139-v2-v2=
-1-e2a51222052c@stu.pku.edu.cn?part=3D1

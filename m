Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638797;
	b=UfqgA6VByMc8w8UxVrFXByv4xaTuXLP5DX0SUoJKWUoVByk0xx/Wjz7EJxRDu7BqHyAA
	 ZeMvyo5q7oGMUJkED4it2CQQJxYizL/LNoO1+1FgAwlTM/Ze6HKkzrCZOuqm+i1tYamzH
	 wJ/1WbjkRqojEkqmTGb1p2KwnTwOx9vzygaTe2YhmB9SIw7K5t0HHLF0BjRFZ6vkTvbeL
	 k8NUx17TM+PKcnGGdHIMAplu6omkEZ+gobWdQ937Z19oQKHOoh00Xvd07/BaQcsgLheIw
	 pCWrrYpevua3dBotX06GJrmfSBxCxZ08+TxfFKgbrqg0qU2amsn5LTKOaKtyG67LFBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JrpybbyzYxI3tIrjiYUMt/QRgVaoSuzGi/dsl7WTDmc=;
	b=ei6K/MOkemGpAZBnE4pGKjrLlKwNuv5Wlw1gJYEQq4O9QyV40OWHdEzsZiYrMx143zNn
	 Hqb+UsNmEikL1f1VFmLzms4ILdQ53DbUbfYDe+PyT23JvtJkaHXFoberW27YRp0OsdVis
	 S93c3RNf8M1qFW0JtWapczaDXln0CUrgi9A3FMQKY++CciuTa99exvkJQOpPt+r18rxyy
	 yyqBKHd7q0xvHKCRnVEXE8mamx5MBoJWavBjTKdrryVcotGxejkjDv0IdTyhsym4oibl8
	 NyxdWY7fi3iySpYmme+6+wPZW6mYbU4YtvE/YMDf3b6jizKCyhFF0i/my3lDmQIDL1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqDU4lOH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC55606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 10:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqDU4lOH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4A11F00936;
	Mon,  7 Dec 2026 10:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638797;
	bh=JrpybbyzYxI3tIrjiYUMt/QRgVaoSuzGi/dsl7WTDmc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dqDU4lOHQnmk3Kssi08lL0C4k93PzObfr3lklMKGfqsEQxCSMngxoroS6+2aZKL3S
	 N5AguPpU5QI5kN71AGaHpsPPK54n7zmAPQ6ppzS0otpJwUSpJApilbFyuQOTT/YQ9v
	 IPNCU4nHgD4Hi2AEqAdiv/L7iMQrYVVau2qOKmeu4Zigvd5ut9BR1ysbi3154e8FuZ
	 VCLkAvRx8611pHlZMkeaFLbd4FhCSsYiVLwfOx96Jm+qF4SqYaERsBu0sadVIxNx78
	 ZZ0WfteR3eoK41iKuxiVxHbzy5OyhvAYUsVvC+T3mvEYzdr86PTvF1Sg1svA63RNlq
	 VlX3Es/jUCCrA==
Message-ID: <sashiko-outbox-253785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] PCI: Add pcibios_alloc_resource() hook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207100335.1563974-2-hsyysy@163.com>
References: <20261207100335.1563974-1-hsyysy@163.com>
 <20261207100335.1563974-2-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:19:57 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] PCI: integer underflow in pci_clip_resource_to_region() [1]
--

commit 1b3fb7c2e99f59e773273f64bd9c0d8ce4fd6e16
Author: Yang Siyuan <hsyysy@163.com>

PCI: Add pcibios_alloc_resource() hook

This commit adds a weak pcibios_alloc_resource() hook that defaults to
calling allocate_resource(), and updates pci_bus_alloc_from_region() to
call it so architectures can customize resource allocation ranges.

> diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
> index 655ed53436d3e..7e44f385dff12 100644
> --- a/drivers/pci/bus.c
> +++ b/drivers/pci/bus.c

[ ... ]

> @@ -238,8 +247,8 @@ static int pci_bus_alloc_from_region(struct pci_bus *=
bus, struct resource *res,
>  			continue;
> =20
>  		/* Ok, try it out.. */
> -		ret =3D allocate_resource(r, res, size, min_used, max,
> -					align, alignf, alignf_data);
> +		ret =3D pcibios_alloc_resource(r, res, size, min_used, max,
> +					     align, alignf, alignf_data);

[Severity: High]
This problem wasn't introduced by this patch, but can
pci_clip_resource_to_region() underflow res->end [1] and pass an
unclipped max to pcibios_alloc_resource()?

drivers/pci/bus.c:pci_clip_resource_to_region() {
    ...
	if (r.end < r.start)
		res->end =3D res->start - 1;
    ...
}

When a bus resource starts at 0 and does not overlap region, res->start - 1
underflows resource_size_t to all ones.  In pci_bus_alloc_from_region(),
avail.start is 0 so min_used stays unchanged while max gets the underflowed
avail.end.

That bypasses the size check (size > max - min_used + 1) and lets
pcibios_alloc_resource() allocate from the unclipped resource outside the
requested region (for example, returning a 32-bit address when a 64-bit
region was requested), risking device misconfiguration and resource conflic=
ts.

[1] https://sashiko.dev/#/bug/linux-b74b623e-330e-4a8c-96f7-1bf26120f620

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207100335.1563=
974-1-hsyysy@163.com?part=3D1

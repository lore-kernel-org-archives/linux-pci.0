Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180223;
	b=x+7YlHjyGmuYq2AYTDf125v6sc6vYHj36lgBB6R6KGXjWOUbm4SutPE2tXa85Tf1VtLe
	 jS9jS4iypBO9+IXfZzU7msIN0r6CgL7/FTqDQUXxZXo6R02M6ksyyIUSFt3RZOR7DKWxU
	 9yF8SHk4QW7hzsGysKlsC8P1WAIMZkkO7VR8brt5a96j7/wi3ix3BH0WaTPQV/RCzjURk
	 DH+cXv0gM894d2ZplEW/C30Pe5WxZ1mVaU2urUSRw1Y/dQqY1+qrUh3swideiuUkMDYmd
	 zGVEU4W82s4ePjEfGkyNsAIVuu7KBqLPkyccmoLA055uTwEfdKFq70yGLovNqIyqpZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LYdU/QawalnginkdiinIccVT0EOYpgNrfBhqiibC8M4=;
	b=cOnOtmS7my9GoKJ6z5FAGVEGedHslZoSGR3gpAFKcUVVawaqR2+j4agWBjGt+YL75uug
	 IQ5CjqEjtbEH5QZRKmZMJNJgO1iEmBc7QYen/ctNfDdYp2s56Pn/r29a2scuAACclutSn
	 2lwMrl01ClJFTSFBUVQLRDMvF7+mPGl7BDn/YPznJ67cMGc5eQXcDsgCNgGnOwbk7iSFG
	 GSpFwGscCDKTyfkIxQrCiA7baKtpqMQ3DojBqnX0df5m7V15FTZT4aLSHpPQUILSV5po2
	 k5umMZjSivmabFeN5OwFXzQgRFpa800I13kqe/zScg+nHTwd0t5BQqeOGU6kEbi4BdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3oZzfvb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0378E606A31D
	for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 16:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3oZzfvb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BED931F00936;
	Sun, 13 Dec 2026 16:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180222;
	bh=LYdU/QawalnginkdiinIccVT0EOYpgNrfBhqiibC8M4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=P3oZzfvb8Hllz+LOGZtYq/4E2//qrcTjHZUR7ag4SpmVquztOwUlKU6rskV8jO5Xk
	 HMTDwy1L8xw0ysT3wvL+6Upp3UE/MNySGfLb+wI1rabV36UDVgicC/KKJLM2UXkfEY
	 Fb3eu1+NAjH55RT3UeNKat4mcrJ/DPhL9LSgbN1/r0JD/xG2qdez6TnWvyOuwOn5+Y
	 XgrvdbW3eD07Zk842qTNR9MaOwkpLA79nF7wjtzNmLEA7x68dv3lnOt7cSxO2EbF8c
	 wd83r71mETI1LscowhwzCF/tNODCjfCqZeYA6NqoO5OllguX91Z9JCmpld/j3JkWga
	 2Zidu0TarBVJw==
Message-ID: <sashiko-outbox-266982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/11] PCI: mediatek: Tear down port IRQs and domains
 on probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-pci@vger.kernel.org
In-Reply-To: <20261213162627.3282537-11-lee@kernel.org>
References: <20261213162627.3282537-1-lee@kernel.org>
 <20261213162627.3282537-11-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 16:43:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: mediatek: leaked port->irq mapping on IRQ domain init
  failure
--

commit 36bf5a07183e6c3e278264e489ff153843065042
Author: Lee Jones <lee@kernel.org>

PCI: mediatek: Tear down port IRQs and domains on probe failure

This commit reorders IRQ lookup before IRQ domain creation in
mtk_pcie_setup_irq(), guards port->irq teardown with synchronize_rcu() in
mtk_pcie_irq_teardown_port(), and tears down port IRQs on mtk_pcie_setup()
and mtk_pcie_probe() error paths.

> diff --git a/drivers/pci/controller/pcie-mediatek.c b/drivers/pci/control=
ler/pcie-mediatek.c
> index 788396fe9c434..c205737fe4193 100644
> --- a/drivers/pci/controller/pcie-mediatek.c
> +++ b/drivers/pci/controller/pcie-mediatek.c

[ ... ]

> @@ -658,12 +663,6 @@ static int mtk_pcie_setup_irq(struct mtk_pcie_port *=
port,
>  	struct platform_device *pdev =3D to_platform_device(dev);
>  	int err;
> =20
> -	err =3D mtk_pcie_init_irq_domain(port, node);
> -	if (err) {
> -		dev_err(dev, "failed to init PCIe IRQ domain\n");
> -		return err;
> -	}
> -
>  	if (of_property_present(dev->of_node, "interrupt-names"))
>  		port->irq =3D platform_get_irq_byname(pdev, "pcie_irq");
>  	else
> @@ -672,6 +671,12 @@ static int mtk_pcie_setup_irq(struct mtk_pcie_port *=
port,
>  	if (port->irq < 0)
>  		return port->irq;
> =20
> +	err =3D mtk_pcie_init_irq_domain(port, node);
> +	if (err) {
> +		dev_err(dev, "failed to init PCIe IRQ domain\n");
> +		return err;
> +	}

[Severity: Medium]
Does this leak the port->irq mapping when mtk_pcie_init_irq_domain() fails?

platform_get_irq() and platform_get_irq_byname() create a virq mapping on DT
platforms that this driver owns and normally releases via
irq_dispose_mapping().  Because mtk_pcie_parse_port() only adds port to
pcie->ports after setup_irq() succeeds, the err_irq_teardown path in
mtk_pcie_setup() does not visit the failing port to dispose port->irq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213162627.3282=
537-1-lee@kernel.org?part=3D10

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970140;
	b=lzFekp1rD52ri9RFpWy6VILYMQLL6C82XvAQHpvWizM4CAoBMHKP0T0IDPg2ysC2b8Eb
	 BfOHmo25bcizDIH4GpoRmsnWsvpP3Xi/HQGRtoJe3bzKBrIF+CXaFEKxleRPbFHq/59gr
	 NmA/baysHtdYatG3KR6nN5Mr1a4FiR3W6dDpRm6bkq9rCfnhgB1vpA4t1p+FdrTHSRwY1
	 cyuS2ZqIE1pWiei1WAng/xy2t+7A/MQde4hxMofVMIL7NUVHJQNR90yUO82GvDl8eYFBH
	 gzr3UO35YZ2OvTy6i7zn8C0yiQHQM2xZaLAd1VCh19uw559BoBtFx5+vQrSntSECLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/Z3uqM4y1n01injOIxBbHWZ7zZrCaNjc2drKldfKy0s=;
	b=lsrqqTz+zh512/DAYBO4MyqNDuQ9eSbDegqYvK2CCkFAuwyjFg1gd86vpyNsMSpXKR9m
	 j8NHC63g530/3kWCTQGq0ZTZhMYaTy4MZh/H3dc2AeIG+qkSRwK0Sa2w672QVhvnj37U4
	 z9u9En8oY43nGvOe19DKeVj1hbJj+r2VDe621C+KhDrf1Dn3Cwxom0FmhX3NqezXqDAdu
	 hQiATfYOhZKFV+rIhes7VNhmgaq2M5ZKaXbiY3EiYYIyNPnMGPApb8HZ1wRjwWzrHeKCh
	 SN420MV7MWpPm31vIsl1IF6ulVk9vtr3o3puNFy1DJqK9+jmZv3iWCzm3xF//Z/BFRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeGsc5XM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899FE606A31C
	for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 16:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeGsc5XM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C98991F00896;
	Sun, 29 Nov 2026 16:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795970139;
	bh=/Z3uqM4y1n01injOIxBbHWZ7zZrCaNjc2drKldfKy0s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BeGsc5XMuEeFV/hrjX0yC6rC4e8I6wlsztZexx1HOEUEl7NfwPvrCL56uXe2jzG3X
	 0/i1F0PlB8eY1u7dXvMjsXsHiNeZfJozOubPsdiMCOtqL3ZS3s2KJBpZ2lMKow3LI4
	 w2zOhkOONSetYooEsuYwdLB3O2JxQsSTNFrhf3E/bdQtle4guGhZQc2WmDb4nf0H2j
	 OdTxyuyupFo1zBwz2EESLY9b7XziPS/yPZJUEA5ET8kxAvDbnHQ6sQcozfMWSW3TnD
	 37E3VJe7uiIyCy/qH/6+3bHkE9qa1kB4ToSZN8yIrVRlemfKnBVmTaDyWx2Ih6QZj4
	 Jvpntx6EUkxKA==
Message-ID: <sashiko-outbox-239797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: uniphier: Tear down legacy interrupts on host
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 16:35:39 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> The host driver leaves its chained handler and INTx domain installed
> when host initialization fails or the driver is removed. Detach the
> handler and release the interrupt mappings in the host deinit callback.
> On removal, stop the root bus before releasing the controller resources.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 7e6d5cd88a6f ("PCI: uniphier: Add UniPhier PCIe host controller su=
pport")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-7242f82796=
-u44-0@mail.sdu.edu.cn?part=3D1

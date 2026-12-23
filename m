Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016483;
	b=IkZ6iIo2IRs53cV6sIwUgR7fATaO7xrqypbRHwn2RFgH5Q/2JRtuDYSnJUJ4dyghmPjj
	 OCZ7XZOF4ycCIdjI+8MapqzA1iVuqNiYQC9SdLdM1TTLxT0Os9prUBVcbY3m1MUNP3q+d
	 XfrG+OgP0HlynO+nI6s0u8B65L2NTYvDUsXaHGs8YqXcfXQSGAxOhpJOkNd5XA68nk+CA
	 lm4GXs9wxak5upbjwr6XNbQVyiThy5RNDNTfo1vHbURGkgYSlmpVP5qD+kh2Cwjfdpp2S
	 LtHelz+IIlFfMXHoiToLv7X+IdGNhdGacja+A1MVYcua/Z+25ZJXLKxC3R4FgcLG7MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C1UVXm0QbRKdsaGnLjIpkV5ZxqHTjKe9qUbcb+00Ing=;
	b=XI6bWJxua6rg75RUzQaIcVZk9WH90+pohdU7QWFRuOCC6KIms39NUiW+kVmUbJ/nwdPW
	 ZIhGN37vpJMdvpbxxj+3ZqyGFMr7hsf3v2uTGdRHlGgVfVqq+dqdpMjFtpMPMxum2Ps8F
	 N3NrEP/UqvZtY53+EDiIz3tyo8Y+ZigHrmZMtdchE7KE8e8A7UQ1rMot++D+c+QsbRqUu
	 jeMGZD1GjC1FB2R+OGgQ3Do4wWmSvxGecZweQygibYYK+897U+HhqbUMuJVbIaibKwRKg
	 QbR4gKlKz4gblwzIpBmeRwDgfnB4eqGzJ6zkG3BMRU9t7JI9CXP3BZZpUCRkbG6Smfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbMomV66;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA17606A31A
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 09:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbMomV66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3C521F000D9;
	Wed, 23 Dec 2026 09:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016482;
	bh=C1UVXm0QbRKdsaGnLjIpkV5ZxqHTjKe9qUbcb+00Ing=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZbMomV66Z4WGqwlqXqbnaTvjbJQ2yvkRVXiobJRWzPncRn3yLeMCsAshsKKSr3ofK
	 9Fi1KGzYxNfrJSoondMaMo2zsJB9HbO+WyF9vAxyVfab18kS3tQtJ9kZr5VM9UW23l
	 9ZZwPbOEfz+WekbmoqtIjqXpMUquFgsEn7FPQa4Rgx77H+YbiEjHHZ1U4+4xGwUrMa
	 /VL9Iu71V7MdZ0RRFSlg4ziFjKh7Dpn+uK3jowPRR+EnxOewM31sEg7rHfQRaqSpBD
	 PA8wCeLMagN+/J1Da2suB97LozRcLgJ3lc0Ji5N4x1ZtwlLjyfpXYK/Y6IUW1Mx8qP
	 16qkzHkv5Rzww==
Message-ID: <sashiko-outbox-285839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: xilinx-dma-pl: free MSI bitmap on IRQ domain
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261223085421.18-1-shxzhaosr@163.com>
References: <20261223085421.18-1-shxzhaosr@163.com>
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
Date: Wed, 23 Dec 2026 09:01:22 +0000

> xilinx_pl_dma_pcie_init_msi_irq_domain() allocates msi->bitmap, but
> xilinx_pl_dma_pcie_free_irq_domains() never frees it.  The teardown
> helper is called on the probe error path after IRQ domain initialization
> has succeeded (for example when pci_host_probe() fails), leaking the
> bitmap.
>=20
> Free msi->bitmap in the shared IRQ-domain teardown helper and clear the
> pointer so repeated teardown remains safe.
>=20
> Fixes: 8d786149d78c ("PCI: xilinx-xdma: Add Xilinx XDMA Root Port driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223085421.18-1=
-shxzhaosr@163.com?part=3D1

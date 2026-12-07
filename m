Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672948;
	b=oo0CwiHhh4M31OxJZU/qxgBcNPomegfhwx5rg7dPUh+0detIeZXpGdppoD6YoyJAHAc/
	 iEhZVsurgf1GHGxU2u9FM02xMAPzrthYyBskrjH/4V8NkU78egDa8TAOKfwa35mVZrBf9
	 UODWU7nuilgCkKNHSs/vdPcIe+KeGqu9K3LMRp1W6T6nkVvqs2E81KCGvwn40LD/BT0H/
	 2rzvqaUWUAcwZHGd3zffl/jWypQXS25fGu2Qpms880S+AVYT/uPX1tYxPrB9zoKMGgWhj
	 fK5v+I68NdyPpTQ3vMWaHctJp48hNVuzVv0IYt+FZy/IXAywGXmHF/gb3r3XXUVvsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XUAnYAHVOrsQ4HE4MyRHOQC2nkuVmwwV7Vu3KqCVrUk=;
	b=As1V2ZVBZWu5ZT8WFOLyGWb0X1Bw5wGeqZqlxZrYTJUHoFmXFLhwfpJhStOcrpOh6FAH
	 oPxtGxjD0qVbHXSsoqtIkgzWTIyGDBCK5uDjAMZ9IR5htgXCRYNWJ7ndpGouazcQNQYFP
	 /evEOEFObIyRHykgbg5nHDJDTOkf+xXtMWxagFC+Fnf7T4keyLml8s7PmQCiqfS6Dq6WD
	 1MO2Fk6rjIFUEUEufDniOCKC8UvjpX9g9HJ9MMKl3EHE4dy8xCniqupaD2dHdIH/nd12e
	 xUxTdqZDCaf0uOIMU0LYzdBTye97YJQ0b2y9vNomZFXkcIADnNYM/UQGOnd7oNz57WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqSppkCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209CB606A31C
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 19:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqSppkCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C05B1F00A04;
	Mon,  7 Dec 2026 19:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672947;
	bh=XUAnYAHVOrsQ4HE4MyRHOQC2nkuVmwwV7Vu3KqCVrUk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AqSppkCRDZBR6A1lyUxNCeSsj9qy/QCqttJgodGjIvMcQEhQAt7izpYcBGYWsP0tV
	 oFY20jaUBKWT7k5KdHtEQAm6N8MngPWUkar5nhN4S/pZHIGnbI1frlaNKLWC7b1P17
	 RmnT5GEWYT5WE6SA/vg/Q+a2fwek7C1jAl6qywtHx9wUGfzb9LqP5fWiBA2Jm6Gpmh
	 Ox/OQ2E0B3hMX45sMx7s/Mz++RCagbeZZOzXXgbVk/tpLoBrsZV/Lx/jHvOQ0QsLOw
	 Pv+kmvZ8yRSvNi1dYgYQyb1Ura49e0V6h1uPzc7NpYyl+i0jlVUboi2IiqzscHBTb5
	 EYnO41ur+J2zQ==
Message-ID: <sashiko-outbox-254938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: keystone: Set ks_pcie->pci before requesting the
 error IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-pci@vger.kernel.org
In-Reply-To: <2294420F-67F0-421E-A24D-37076F25E66B@stu.pku.edu.cn>
References: <2294420F-67F0-421E-A24D-37076F25E66B@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:49:07 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: keystone: devm_request_irq() runs before
  pm_runtime_get_sync()
--

commit 2248f669603feb978c4fe00145a586b6921b8b04
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

PCI: keystone: Set ks_pcie->pci before requesting the error IRQ

This commit moves the ks_pcie->pci assignment in ks_pcie_probe() ahead of
devm_request_irq() so that ks_pcie_err_irq_handler() does not dereference a
NULL ks_pcie->pci pointer if the shared error IRQ fires during probe.

> diff --git a/drivers/pci/controller/dwc/pci-keystone.c b/drivers/pci/cont=
roller/dwc/pci-keystone.c
> index ebf341b45cd62..ce5bc9a4ff15d 100644
> --- a/drivers/pci/controller/dwc/pci-keystone.c
> +++ b/drivers/pci/controller/dwc/pci-keystone.c
> @@ -1185,6 +1185,12 @@ static int ks_pcie_probe(struct platform_device *p=
dev)
>  	if (irq < 0)
>  		return irq;
> =20
> +	/*
> +	 * The error IRQ is shared, so the handler can run as soon as it is
> +	 * registered and it dereferences ks_pcie->pci unconditionally.
> +	 */
> +	ks_pcie->pci =3D pci;
> +
>  	ret =3D devm_request_irq(dev, irq, ks_pcie_err_irq_handler, IRQF_SHARED,
>  			       "ks-pcie-error-irq", ks_pcie);
>  	if (ret < 0) {

[Severity: Medium]
Can ks_pcie_err_irq_handler() still access unclocked PCIe registers here
because devm_request_irq() runs before pm_runtime_get_sync()?

Right after reading ks_pcie->pci->dev, ks_pcie_handle_error_irq() reads
ERR_IRQ_STATUS via ks_pcie_app_readl().  On Keystone 2 (ti,keystone-pcie),
keystone_pm_domain only prepares the PSC clock at device add time and
enables it in pm_clk_runtime_resume() during pm_runtime_get_sync().

If devm_phy_optional_get() returns -EPROBE_DEFER with CONFIG_DEBUG_SHIRQ
enabled, devres teardown runs __free_irq(), which invokes the handler while
the PSC module is still disabled and can cause a bus abort or hang.

Moving devm_request_irq() after pm_runtime_get_sync(), for instance right
before ks_pcie_enable_error_irq(), would fix both the NULL pointer
dereference and the unclocked MMIO access.

The commit message also states that the handler only reads pci->dev, which
overlooks the ERR_IRQ_STATUS register read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2294420F-67F0-421E-=
A24D-37076F25E66B@stu.pku.edu.cn?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762309;
	b=r7ef0BhINIJrpIt0pIg0HRZL+6HYhZlDX2l2R27khW1YVdOne359qvlg0EnRVzopKT2A
	 2TS6F6mdKeYgEO8lQTXhgw2tHlhw9GXS9/aCDaXAQSi7ujId6hjZ4fNDCwnjSZNPqyCit
	 gg8+kEgXrXLwEmvdyYJH+A8NwpLaHv6/ERCNEZa2MbBCHQjHlOCGR6gOcvgsJcTgE7fPg
	 //apHVeMYw+iHWagNJ32tU1aPrKDrdVDH6RzP6WhSZGHkb1cQuSkJNR1kJxaUVLvePH3m
	 GDupx/JR6whaXrDSWWBfvT+DSfDL6KAUzOk0pdEzGOtj1IfGR7D8925ZA8nQJT2dCeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=air6MFLp99QWhlDziDdMwmP7pfUfeo2GLV1vDN4OyMQ=;
	b=N7NQkf/2AWJPYqCV1MzFizra6YqXntEjmu1CbehveNh5YsCfRmHw1gk11UzjYYsZXUkT
	 xMdFpcpJJAmOkId0h9BMD7MPW/cARL9mTG0TI9DTklVvfzFTec31++s7C6bxY30mI7NWo
	 QJfcfkIwNM49CGZr2uH+LIKNFTaRagVfNWP3o741h5M3iDQWm40HYZPu7+/6qOwnqRNu8
	 aajv5bHOtDuWf+Q/J7M2zgrWQKFN/jy7nsgdEiBnw8ZT09CCV/CZ57PS3RT1657ItrVnK
	 Nab2kJXV/1E54Zemruwa+pTkWj3pIcWidp0KWN7M+akMUVGyGW5ZLsZob60tqRsglwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7uXPKwU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92306606A680
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 20:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7uXPKwU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20A3E1F0092B;
	Tue,  8 Dec 2026 20:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762309;
	bh=air6MFLp99QWhlDziDdMwmP7pfUfeo2GLV1vDN4OyMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i7uXPKwUlPKk5qc7H43kKmDMJxhAXWmrboM85DKNF9d8aign0TtzbUWtrhpOtItpq
	 EcLWhbllIekUbZ1jMtSI37fR1ldhDilojx3FP6VdicaoJrKuSZzQ/2AwFUqVHv1bAU
	 uHSSR4Pu2sELdZhgP40g38zLXdxnTaoYO8t7YTApdtFZ7lHp3l/fyXTSoaE67jy7dN
	 RUf3fuQ0706Xq6VbHbjAkrq7HAg+x6N9Pv26+FbJ2sll9M06BS94WVlqivdNkmEIXL
	 3uv6lfshfTXF9lbbro1pjYNcMRtfm44LUi5TYzsY7pSIll6JNEGXmnlIafc0kWayjU
	 IQgbEP04Dh5DA==
Message-ID: <sashiko-outbox-257429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] PCI: rzg3s-host: Initialize the IRQ domains
 after the IRQs are masked
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@kernel.org>
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261208201605.4099948-6-claudiu.beznea@kernel.org>
References: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
 <20261208201605.4099948-6-claudiu.beznea@kernel.org>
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
Date: Tue, 08 Dec 2026 20:38:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: rzg3s-host: rzg3s_pcie_irq_init() fails to clear MSIRS
  and MSI enables
--

commit 166a509a158f47345255b68e0ad6970780bca092
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

PCI: rzg3s-host: Initialize the IRQ domains after the IRQs are masked

This commit moves IRQ domain initialization inside rzg3s_pcie_host_init()
after rzg3s_pcie_irq_init() masks the controller interrupts, and also
disables and clears MSI and INTx interrupts before requesting them.

> diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/contr=
oller/pcie-rzg3s-host.c
> index 22db863677aa3..537d8469ce38f 100644
> --- a/drivers/pci/controller/pcie-rzg3s-host.c
> +++ b/drivers/pci/controller/pcie-rzg3s-host.c
> @@ -1308,6 +1308,15 @@ static void rzg3s_pcie_irq_init(struct rzg3s_pcie_=
host *host)
> =20
>  	/* Clear all message receive interrupts */
>  	writel_relaxed(~0U, host->axi + RZG3S_PCI_MSGRCVIS);
> +
> +	/* Disable MSI, INTx. */
> +	writel_relaxed(0, host->axi + RZG3S_PCI_PINTRCVIE);
> +
> +	/* Clear MSI, INTx. */
> +	writel_relaxed(~0U, host->axi + RZG3S_PCI_PINTRCVIS);
> +
> +	/* Flush the writes before the interrupts are requested. */
> +	readl_relaxed(host->axi + RZG3S_PCI_PINTRCVIS);
>  }

[Severity: Medium]
Should rzg3s_pcie_irq_init() also clear RZG3S_PCI_MSIRS(reg_id) and
disable RZG3S_PCI_MSGRCVIE, RZG3S_PCI_MSIRE(reg_id), and
RZG3S_PCI_MSIRCVWADRL?

Because rzg3s_pcie_probe() only deasserts the shared power_resets without
asserting them first, AXI registers can retain state from a bootloader or
kexec.  Clearing RZG3S_PCI_PINTRCVIS while leaving RZG3S_PCI_MSIRS()
uncleared keeps stale per-vector MSI status bits latched past setup.

When the first real MSI arrives on any vector, rzg3s_pcie_msi_irq() reads
RZG3S_PCI_MSIRS(reg_id) and dispatches those stale bits as spurious MSIs
to whichever endpoint driver now owns those vectors.

In addition, when CONFIG_PCI_MSI is disabled, leaving
RZG3S_PCI_MSIRCVWADRL, RZG3S_PCI_MSIRE(reg_id), and RZG3S_PCI_MSGRCVIE
untouched keeps any prior MSI receive window active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208201605.4099=
948-1-claudiu.beznea@kernel.org?part=3D5

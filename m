Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970113;
	b=wXhcJMvNgidKJNNqJfeTN0e3DHEbC78TVIZzd55wyIjBbFAIzES7x7mTUOkzIo3g9N/s
	 MGjkqWflBBPwWdZ/LPt22gIbb3/PAWQfVS2/2VJFbDSJGKjnQ/g0Zng5OuXIHTiYEnLBc
	 61fuo7HkCHYrbTPx8BFrX8YP+5D6pg2ld/Lizg12Y+9Y4DhTbO945VZBv7/RRayUffEL1
	 UjFSZKJb0CUOrrMNSjpUioMqGS1BXiNqB/KnfITCFOvBl3dcSVI2hzv+IGBZlBMvfgc6o
	 z0O7w934c5xXq+Ta3P0P5T97vPD5F9vs8StJVSPh3KKhP4wjKrZKEM5AYXNoILOsg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970113;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gzqfBS58Ug+c83U7BvQ6dWh0zb2eLEer4W5kDd9y/L4=;
	b=WSrfR+j0ysulslAk1bo1BXUoTN59bourLpCwbEcpu4F8czdeZ5W5Ujes+pIcrGDa4jzr
	 165eg86tD08YrwwtnCwD2xYZ75uIP6jseqNoPdxi1dFxNKedK/w5QQY2Jz2Q79FJ1bmdZ
	 FnDvWicL2OE2VTIVYsnpN2HLu7jatvf96cJmlIIsdMKNCJAddEG+89dMvUkhCAPRQSxM9
	 Cvy1HpxkxF1N/QZxrzUzNCYBPSUAkyfBipf1KwG42j4569knTUJLoHoABpydh/pWm/pWv
	 kUdY/Yd7LWrGQuBIM3S7j7c58uai4Xxx6qEvDzqk8saSRFU48dCO1H4D12dmUqmD9bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PgNEh/XF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6F7606A680;
	Fri, 11 Dec 2026 06:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgNEh/XF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147CE1F0092B;
	Fri, 11 Dec 2026 06:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970113;
	bh=gzqfBS58Ug+c83U7BvQ6dWh0zb2eLEer4W5kDd9y/L4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PgNEh/XFk3ijPER/O/m0AMaJSrIbY/CpY8Pcr1Y9EMFli8t7N8RgaQnT12ULLzzkT
	 pLKW3gZqf0D9+sdF/tb6jqKuhIMbzOg/uL2z/t0saGOr7/wYsJ7XhUQLZpb3TZRDXh
	 vXetiV/ztf1+9zmbGf9TynB9TqBMtBlfVgOFOsXFtdHhb3I4fbhQKfXu9n79886WqL
	 sixFYQ7xxPadKZsHor27Cl43HQAZpBaPOXZhAp51ipd5aWKytBwAk/vhDnnoU1+RhD
	 MgGcR2FFeYQ4eHmKabNJi9xgvVjNwB0dvyNXnEIuEdiX8khV4eQ16qImM0IA9UOa0s
	 +MVQSUPu1LhBw==
Message-ID: <sashiko-outbox-262665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: marvell: cp11x: Add syscon property to
 PCIe nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shailesh Rokade" <srokade@marvell.com>, linux-pci@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211060925.1324058-6-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
 <20261211060925.1324058-6-srokade@marvell.com>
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
Date: Fri, 11 Dec 2026 06:21:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: armada8k: unhandled ERR_PTR from
  devm_gpiod_get_optional()
--

commit b375d1dd5ee431c2037ea96a3f374be41fd8b573
Author: Shailesh Rokade <srokade@marvell.com>

arm64: dts: marvell: cp11x: Add syscon property to PCIe nodes

This commit adds the marvell,system-controller property pointing to syscon0
to the CP11x PCIe nodes so the armada8k driver can reset the PCIe MAC.

> diff --git a/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi b/arch/arm64/b=
oot/dts/marvell/armada-cp11x.dtsi
> index 39599171d51bf..b20dab0f0a9d2 100644
> --- a/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi
> +++ b/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi
> @@ -551,6 +551,7 @@ CP11X_LABEL(pcie0): pcie@CP11X_PCIE0_BASE {
>  		num-lanes =3D <1>;
>  		clock-names =3D "core", "reg";
>  		clocks =3D <&CP11X_LABEL(clk) 1 13>, <&CP11X_LABEL(clk) 1 14>;
> +		marvell,system-controller =3D <&CP11X_LABEL(syscon0)>;
>  		status =3D "disabled";
>  	};

[Severity: Medium]
Does armada8k_pcie_probe() leave an ERR_PTR() in pcie->reset_gpio when
devm_gpiod_get_optional() fails with an error other than -EPROBE_DEFER?

In earlier commit "PCI: armada8k: Add support for device reset", only
-EPROBE_DEFER is handled:

drivers/pci/controller/dwc/pcie-armada8k.c:armada8k_pcie_probe() {
    ...
	pcie->reset_gpio =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);
	if (pcie->reset_gpio =3D=3D ERR_PTR(-EPROBE_DEFER)) {
		ret =3D -EPROBE_DEFER;
		goto fail_clkreg;
	}
    ...
}

If acquiring a configured reset-gpios property fails with another error
such as -EBUSY, probe continues with the error pointer stored in
pcie->reset_gpio.  Later in armada8k_pcie_host_init(), the non-NULL check
if (pcie->reset_gpio) succeeds and passes the error pointer to
gpiod_set_value_cansleep(), triggering invalid descriptor warnings in
validate_desc() and skipping the reset toggle instead of failing probe.

Checking IS_ERR(pcie->reset_gpio) and returning PTR_ERR(pcie->reset_gpio)
would handle all lookup errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211060925.1324=
058-1-srokade@marvell.com?part=3D5

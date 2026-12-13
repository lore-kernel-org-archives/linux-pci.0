Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158186;
	b=qDTI+qFR2qWr6+3ro2WA2W3lmXY1QRWO2TUauWtkcKjUPFOq2AaEOl2J4uYJh4UuNGGN
	 DjvHCDB2ZLSs0ltUloyKYuskAnMmwYLckXJYlKCrh1+hNPC+nzUdRaam+jqlKG5YHCbCM
	 mP7Gr9hrFtq95crwnsmzS15xO0nonDjKjWFevJ37udlGbDFvWXMS9hFoN+JfVQqhtI08C
	 9zD08ACGle92bO1P4/6vJYLM6F5PVIC9dYzdufOYdLR3XkTJ/cLe1NHjjCg71r8ea4Ftz
	 LeX6OXgQ/Zdv4km8kU0FNF0C3cyK6BUPhE9t8gsw9LEE+vZ4exBRMV34VXFH0HAb4sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e4Dfk3LxtdFIn9YeMnPeHX8RDH2EUFGstUo4/v1sRQ0=;
	b=C6pMM9igB1pD4cm3F148E+aHgzkFg1N6RT6OpLZK41OdlgWw8kw5y/323JC6ZhXQI2EE
	 dW+UoaBnM0NboRlU28Lgt0KcOIXgc+texuPcRQvh6XdnNYAGtzAa3ED/7ZZTwbg2I/bp4
	 xEcJ39um/nd2e6fGyxQlW/dl4lj6BLqWMPN0BmlmgElgI29o1PNFzot8XGPk4Dp6r8oxJ
	 Vs10/0jQUZKWcFUXoicJQcRitNndoh9c8eWuJDQJi1Uaa2sI+xwBBljfbKHk3xXHDKBsu
	 7NZDLYaF2/f7yk8SeDOF9xOW8lIu2toPsyd6OzGgTxTm3w3twHLUZe4y+jL3CcKyu6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGoaZ6RB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E9A606A682;
	Sun, 13 Dec 2026 10:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGoaZ6RB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39F81F00936;
	Sun, 13 Dec 2026 10:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158186;
	bh=e4Dfk3LxtdFIn9YeMnPeHX8RDH2EUFGstUo4/v1sRQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MGoaZ6RBfi0WKtSvP2tI6yi8IDheUF2B0c+7xNlIQn337DM22zNrfqPZBRxjkaZAj
	 xscc/l8toEYFJUCv/MoKUldXVZgHIjWfPBAf6LWFokiHMNZ4ZbnFq3l+klLwsi0enD
	 rvvf+b/2tnuhSSwQGQR8nPEYX4YwyfKv8CUFvzky38aNZDHLXgVSB0RFPvuUNunvGZ
	 9fcA6iqilEqK8QVQZhXGZ1blBooVJa4sYDjo3u8bEGBr/bwOvmW8ddQw0s56HqAn18
	 snXTV6SHKH05HdbdlM8jyWwiAA5jJ2JnrDKPjn1ricrxDS9YpIGYJTA9SJDQspB58b
	 bK/1rVZmq7Bgg==
Message-ID: <sashiko-outbox-266639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] arm64: dts: qcom: sc8180x: Use the x1 PHY layout
 for PCIe0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roman Linev" <admin@mswin.me>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213102620.872440-1-admin@mswin.me>
References: <20261213102620.872440-1-admin@mswin.me>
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
Date: Sun, 13 Dec 2026 10:36:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: bare SM8150 compatible omits SoC ID and
  swaps PHY tuning
--

commit 29cbfb13bf245492a8ac36a0ea250624444d293a
Author: Roman Linev <admin@mswin.me>

arm64: dts: qcom: sc8180x: Use the x1 PHY layout for PCIe0

This commit changes PCIe0 on SC8180X to use a single lane and switches its
PHY node to the SM8150 Gen3 x1 QMP PCIe PHY compatible.

Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84=
443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sa8195p-pcie.dtsi#L175-L183

> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index bbdca7d0e4e4f..0396ba615c068 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi

[ ... ]

> @@ -1806,7 +1806,7 @@ pcie0_port0: pcie@0 {
>  		};
> =20
>  		pcie0_phy: phy@1c06000 {
> -			compatible =3D "qcom,sc8180x-qmp-pcie-phy";
> +			compatible =3D "qcom,sm8150-qmp-gen3x1-pcie-phy";

[Severity: Medium]
Should pcie0_phy keep an SC8180X-specific compatible instead of using a
bare qcom,sm8150-qmp-gen3x1-pcie-phy?

Per Documentation/devicetree/bindings/writing-bindings.rst, SoC devices
should carry a SoC-specific compatible so the driver can distinguish the
hardware later without breaking DT ABI compatibility.

In drivers/phy/qualcomm/phy-qcom-qmp-pcie.c, qcom,sm8150-qmp-gen3x1-pcie-phy
also binds to sm8250_qmp_gen3x1_pciephy_cfg.  Beyond switching to the v4 x1
register layout, that replaces all SC8180X TX, RX, PCS, and PCS_MISC init
tables with SM8250 tuning values, including equalizer and preset settings.

Since only Gen2 x1 was tested, swapping those analog and equalization tables
risks signal integrity issues or Gen3 link-training failures on SC8180X
PCIe0.

Consider adding an SC8180X x1 compatible to
Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml,
paired with an SC8180X x1 qmp_phy_cfg or with
qcom,sm8150-qmp-gen3x1-pcie-phy as a fallback once Gen3 tuning is verified.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213102620.8724=
40-1-admin@mswin.me?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738312;
	b=gzemlIcyljaS+RMjymwn+B/b7092QMgvIFP7chaTawJM0t2SbWM/KPGxUF2jN8Eymsua
	 2K4Z8CkAhC2hXswXtU6SdqFHtWUutt9LP8oPUCgXClql//tobsL59LvaoQpxGphU3tXFY
	 N9JUWbkjKnrGALXGFpWsU6w+msI4gOyNUVjqK/sGk+CGpcGDtjQvZQBgvcOxTLqnnKNci
	 JPWxjL0GRi9p277CEpGCS9amKIIUTogkXbmSozZwxOGJ4Ks4hshZN/RhfOuN1V6Hk2/Lo
	 fCxeQsFNUCwYPTYL1d15Ws5H2cCieytLgl5T0Sq6872RMHYsokM4EKQMYYo/xf4JAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZBfjt6qNmD/CvXdTpqFUaIIUi6ZVZvqcjoCGechD7YA=;
	b=gb7OcqHMF3hR06hA6/XS34HBMRmH3ARDvEimnd8/o6cBIRxfD/DDc7RN1em5LAwORqfk
	 Kp+3FlBNMsZIZeCaxld1S5N548TX8ac7fbaA7uvsD3PcxkRZbzF3N3VnpggVuyaOqRcov
	 7yp5AdWdk2VuLvpHhl04Vk+5Dth8q0Jfrj/VXbuC85UfL0k7iXVoBxZExaYeXojr+4XeL
	 9n9157NJ9He9mXu5Sh5/rksin6UVmcHUL2a6lAeje88dcTZuLcxkLD/FUS1Z4Mq83nhPP
	 Avz344wNLM1+dt/idI3dBsaHpeQE+uZafoGydUkndHys0vJmIi5t95GujpWsK/2guXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWzzMCLJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12431606A31D;
	Tue,  8 Dec 2026 13:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWzzMCLJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D1D1F0092B;
	Tue,  8 Dec 2026 13:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738311;
	bh=ZBfjt6qNmD/CvXdTpqFUaIIUi6ZVZvqcjoCGechD7YA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XWzzMCLJ0MFQDX6Ujd5pgNKEy0aKzTXeYUHSZa55Fmgeswg0F9akNRmdymtydhFw9
	 5tis85BmFfXJIpAbwuELzhWe4Pxqr9MB0GJoRarOUwdo/nsEFLpVWeOK+iRaHpp677
	 bt4j+sDgrFgg3miQ0vlIVExxxTxikkzMyXToMG2xp/EEG1VTYcBZRtyAxOWbNzsBmC
	 avGnwf5G7Wss77Xszqo6jSGyKn159npbjmzxf969KUbWEo4LcRF+NRP57Ic7B2PNIt
	 fE4XdWvw3gu852Xtpe4KQptRDCe9zBkQRLjriFUk5SPfiMcgEuG3HUP1Yp2M+j/2vx
	 NdLhg/8FbV/Vg==
Message-ID: <sashiko-outbox-256694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: nord: Enable PCIe controllers
 for GearVM variant
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-nord-pcie-fw-dt-v3-2-b77d42b85550@oss.qualcomm.com>
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
 <20261208-nord-pcie-fw-dt-v3-2-b77d42b85550@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 13:58:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: mismatched unit addresses on nord-gearvm PCIe
  nodes
--

commit 190074442ffea77e306c227511df4a9a295271dd
Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

arm64: dts: qcom: nord: Enable PCIe controllers for GearVM variant

This commit adds GearVM overrides for the Nord PCIe controllers, adds 64-bit
prefetchable memory windows to the PCIe ranges in nord.dtsi, and enables
PCIe0, PCIe1, and their SCMI power-domain providers on the Nord RIDE board.

> diff --git a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi b/arch/arm64/boot/=
dts/qcom/nord-gearvm.dtsi
> index 5514f9a6f49f5..3115913927cec 100644
> --- a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
> @@ -2098,6 +2098,42 @@ &i2c20 {
>  			     "perf";
>  };
> =20
> +&pcie0 {
> +	/delete-property/ num-lanes;
> +	/delete-property/ reg-names;
> +
> +	compatible =3D "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
> +	reg =3D <0x50 0x00000000 0x0 0x10000000>;
> +	power-domains =3D <&scmi5_pd 0>;
> +};
> +
> +&pcie1 {
> +	/delete-property/ num-lanes;
> +	/delete-property/ reg-names;
> +
> +	compatible =3D "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
> +	reg =3D <0x48 0x00000000 0x0 0x10000000>;
> +	power-domains =3D <&scmi6_pd 0>;
> +};
> +
> +&pcie2 {
> +	/delete-property/ num-lanes;
> +	/delete-property/ reg-names;
> +
> +	compatible =3D "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
> +	reg =3D <0x40 0x00000000 0x0 0x10000000>;
> +	power-domains =3D <&scmi32_pd 0>;
> +};
> +
> +&pcie3 {
> +	/delete-property/ num-lanes;
> +	/delete-property/ reg-names;
> +
> +	compatible =3D "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
> +	reg =3D <0x4 0x00000000 0x0 0x10000000>;
> +	power-domains =3D <&scmi33_pd 0>;
> +};

[Severity: Low]
Can these overrides avoid introducing new W=3D1 dtc simple_bus_reg warnings?

Because &pcie0 through &pcie3 are children of simple-bus soc@0 in nord.dtsi,
overriding reg in place leaves their PARF unit addresses (pci@1b80000 throu=
gh
pci@1b98000) mismatched with the ECAM reg bases, triggering four
simple_bus_reg warnings on W=3D1 nord-ride.dtb builds and dtbs_check.

Moving the embedded controller nodes to nord-embedded.dtsi and defining the
GearVM nodes with matching ECAM unit addresses under &soc in nord-gearvm.dt=
si
would avoid the mismatch and keep W=3D1 builds clean.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-nord-pcie-=
fw-dt-v3-0-b77d42b85550@oss.qualcomm.com?part=3D2

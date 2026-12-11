Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987099;
	b=P1s8vKXG1Ae4pciwWJo4Q4UOFh6Q7zztR98eAEw3UtDMHRFD8qktE6UJc7YC7nXf2WmP
	 XO+rHI1Zlh+agUl6z3yOJnSUaCckmJx0quiylucxpFZBksvR4owOJgPS5qZyEfH8vOYzt
	 f/bxC6BKhYrQKiFFT1Sbp4dnD/zMyFy77REmclb32Z7G2Imq69cT+akFSPBSvV7IBXEbj
	 OMLUnK0STjMoqORz2pjcE26B1aa8KDuWrAIuq5QNL+LrKwjQ7sanNBlc+6vdDV6z1K3EB
	 aw9d6ekg3onhnhUBi8xvcd0QG07p78KXn8T0xnu7YiKiJt+IeOn28p7YF1VHEGkJ+Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hjkx+mTmX9J5TsbtSZtWShthMOf2jTKsxVi9qP71kCk=;
	b=LOVOFFLkSmeYZ6ESQNKjwaHZ/08rpEkEtHyXCEat1fKzb1wc1DgK5J86L1/k0/42nIpl
	 Vi8ZsoRTLnVnGExueNxCzEMdVy7f5UDnD+6mPuo3mDbkgKwuxibK8WburOxL50i1Cirq6
	 dNkricVJwKzg2CeQrTGWPzE8O85Vx73A5VD87qGsLAGp5NLn4ZLjkTyoq6tvij+cSQ9ng
	 UazAoN6Isv9wyNnMAmMt2Do6V5GesE9gSi8gwxdqaogfIDPWC1aUbwqYdM49XyTNPdGtx
	 eskVSoyJefRuHlCeUQZyN/4WjWWNRYW3/eke8melx9y7Qk3D0mYJBIamSluxSAOJGQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrvyKsTS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BB2606A31A;
	Fri, 11 Dec 2026 11:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrvyKsTS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0A701F0092B;
	Fri, 11 Dec 2026 11:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987099;
	bh=hjkx+mTmX9J5TsbtSZtWShthMOf2jTKsxVi9qP71kCk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nrvyKsTSO3/2VrUVNq96hMvwyocVg6uw4pn9ryzVT/Ld51zNHZn3C5CfZ1cMMskd6
	 P4kSPEaTiD9NZjHJuAYhCHGrYOq093SWwn8tRfdhp74k4xrmf6XwgY+u6wjHxeC5IL
	 4jb1k+/z60ZiyiRoJAQDwATdI3+h2GPd8NjP9MN/e+hPqS71PYLHq0ozhsxZQoeUod
	 1jYN7PJc/FcVId9HzuvtU5wMSCmksX3a0e04fYK2b2dBYqxBcVlVfjLnBjv5R+oA1Q
	 Dgr8sMJYUlEtNxfe8PHO5Gi/E2YJ+1Sc0WcQyduDpojr5HLw7jvCJno2nN2df2s09K
	 V4lh9reZjfCvw==
Message-ID: <sashiko-outbox-263213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] arm64: dts: qcom: nord: Enable PCIe controllers
 for GearVM variant
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-nord-pcie-fw-dt-v4-2-f32bd46fb9dd@oss.qualcomm.com>
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
 <20261211-nord-pcie-fw-dt-v4-2-f32bd46fb9dd@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 11:04:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: mismatched unit addresses on nord-gearvm PCIe
  nodes
--

commit 998f2d8f274fc6ff03875d69b465a061ec7f4a73
Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

arm64: dts: qcom: nord: Enable PCIe controllers for GearVM variant

This commit adds GearVM-specific PCIe controller overrides in
nord-gearvm.dtsi, adds 64-bit prefetchable memory windows to the PCIe
ranges in nord.dtsi, and enables PCIe0 and PCIe1 along with their SCMI
power domains on the Nord RIDE board.

> diff --git a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi b/arch/arm64/boot/=
dts/qcom/nord-gearvm.dtsi
> index 5514f9a6f49f5..c528c7e07d648 100644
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
> +	compatible =3D "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
> +	reg =3D <0x50 0x00000000 0x0 0x10000000>;
> +	power-domains =3D <&scmi5_pd 0>;
> +};
> +
> +&pcie1 {
> +	/delete-property/ num-lanes;
> +	/delete-property/ reg-names;
> +
> +	compatible =3D "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
> +	reg =3D <0x48 0x00000000 0x0 0x10000000>;
> +	power-domains =3D <&scmi6_pd 0>;
> +};
> +
> +&pcie2 {
> +	/delete-property/ num-lanes;
> +	/delete-property/ reg-names;
> +
> +	compatible =3D "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
> +	reg =3D <0x40 0x00000000 0x0 0x10000000>;
> +	power-domains =3D <&scmi32_pd 0>;
> +};
> +
> +&pcie3 {
> +	/delete-property/ num-lanes;
> +	/delete-property/ reg-names;
> +
> +	compatible =3D "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
> +	reg =3D <0x4 0x00000000 0x0 0x10000000>;
> +	power-domains =3D <&scmi33_pd 0>;
> +};

[Severity: Low]
Can &pcie0 through &pcie3 avoid introducing W=3D1 dtc simple_bus_reg warnin=
gs?

Overriding these nodes in place replaces reg with the 64-bit ECAM base
addresses while keeping the PARF unit addresses (pci@1b80000, pci@1b88000,
pci@1b90000, and pci@1b98000) inherited from soc@0 in nord.dtsi.  Because
phandle overrides cannot rename nodes, building nord-ride.dtb with W=3D1 or
running dtbs_check fails check_simple_bus_reg() on all four controllers.

Moving the PARF-addressed controller nodes into nord-embedded.dtsi and
defining pci@5000000000 through pci@400000000 under &soc in nord-gearvm.dtsi
would keep the &pcie0..&pcie3 labels intact without triggering warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-nord-pcie-=
fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com?part=3D2

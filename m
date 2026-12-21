Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872312;
	b=3oOfQzJM4XNzQYpfGMUdDMAt3uFOJ9MgeOLhth2caXOe+POk7HOTcLnwohLL5BqxzuKj
	 SXIM9KhhmbKYHigspJ4Q0j5273+ahQ9DtcyscUPUBbfU5IUhrUOmItebu5Y4rPcu+M4Qd
	 NxIr0OL+k57z9eW6kqyAEc5e05clbt8I5sPtqaNFtiTvP4bxCCCERzuzUdJpcHTvTQvRr
	 E4Jx3kkYrn5VIOwjyJ7YEJS4Oa9XczE7Ngyv7ckApbANlPaFZu+SVIqVyfzlDDWh9QYwA
	 V/uHmS4DnR3I4u4KCX/NtQ2WDUcvys3hBV8Y/sI0tfl81zWMeQcMZm6B9MmwHZLKvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SibL1/x8mA8oLXP/5n9icJOdkHmQqNF3/PYIb+T2y34=;
	b=lSvr4p4nbnzjDaBQLW7jkQZjans84v2ep6uThBF+lZ0ySC1Qcd+OZEKDHSUqAxNaqGev
	 NYssb1z30uS6RrwM0wDPk015xJRMZwOPvgHZo5g99qlk3Vgl5eUb9dG1bAkJ7FnobDUaa
	 KqTTZKfZPyW5QEQgjwdDX/E/7oLeC5uMbUAod/18Ro22BDzAyAP7nwBcYG9+T2u+kzYq5
	 4eohSCq1E29PoT7ejeMLkaLN6gfvaL1nejIGMZT8/6O3XlZQmmT6SgSmzbfgq8duqR2Hl
	 89xiV923N/eLWGQzHgf9E82RyBZ0vvLXznCmVPvYkmjStCiYy5ysd6IJOQP0bITCBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrK+h4JO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E804606A31A;
	Mon, 21 Dec 2026 16:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrK+h4JO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDDC21F000E4;
	Mon, 21 Dec 2026 16:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872312;
	bh=SibL1/x8mA8oLXP/5n9icJOdkHmQqNF3/PYIb+T2y34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GrK+h4JOQKj6pO5+j/aFzyBknnp6Suhd/UTxnML4TchFKnp+JO9Nv0+1sH/9bFVnM
	 IZipH0zU/MCnflELcaCu+FHRb8zyn+NBPmSiYuP1sytKkVh2QufR7/nW6zagaC3Lgf
	 Z9WATjLWBZhxYD3Cw+Sm7NTo9WMy7NTRdpnrUggNQmtJeO/2pJwdkZLh6BNeOhiXVK
	 NBes6sQFPUNgUFuW9kzyV/MOSyf9uxllzzLuD9Jctp8255USmrx5OgHThEZwHz75RK
	 E50dUxDnAqC2M219t8JEZqOEqoFcSW+MC2JGVGvokobBQmJrqwncreARKzz1VZQhuy
	 GtwljdFHUmRPg==
Message-ID: <sashiko-outbox-281983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: nord: Enable PCIe controllers
 for GearVM variant
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-3-373b2dc73f48@oss.qualcomm.com>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
 <20261221-nord-pcie-fw-dt-v6-3-373b2dc73f48@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 16:58:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: mismatched unit addresses on nord-gearvm PCIe
  nodes
--

commit 4dc67ca379a32bba8cacf6ee62fb138021fc9441
Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

arm64: dts: qcom: nord: Enable PCIe controllers for GearVM variant

This commit adds GearVM overrides for the four Nord PCIe controllers,
adds 64-bit prefetchable memory windows to the shared PCIe ranges in
nord.dtsi, and enables PCIe0 and PCIe1 on the Nord RIDE board.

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
Can these in-place overrides on &pcie0 through &pcie3 avoid introducing
new W=3D1 dtc simple_bus_reg warnings?

Replacing reg on the shared nodes from nord.dtsi leaves their unit
addresses at the PARF bases (1b80000, 1b88000, 1b90000, 1b98000) under
the simple-bus soc@0 node, which fails check_simple_bus_reg() against the
new ECAM bases on every W=3D1 build or dtbs_check run for nord-ride.dtb.

Moving the PARF-addressed controller nodes into nord-embedded.dtsi would
let nord-gearvm.dtsi define pcie0 through pcie3 under &soc with matching
ECAM unit addresses while preserving the board phandle references.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-nord-pcie-=
fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com?part=3D3

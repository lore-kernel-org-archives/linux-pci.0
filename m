Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609967;
	b=ynN0YnLdhn01bmOEPTa0kj+rD0UuJ2EfYEtcUissV1ceISIkNXIgMsa2VErwOfYbXKBb
	 DEuyjKfW20M66ZRMIxJsPu1WpXORieSgsOorQ60dul5mZQQC5eplLJjNY8REsAIduq44k
	 pjvHp5+YYPuPlrie4Fgca43vSLPhSGJoPegp7olCfKVb7A1/7mvgqR9YBVcCYf9TK2KIS
	 oEghGP++z6OJqf05Rm400q+KSszvHykwScYWZSrRve6jdGB2NiYkbzY+iP4YrQ93b5lgz
	 h8PmhzHDYn/dv8S4VBl9VlggP9sCxFWBW4KFKvm00GgaOOYXdQ4L3YR59/2GFc9k3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W6YASdjy8wener7PQGT+aMy88c0exJaaT3n2LJ8WZRA=;
	b=A/Fa6dq/g24Z3czb4IWBhYWHzGqhZvBElKUHsHjfFHYY0sVZQjXVUXpKbonu3MMMniN7
	 p9x+MAfdNBNjfPgQqFc5iTsul+qklKK59AjgE8ocSv/xmZQQj3qjCFabntK83UnP0rTEY
	 T6JaPDs6JDnmsk31cxn5GrUTqfWPLfYhW/EuPJuS68yFizsCcGQ9nJDzbwCjayquzLA2y
	 sLNvU5sPVyavGestKq3UeJPGNhaIrGnJWrsYBZJe+dP+KepC27k7kcSD5z5s9h1T/0BV/
	 L/A/BnZamz6rLPPfnU5+BqFuOvBnzMZWX1GuKhUejvsBG1dotxtkQeAU3/ZuFuoiuwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRQDhiR1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AC0606A331;
	Fri, 18 Dec 2026 16:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRQDhiR1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0558B1F000DB;
	Fri, 18 Dec 2026 16:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609967;
	bh=W6YASdjy8wener7PQGT+aMy88c0exJaaT3n2LJ8WZRA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oRQDhiR1HRE76UrIxgJWs1tt9EWtn/+brUsOr2Y9neqsjKZjBjzss9c0xN9DWoE3G
	 Njz9lYUYXxG/snpf0n/nEYuu3USsgrzZ9oByZvcL42Y7iLwJSi+5Mdbp+TKUPHqWEd
	 TMQkQ72Hqum7fL7DdCjTHvV4kXw9yd/kdFz85rROmZu+ocPp2ntWN2XYHi/Q3AhxOX
	 jov5RBPxODjuYseHFqCx1RryJg/sfAjLziUqp8P3gnh/wrIMdJ83+SZQrSoK3Dh9Y2
	 vZ4Py/BDEZqQKEJ8BHe3PMZrLK+l+LBdhMbPeZJVVA8x4L7NhIykWY7L8uvyQ0py02
	 uCEMRgOvrtE3A==
Message-ID: <sashiko-outbox-278138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: nord: Enable PCIe controllers
 for GearVM variant
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-nord-pcie-fw-dt-v5-3-972d331ef5c5@oss.qualcomm.com>
References: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
 <20261218-nord-pcie-fw-dt-v5-3-972d331ef5c5@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 16:06:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: mismatched unit addresses on nord-gearvm PCIe
  nodes
--

commit 3058abbe35c0ce483a77dcf08f41565a6c75d1e9
Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

arm64: dts: qcom: nord: Enable PCIe controllers for GearVM variant

This commit adds GearVM overrides and SCMI power domains for the Nord
PCIe controllers, adds 64-bit prefetchable memory windows to the PCIe
ranges in nord.dtsi, and enables pcie0 and pcie1 on Nord RIDE.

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
Can the four W=3D1 dtc simple_bus_reg warnings on pcie0 through pcie3 be
avoided instead of overriding reg in place?

Because nord.dtsi defines these nodes under soc@0 as pci@1b80000,
pci@1b88000, pci@1b90000, and pci@1b98000, replacing reg with the 64-bit
ECAM base addresses leaves their unit addresses mismatched and triggers
four simple_bus_reg warnings on W=3D1 DTB builds and dtbs_check.

Moving the embedded controller nodes to nord-embedded.dtsi and defining
pcie0 through pcie3 with their ECAM unit addresses under &soc in
nord-gearvm.dtsi would keep the phandles working without introducing new
W=3D1 warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-pcie-=
fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com?part=3D3

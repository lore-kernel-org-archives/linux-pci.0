Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354777;
	b=Ez4rGHGYTFELwNBCwpCztkuc4f2tVQySP/BYLzxtoiXyH87MTxnYKaG1Vvcn0i3Q21Vr
	 q8H1LggdMRFUXy2wwXpNXjLGhZXsZuXvbsgtHb9R54F//XrhwkhzapdKbowEa3iPbLJfY
	 gzoB0GYfAAsTDIFtfzjhPVSoXDJRZQmgv97kFeoe3nfd89FCPAZ7VM4jk/wRruWLvG0Zl
	 nWBh3bcecCcthVDZfp4B8gPix7GPJeoUTxK+O6ge9t2fnaaJbiY/eKtGgL7nGjmtIa13J
	 4K8o42Bw6MURYmreLTBUtt6O65UYS4OynqsxsiaNA/SCAyqx3hcuzrRwdHD4Pwuu+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354777;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5N0G7SWjXSZHCDzpAKjae6wYqKLYCcZULG88YBxIhg8=;
	b=KSTzfdjrds+Ijk427UKnX7q3Ztqd5D9EXd+gh4JJJuaW87Ecv4suWB3xI/CiwRMBDdnJ
	 8Hyj8duWzWWycJwkhFmvcxfMlghAB9paOEr1cszadHuIvVcE26lr62hPSKd64ialL3phy
	 fxorAd5C+tFQ9OjOiBlRa+JA/PcPX5QLJDeuoVPRnZiyTIJgwe6+oVwlsF1zS0htejlc9
	 1i8p9wtriv0jF4v3IuNxRnHFQkFdvwJwhgmsL9+/WTLOWZKHp0Zb54r+42zjbVmEOEi5o
	 LucVmJyqxSitQlNgu+dzM0dpnD5HpGR5fyrSZqIr5yWszIcZ+RAH3wvUreZXmaDkbCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OInfVIFS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554D6606A322;
	Fri,  4 Dec 2026 03:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OInfVIFS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8EE31F000C2;
	Fri,  4 Dec 2026 03:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354777;
	bh=5N0G7SWjXSZHCDzpAKjae6wYqKLYCcZULG88YBxIhg8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OInfVIFShbzA6szn4aD4FUmy72Kcz6Or409Hpv4Ah5AVxc1JtDnlnD0aBF1muD9gS
	 6AiUaOBR/LAtJBdUpW8NHT3knR1fK+WMeLwyn22os78CrzlvcB+Wj+L/b+ueLSsq7G
	 sb6hCTs1pjaRnrnpr9zZQndIKe6/nSUMJJZbTST+KXCm5lI8h/OXg+sFKU8XVI2He1
	 wu1k7p6qlDhKi9HndcteOdorYLa29J6rDEtTAqoeQSAkxztxa/SXmGujTbtW1D2uCH
	 8z5CB83JKZO4qCGI4qWDZ1g0Y37ij7v4IFLNNCVGhYcZYKT8hjVUAd5EC1YAxyGjal
	 0eJlAmTyMfPwg==
Message-ID: <sashiko-outbox-249041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] arm64: tegra: Add node for the GB10B GPU on
 Tegra264
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikko Perttunen" <mperttunen@nvidia.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-b4-t264-igpu-pci-v2-4-e36cd85f4778@nvidia.com>
References: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
 <20261204-b4-t264-igpu-pci-v2-4-e36cd85f4778@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 03:26:16 +0000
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
- [Low] dt-bindings: tegra264: missing DT schema for pci10de,2b00 GPU
  node
--

commit bb7dfec38a138e5ea16ca6a0403e0a5c26bbf67e
Author: Mikko Perttunen <mperttunen@nvidia.com>

arm64: tegra: Add node for the GB10B GPU on Tegra264

This commit adds a gpu@0 PCI device node for the GB10B GPU with its BPMP
power domain to the Tegra264 device tree so the power domain can be enabled
before PCI enumeration.

> diff --git a/arch/arm64/boot/dts/nvidia/tegra264.dtsi b/arch/arm64/boot/d=
ts/nvidia/tegra264.dtsi
> index 5ab34cd09a3d0..4c8b320ecc403 100644
> --- a/arch/arm64/boot/dts/nvidia/tegra264.dtsi
> +++ b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
> @@ -3597,6 +3597,12 @@ pcie@0 {
>  				#address-cells =3D <3>;
>  				#size-cells =3D <2>;
>  				ranges;
> +
> +				gpu@0 {
> +					compatible =3D "pci10de,2b00";
> +					reg =3D <0x00010000 0x0 0x0 0x0 0x0>;
> +					power-domains =3D <&bpmp TEGRA264_POWER_DOMAIN_GPU>;
> +				};

[Severity: Low]
Should there be a DT binding schema under Documentation/devicetree/bindings/
for "pci10de,2b00"?

Commit "PCI/pwrctrl: Add the Tegra264 iGPU to the generic match table" adds
"pci10de,2b00" to slot_pwrctrl_of_match in drivers/pci/pwrctrl/generic.c,
while this node pairs it with power-domains.  Without a schema, make
dtbs_check and make dt_compatible_check fail on the undocumented compatible.

For comparison, the other PCI endpoint in slot_pwrctrl_of_match
("pci1912,0014") has a dedicated schema in
Documentation/devicetree/bindings/usb/renesas,upd720201-pci.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-t264-ig=
pu-pci-v2-0-e36cd85f4778@nvidia.com?part=3D4

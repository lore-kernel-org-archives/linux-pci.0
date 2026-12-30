Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628732;
	b=YDhcbNv6odG33MQQ/vA7pplhGeLa5pvhSd+bkynPgftCs1RirT4kPgKlGNkRfZpga0VT
	 wAWSj1MSoMfvLlUlJAUqxBgCMKYMjeFUbJL00z7Z1eRLqJSVXz+66zIggfYUMZNwZCv+u
	 62ca3Yghep9KR4OzKqK2PEy5/NCYixg2bLBmWQn2bGZDDqDxX/Frvi0vy4rKPcsYmt+Re
	 LQeQl5zIEioYujD7f4WEUaMwMkZImr5LhrRzDPXe12I2eVbbAe++s8J5pTlpXXs1udcgK
	 rvP3fDO6OKvERPVE2Zb2xqUESVkmg5W21s8SFytciw/cFPqQdDxgJwCEuHuUE24Z8aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+V1elU4raqwlNm/dUuSnB2B9vi2f2YInwm26k1t4KPk=;
	b=YkLHQmUKvr0Km7FAlJM2xUfLM21coNPwPDsihud8m0Yz/2zeFTyPrBEq/+dEUsVFHHHJ
	 CK+GYZjDJ6L+CKq9+9a8ApFCI6rZqoW5yeI4asDW91H4reTT5lVfq8uRjpy6IUtY5cAZ2
	 EsTVC6wdVQxjT2lTvXwQ0eSiRtT6g3WjlQTJefAg09+Z/D7qoPx6Ku58UtyYF6pKskuWE
	 tjkBeBgZJNU8QfUHzSKNjARc8PFscXO0jD7BKiIuX+ay2fOJMLYpb5708i5+vvVoQSlG+
	 Oet0diQ6oUzoXEEM1MS39rSKdlUSCfkX+Nb8bJ+upK5bNLKdcuLz7BHDdAn+ShMmK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLysSygf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF03606A31F;
	Wed, 30 Dec 2026 11:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLysSygf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 281F51F000D9;
	Wed, 30 Dec 2026 11:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628731;
	bh=+V1elU4raqwlNm/dUuSnB2B9vi2f2YInwm26k1t4KPk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VLysSygfUOr5I+eRQ2R5WnRZCSyUc8s64/OHDEOlr/7GhhidU0O4SLvRPUq3luGP3
	 aX57ooPmJRx27fYzy3JkEW97NOQyr65s8/3rTp9syug4JY1DO3HeSeWZTJ9pGmWcqR
	 WNFx+fGbSDuqY+RHBzwBD8zmjTFiE3uqBZf1ODv5gFCV4Co+CzzDlou3uix+1wqNjZ
	 t2xoGLkLR1V/GH6KIv0n+JoQa8XLVSYr3oC/N2m1VVemQQ5yWdY6EndiWN1B4wqiLw
	 Hr0O31z9umiEWqUGr5DDCyvbEYzbypRUnWmTzMsKUXKI7KTVlL65p30mrcG0Ak9N2y
	 hjuX8zroP2H6Q==
Message-ID: <sashiko-outbox-292744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: PCI: Add Phytium PS PCIe ECAM
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cui Chao" <cuichao1753@phytium.com.cn>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <3172c83cf30478b9a79a879129765906d4105f3f.1798627369.git.cuichao1753@phytium.com.cn>
References: <cover.1798627369.git.cuichao1753@phytium.com.cn>
 <3172c83cf30478b9a79a879129765906d4105f3f.1798627369.git.cuichao1753@phytium.com.cn>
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
Date: Wed, 30 Dec 2026 11:05:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: PCI: invalid pci-host-ecam-generic fallback for
  shared domains
- [Medium] dt-bindings: PCI: requiring linux,pci-domain and overriding
  its uniqueness
- [Low] dt-bindings: PCI: phytium,ps-pcie-ecam uses generic family name
  instead of SoC
--

commit e059d74fbaa90352eebcf51ed1d6074a05c57dfc
Author: Cui Chao <cuichao1753@phytium.com.cn>

dt-bindings: PCI: Add Phytium PS PCIe ECAM compatible

This commit adds the "phytium,ps-pcie-ecam" compatible string with a
"pci-host-ecam-generic" fallback to the generic PCI host controller binding,
and requires bus-range and a shareable linux,pci-domain for it.

> diff --git a/Documentation/devicetree/bindings/pci/host-generic-pci.yaml =
b/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
> index 420d551e9af97..30211d37b8635 100644
> --- a/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
> +++ b/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
> @@ -38,6 +38,15 @@ properties:
>      description: Depends on the layout of configuration space (CAM vs EC=
AM
>        respectively). May also have more specific compatibles.
>      oneOf:
> +      - description: |
> +          Phytium PS PCIe host controller with firmware-initialized
> +          ECAM configuration space.
> +
> +          Multiple PS host bridges may share a PCI domain when their
> +          bus, ECAM, I/O and memory ranges are disjoint.
> +        items:
> +          - const: phytium,ps-pcie-ecam

[Severity: Low]
Should this compatible name a specific SoC model instead of the generic
Phytium PS family?  writing-bindings.rst recommends SoC-specific compatibles
rather than device-family names so future PS-family SoCs with different PCIe
quirks or errata can be distinguished without breaking the DT ABI.

> +          - const: pci-host-ecam-generic

[Severity: Medium]
Can a kernel binding via the pci-host-ecam-generic fallback actually probe
multiple host bridges that share a linux,pci-domain?

pci_host_common_probe() leaves bridge->domain_nr unset, so
pci_register_host_bridge() calls of_pci_bus_find_domain_nr().  It allocates
linux,pci-domain exclusively from pci_domain_nr_static_ida, so any second h=
ost
bridge sharing that domain fails to probe with -ENOSPC.

Listing pci-host-ecam-generic as a fallback violates the writing-bindings.r=
st
rule against fallbacks that cannot operate correctly on a conforming DT.

[ ... ]

> @@ -121,6 +130,21 @@ required:
> =20
>  allOf:
>    - $ref: /schemas/pci/pci-host-bridge.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: phytium,ps-pcie-ecam
> +    then:
> +      required:
> +        - linux,pci-domain
> +        - bus-range
> +      properties:
> +        linux,pci-domain:
> +          description:
> +            The fixed PCI domain for this host bridge. Multiple PS host
> +            bridges may use the same value if their bus ranges do not ov=
erlap.

[Severity: Medium]
Should a vendor compatible make the optional Linux-specific linux,pci-domain
property required and override its uniqueness semantics?

Because the Phytium PS controller uses standard ECAM with no hardware quirk,
this compatible only encodes a Linux domain-numbering policy, rejects valid
single-bridge or non-Linux DTs that omit linux,pci-domain, and contradicts =
the
common uniqueness contract from pci-host-bridge.yaml.

If shared PCI domains across disjoint host bridges should be supported in D=
T,
that belongs in the generic pci-host-bridge binding and OF PCI core rather
than a vendor-specific conditional.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798627369.gi=
t.cuichao1753@phytium.com.cn?part=3D2

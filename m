Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376315;
	b=QjMErLGlzrFLsWD7ibRQvPEN2pGXe/angvNHNwH/zlSeKIKJ2kysHeF2uBBuHxXR1TPu
	 vpKbrsHlbylliKte3hyhmPMZsteCf4WjYUDqVNJGb71ZjiOrsDX1LXZn3ZxCED7+XofjC
	 QcS5gx7/ZH4R+2flnoB/hI7q1EiRB4Xwl1MzXKuULam9hOgC2PqwRzW77bHzwurGvIg4x
	 vedcrW6aNkrPGMq+v1KuvJIpW/lAM8CmwWAvO6ESjzaS2z8xpq01Um4MuulSyFXI96IPR
	 fa/n+lt84HqJIWg44lxm+zIIKKPcAl6WL+WmFpTrvSU/ft0BGMtEWPFbgrVIAcD5ucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SCPElogKWxmdpUKZWGmlcTKAUoy24au+hBsg2G1/kS8=;
	b=1b9qQyTznvvQbegWKHQIk2k71IC9frArSyEBTlVIYRP6tOtOIAEt6p5OiLQWnOTxunGA
	 0xjRwblza62F4Gdpj2dptt8iXZiuPHR6ZWLryEK07n33+ui3zoqmTiT05nhoKcsDGyiw0
	 96h/Ql15/oe3A4WEuxZ0VEMIZ8Ke0Ze47wPKplGqgfDUb0CTOhq1AJl6wKYksRCEOuVLz
	 zkPONP6lDeEvEXG33UT6ZGEZ0llTE4Is3dVoWV24SrmQH0vmWpFL93nStDD5oSOG+pqdF
	 LSAEXOeVUgk5pX+/yT1OtIFK6nLiI7wDt+F2hBd560/10FPlAwudAM0cBLDJ6qrEGVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omJp+Jk8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2ED606A31D;
	Tue, 15 Dec 2026 23:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omJp+Jk8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA801F00936;
	Tue, 15 Dec 2026 23:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376315;
	bh=SCPElogKWxmdpUKZWGmlcTKAUoy24au+hBsg2G1/kS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=omJp+Jk8RpAO4hNkn3JVFJsYWgfZjxQ3Otw5M/rfUsUsGKuf8NixprX5m2mW284jm
	 bI6bO4eAyxCdGQivohIVzrer9y9FHP3VvLn417+vQpLbLH6QW0GP91iDWslopOp09J
	 9cD04nGu1mcSltP7mJH4BqSkiomFrwt9kVeaEDc7xCJvvCASkgQfsx/xy9fo0ZqylC
	 MuAJLMppxKl67hbIxhJtKY50XoyOsPXP9RLM1HzdwS2lvFFt2KmwKwYizWH7oD6QE+
	 QwT4UfbjM5RZuWP9Gm5+FQzGnfZT6ns6WqbsHAdZcmtQUu//KLOvYnM1N8TDcRz4Wk
	 YHXziTD/5aDAg==
Message-ID: <sashiko-outbox-271569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] dt-bindings: PCI: amlogic,axg-pcie: add T7
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261215230037.460215-5-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-5-tanure@linux.com>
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
Date: Tue, 15 Dec 2026 23:11:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: PCI: amlogic,t7-pcie conditional omits required
  power-domains
- [Low] dt-bindings: PCI: amlogic,t7-pcie requires invalid snps,dw-pcie
  fallback
--

commit 77edd39f6b83d24acb2b0be7df13038c8738c01a
Author: Lucas Tanure <tanure@linux.com>

dt-bindings: PCI: amlogic,axg-pcie: add T7

This commit adds the amlogic,t7-pcie compatible to the Amlogic AXG DWC
PCIe binding and requires a memory-region property for T7 nodes.

> diff --git a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml =
b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
> index d67cb7a850a37..7565371cb83d6 100644
> --- a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
> +++ b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
> @@ -15,6 +15,17 @@ description:
>  allOf:
>    - $ref: /schemas/pci/pci-host-bridge.yaml#
>    - $ref: /schemas/pci/snps,dw-pcie-common.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: amlogic,t7-pcie
> +    then:
> +      required:
> +        - memory-region
> +    else:
> +      properties:
> +        memory-region: false

[Severity: Low]
Should this then: block also require power-domains on amlogic,t7-pcie?

In drivers/pmdomain/amlogic/meson-secure-pwrc.c, t7_pwrc_domains registers
PWRC_T7_PCIE_ID without GENPD_FLAG_ALWAYS_ON, so genpd powers it off as
unused if a node omits power-domains.  Listing power-domains here lets
dtbs_check catch missing phandles on T7 without requiring it on AXG/G12A.

[ ... ]

> @@ -33,6 +45,7 @@ properties:
>        - enum:
>            - amlogic,axg-pcie
>            - amlogic,g12a-pcie
> +          - amlogic,t7-pcie
>        - const: snps,dw-pcie

[Severity: Low]
Should amlogic,t7-pcie omit the generic snps,dw-pcie fallback compatible?

Unlike AXG and G12A, amlogic,t7-pcie is a new compatible with no ABI
history, and pcie-designware-plat cannot drive T7 hardware (which needs
Meson clocks, resets, PHY, cfg registers, and SMC calls for the DMA
window).

With CONFIG_PCIE_DW_PLAT_HOST=3Dy, the built-in pcie-designware-plat driver
matches snps,dw-pcie ahead of modular pci-meson and probes the node until
dw_plat_add_pcie_port() fails on platform_get_irq(pdev, 1), logging a
spurious "IRQ index 1 not found" error.

Using oneOf in properties.compatible would keep snps,dw-pcie only for the
legacy compatibles while making amlogic,t7-pcie standalone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215230037.4602=
15-1-tanure@linux.com?part=3D4

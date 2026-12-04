Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354487;
	b=JlyYhmvuud92w9NS6sk3WPOtv6mGV/cAZz4oWXKtX4Lf91/uOGE/JFaWSk6wusLSv2XI
	 OzRv5+sRm/nySgTWXtNNHBSKZ933fHGcJNZYsVZfU2aSHcqY62MNjINwTCweOjdWfufe+
	 Aoq5fS6150jLtBvJaSjvKy4XAOszYq1E1nYe+rMVnPpMlF6q2KfGd6c7M8joR00jA0sG9
	 RMrOdmiVXcfeUGT15q1LcXQ+55Iicm/XUiQGeYtD4WYIQ0CxFHdOupRxwh/COYO8w/PEU
	 VgUkgQgW9kmBuMtRdH0OtgF7ihZWTfHD/xYwGMe6OJcxQu6+nfoSBXBPfCZouJ6UUFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354487;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nTcZsr/ECJ0VFwgNJ9sgv0+OBjVdzCH3QQz7skpGr+c=;
	b=zecFBKKGnPqVHmSzfDY/vMNO6fejCU8ywTR3lEGoU1nu5cTAuMWO+YwPfQDpfimCAKnL
	 fAX6aMa2yaX6OvfP/jBzF7a8tysb2+1ephF9QFqGXHoxGBrHST2DQAKBd39e+Ja5uotRq
	 5bQCmga9vTb20InHVMFh8cNVcgvA3cVmUyZoGHiG9ta638BFMUp6BecBqRcVWYlXWMo8A
	 4m1eKr0xocLBqftE62t/7QaTD01gUdYpVShhqDNtNwff/KiQfg0Vj9t1K4sFHfe0tgfhq
	 AVAgEgzULHRx9gMZv8jvpIrNIQvWDz2tVJqnGoLiJ7XUydz5VqTedOudXviPTLDPuzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kg4Hgfhl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0005F606A322;
	Fri,  4 Dec 2026 03:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kg4Hgfhl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F06D1F000C2;
	Fri,  4 Dec 2026 03:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354486;
	bh=nTcZsr/ECJ0VFwgNJ9sgv0+OBjVdzCH3QQz7skpGr+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kg4Hgfhlr7SvkkaqcqyjIDtUaUmYuslMlKH1nmNDEuODQvaq/GWXKBc5TrkV7O5hc
	 pt3Dwig2SiD1eXTP9hlOwERnmVuRUA3ypb/L2Mw6r37s50kJif8XZDaM9XqaUtXgJ1
	 7vUhVA/HsXhChqGTsulECF28VZvIZZB35N8g00uN7GOiS6qLyCa53NvpEH1KTFPGmd
	 6n62ZxREJla9+FZhhAskTqyDHGPUEPjnSm91lvQEVvyeAYcuk59n2vQQkvGNGq6P1f
	 1XFRCza4Xp4YSb7s08fd7FZHrdgemC3cmIqjpAWEn6gMFKARpu1Ark9mSQujGZlWMG
	 3BsuPzdsJfivw==
Message-ID: <sashiko-outbox-249034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: PCI: host-generic-pci: Drop ats-supported
 definition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikko Perttunen" <mperttunen@nvidia.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-b4-pci-ats-schema-cleanup-v1-1-027430617314@nvidia.com>
References: <20261204-b4-pci-ats-schema-cleanup-v1-1-027430617314@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 03:21:25 +0000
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
- [Low] dt-bindings: PCI: dropping ats-supported breaks dtbs_check on
  dtschema 2024.4
--

commit 339ce4d218ad19ee9f02721ada2234770935c699
Author: Mikko Perttunen <mperttunen@nvidia.com>

dt-bindings: PCI: host-generic-pci: Drop ats-supported definition

This commit removes the ats-supported property definition from the generic
PCI host bridge binding, relying on the definition in dt-schema's
pci-host-bridge.yaml instead.

> diff --git a/Documentation/devicetree/bindings/pci/host-generic-pci.yaml =
b/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
> index 420d551e9af97..3be1fff411f8d 100644
> --- a/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
> +++ b/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
> @@ -108,12 +108,6 @@ properties:
>    iommu-map-mask: true
>    msi-parent: true
>
> -  ats-supported:
> -    description:
> -      Indicates that a PCIe host controller supports ATS, and can handle=
 Memory
> -      Requests with Address Type (AT).
> -    type: boolean
> -
>  required:
>    - compatible
>    - reg

[Severity: Low]
Does dropping ats-supported here break make dtbs_check with the minimum
supported dtschema version?

Documentation/devicetree/bindings/Makefile sets DT_SCHEMA_MIN_VERSION to
2024.4, which predates the addition of ats-supported to
pci-host-bridge.yaml in dt-schema.

Because host-generic-pci.yaml enforces unevaluatedProperties: false,
running make dtbs_check on arm64 with dtschema 2024.4 fails on
arch/arm64/boot/dts/arm/fvp-base-revc.dtb, whose pci@40000000 node sets
ats-supported.

Should DT_SCHEMA_MIN_VERSION be bumped to the dtschema release that defines
ats-supported, or should this removal wait until the minimum version is
raised?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-pci-ats=
-schema-cleanup-v1-1-027430617314@nvidia.com?part=3D1

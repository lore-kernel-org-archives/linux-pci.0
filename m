Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969901;
	b=1klglZu28kagB/1pksNDF5DHVISziNNDpBVA22ggXbMknF2s9FkyxHxlFg/5aKPOqttY
	 PtW28sJING920QzLfI+3KfjmnMn53gj2hWjeH/1yWzUt1RWHJjnDiODipASJRB/PtGqmG
	 9JH8+hjJ1sdUn1POSZU2+CCYO4AbIpXtsEKX+HSbG2NmJ+Bcn4aFVdHhXH4fuI1zt8T1D
	 NM8B88sxqZtpdaJu+nnZU8KXvdDwnMUaXHktSlcCBQ4ybRkIz7ERJShIzaLbDnEzoeynT
	 6iJIwLqxijoq63JoSRjT0m0BnoggLFHVoUhiYtmSw5o+JHu2/UB4blOUsezV8a62hEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969901;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c4L6tuVCRWe/PiwGARexhBCU6IIDFXH7ZfTjJj6BAcA=;
	b=w/9dv5LE2EEAOMbCThwtj/WqjUBT/Q5BQA3e9nrUqdnKB6TVDF0CR9kUFg+81faT8ert
	 J72ddHgKsxRpV2HgR01Q1mrztY+186Vt2zt/hEBj8yy07V8fGRfdzpFGSK/FhEB3T0KuP
	 YmiAc4aeQId5AN6imWCMUQL0N101IQ7iKrTfvOYtw9pHc6Rt5zLo5z+0DUzPsw8vfTudU
	 SmrW3aEOeTyrssyxlUV5bhTszOCJ6EJ9soh8kK5wbz88ySmKCXnyadP6Gmp0btjkqOAFl
	 MBwTn866l4ljxefcBa5U4uEGDYHvHUHL2yJxhbUGVMgIBcFVJ72ft/ti20WYFhHPfqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHjcYrbE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4447F606A69B;
	Fri, 11 Dec 2026 06:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHjcYrbE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69791F0092B;
	Fri, 11 Dec 2026 06:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969900;
	bh=c4L6tuVCRWe/PiwGARexhBCU6IIDFXH7ZfTjJj6BAcA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lHjcYrbE78JDDav140CiTT/slm5UAZ+0BBfFEoZowh6SxMM4tvBbp6tzhyO+GVUyj
	 muhhMm14BgzD93HTZ71WVnNlWMUesZcE3qeo94eEpgMyaxT5nkMEGnSB0sCy5fM4wD
	 nn6IsI45rDqWLl7z2VkimRBtXuS9iRyAcjYDa9Uu+et1kFyyLPZew2Rj5x1E21kp7g
	 hUlMdfwS45P86GOpoVH57qtC/qRxlhF6CYeCdGQMkvYrvWe1/m2GHgFMiV+HmS+bdT
	 yKHzM7vIod1H7Yx9oH9i8L4PY18YyutVvY2w5twKEtb9xlhhyf5md6qTdTK6FIUHgz
	 BEzJv+0JqQ4cg==
Message-ID: <sashiko-outbox-262657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: PCI: marvell,armada8k-pcie: Add
 marvell,system-controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shailesh Rokade" <srokade@marvell.com>, linux-pci@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211060925.1324058-2-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
 <20261211060925.1324058-2-srokade@marvell.com>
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
Date: Fri, 11 Dec 2026 06:18:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: PCI: bare syscon phandle bypasses resets and
  per-MAC ID
--

commit 01108a29211bd4953e57d00b6222286ee597deaf
Author: Shailesh Rokade <srokade@marvell.com>

dt-bindings: PCI: marvell,armada8k-pcie: Add marvell,system-controller

This commit documents an optional marvell,system-controller phandle in
the Armada 7K/8K PCIe binding for resetting the PCIe MAC.

> diff --git a/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.=
yaml b/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml
> index f3ba9230ce2a4..e76e6854101f8 100644
> --- a/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml
> +++ b/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml
> @@ -66,6 +66,11 @@ properties:
>      maxItems: 1
>      deprecated: true
> =20
> +  marvell,system-controller:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle to the system controller node, used to reset the PCIe MAC.

[Severity: Medium]
Should this use the standard resets binding instead of a bare
marvell,system-controller phandle?

marvell,armada8k-pcie.yaml already inherits resets and reset-names from
snps,dw-pcie-common.yaml, and syscon0 in armada-cp11x.dtsi is already a
simple-mfd with child providers for clocks and GPIOs.  Adding a reset
controller child node keeps syscon register offsets out of consumer drivers.

A bare phandle with no specifier cells also cannot identify which
soft-reset bit belongs to each controller.  armada-cp11x.dtsi has three
marvell,armada8k-pcie nodes (pcie0, pcie1, pcie2) sharing syscon0 with no
index property, and armada-8040-db.dts enables all three.

Passing the same phandle to all three forces the driver to hardcode the
register offset and infer the reset bit from optional properties such as
phys, which fails when phys is omitted or mapped differently.  Using
resets with a reset specifier avoids both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211060925.1324=
058-1-srokade@marvell.com?part=3D1

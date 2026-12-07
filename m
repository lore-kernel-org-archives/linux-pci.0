Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637329;
	b=stPkQl+XFtZ1zcE6U5BQ5HHUY6FBmvADsoKCe26fwCnG8gO9ahQZg/2WQd+AIKrDPqi9
	 s1P38T8wNVzPz179MVzryy2Pk/kDQEZUERo6LN0UQgKnXJ7XZTRHlfZtE0O9Z/mRsxt1Y
	 62Z0gzhVhxWdKAWixdzOeGgkyMKhOj2NMwIe+cYfmWsGE33wisOxbtG6n/MViQIj5T4xi
	 PHxTLeJ4Cx+iodsnVAWEMKLuyUlZ2BffXzvByYOfFfYoIvOsFcjalhhGt2yHD0QuijJab
	 vlKEqRwcwuoy+ZKRoKg415LCjhQb7hDTu1EwnrdyUDAUegahqxl1P8wjdAp00pgTQkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ojMw099ghvGdA8sTeXo1i/pPvtpb7RrcTVEXWs6LNDg=;
	b=kCxP/RNYlNk/zzPyEWulI1hKNdk6AVIZqECLmkWFKcH8QDP+hTuZtGScMUTneo2AVBVP
	 JuFSd34n4VkpScqvt4KTr65yrikm0zXjep6jBe8doC3o7Xk8/NV85136NxteBc8jTlYUR
	 jCy8qAFNyL1EQfMaNLvSCftldijMDss54qAVcCkEiBdmvsr1s1ngs1vsVuPbKgc7GnCas
	 FyhEbBeEBRWJEGoOLI88vzhOZ46riYaKqeQUrJ1yuh2SFskQtjKnAAg6a9FGWkhLT+MX1
	 N19xZWD9yDcMAuP3oqrVQi8mRccQHOSsNXIkMJcEtQwqCUr/4/OvVGWuJcgAkngoDew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOO2s0id;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C2E606A31D;
	Mon,  7 Dec 2026 09:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOO2s0id
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B026B1F00A07;
	Mon,  7 Dec 2026 09:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637329;
	bh=ojMw099ghvGdA8sTeXo1i/pPvtpb7RrcTVEXWs6LNDg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KOO2s0id1ETEToe0D/bbx7it907/yQc6V5cP9T8nJGYLIrT3k4kkI97KINa58MMu1
	 2Ja4HDFRJgwPWKv9Nd0/QOk1pEfqDmuhhqx82/AvI5To/UZxrVwAcAqN78SIGajhny
	 GskcE1Lj45gxfMvDEwB1S0GDdlLP/sU+K4fuFA64NGpY4hR/B0hS2Ld/2QN41FVbzn
	 4jpdCNZvjKjAs7HbhQmbI8BaN1YR/34drlnsU4r01sQaWDH4Gh97P4e7FYQv+gr9Lf
	 rfu6mLcM+83BHNa2fhSOI1fqQXJJlLhls1ticl62qKDWSZmDpVZHfbVHz2owydvIsA
	 jLAM0PKFldwpA==
Message-ID: <sashiko-outbox-253741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] arm64: dts: imx94: Add fsl,max-link-speed to
 PCIe EP node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207094559.2858121-4-stefan.ghetu@nxp.com>
References: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
 <20261207094559.2858121-4-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:55:28 +0000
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
- [Low] arm64: dts: imx94: commit message contradicts pci-imx6 default
  link speed
--

commit 9806c4650b019d62ded89e42b3706016f703c979
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

> arm64: dts: imx94: Add fsl,max-link-speed to PCIe EP node
>
> The pci-imx6 driver initializes pci->max_link_speed to 1 and only
> overrides it from the fsl,max-link-speed property. The i.MX94 PCIe EP
> node does not set this property.
>
> During endpoint initialization, dw_pcie_ep_init_registers() calls
> dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
> dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
> PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
> to Gen1.
>
> The RC node of the same controller already sets
> fsl,max-link-speed =3D <3>. Add the same setting to the pcie0_ep node.
>
> Fixes: 8cd439f177589 ("arm64: dts: imx94: Add pcie0 and pcie0-ep supports=
")
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

[Severity: Low]
Is this commit message still accurate after commit "PCI: imx6: Add default
max link speed to i.MX95 driver data" earlier in this series?

In imx_pcie_probe(), pci-imx6 now initializes pci->max_link_speed from
drvdata->max_link_speed, which is set to 3 for IMX95_EP.  Because
pcie0_ep falls back to "fsl,imx95-pcie-ep", the endpoint already defaults
to Gen3 rather than Gen1.

Setting fsl,max-link-speed =3D <3> in the DT still makes sense for binding
compliance (the schema defaults to 1) and for older kernels or independent
tree merges that lack the driver change, so the changelog could explain
that rationale instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207094559.2858=
121-1-stefan.ghetu@nxp.com?part=3D3

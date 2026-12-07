Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637258;
	b=mQZpBPJKZm/OeOFETwq3yWTj+pz/FASAsemp6NeE6ZR7vTc0hYzN9rC+Yz5J4nTz99nv
	 gFkLdAeMH/ZGPFau89AYjuewwaxHa73qTUyY2d2a0ug83UGeRyENYzE7h8+V+WYfBcCHd
	 gN3X/fK5lz+RUTNv8ubPsWDhjlN9zFzIC1QUGYtyD/dxB9WGoz1mIiJ2cQvq07YVMjdeg
	 91Rpsh+SBVn2UogcOTg/3WqydqJgoPn/ylJkNspVXXxvuUC/leKH9+j/sNEpY0nKs0+n8
	 tsEblTobgRRamg4auCsx/ui/yle4teusyi/0/n4zc/hD26i/FvGd08svXHPuYFvcXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AQDTG6+Zjyb4v8KCPsyHfrlx30tuEutSF5AnAEjHgcI=;
	b=K3/HCU6k7l4qYgch9maplkvGJTPf1yqIicOv/JSkKWFobOYG7ldOTEs8IjxIPdHZsK3d
	 LgFxv1buWmZBxUXkdi3sitzrI8gWgz6IHZCKsEReFnijGcZ8GYk5KiEBk51bnFwr8CgPF
	 ypNgqzZXLbifxEq9ilocvW/RlmuBiCfIfkwXCv8BVL6R9YI/jAjRd44SJBjJYvudJIxQ7
	 4musIIOpqNrRfqueOjGVes/rMLobu8MjlATKFenl8Qk0RGLgdgLsPX6YZhENe824vfzGK
	 kbsTN+uRa91/DvWxbBIB9IJg+x5aYrrkVkn5OMkVCTMJkqzW2vM2kiPKlgpoLkeuDnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c86f7pcY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5A0606A31F;
	Mon,  7 Dec 2026 09:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c86f7pcY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28511F00A07;
	Mon,  7 Dec 2026 09:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637258;
	bh=AQDTG6+Zjyb4v8KCPsyHfrlx30tuEutSF5AnAEjHgcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c86f7pcYQ315MEq3svSAaNuywXfXw9h/fKwLaie7Wy7u9SU0A/8oAyyrHEJiCvKFY
	 AevXEOVpDnihG2V/hXoHNoDb38mfUIw4/xpLrlEdJOXL95Vaj/0wFC2SHq21Ja87i3
	 0KApStUAWxqpVh7pmbymy8AmtE52uQYgmuaEDuhRgOMIeg+Q4sw9sz9zqtGFdJ7HZF
	 rsh0EohTcImLwsqSCF91vqSFtOiwn7/PKqOuIPXEZ0o/kpJf625OSMtN6hJPjkEdUr
	 j19X+A8nIjUxWn2SMiw3zfjrzUwgVB2Vu5zXe+WQvMY4es9zjFH4zUKA4gh+NMVVgx
	 82VPhGPnTWoig==
Message-ID: <sashiko-outbox-253740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] arm64: dts: imx95: Add fsl,max-link-speed to
 PCIe EP nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207094559.2858121-3-stefan.ghetu@nxp.com>
References: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
 <20261207094559.2858121-3-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:54:17 +0000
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
- [Low] arm64: dts: imx95: commit message contradicts parent commit Gen3
  default
--

commit 35a4b3ff9ae804a5aa06199670b3aec1b9a07ad1
Author: Richard Zhu <hongxing.zhu@nxp.com>

> arm64: dts: imx95: Add fsl,max-link-speed to PCIe EP nodes
>
> The pci-imx6 driver initializes pci->max_link_speed to 1 and only
> overrides it from the fsl,max-link-speed property. The i.MX95 PCIe EP
> nodes do not set this property.
>
> During endpoint initialization, dw_pcie_ep_init_registers() calls
> dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
> dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
> PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
> to Gen1.
>
> The RC nodes of the same controllers already set
> fsl,max-link-speed =3D <3>. Add the same setting to the pcie0_ep and
> pcie1_ep nodes.
>
> Fixes: 3b1d5deb29ffd ("arm64: dts: imx95: add pcie[0,1] and pcie-ep[0,1] =
support")
> Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

[Severity: Low]
Is this commit message still accurate after the preceding patch in this
series?

The preceding commit "PCI: imx6: Add default max link speed to i.MX95 driver
data" already sets max_link_speed to 3 for IMX95_EP in imx_pcie_drvdata to
avoid duplicating fsl,max-link-speed in DT nodes, so imx_pcie_probe() no
longer limits i.MX95 endpoints to Gen1.

If setting fsl,max-link-speed =3D <3> in the DT is still intended (for
example, for compatibility with older kernels or conformance with the DT
binding default), updating the commit message to state that rationale would
avoid contradicting the earlier patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207094559.2858=
121-1-stefan.ghetu@nxp.com?part=3D2

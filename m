Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064543;
	b=O/4bh26UyMWBjlxpVxTVrDrWvVCCtnxj9VmUwWK/hkNRc4k2E8+C9oRDK8xwhNoAEKRu
	 Z6ZzWPQhX3wufNpVsRm1SLB0Sq9GHOdw7rlDFW700Lo5+lJnLdWUMjJOalbY0h0CyZZkd
	 2GnsK0CrikNrsmOOrVZHYX/hA/e8EEf1mwddGqMUW4Y1u5feEqG4tcrfLjm6t8Y/DhKM3
	 E0nhnROF6Rxan4G/RaoG0IiJxilHdI8+0sxI9LDYObYu0bdqLIJwCTumIVBhS2bWkbrTe
	 oyoL/puZuI8OB1e3oWILFZapVPjdx40jramA2woQpsNk0aLJjjTQv+CX2i/tXlbCa9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064543;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gFPTJlU03Y2Y6lNeUBre4L/en+UWoR43Ar4NuIRbE0o=;
	b=m7Xhzb5qJCTSByD+4ATGuGFso2YpXfgVh+uIKrRl+jpGygemDZVKhLuH6M5EY+5Iuln/
	 8qcuTCfJW2t1sPcOZYol76Mh/mtbN3j6+flIO/YyT5ELAifry2CtHP28Vc7HdNiryUjy0
	 4AmV+KDYc9g6SQuMME+uxuHSuc5HwBsZdvF3vF83Ne6H9qrTuThr9/5ZCOcqaCTwkvtJa
	 Sjo5Fz4RX54ZJmxi/AO6nBvEbnXJOTSfjvGkY1J531bcuA71Dg6jRvbvBkw02qhzbE4EZ
	 dA1r4v4EWZPMoR1TVxBdIF7c1p8vSdzFOhJSnL+bWLd4ItQzJcEvXqOcZD0yM7smpBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWuCwsjV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3542606A31A;
	Sat, 12 Dec 2026 08:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWuCwsjV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D549B1F01562;
	Sat, 12 Dec 2026 08:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064543;
	bh=gFPTJlU03Y2Y6lNeUBre4L/en+UWoR43Ar4NuIRbE0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gWuCwsjVlcOAeArhElmpHAaZLVwpOEFlWySR6tQh1No5YnQPdl5wLe+nbpOjfoCYP
	 bDfTGdDYd2K0JXuDjZrr5SBK1ZXCNIfn4w7TgsSLVa6nWR64lJQo62qvwVvQeuphYE
	 wHaUANuOc4v0PMmi8x3EawfZs9sHHZL4Fx1XQh5nJj5ZX3eAQFdTg7SGffKwv2Mvhv
	 J8muYTLKBiD/d31cpkNKYt3IL+9GkaEt+oqS+eK7oCot3+wppC1dxRhwRhNE5fuszd
	 nLcoztm/PaS7SXrygcMh4B40ZejPb1tLNnyGzfnLiY1A1OUPlcehjSqUdutZbfDGdz
	 WIR3JWx5XnYmA==
Message-ID: <sashiko-outbox-265227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/7] PCI: dwc: Allow a host to reuse a configured
 link
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-pci@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261212-b4-cs7542-pcie-v5-2-896fa694d6f6@gmail.com>
References: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
 <20261212-b4-cs7542-pcie-v5-2-896fa694d6f6@gmail.com>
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
Date: Sat, 12 Dec 2026 08:35:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: dwc: bitfield data race on link_preconfigured in struct
  dw_pcie_rp
- [Medium] PCI: dwc: sticky link_preconfigured skips link setup in
  dw_pcie_setup_rc()
--

commit 3df7553434cb11a947804db2b89501dbc5417a66
Author: Fil Dunsky <filipp.dunsky@gmail.com>

PCI: dwc: Allow a host to reuse a configured link

This commit adds a link_preconfigured flag to struct dw_pcie_rp so DWC host
drivers can register a Root Port on an already-trained link without
reprogramming link settings or starting link training.

> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/=
pci/controller/dwc/pcie-designware-host.c
> index 1d076bb62783c..00ae5215f493c 100644
> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
[ ... ]
> @@ -1133,7 +1139,8 @@ int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
>  	 */
>  	dw_pcie_dbi_ro_wr_en(pci);
> =20
> -	dw_pcie_setup(pci);
> +	if (!pp->link_preconfigured)
> +		dw_pcie_setup(pci);
> =20
>  	dw_pcie_msi_init(pp);
> =20
> @@ -1162,7 +1169,8 @@ int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
> =20
>  	dw_pcie_hide_unsupported_l1ss(pci);
> =20
> -	dw_pcie_config_presets(pp);
> +	if (!pp->link_preconfigured)
> +		dw_pcie_config_presets(pp);
>  	/*
>  	 * If the platform provides its own child bus config accesses, it means
>  	 * the platform uses its own address translation component rather than
> @@ -1179,9 +1187,11 @@ int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
>  	/* Program correct class for RC */
>  	dw_pcie_writew_dbi(pci, PCI_CLASS_DEVICE, PCI_CLASS_BRIDGE_PCI);
> =20
> -	val =3D dw_pcie_readl_dbi(pci, LINK_WIDTH_SPEED_CTRL);
> -	val |=3D SPEED_CHANGE;
> -	dw_pcie_writel_dbi(pci, LINK_WIDTH_SPEED_CTRL, val);
> +	if (!pp->link_preconfigured) {
> +		val =3D dw_pcie_readl_dbi(pci, LINK_WIDTH_SPEED_CTRL);
> +		val |=3D SPEED_CHANGE;
> +		dw_pcie_writel_dbi(pci, LINK_WIDTH_SPEED_CTRL, val);
> +	}

[Severity: Medium]
Can pp->link_preconfigured stay set across later resets or resume and cause
dw_pcie_setup_rc() to skip link programming?

dw_pcie_host_init() leaves pp->link_preconfigured set across
pci_host_probe(), and cortina_pcie_probe() in commit "PCI: cs7542: Add
CS7542 PCIe host support" only clears it afterward.  A Root Port reset
during probe then invokes dw_pcie_setup_rc() with link_preconfigured set.

Likewise, dw_pcie_suspend_noirq() stops the link without clearing
link_preconfigured, so dw_pcie_resume_noirq() -> dw_pcie_setup_rc() skips
dw_pcie_setup(), presets, and SPEED_CHANGE before retraining.  This can
cause link training to fail or leave the link stuck at Gen1.

Scoping the skip to an internal helper called only by dw_pcie_host_init()
(or clearing pp->link_preconfigured before pci_host_probe()) would ensure
dw_pcie_setup_rc() always runs full setup on resets and resumes.

> diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/c=
ontroller/dwc/pcie-designware.h
> index 6d788aa000117..279787049e373 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.h
> +++ b/drivers/pci/controller/dwc/pcie-designware.h
> @@ -443,6 +443,8 @@ struct dw_pcie_rp {
>  	bool			use_imsi_rx:1;
>  	bool			keep_rp_msi_en:1;
>  	bool			cfg0_io_shared:1;
> +	/* Register a host on a live link without reprogramming link settings. =
*/
> +	bool			link_preconfigured:1;
>  	u64			cfg0_base;

[Severity: Medium]
Does packing link_preconfigured:1 into the same bitfield byte as
cfg0_io_shared:1 introduce a data race when a host driver clears
link_preconfigured after dw_pcie_host_init()?

pci_host_probe() exposes child devices before dw_pcie_host_init() returns,
so dw_pcie_rd_other_conf() and dw_pcie_wr_other_conf() can read
pp->cfg0_io_shared from the same byte while the driver clears
pp->link_preconfigured.

With a shared CFG0/IO outbound iATU, a concurrent Root Port reset can also
lose the clear via a non-atomic read-modify-write on that byte:

CPU0 (probe)                        CPU1 (Root Port reset)
dw_pcie_host_init()
  pci_host_probe()
                                    cortina_pcie_reset_root_port()
                                      dw_pcie_setup_rc()
                                        dw_pcie_iatu_setup()
                                          load byte (link_preconfigured=3D1)
cortina_pcie_probe()
  pp->link_preconfigured =3D false
                                          pp->cfg0_io_shared =3D true
                                          store byte <-- restores flag to 1

Once restored, every later reset skips dw_pcie_setup(), presets, and
SPEED_CHANGE.  Making link_preconfigured a standalone bool avoids sharing
a storage unit with cfg0_io_shared without growing struct dw_pcie_rp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-cs7542-=
pcie-v5-0-896fa694d6f6@gmail.com?part=3D2

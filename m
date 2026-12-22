Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916320;
	b=uC725BtWtDwG/AptRKxX6ZlnKVLrMTNK9IO6K4nxwtwjNGbZZbHafeYMpL4M4F4F0Hf9
	 GWx8QrZn5kXXf5wr4hp+OHRQPb2fvDQVlP03RYdVQU/NJcKtslDOulMgUaO8bu2Qf8FYd
	 nfBwRMpR1QHLUVcFbDZBnfT7ZEzqGT/Mn8/ERsDn89hTTNxaRGtd9UbsbTtchvOOSjY10
	 Jjym9GQG7bThlVcnqWMuZNLB7mRXHQ8865ZxtqktKdQBwdZfFzp1Ja959M4q0gXTcJ430
	 zoq/DOINZPVsmlq9nsNN4M9/7q6mfzmDWUgGwSK77v561LuRCX6wrSE2j522qzR0C3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Srw6ZKFGhyihuJl729cfalUBN2t1Ry1pccQEagUM31g=;
	b=3dYCwcXKONq9EKwCeQmqfaWsR4HkZJfeSZzgZXYYe5XnfWTBy+TiPpN0fGp5TF548e/g
	 lhPgHQEdus+Uk4U9vcK8RVhZjMIjkl1911Wd7r2bTKwfsUDWb1w6JEb1NTX7ZoPh4St//
	 m18oXFglevfJjDXF80pi+oN/kF9Vp9cGbMpyeSR8AAMlQyA21bL+NvizlvnMB0A2EkDP6
	 EgCHwhSBZJ9xSwra1KkWpFjHS/bNjBKUmGsuvXrEJ+D3mgQ/dbxNM/6KN831fxbh2FosH
	 toQVrFBE4SVVA+ZvTGENYQauBMJB4vuqJultXfaAowPsfXt3hvkPfXVqT19+JFc5RFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VotSNh7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3352C606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 05:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VotSNh7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384031F000D9;
	Tue, 22 Dec 2026 05:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916319;
	bh=Srw6ZKFGhyihuJl729cfalUBN2t1Ry1pccQEagUM31g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VotSNh7UDaFMA4hkrnUDEFHa9uOcGpvOEfsG55na9ZdmvTDk7RQ/5ndIwvNuj9rpM
	 q6WRIwdAZUrhxHlEE50mNaIMzJEittajzkjsxnewtM2QYrNfoBHIeIKEAZavtjuI0e
	 Mf0iR/teFcmKklm1413tPo4cvNr7uTqt8+8wIb9zUrMikSLk08o1o+HS+J+FKjUCVZ
	 TFB1FJJkW9VRBhuO1aN+kZkpOhyei94vYycwZbFh0uyg+5fPimQaGOho1QVDTz+jtu
	 CWTaZKBzN8GOb1wrMN2CKk3GGFau61+wVQ9+OGjnGWqlA6HtLVxFzIwFuW5anZzzC3
	 djo9IrixwqlHQ==
Message-ID: <sashiko-outbox-283789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] PCI: dwc: Let drivers set the advertised L0s
 exit latency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-b4-pci-meson-n-fts-v3-1-5f84858b41d5@iav.lv>
References: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
 <20261222-b4-pci-meson-n-fts-v3-1-5f84858b41d5@iav.lv>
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
Date: Tue, 22 Dec 2026 05:11:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: dwc: ep: missing PCI_EXP_LNKCAP_L0SEL mirror to secondary
  EP functions
--

commit a959787eb23538524deb9351bcac1d6ec9622c15
Author: Igor Velkov <iav@iav.lv>

PCI: dwc: Let drivers set the advertised L0s exit latency

This commit adds an l0s_exit_latency field to struct dw_pcie and programs
PCI_EXP_LNKCAP_L0SEL in dw_pcie_setup() when it is non-zero.

> diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/c=
ontroller/dwc/pcie-designware.c
> index f7d22a7a1f4f3..f6df5ba454aea 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c

[ ... ]

> @@ -1291,6 +1292,14 @@ void dw_pcie_setup(struct dw_pcie *pci)
>  		dw_pcie_writel_dbi(pci, LINK_WIDTH_SPEED_CTRL, val);
>  	}
> =20
> +	/* Configure the advertised L0s Exit Latency */
> +	if (pci->l0s_exit_latency) {
> +		offset =3D dw_pcie_get_pcie_cap(pci);
> +		val =3D dw_pcie_readl_dbi(pci, offset + PCI_EXP_LNKCAP);
> +		FIELD_MODIFY(PCI_EXP_LNKCAP_L0SEL, &val, pci->l0s_exit_latency);
> +		dw_pcie_writel_dbi(pci, offset + PCI_EXP_LNKCAP, val);
> +	}

[Severity: Low]
Should PCI_EXP_LNKCAP_L0SEL also be mirrored to secondary functions in
dw_pcie_ep_init_non_sticky_registers()?

dw_pcie_setup() writes PCI_EXP_LNKCAP only for Function 0, while
dw_pcie_ep_init_non_sticky_registers() mirrors only PCI_EXP_LNKCAP_MLW
and PCI_EXP_LNKCAP_SLS to secondary functions.  Any multi-function
endpoint setting l0s_exit_latency would violate PCIe r7.0 section 7.5.3.6.

Since PCI_EXP_LNKCAP_L0SEL is not contiguous with PCI_EXP_LNKCAP_MLW |
PCI_EXP_LNKCAP_SLS, mirroring it there needs a separate
FIELD_GET()/FIELD_MODIFY() or explicit mask.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-pci-mes=
on-n-fts-v3-0-5f84858b41d5@iav.lv?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662185;
	b=flRV3ATx1b8ltQFmCIR6ibXQVqsQgz1cK/V7mykst52xDl02UUhjC9E02wLCL8ALLlQb
	 mqtTTyuGR+hbunykLX3LAcAI4ZLcrdOegAT50qtaGZMqrNjBcYTwF4kDTcb+5qQvjKk3/
	 N92toiX1rV8jAG+EFUFb4dWBsgT/RFy6wsN2RjTDIKWcfEMPYjOWi0cIqo2R4hCqAHSAd
	 Dbcdp46aR47mcI04j8ZIctsrBYzCyEHlJtWLmPMQGB5yTKyqIPDKCEkfM73znpVhiFnYT
	 7qHo77nO7Rkn4+Yx3j0337UQj5zsnMZb1Iubx1UWlaEHuzoGjGYkk3TxOBNKG/vl+uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fFMeF5DAo0xrNz1Yj9cWgc6nv2Iia5dNy7UoWo8kHLM=;
	b=5ZO955e9e2B4EKTpU/tQ4uiJCuP5NFiIDxfRDhRZ6+/40w5wqEs1JSnj9hx5EbmbbPMY
	 SbWl4ENotWpkVOPfKLPr689RLPmUrMYzhXcnGuOOJpfLLlXs7PIvYEigBp5Xk9XB6OvMF
	 2bv7ou4n+cgq4dn53UqIr+9h+RjMepRn23EGdecsuIliaN7vpWN2Ft2kiWHT2fG6O1IP7
	 I4wL/doXZDViA54sdys+K2TkOWNrycGgfGNAO/UsIux8b8igv+KD2PtuNo8PRsy8laVVv
	 eUfDhOcUT8Ja7TRmRv2TF2uulcq/w93y/3eZfhy9nGuXo0CbmAk6YOceU+qJDM7P1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKtWI+cW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AAE606A32D
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 06:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKtWI+cW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0CD1F000D9;
	Sat, 19 Dec 2026 06:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662185;
	bh=fFMeF5DAo0xrNz1Yj9cWgc6nv2Iia5dNy7UoWo8kHLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iKtWI+cWsnTehmdIpUT1lLszzn6KvosnlgmSp/fQ4izNwZLHqo6BQhgTlLMgJ//Qs
	 IOaYm1NcDiIWK7pwIq8LD7HLfo8carcX0QGyRLJaddLUEDMJW0rvHTvDLZpjembU+b
	 LBowDpGARIp0gDTETftd8VofhlkBw9sZQxrd/MVTKzNgwa56eudg4LhQRetc+uxxvj
	 1gcNuQbCKGvyKEjhtWXvDGrm2yAyxddVpRACmgtEbNm5M9jqAvuhkIzfrzNsjrqKjM
	 DoBCmURDSFj2nWxG3DjfC+IC6r6o1mwtGClxWdZNdNB54tJnBLvadlfrWf7xlSIERw
	 kg7wdlqSX6KTw==
Message-ID: <sashiko-outbox-279118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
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
Date: Sat, 19 Dec 2026 06:36:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: meson: L0s exit latency under-reported for Gen1 with 255
  N_FTS
--

commit 2cdee87a9b7dfb51e017103fb8eb785e74bfe808
Author: Igor Velkov <iav@iav.lv>

PCI: meson: Raise N_FTS and advertise the matching L0s exit latency

This patch sets Gen1 and Gen2 N_FTS to 255 in meson_pcie_probe() and
updates PCI_EXP_LNKCAP_L0SEL in meson_set_l0s_exit_latency() to advertise
an L0s exit latency of 2 us to 4 us.

> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/control=
ler/dwc/pci-meson.c
> index fcfdd032d9256..37d3a6780b937 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -287,6 +287,22 @@ static void meson_set_max_rd_req_size(struct meson_p=
cie *mp, int size)
>  	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
>  }
> =20
> +static void meson_set_l0s_exit_latency(struct meson_pcie *mp)
> +{
> +	struct dw_pcie *pci =3D &mp->pci;
> +	u8 offset =3D dw_pcie_get_pcie_cap(pci);
> +	u32 val;
> +
> +	dw_pcie_dbi_ro_wr_en(pci);
> +
> +	/* 2us to 4us: 255 FTS take 2us at 5 GT/s */
> +	val =3D dw_pcie_readl_dbi(pci, offset + PCI_EXP_LNKCAP);
> +	FIELD_MODIFY(PCI_EXP_LNKCAP_L0SEL, &val, 0x6);
> +	dw_pcie_writel_dbi(pci, offset + PCI_EXP_LNKCAP, val);
> +
> +	dw_pcie_dbi_ro_wr_dis(pci);
> +}

[Severity: Medium]
Does advertising 0x6 (2 us to less than 4 us) for PCI_EXP_LNKCAP_L0SEL
under-report the L0s exit latency at Gen1 (2.5 GT/s)?

meson_pcie_probe() also sets pci->n_fts[0] =3D 255 for Gen1.  With 8b/10b
encoding (40 UI per FTS ordered set), 255 FTS take 4.08 us at 2.5 GT/s
before electrical idle exit and symbol lock, which exceeds 4 us and
requires encoding 0x7 (more than 4 us).

On a Gen1 link with an endpoint whose acceptable L0s exit latency is 4 us
(PCI_EXP_DEVCAP_L0S =3D=3D 0x6), pcie_aspm_check_latency() sees both as 409=
6 ns
and leaves upstream L0s enabled despite the exit latency exceeding the
endpoint budget, risking replay timeouts or link instability.

Advertising 0x7 in PCI_EXP_LNKCAP_L0SEL or lowering pci->n_fts[0] so total
Gen1 L0s exit latency stays under 4 us would keep the advertised latency
accurate for both speeds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-b4-pci-mes=
on-n-fts-v1-1-65985ef811c3@iav.lv?part=3D1

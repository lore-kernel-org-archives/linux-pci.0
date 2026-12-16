Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429339;
	b=4+ZZMCzpDNQA+MzqRXbLJ/9AMOl4K6fHVAgZVajCO1oL0RbsIEYnjBBxUrrPHKSdZBq1
	 kZjsO8sleerV1eVakxo5rXCO9tSXP9zGwyUY1Ee0mHZ3bRJwKDY20TY33rIgsvPJol7kS
	 zOHc9UxSil0Na2NOECAPSH9QaMIMoC1QfnYlbtyDadL2mAkASeZ+tRA5T9POpWTd5KKu6
	 XbmLh8UEijNqcOY/QMt/N3HjqtAuZTcQjjUxorssHcrt38wOMCyTFlFAQBBJ5SWfFYPK3
	 0BC7sXyXiMw8SyAifqr6TR+QjzMZYKymDOuiGqN9npnr3shJhbNia5Ep+jjiiH9eU5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u1OMTHnfZG8ROrL28MxkNq/vzq3E2MOumd+4mIisu7Q=;
	b=yDU2/ct94KEKFL62Ro5diFqJxpY6eryUkIRwvsPpkEeDlDzvjizhnSVLgpDnNXlKft63
	 +SyodSqraUIHlh7H+sj872fQ0gLPw7u9eALMypV0yUw6BWijyumTzzCbZcsRszx1WVtBK
	 ujxakpF2PVu/Zmd7nxbAp4nJGkRpS0RiYtwxrGHqwGwUzdtiXDyvGeOn2v7teluMEi1su
	 FPSsnQ8MLmwtOSnEjGBoBAh9bQ4mM0xWmgPECKMQ4MpMlq8DY+4bS15MGszAa3d/XTx3t
	 gZnNfovo+o22ujOyu2kHZswabNQMOQWgt3Y5irb3hioDcUQgA2IOvAU6CRQ07UZy1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eT2r3EiA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E661606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 13:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eT2r3EiA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92141F01562;
	Wed, 16 Dec 2026 13:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429339;
	bh=u1OMTHnfZG8ROrL28MxkNq/vzq3E2MOumd+4mIisu7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eT2r3EiA/Z/1M8d8y5ZVNvbE0fzGTzNjOuKUmxwxqKyPOwNgh1cmdPAkFRzEZ7LeC
	 5pfbrhH6Sf9d6epjtKjuAMofn27VE6GCzQjjoh85fyjbTwBiRTc8Lwmb86fQrIMxyx
	 Bpqgq4fW27m7TWFFjdWrD3zuCLD6Iw7uaOTxmRrcWX2pgsHcUPpR81ohLBt4Mze4Mv
	 BiWauseQ8G1bxp1+LT8eRr2bWwpdDSkuDaN19eRW9LsZYtjOsF/5iHKW63WQT39QNm
	 Anau7rX27j0XmA+OzZk0IEsYJ/RL8Z+Uq4S3Dpfn8y3atEBgKNERg1ZN7Af7RrKNoQ
	 Gn6RIFmWesmAg==
Message-ID: <sashiko-outbox-273117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: spear13xx: exit PHY when host probe fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtcGNpQHZnZXIua2VybmVsLm9yZw==?= <linux-pci@vger.kernel.org>
In-Reply-To: <VO-xiWlh9yRLEVe3Mi-X4bP3aC-oMuz8tYuwJg_zeJ2jo5GazUKVm9CHv23fQ3KhvcUG2EO0REx1dvxhc60F4Arez9KA5uRxRw9G4rxftkQ=@proton.me>
References: <VO-xiWlh9yRLEVe3Mi-X4bP3aC-oMuz8tYuwJg_zeJ2jo5GazUKVm9CHv23fQ3KhvcUG2EO0REx1dvxhc60F4Arez9KA5uRxRw9G4rxftkQ=@proton.me>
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
Date: Wed, 16 Dec 2026 13:55:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: spear13xx: phy_exit() on probe error clears shared
  SPEAr1310 MiPHY PLL
--

commit 04cdfd6af1c4b2364facac8be29618a3982fe49e
Author: Minwoo Choi <binast.c@proton.me>

PCI: spear13xx: exit PHY when host probe fails

This commit checks the return value of phy_init() in spear13xx_pcie_probe()
and calls phy_exit() on subsequent probe failure paths.

> diff --git a/drivers/pci/controller/dwc/pcie-spear13xx.c b/drivers/pci/co=
ntroller/dwc/pcie-spear13xx.c
> index 8e357dbd1faab..160521a3e8763 100644
> --- a/drivers/pci/controller/dwc/pcie-spear13xx.c
> +++ b/drivers/pci/controller/dwc/pcie-spear13xx.c

[ ... ]

> @@ -242,7 +245,8 @@ static int spear13xx_pcie_probe(struct platform_devic=
e *pdev)
> =20
>  fail_clk:
>  	clk_disable_unprepare(spear13xx_pcie->clk);
> -
> +fail_phy:
> +	phy_exit(spear13xx_pcie->phy);
>  	return ret;
>  }

[Severity: Medium]
Can calling phy_exit() here clear the shared MiPHY PLL configuration for
active sibling PCIe ports on SPEAr1310?

SPEAr1310 instantiates three separate st,spear1310-miphy devices sharing the
same misc syscon, each with its own struct phy and init_count.  Previously,
pcie-spear13xx never called phy_exit(), so spear1310_miphy_pcie_exit() was
never reached:

drivers/phy/st/phy-spear1310-miphy.c:spear1310_miphy_pcie_exit() {
	regmap_update_bits(priv->misc, SPEAR1310_PCIE_SATA_CFG,
			   SPEAR1310_PCIE_CFG_MASK(priv->id), 0);

	regmap_update_bits(priv->misc, SPEAR1310_PCIE_MIPHY_CFG_1,
			   SPEAR1310_PCIE_SATA_MIPHY_CFG_PCIE_MASK, 0);
}

If one PCIe port has already probed and a sibling port fails after phy_init=
()
(for instance if link setup times out), phy_exit() zeroes the shared
dual-MiPHY PLL bits in SPEAR1310_PCIE_MIPHY_CFG_1, breaking the active
sibling port.

Those shared PLL bits in phy-spear1310-miphy should be kept intact while
other sibling MiPHY instances are active before pcie-spear13xx calls
phy_exit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/VO-xiWlh9yRLEVe3Mi-=
X4bP3aC-oMuz8tYuwJg_zeJ2jo5GazUKVm9CHv23fQ3KhvcUG2EO0REx1dvxhc60F4Arez9KA5u=
RxRw9G4rxftkQ=3D@proton.me?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821069;
	b=Yw+pEw1urRJ/tbyi6urmpAxrbb9sevppFx+qKBiDDSi8M03lwvzwLmZsUC26eMFsXhet
	 N1HdsGh446U56P6kr9GXmBYcu8YX81yYEdIcMbMJAUEcqXsz65mc9HuWpUn3+mFCYLv5k
	 7HMLzwlZa7mfjDZd03chDAnf+I7mqXDBnPS5Ax6bTewcjJy+/aWnBS+cs/kOk6M285BbP
	 ckcgRY+zKVQD3APazBPnVS6SK+H8GNnyPjr2FTn9q6Nr+GFrpKdmjSGs8R7mczBVv78iu
	 yB9a0l5JjCB139ZmxnR0sWGj4YDgNwqKYf0EShri5Gi4geAOa9if5vZYKWM67MpxRAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rcYe2avXecVIv5ZCCfHC6+058FkrhHUpa/M8iqcyJWE=;
	b=jq4nuYNYi8ibLnqFudVFgKUg3pHBADAYtsYcCq6zjQWYWaox0KBUWTak+hCDktMQXnaD
	 wOvB7jhDcWsl4hvcOGMa+c/AFexxzKOOMT8MU5G9o3p8kRVRIk0ll4SIz8Xu2lq79UR/p
	 WA54v0DRsp2flD0okp9UB1bYDf4fVkhOZXE5OHhRDWdZSokTLXJmI0El7mGbIPWvgEpP8
	 YMhHX1aXhnpWjhsGDBGGkMUHv7rtQ8grXjFimklQY0IqqEC8uauE6/Rrkxr6qKq2eiph4
	 cVb37XD3ixVbFoNTLz9cZ95HNYYus3b5EpFgYypI5wSto/r6WJsO8E2o5WudYLsqesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ED15aPoy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5809E606A32F
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 12:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ED15aPoy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97641F00A12;
	Wed,  9 Dec 2026 12:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821068;
	bh=rcYe2avXecVIv5ZCCfHC6+058FkrhHUpa/M8iqcyJWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ED15aPoy2R6wqys2ihucwfzSb8f2ToZaa3K+BdtZg2wMa+u57M4yw37j6URQryGnG
	 UxzYp+3jyI3ERLbP3q5nEUDzaEyKXNzlFDATRGM1j86A0ZQa1/EloALlOdfGqja/KC
	 Xl4x/fGtpN6JiHODWVm7LWm3N02CcU0LgJHf0925HGJqkoMlQ6hxc9odCdM1GA/rg5
	 yQBySuvl6jAb7t1gzP5+VuJHRJgUQIIREdvlSgKpQmjDvwh+xJR7GR6H8cqaGP5lie
	 +HH4v6J0AOhEbpb8DXrwAN9hCsQMCMQTlQsd57wUeUiCrAFAvKM1ZG4egiIxxr23lV
	 ocXixUmN41qGA==
Message-ID: <sashiko-outbox-258762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] PCI: sky1: Split root port and downstream config
 access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Zhang" <18255117159@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261209124140.1766075-3-18255117159@163.com>
References: <20261209124140.1766075-1-18255117159@163.com>
 <20261209124140.1766075-3-18255117159@163.com>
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
Date: Wed, 09 Dec 2026 12:57:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: sky1: sky1_pcie_own_conf_map_bus() misses dword and
  odd-byte accesses
- [Low] PCI: sky1: missing Fixes tag for commit a0d9f2c08f45
--

commit 4b160eaae59d5299ecadb24c4d70b1c10486da01
Author: Hans Zhang <18255117159@163.com>

> PCI: sky1: Split root port and downstream config access
>
> The sky1 root port's Bridge Control and PCIe Link Control registers are
> controller-internal and are not exposed through the ECAM window.  Use a
> dedicated set of pci_ops for the root bus that redirects those registers
> to the controller's register space, and keep the generic ECAM ops for
> downstream buses via child_ops.
>
> Signed-off-by: Hans Zhang <18255117159@163.com>

[Severity: Low]
This fixes broken root port Bridge Control and Link Control register
accesses on Sky1.  Should it include:

  Fixes: a0d9f2c08f45 ("PCI: sky1: Add PCIe host support for CIX Sky1")

> diff --git a/drivers/pci/controller/cadence/pci-sky1.c b/drivers/pci/cont=
roller/cadence/pci-sky1.c
> index 82f4ae5c04a88..42e545827699a 100644
> --- a/drivers/pci/controller/cadence/pci-sky1.c
> +++ b/drivers/pci/controller/cadence/pci-sky1.c
> @@ -130,6 +130,36 @@ static const struct cdns_pcie_ops sky1_pcie_ops =3D {
>  	.link_up =3D sky1_pcie_link_up,
>  };
> =20
> +static void __iomem *sky1_pcie_own_conf_map_bus(struct pci_bus *bus,
> +						unsigned int devfn, int where)
> +{
> +	struct pci_host_bridge *bridge =3D pci_find_host_bridge(bus);
> +	struct cdns_pcie_rc *rc =3D pci_host_bridge_priv(bridge);
> +	struct sky1_pcie *pcie =3D dev_get_drvdata(rc->pcie.dev);
> +	void __iomem *addr;
> +
> +	if (PCI_SLOT(devfn) > 0)
> +		return NULL;
> +
> +	/*
> +	 * The root port's Bridge Control and PCIe Link Control registers are
> +	 * controller-internal and are not exposed through the ECAM window.
> +	 */
> +	if (where =3D=3D PCI_BRIDGE_CONTROL ||
> +	    where =3D=3D CDNS_PCIE_HPA_RP_CAP_OFFSET + PCI_EXP_LNKCTL)
> +		addr =3D pcie->reg_base + where;
> +	else
> +		addr =3D pci_generic_ecam_ops.pci_ops.map_bus(bus, devfn, where);
> +
> +	return addr;
> +}
> +
> +static struct pci_ops sky1_pcie_own_ops =3D {
> +	.map_bus =3D sky1_pcie_own_conf_map_bus,
> +	.read =3D pci_generic_config_read,
> +	.write =3D pci_generic_config_write,
> +};

[Severity: Medium]
Does this exact offset check miss 32-bit and single-byte accesses to
PCI_BRIDGE_CONTROL and PCI_EXP_LNKCTL?

pci_save_state() and pci_restore_config_space() access PCI_BRIDGE_CONTROL
(0x3e) via a 32-bit dword at 0x3c.  Because map_bus() only checks exact
starting offsets, those accesses fall through to ECAM and fail to save or
restore Bridge Control across suspend/resume or reset.

Single-byte accesses to the upper bytes at 0x3f and 0xd1 (such as via
sysfs config reads and writes) similarly bypass pcie->reg_base, while a
32-bit access at 0xd0 reaches PCI_EXP_LNKSTA in pcie->reg_base even
though 16-bit accesses at 0xd2 go to ECAM.

Mapping the full root port config space to pcie->reg_base (as
cdns_pci_hpa_map_bus() does) or using custom read/write ops that inspect
both where and size would handle all access widths consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209124140.1766=
075-1-18255117159@163.com?part=3D2

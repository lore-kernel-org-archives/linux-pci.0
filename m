Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821254;
	b=MtNV/MwUU96ufzfBDVUpRE3ndyo86n1rKpGe0OtW984QkIy1sciErmD9YHLsdg5EZvHq
	 0gBFpBycKkQPKDC/1HCtmF4XqGxiXy+fxtatWN+FdqEzBEeopsOO/41fuY6lMOQcIXGuF
	 jscwUmhkFtFvkzUG6v+ayxCfrgo6nQE5V1FegbFz5VVzHniNjrVPvSvO9FZvms130ie66
	 ubmVJ/c76PPchERSZ5fth/V0IhehmXC3T2XQjAbm7nUwQzTNY2Xwc5ZP+I7fNeSZhoDNi
	 qmqPudSFm1ESrHcyZ0UEJPtqMClq1ZUNbuzRv2a8vdNIu3pH3lVNrjx+d0YP8+1+Tnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CEpgPcqTugpEXlkr0kCYgFe8E2L2ON9gMhxcp8nF3uw=;
	b=PcIVUxhpSmOT0ameBWzMtlghkJ6aKgB6IBHM0BTLVnwGuuu8I09Ky3vB4xMQ2aTsUF9Q
	 HrCApA2Cig6wKwMyIW3P8T2swSEd7lehy/EdlFCQZ3398yZ4LSMgtwQwjsl37hHcRtyNz
	 0jS27GDpVtSVOTaAu8Z3oQUM4BdHT6y/R8IAVwcBEGil9XxBXZmCdTtyJhS99cDtmzX3y
	 hBIGMQ3hLIqjVK2UY/X0WxGGsRrvwPpbT6bkoyMcW8tYzhf0A+KW1MAvSBFHo3+EP72Lh
	 aTWh4Rq5eta0vc2egztXLITFlYY6+ToiaVLP7uJkkIJh/TcGHXtdd1DUq26LC58TdXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlZQYTpa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2B8606A32D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 13:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlZQYTpa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147BA1F00A10;
	Wed,  9 Dec 2026 13:00:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821254;
	bh=CEpgPcqTugpEXlkr0kCYgFe8E2L2ON9gMhxcp8nF3uw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WlZQYTpa+C2xAYU5Q00vlEcEb8mBHzY9MmSDhYlLkxOdCgN++5OipzINkFi8giMCN
	 4eOelitBlt1KQH+7pH9ugRrJsHZWjqIZ72cjiboXETse33xHm7YhPXTQKZb4ZQBnD7
	 5NfY7Jm1AOvndqJpzdvQ8aswRx0+rjbU+CZaP4N/D3KV3Pb5InXDTobTMfyUaHE5l9
	 OEs4cStZXKlpNq8bK6Gyj6W0rkGRSxfpnfI39Tv/QXdpcZ0g83LSt29lrrHo2pv54F
	 yW72FhH8kuGElDls4FA3iX4eBaXf0cbi+GhPDFuW2RMoHmGBQwsRx0o81CHVOxYcrt
	 OXGOjvAg102ig==
Message-ID: <sashiko-outbox-258765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] PCI: cadence: Add ECAM support for HPA controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Zhang" <18255117159@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261209124140.1766075-2-18255117159@163.com>
References: <20261209124140.1766075-1-18255117159@163.com>
 <20261209124140.1766075-2-18255117159@163.com>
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
Date: Wed, 09 Dec 2026 13:00:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] PCI: cadence: cdns_pcie_hpa_create_region_for_ecam()
  miscomputes ATU nbits
- [Medium] PCI: cadence: cdns_pcie_hpa_create_region_for_ecam()
  mismatches tag config
- [Low] PCI: cadence: wrong ECAM comment in
  cdns_pcie_hpa_create_region_for_ecam()
--

commit 3dc96e087339f88f4c56b38300781bff83777f6a
Author: Hans Zhang <18255117159@163.com>

PCI: cadence: Add ECAM support for HPA controllers

This commit adds cdns_pcie_hpa_create_region_for_ecam() to configure
SBSA/ECAM mode and outbound ATU region 0 on Cadence HPA host
controllers, and invokes it from
cdns_pcie_hpa_host_init_address_translation() when rc->ecam_supported is
set.

> diff --git a/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c b/dri=
vers/pci/controller/cadence/pcie-cadence-host-hpa.c
> index 54d7221f775e7..741af2558ba4f 100644
> --- a/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c
> +++ b/drivers/pci/controller/cadence/pcie-cadence-host-hpa.c
> @@ -187,6 +187,95 @@ static int cdns_pcie_hpa_host_init_root_port(struct =
cdns_pcie_rc *rc)
>  	return 0;
>  }
> =20
> +static void cdns_pcie_hpa_create_region_for_ecam(struct cdns_pcie_rc *rc)
> +{

[ ... ]

> +	size =3D resource_size(cfg_res);
> +	nbits =3D fls64(size - 1);
> +	if (nbits < 8)
> +		nbits =3D 8;
> +
> +	rp_bdf =3D (busnr & 0xff) << 8;
> +	rc_bus_nr =3D ((subbus & 0xff) << 16) | ((secbus & 0xff) << 8) |
> +		    (busnr & 0xff);
> +
> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
> +			     CDNS_PCIE_HPA_TAG_MANAGEMENT, 0x200000);

[Severity: Medium]
Why does the ECAM path write 0x200000 to CDNS_PCIE_HPA_TAG_MANAGEMENT
when cdns_pcie_hpa_create_region_for_cfg() writes 0x01000000?

Previously cdns_pcie_hpa_host_init_address_translation() left this
register untouched when rc->ecam_supported was set.  Neither
pcie-cadence-hpa-regs.h nor the commit message documents this register,
and if bits [24:16] set the outbound tag depth (32 vs 256), programming
0x200000 in shared HPA code could cut concurrent outbound non-posted
transactions by 8x on controllers capable of 256 tags.

[ ... ]

> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
> +			     CDNS_PCIE_HPA_AT_OB_REGION_CPU_ADDR0(0),
> +			     (lower_32_bits(cfg_res->start) & GENMASK(31, 20)) |
> +			     (nbits - 1));

[Severity: High]
Can computing nbits from resource_size(cfg_res) alone leave upper buses
outside outbound region 0 when the ECAM window crosses a 2^nbits
boundary?

The outbound ATU matches AXI addresses by comparing bits [63:nbits], so
the matched window is always naturally aligned to 2^nbits.  On CIX Sky1,
pcie_x1_1_rc has cfg [0x23000000, 0x25ffffff] (buses 0x30..0x5f), where
nbits =3D 26 only matches [0x20000000, 0x23ffffff].

Config accesses to buses 0x40..0x5f then miss region 0 and break
downstream enumeration.  Computing nbits =3D fls64(cfg_res->start ^
cfg_res->end), as in rockchip_pcie_ep_ob_atu_num_bits(), covers the full
ECAM window.

Also, (nbits - 1) open-codes
CDNS_PCIE_HPA_AT_OB_REGION_CPU_ADDR0_NBITS(nbits), and clamping nbits to
8 is inconsistent with masking cfg_res->start by GENMASK(31, 20), which
would drop bits [19:nbits] for nbits < 20.

> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
> +			     CDNS_PCIE_HPA_AT_OB_REGION_CPU_ADDR1(0),
> +			     upper_32_bits(cfg_res->start));
> +
> +	/* Type 1 configuration request to the downstream bus range */
> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
> +			     CDNS_PCIE_HPA_AT_OB_REGION_DESC0(0),
> +			     CDNS_PCIE_HPA_AT_OB_REGION_DESC0_TYPE_CONF_TYPE1);
> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
> +			     CDNS_PCIE_HPA_AT_OB_REGION_DESC1(0),
> +			     CDNS_PCIE_HPA_AT_OB_REGION_DESC1_BUS(busnr));
> +
> +	/*
> +	 * The PCIe-side address of the region is 0 because the target bus,
> +	 * device and function of a configuration access are carried in the
> +	 * descriptor.  The region size must still cover the full 256 MiB ECAM
> +	 * space (2^28), one MiB per possible bus, so that all 256 buses can
> +	 * be addressed.
> +	 */
> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
> +			     CDNS_PCIE_HPA_AT_OB_REGION_PCI_ADDR0(0),
> +			     CDNS_PCIE_HPA_AT_OB_REGION_PCI_ADDR0_NBITS(28));
> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
> +			     CDNS_PCIE_HPA_AT_OB_REGION_PCI_ADDR1(0), 0x0);
> +	cdns_pcie_hpa_writel(pcie, REG_BANK_AXI_SLAVE,
> +			     CDNS_PCIE_HPA_AT_OB_REGION_CTRL0(0),
> +			     CDNS_PCIE_HPA_AT_OB_REGION_CTRL0_SUPPLY_BUS |
> +			     CDNS_PCIE_HPA_AT_OB_REGION_CTRL0_SUPPLY_DEV_FN);

[Severity: Low]
Is this comment accurate about where the target bus, device, and function
come from?

DESC0(0) and DESC1(0) are programmed once here with the Type 1 config TLP
type and the root port primary bus number as the requester ID (together
with CTRL0_SUPPLY_BUS | CTRL0_SUPPLY_DEV_FN).  In ECAM mode the target
bus, device, function, and register offset come from the lower 28 AXI
address bits passed through by PCI_ADDR0_NBITS(28), not the descriptor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209124140.1766=
075-1-18255117159@163.com?part=3D1

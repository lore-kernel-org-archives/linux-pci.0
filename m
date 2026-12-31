Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684705;
	b=JHEAWRJJAf4min7hnsbSxhxI0S1rXYu1dH5bEquruSYGz2XUew1wnNUSI81xYBBPHwie
	 neBL7XuN1qlewujoH4akcsahkL4jv3SzydyDvVInDxfe+A94etonwlJrdFAz+PslU6OZA
	 gdbf/LQ5tMx8BtbIYrBRDh8yLbOebGTA0CYLaAhtNlfDbj5LC0Z+7ZmM1PhU8dqRsbor+
	 bcIc4g9NwwuP7bCba0Wl//JEMXGzPNmT5hkGS2gY1YoLWnSQ7tpBqU18CI/O3m0y7HgbL
	 17a2zIQRNNjs4hkInYWEfV8WAJOfFo/02H1r3wWCtUHdIn88XeX7JqKaZLvYX50ZHyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zSvpySBv1XCupoZHhGsaoGtlHT4lC2Loth3xMgxQw4o=;
	b=L+4pvhaK6xc1k/1CeZGeS2N0UIzd9CMt0krqIq2uPcFFD2hmzYcLzYGpNBsPuMVvIOyf
	 MXsrWY5/utwomPT9SsRMvwJPRFjvGuFr6wyVNhi9H4fuvgXaW+mxo/UX9gbLrAUxm57qi
	 p8HkBjIhELms8Y4To//nHcWSSMGLDsXeE55Dhp/v/Mkp0NlZOKInGPkhI9iZpY0c+v0L6
	 8nzCncS8WLgC3/7ooQ1umM2GC3kJQkz4JrXb63EY9rFTboxWzWjVWVENOAql1yc7vxxfk
	 8DaXgQP4BTqyhbyaOxX/J4o/EZ2suR9eG/HKUt69ByD+VjLkgBa4CkCWGvZ2APvGMAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNJ16dNN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EEB606A683
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 02:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNJ16dNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22F81F000DA;
	Thu, 31 Dec 2026 02:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798684705;
	bh=zSvpySBv1XCupoZHhGsaoGtlHT4lC2Loth3xMgxQw4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GNJ16dNNVbHK7Ap3BaRdnj4J3NGns+UhUIuQeJ6gRKAAPQhH7DYWzwqD1Lr3pk68J
	 HipUBt7WnagMiccVXwC9hBzL3lBdCPQKt0jx++o6PXkpjF43pz3+wyk/cvJidiAEeF
	 U8lJuY5n4q6Lo93PGBqaj5YSTZaEx7gYsXiLKoYZchkx4idzEqfLxMM6XNJAK31NjK
	 KJNwqwAO3A3qyyMYOYnvScT5n9sxPfHUKsVoXIBFX7y+ngYKpXkiBC7A6tscYeAOZa
	 YXO6Xwby2rzSvHGttYe3YTIF7NfcVtdZddq9TcA9VXtaNQ+kv4+GWU8SWE5mMkZm4Y
	 xTgWCfG3Xsaqw==
Message-ID: <sashiko-outbox-293501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] PCI: dwc: Support relocating Port Logic registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261231022825.3167024-1-shawn.lin@rock-chips.com>
References: <20261231022825.3167024-1-shawn.lin@rock-chips.com>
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
Date: Thu, 31 Dec 2026 02:38:24 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PCI: dwc: pl_offset in dw_pcie_{read,write}_dbi() misroutes ext
  config space
- [Medium] PCI: dwc: legacy iATU and eDMA viewport base addresses omit
  pl_offset
- [Medium] PCI: dwc: missing dbi resource bounds check for pl_offset
  allows OOB MMIO
- [Low] PCI: dwc: u32 pl_offset diverges from DWC dedicated base-pointer
  model
--

commit 28e459ba8a4bcdeb913131805c035cc27767033e
Author: Shawn Lin <shawn.lin@rock-chips.com>

PCI: dwc: Support relocating Port Logic registers

This commit adds an optional pl_offset field to struct dw_pcie so that
dw_pcie_read_dbi() and dw_pcie_write_dbi() redirect accesses in the
legacy Port Logic range [0x700, 0x1000) to pl_offset + (reg - 0x700).

> diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/c=
ontroller/dwc/pcie-designware.c
> index 406ee339ad28c..ff59a281af725 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -392,6 +392,10 @@ u32 dw_pcie_read_dbi(struct dw_pcie *pci, u32 reg, s=
ize_t size)
>  	int ret;
>  	u32 val;
> =20
> +	if (pci->pl_offset &&
> +	    reg >=3D DW_PCIE_PL_LEGACY_BASE && reg < DW_PCIE_PL_LEGACY_END)
> +		reg =3D pci->pl_offset + reg - DW_PCIE_PL_LEGACY_BASE;
> +
>  	if (pci->ops && pci->ops->read_dbi)
>  		return pci->ops->read_dbi(pci, pci->dbi_base, reg, size);
> =20

[Severity: High]
Does unconditionally redirecting [0x700, 0x1000) in dw_pcie_read_dbi()
and dw_pcie_write_dbi() misroute PCIe Extended Configuration Space and
VSEC accesses?

dw_pcie_read_cfg_dword() and other DWC core helpers access the
controller's 4 KB configuration space via dw_pcie_{read,write}_dbi().
When DISABLE_CFG_MAP_PL_REG=3D1 frees 0x700-0xFFF for Extended Capabilities
and VSECs, any access in [0x700, 0x1000) is redirected to pl_offset.

As a result, dw_pcie_find_ext_capability() reads relocated Port Logic
CSRs as capability headers, and writes like dw_pcie_program_presets()
silently overwrite Port Logic control registers.  Meanwhile,
dw_pcie_own_conf_map_bus() still returns pci->dbi_base + where directly.

Using dedicated Port Logic accessors (such as dw_pcie_{read,write}*_pl())
would avoid ambiguity between Extended Configuration Space and Port Logic
offsets.

> @@ -407,6 +411,10 @@ void dw_pcie_write_dbi(struct dw_pcie *pci, u32 reg,=
 size_t size, u32 val)
>  {
>  	int ret;
> =20
> +	if (pci->pl_offset &&
> +	    reg >=3D DW_PCIE_PL_LEGACY_BASE && reg < DW_PCIE_PL_LEGACY_END)
> +		reg =3D pci->pl_offset + reg - DW_PCIE_PL_LEGACY_BASE;
> +
>  	if (pci->ops && pci->ops->write_dbi) {
>  		pci->ops->write_dbi(pci, pci->dbi_base, reg, size, val);
>  		return;

[Severity: Medium]
Do legacy iATU and eDMA viewport accesses split across relocated and
untranslated DBI space when pl_offset is non-zero?

In dw_pcie_iatu_detect(), IATU_VIEWPORT (0x900) is accessed through
dw_pcie_{read,write}l_dbi() with pl_offset applied, while pci->atu_base
is set to raw pci->dbi_base + ATU_VIEWPORT_BASE (0x904).
dw_pcie_edma_find_mf() has the same mismatch for pci->edma.reg_base.

Subsequent dw_pcie_{read,write}l_atu() and eDMA accesses bypass
dw_pcie_{read,write}_dbi(), breaking legacy viewport detection and
writing the 0x11110000 probe pattern into Extended Configuration Space
at dbi_base + 0x904.

[Severity: Medium]
Can a non-zero pl_offset cause out-of-bounds MMIO reads and writes past
the mapped dbi_base window?

dw_pcie_get_resources() maps resource_size(res) bytes for the dbi
resource and discards its size without checking that it covers
pl_offset + (DW_PCIE_PL_LEGACY_END - DW_PCIE_PL_LEGACY_BASE).

With an undersized or split dbi region (such as existing 1 MiB or 4 MiB
Rockchip dbi mappings when pl_offset is 0x400000), probe succeeds and the
first Port Logic access in dw_pcie_version_detect() accesses past the
dbi_base ioremap VMA.

> diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/c=
ontroller/dwc/pcie-designware.h
> index f5ed1c16256e9..0bc819cd85ecf 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.h
> +++ b/drivers/pci/controller/dwc/pcie-designware.h

[ ... ]

> @@ -552,6 +555,7 @@ struct dw_pcie {
>  	void __iomem		*dbi_base;
>  	resource_size_t		dbi_phys_addr;
>  	void __iomem		*dbi_base2;
> +	u32			pl_offset;
>  	void __iomem		*atu_base;
>  	void __iomem		*elbi_base;
>  	resource_size_t		atu_phys_addr;

[Severity: Low]
Should this be a dedicated void __iomem *pl_base pointer instead of a
u32 pl_offset?

Other DWC sub-blocks outside the first 4 KB (dbi_base2, atu_base,
edma.reg_base, elbi_base) use dedicated __iomem pointers mapped from
optional named DT resources with a dbi_base offset fallback in
dw_pcie_get_resources().

Using u32 pl_offset forces platforms with relocated Port Logic to map a
single oversized contiguous dbi region (over 4 MiB for a 0x400000
offset) instead of mapping a separate pl register resource.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231022825.3167=
024-1-shawn.lin@rock-chips.com?part=3D1

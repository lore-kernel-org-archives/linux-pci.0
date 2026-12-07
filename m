Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639236;
	b=jB0dPzZDaj6vX+vEvVCP8ywwfwDkXLEmq3jvP+RdcUDPsLD92jF1SRcyK2ZhkiN8cW5m
	 sFALzROT/I3QwtVOwHdE+Ze9X/ug+813H6g1DNDE0/cIxz5xgPWLuGR8RXfqKnTSYHHE8
	 Xjp2n3INeb1kTtnjXg6awxZ08Wg/gOvL+5me1sf1sUPoPCDwZNgz85KwOJP6LhQGs2Ldl
	 xdGsQOZB53jZBBOXfJ1puMYFFNp4ziIpaVIpaYpz4W3Oqr7ng62qOZKefeGH3MCeAUHhq
	 nuyue6hf5BT9oB15RsDGFf969Qrzixd6n16yAe4RP4LT7w6KyGym05G546Clg3t+iww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3uDJ6/oTOibTfNDKM5pu2qrUsaTLUFUpJHuXkDXXrZs=;
	b=35i+3LJWIDQJmhT4F9/5r14Do31QZGEgKCCQ3qRqkL1MMQaMDQcbm5P4gSRs49jyvZsC
	 ggTrwyU0iTmUeUgRItAtL+Xst429bRR2yuTmkxDNKgzkurqaGhnNMv1YQrNFek4ypMvam
	 EohQmJ7HfWLxepCGV7iqW6XGhZOT2LKZq/ZMFestakflX/ZUps3KILLngqhhPkxsxXbvf
	 +mrEPD1VwoMcQhlFv5DXnb/8JE7uWQt+9hW6WNwj6Qjo0E+mciDvcPOuI3XFXrTiR3haI
	 TNX2Ul6919YSJEPAZlUDPhwkNwM29iJhi28dRx3PrDUQ+rlsArM1l8f7V4v+MZJ/U6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJHWke1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72A3606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 10:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJHWke1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732A31F00936;
	Mon,  7 Dec 2026 10:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639236;
	bh=3uDJ6/oTOibTfNDKM5pu2qrUsaTLUFUpJHuXkDXXrZs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BJHWke1VStxwb4B2QNgwAW7Nb0DitaKDthXzKqgZLYl0Gw/ji2YjMYsZaTTk/UASV
	 6XOIsinhHtMHCjJBZDKAZSZM/yXimowAE9vMBSHgAy+gNjfkuwagcLvBIEjnVdHaUw
	 X/h8dRqBOiADhTGt4e4D48vtlTryva7Srrgl/5WYgdbjVvhGm84V7x38NGXpsVBEth
	 8LSIFaU4gJMSM0+ln9xdULWaz52CyamGuZgJ8wZiGBxFRsXbO3kWJ7kydEaO61GxFu
	 hlhQphfdpwVPPUX/djLVBkfjjCjDz0Wvagmg7Gt9ZjNme86GOSnKQSnL7IouLjoPPn
	 WdIk9rpxwTJEA==
Message-ID: <sashiko-outbox-253800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] x86/PCI: Sync ECAM resource after bus number fixup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207100335.1563974-3-hsyysy@163.com>
References: <20261207100335.1563974-1-hsyysy@163.com>
 <20261207100335.1563974-3-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:27:16 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] x86/PCI: commit message attributes overlap fixup to MCFG entries
- [Low] x86/PCI: missing Fixes trailer for commit 56ddf4d3cf04
--

commit eb309055005113321436c46041c0503a131664fc
Author: Yang Siyuan <hsyysy@163.com>

> x86/PCI: Sync ECAM resource after bus number fixup
>
> pci_mmcfg_check_end_bus_number() adjusts cfg->end_bus when MCFG entries
> overlap, but leaves cfg->res.end and the resource name describing the
> original range.  The stale resource can cover MMIO beyond the aperture
> Linux actually maps, so pci_mmcfg_late_insert_resources() and anything
> else looking at cfg->res see a larger region than the hardware uses.

[Severity: Low]
Is "MCFG entries" accurate here?  pci_mmcfg_check_end_bus_number() is
only called from pci_mmcfg_check_hostbridge() for legacy hostbridge-probed
regions, whereas ACPI MCFG entries added by pci_parse_mcfg() never call
it.

> Recompute res.end and the resource name from the final bus range, but do
> it after pci_mmcfg_reject_broken().  is_mmconf_reserved() uses the
> current resource size as the starting point when it halves the range to
> find a firmware reservation; changing res.end before that check would
> change the sizes it tries and can disable ECAM on older machines.
>
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

[Severity: Low]
This fixes stale cfg->res and cfg->name fields introduced when they were
added to struct pci_mmcfg_region.  Should this include:

  Fixes: 56ddf4d3cf04 ("x86/PCI: MMCONFIG: add resource to struct pci_mmcfg=
_region")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207100335.1563=
974-1-hsyysy@163.com?part=3D2

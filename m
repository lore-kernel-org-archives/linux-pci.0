Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708060;
	b=36j+2iZBnwj5vjuUFlzQRB3Sy7MxQho5ynW8P5/eqhGAr5aOQx17dNxaRBujOJGRn8ES
	 gBwOO4kmkJqpV0lCz7zIXZWiZ4noAfcsa+1mQj7+TAw/v4cuQDd8gz+iXPZzTuhlrF4UW
	 BNalKC0A4uNqQzpo2G061FWyMWVcTO6RQob0A/Y/agx8YPRIfaZ1JbjPQQJo1rGQvFC6u
	 OFvkI5JfwddC7heB//DGhBOCnh6/dfaSCG2VhypBBFbp+lkIBauV8sstPgsoWUg9Ryl32
	 KYBOdfv5OGgkZfvTRt/C+P10UjmjGVLS+YtzmzoRnyUaEHIYg7OjeCZhJDed8ESiwlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J4zTSC3pVEYT10ae5Zmvd09+9AZ8dP/P4wI6xl18b8U=;
	b=pCFwb3rojCDZu5468U8TK8hhaDOC/FGs7MuXJM+HLSO2v/cY4zS3kEI8Hk0Mjuqcfuzl
	 seYweR4he7m1xzN7thqqfm33pHaiF+i/AIPK1GU8Jt62hRhbCK93/PhOrr8wHTSCVniVH
	 sqyixORVA2LLOCDO017+gyKJ+bcimhdG8bL93aAeq11LnhRgLEymzphEH0MUX49OWmV7B
	 jN01Ymq4YDYvzkFV4nbvz5d8zcMLrwQOUN9lolD6LeMZ12wvXANHOVanul24ytRLylqje
	 WmbNnkmzoJGwmIWeSTC7ZIenynznEjbK/+MKQvWBMl5oA8SiplsIGYsTq1IfvKIF9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mq9PTz88;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5114606A335
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 05:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mq9PTz88
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888AC1F0092B;
	Tue,  8 Dec 2026 05:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708059;
	bh=J4zTSC3pVEYT10ae5Zmvd09+9AZ8dP/P4wI6xl18b8U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mq9PTz88CWioactvtDa8U1ueC0jiLJB1lbDL/RZRXi8op6b7OkH01of9MxxzHh2+i
	 4c5YCCNrwwjkl7lovwDLIcY8uBHmnhXF4s1iHRUTWHFz0Hni0jQXU9/kZoQzPMRxof
	 0HHY5SA2ogQP4VvgHxr9zt8qHgPZuGnUFnPjE0YHq3ZsE5XUba53CQmoAOJdqPDJQr
	 rNDeb3qlSrPMKvw7XLdVYQhJxxWXvl/DpPllZTGFCKrftDsCnkuITuzFpK22TGPb1g
	 IGAUt6LVIDf1h8DJOHY0n6TzB534l/WhW5ZSCVDFqEd9rtR/ls6U5hirl6+xB/eOKe
	 MWWZkf3g8xJeA==
Message-ID: <sashiko-outbox-255808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/13] x86/PCI: Warn when BARs overlap ECAM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261208035054.2801415-9-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
 <20261208035054.2801415-9-hsyysy@163.com>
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
Date: Tue, 08 Dec 2026 05:34:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] x86/PCI: pcibios_check_ecam_overlaps() blocks on
  pci_lock_rescan_remove()
--

commit e6c018a6ff672157c86826bba3d19409cb6f19cb
Author: Yang Siyuan <hsyysy@163.com>

x86/PCI: Warn when BARs overlap ECAM

This commit adds a late_initcall that snapshots ECAM regions and walks PCI
devices to warn if any standard, ROM, or SR-IOV VF BAR overlaps an ECAM
range.

> diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-share=
d.c
> index c76564a06aec7..8a8b1509c31ac 100644
> --- a/arch/x86/pci/mmconfig-shared.c
> +++ b/arch/x86/pci/mmconfig-shared.c
> @@ -1061,6 +1061,110 @@ static bool pcibios_bar_overlaps(const struct res=
ource *ecam)

[ ... ]

> +static int __init pcibios_check_ecam_overlaps(void)
> +{
> +	struct pci_mmcfg_region *cfg;
> +	struct resource *ecam;
> +	int n =3D 0, i =3D 0;
> +	u64 start, end;
> +
> +	pci_lock_rescan_remove();
> +	mutex_lock(&pci_mmcfg_lock);
> +	list_for_each_entry(cfg, &pci_mmcfg_list, list)
> +		n++;
> +
> +	if (!n)
> +		goto out;

[Severity: Medium]
Can pci_lock_rescan_remove() here stall boot on a slow hotplug probe?

pcibios_check_bar_overlaps() uses device_trylock() so PID 1 does not block
on a slow async probe, yet pcibios_check_ecam_overlaps() takes
pci_rescan_remove_lock unconditionally at late_initcall, even when
PCI_PROBE_MMCONF is not set or pci_mmcfg_list is empty.

When an occupied hotplug slot was not enumerated by firmware,
pciehp_ist() -> board_added() -> pciehp_configure_device() holds
pci_rescan_remove_lock across pci_bus_add_devices().  Since threaded IRQs
are not awaited by async_synchronize_full(), this stalls PID 1 and boot.

Checking PCI_PROBE_MMCONF and an empty pci_mmcfg_list first, and using a
trylock or running this diagnostic asynchronously, would avoid stalling
boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035054.2801=
415-1-hsyysy@163.com?part=3D8

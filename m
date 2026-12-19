Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665344;
	b=Ut9fbOGn3LideLFXayguiipvbfOIPQwAOuUleCQgyE/vjsR3YUjcCtUwrA26E0DX2Jyz
	 RdHifnc8TQ1YMXd2lpV9Nc0Gp3pTDpIRCp3lJ6IhGwUSMvDeKpy5EV3lIOAtqX1k1wi8w
	 CHxmZk/DCJSIpPXKCZkJwMTysRNfPa37U60DtSRvEEC7Qxl5oB6PEDOPi51aN4ICofYeq
	 yqhi+ZMzN3aRnJGpQTGjQo2lvzWQOkH3tcfRvG2LfNJLnE7QqCYAoVyVSWxX/NkwryP/W
	 Uo6a2cGVQHQvoL1enarjSe9qgHE3rkotC2uHb0dHRoY4ST6oqJmSXgTHoTh0ODjwvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OvDX5lAItkhmqGnCrYoG1EApaqsBau8EUeBbBaMsxEs=;
	b=P/7mt8Tm5IEhsz044l8LWI0jD6mh2Ij5Ie7YD35I1fhAPyBLCnpdC+cPjbr8ThW6TYO7
	 EOt8c/ky4IHF3j+xYJZrzWzriu6ln/b27GBD2N3l5e2Fc6woVDi/WKTPnXGRNg2xYWMI2
	 c/EEw5/yCzc6+4O80LofbiA3MneqZIszYo/7OTULwUYJ77BXwGFY7RM1uOYZko0jAGT+R
	 pJ65Gj99nshK/ordxnJWLmNqpGzz6Rms6TFkzApMGFF7qbkRcxON/r1DbjHpX1t5vUhSf
	 dJt3CUPWTJxxGktUQ9lENucGoZ9Cch7LxxBXHmwPFI8AnJKRp6adafTHnX+ptOi1t4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ehoaNO/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA04606A331
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 07:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehoaNO/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 537551F000D9;
	Sat, 19 Dec 2026 07:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797665344;
	bh=OvDX5lAItkhmqGnCrYoG1EApaqsBau8EUeBbBaMsxEs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ehoaNO/83cCcoDHrnYgvVWgJTKFP+rDdNf/yp+63nQPktNyxUiMi34aTTCCCgMJt/
	 ZVPvwt8qysAwkFPe+kW2VVCC08Fur8VIvnDJrK3XvWByTFC/FsjRHR44y4UefXe2GO
	 coTj1Priy6YZsLlrAfJGnxepV6sQL9hW0aEs4iXggDBQeOeWIJnrmTJd+LhTlinwA2
	 0Owiim7+n7M7kDukQ+cu5NXLQDwRvV2vKoXiAI6QXExfPQUZK9v/H+LckTGPfXpxVM
	 EnSo9H94WrMRMzfkg09rgsm5qPyVqIojXvMCanEeQq0cPKsQKzF6bGmP6LOXvQhc/a
	 N2dCiMw0DeqpA==
Message-ID: <sashiko-outbox-279179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/9] PCI: Enable 10-Bit Tag support for PCIe Endpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218072840.122022-7-cchihchien@google.com>
References: <20261218072840.122022-1-cchihchien@google.com>
 <20261218072840.122022-7-cchihchien@google.com>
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
Date: Sat, 19 Dec 2026 07:29:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pci: ACPI _HPX Type 3 overwrites tag bits after
  pci_configure_tags()
- [Low] pci: pci_configure_tags() ignores non-PCIe or reverse bridges
  for 10-bit tags
- [Low] PCI: pci_walk_bus() in quirk_no_ext_tags() skips VFs on virtual
  buses
--

commit 52394b29a4e5c03bb7af476d1ee2eca1c180aa19
Author: Chih-Chien(CC) Chien <cchihchien@google.com>

PCI: Enable 10-Bit Tag support for PCIe Endpoints

This commit adds the pci=3Dpcie_tag_bits=3DN boot parameter and renames
pci_configure_extended_tags() to pci_configure_tags() to configure 5-, 8-,
or 10-bit Requester tags on PCIe devices while caching the active tag
width.

> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 4b09de4422894..251cef1bf74a3 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -2464,63 +2464,131 @@ int pcie_req_tag_enabled(struct pci_dev *dev)

[ ... ]

> +		if (pcie_tag_bits =3D=3D 10 &&
> +		    pci_pcie_type(dev) =3D=3D PCI_EXP_TYPE_ENDPOINT &&
> +		    pcie_req_tag_cap(dev) >=3D 10) {
> +			rp =3D pcie_find_root_port(dev);
> +			if (rp && pcie_cmpl_tag_cap(rp) >=3D 10)
> +				bits =3D 10;
>  		}

[Severity: Low]
Can pcie_find_root_port() walk past an intermediate PCI/PCI-X-to-PCIe
reverse bridge (PCI_EXP_TYPE_PCIE_BRIDGE) or non-PCIe bridge and still
enable 10-bit tags on dev?

Unlike PCIe Switch ports, a reverse bridge acts as a Completer on its
secondary link and translates transactions to PCI/PCI-X without 10-bit tag
support, so it drops Tag bits [9:8] on Completions and causes Unexpected
Completions and Completion Timeouts when pci=3Dpcie_tag_bits=3D10 is used.
Checking that every intermediate bridge up to the Root Port is a PCIe
Switch port would avoid enabling 10-bit tags across non-transparent
bridges.

[ ... ]

> @@ -2658,8 +2726,7 @@ static void pci_configure_device(struct pci_dev *de=
v)
>  {
>  	pci_configure_mps(dev);
>  	pci_configure_mrrs(dev);
> -	pci_configure_extended_tags(dev, NULL);
> -	pci_cache_tag_bits(dev);
> +	pci_configure_tags(dev, NULL);
>  	pci_configure_relaxed_ordering(dev);
>  	pci_configure_ltr(dev);
>  	pci_configure_aspm_l1ss(dev);

[Severity: Medium]
Does pci_acpi_program_hp_params() at the end of pci_configure_device()
overwrite the tag settings and leave dev->req_tag_bits stale?

Unlike Type 2, program_hpx_type3_register() in drivers/pci/pci-acpi.c
applies unfiltered firmware AND/OR masks to PCIe Capability registers,
including PCI_EXP_DEVCTL and PCI_EXP_DEVCTL2.  On ACPI platforms with _HPX
Type 3 descriptors that touch tag bits, firmware can override
pci=3Dpcie_tag_bits=3D8 or host->no_ext_tags after pci_configure_tags() run=
s,
leaving dev->req_tag_bits cached as 8 while hardware uses 10-bit tags.
P2PDMA tag filtering via pcie_req_tag_enabled() then trusts the stale
cache and can allow P2PDMA to an 8-bit-only Completer, causing Unexpected
Completions and Completion Timeouts.  Calling pci_configure_tags() after
pci_acpi_program_hp_params() would preserve both the kernel policy and the
cached width.

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index 71e4215c83452..b0f4698fe1627 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -5836,7 +5836,7 @@ static void quirk_no_ext_tags(struct pci_dev *pdev)
>  	bridge->no_ext_tags =3D 1;
>  	pci_info(pdev, "disabling Extended Tags (this device can't handle them)=
\n");
> =20
> -	pci_walk_bus(bridge->bus, pci_configure_extended_tags, NULL);
> +	pci_walk_bus(bridge->bus, pci_configure_tags, NULL);
>  }
>  DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_3WARE, 0x1004, quirk_no_ext_tags);
>  DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_3WARE, 0x1005, quirk_no_ext_tags);

[Severity: Low]
Will pci_walk_bus() skip SR-IOV VFs on virtual buses and leave their
cached req_tag_bits stale?

virtfn_add_bus() allocates virtual VF buses with bridge =3D=3D NULL, so tho=
se
buses are linked only on parent->children with no dev->subordinate
pointer, and __pci_walk_bus() in drivers/pci/bus.c only recurses through
dev->subordinate.  If a quirked device is hot-added or rescanned under the
same host bridge while VFs are active on a virtual bus,
pci_configure_tags() clears Extended Tags on the PF (forcing its VFs to
5-bit tags in hardware) but never visits those VFs to refresh
vf->req_tag_bits.  If 10-bit VF tags were previously enabled,
pcie_req_tag_enabled() continues returning 10 and causes P2PDMA filtering
to reject valid mappings against 8-bit Completers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072840.1220=
22-1-cchihchien@google.com?part=3D6

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183879;
	b=CUrhhJmoQiCBFHI12G8WjlXGUgJHENIdYhzCkcFv9Nr2aBUPITrQVTSUy02rNS1xespi
	 3hnVO25GnUTvL2YMNEzvXGrp+d4e9Vr1VMbTW9My2Q77ISBsWqd7N1b5KEhryEP+RAgGq
	 7ib6FfcKCvBGW6uCW7Bupkdul1/yIJhMLt6C/eKA9F4g4hFbzPN2SeeFdnPKGUb86QsGz
	 E5vD9Dt3WMngOYnSG5F5kf46zck2OunsH4HxAMlajZPwxvsDWuJqik4WPEDodeIWdICEm
	 vKcp4/q25DQUq5DE0j5W7JYKAlAYP+e6TG5T6T+nE0nLW3SGYTzOCawNaUfatirrqqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PeBBdHSlnSNlVGa4jY0+4TXzOQIUy7tnp1/tbp7V3gQ=;
	b=oDEegsanuSBp9y2dlWck7kJipM3ZOSinYeeNn3LGWi6bKpxXmDkhbd2eaTcZ0ew+9ck9
	 CQJcetj76JZ+NuW5GMnreHmi5uMAH/DfR8p+tRQykCb93AJRKW+zSiqxcEiW3muBDV9wC
	 s73h1g3WP6MWUZfU8Q0OnDzay1ntP+8f0/tbHMXXKqP6av4AxL47MOkvQJq9W1/Ji/ixm
	 HDr0j7TDl1N2mOFnpXOPArPS40nWvc+uNIgWNCsO9EWwLcV4mh4btuR34M2FL1HNcSny9
	 Uhn+uylZ/DpZ/vWL1a26wSjFT2h6babYgpBe8M5ad2TRK+vusX6nUSu0Nxvxsd2iqlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m06hHXhP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC77606A327
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 07:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m06hHXhP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F2281F000D9;
	Fri, 25 Dec 2026 07:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183879;
	bh=PeBBdHSlnSNlVGa4jY0+4TXzOQIUy7tnp1/tbp7V3gQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=m06hHXhPbuhi8iOFhbkQYTmm4si2qnARDEmZjbfxKkBtREjPUW4hA5QhDMRLnSawh
	 QXbOAe6rkjey1mmvq467qFjpPdeEsO9lE/eXEtpPnSgorV8Qnvy9NKjIs0H29SpXZS
	 5INjbM5NUS18zBpOHT4/j9BipQkJmzkVhmzNar1KaCY2zeIbPhYmr3hxsELZKSmfFD
	 G36YiJDhMrPzF22UCh0+wUmbXf1/OIwFL504MBO+uCGxvFfp5xaZwCI969ZUjaxnpS
	 a4JBAmqtWVKxsMfgIOg+L2RGiV31utb8NPsgL+NFE+Z97n76j/5Qkcai/ApQmTwF3D
	 nlHBIl7ehQFLg==
Message-ID: <sashiko-outbox-287989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] PCI: Enable 10-Bit Tag support for PCIe
 Endpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261224073101.757570-7-cchihchien@google.com>
References: <20261224073101.757570-1-cchihchien@google.com>
 <20261224073101.757570-7-cchihchien@google.com>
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
Date: Fri, 25 Dec 2026 07:31:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] PCI: pcie_req_tag_enable() leaves saved DEVCTL/DEVCTL2 stale
  on live devices
- [Medium] PCI: quirk_no_ext_tags() poisons req_tag_bits to -EIO on
  D3cold siblings
- [Medium] PCI: pcie_req_tag_enable() skips saved-state updates and
  races on DEVCTL/DEVCTL2
- [Low] PCI: pci_walk_bus() in quirk_no_ext_tags() skips VFs on virtual
  buses
--

commit 368916cd1e0e20cbbaf85157d6d47d0a05aea6f3
Author: Chih-Chien(CC) Chien <cchihchien@google.com>

PCI: Enable 10-Bit Tag support for PCIe Endpoints

This commit adds the pci=3Dpcie_tag_bits=3D boot parameter and renames
pci_configure_extended_tags() to pci_configure_tags() to configure 5-bit,
8-bit, and 10-bit PCIe Requester Tags and cache the resulting tag widths.

> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 54bde596d58f8..9fb811ba54595 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -2472,63 +2472,170 @@ int pcie_req_tag_enabled(struct pci_dev *dev)

[ ... ]

> +static void pcie_req_tag_enable(struct pci_dev *dev, int bits)
> +{
> +	if (!pci_is_pcie(dev) || dev->is_virtfn)
> +		return;
> +
> +	if (bits > pcie_req_tag_cap(dev))
> +		return;
> +
> +	switch (bits) {
> +	case 5:
> +		if (dev->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ)
> +			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL2,
> +						   PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN);
> +		if (dev->devcap & PCI_EXP_DEVCAP_EXT_TAG)
> +			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL,
> +						   PCI_EXP_DEVCTL_EXT_TAG);
> +		break;

[Severity: Medium]
Does pcie_req_tag_enable() leave the saved PCI_EXP_DEVCTL and
PCI_EXP_DEVCTL2 state stale when disabling tags on an already-added
device?

When a quirked device triggers quirk_no_ext_tags() during hotplug or bus
rescan, pci_walk_bus() invokes pci_configure_tags() on sibling devices
that already ran pci_save_state() in pci_bus_add_device().  A later
pci_restore_state() during error recovery or smart-suspend resume then
writes the stale saved DEVCTL and DEVCTL2 registers back to hardware,
re-enabling 8-bit or 10-bit tags below a no_ext_tags host bridge while
dev->req_tag_bits stays 5.

Also, clearing PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN on a live sibling with
in-flight Non-Posted Requests violates PCIe r7.0 sec 7.5.3.16.  Updating
the saved PCI_CAP_ID_EXP DEVCTL and DEVCTL2 copies alongside hardware
would keep them in sync.

[ ... ]

> +int pci_configure_tags(struct pci_dev *dev, void *ign)
> +{

[ ... ]

> +	cur =3D pcie_read_req_tag_bits(dev);
> +	if (cur < 0) {
> +		WRITE_ONCE(dev->req_tag_bits, -EIO);
>  		return 0;
> +	}

[Severity: Medium]
Can pci_configure_tags() permanently poison dev->req_tag_bits to -EIO when
a sibling device is in D3cold?

quirk_no_ext_tags() walks bridge->bus with pci_walk_bus() without resuming
devices or taking runtime PM references.  If a sibling is in D3cold (or
enters D3cold concurrently), pcie_read_req_tag_bits() reads 0xffff and
returns -EIO, causing pci_configure_tags() to cache -EIO and return before
disabling tags.

Because resume paths never refresh dev->req_tag_bits, P2PDMA compatibility
checks in pci_p2pdma_ats_host_map_type() permanently fail even after the
device resumes to D0, and hardware resumes with 8-bit or 10-bit tags still
enabled despite host->no_ext_tags.

[ ... ]

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index bd9dcd89301ea..9e1900207a5e0 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -5840,7 +5840,7 @@ static void quirk_no_ext_tags(struct pci_dev *pdev)
>  	bridge->no_ext_tags =3D 1;
>  	pci_info(pdev, "disabling Extended Tags (this device can't handle them)=
\n");
> =20
> -	pci_walk_bus(bridge->bus, pci_configure_extended_tags, NULL);
> +	pci_walk_bus(bridge->bus, pci_configure_tags, NULL);
>  }

[Severity: Medium]
Is this pci_walk_bus() call safe against concurrent PCI_EXP_DEVCTL and
PCI_EXP_DEVCTL2 writers on already-added sibling devices?

quirk_no_ext_tags() holds only pci_bus_sem while pci_configure_tags() calls
pcie_req_tag_enable(dev, 5), which performs unlocked read-modify-write
clears on PCI_EXP_DEVCTL and PCI_EXP_DEVCTL2 without holding device_lock
or updating saved_cap_space:

CPU0                              CPU1
quirk_no_ext_tags()
  pci_configure_tags()
    pcie_req_tag_enable(dev, 5)
      read DEVCTL                 pcie_set_readrq(dev, ...)
                                    read DEVCTL (EXT_TAG=3D1)
      write DEVCTL (EXT_TAG=3D0)
                                    write DEVCTL (EXT_TAG=3D1) <-- lost cle=
ar

The same lost-update race applies to PCI_EXP_DEVCTL2 against callers such
as pci_enable_atomic_ops_to_root(), leaving tags enabled in hardware while
dev->req_tag_bits stays cached as 5.  Later in this series, commit "PCI:
Protect Device Control 2 Register with RMW locking" serializes
PCI_EXP_DEVCTL2, but PCI_EXP_DEVCTL remains unlocked and saved-state
updates are still missing.

[Severity: Low]
Will pci_walk_bus() in quirk_no_ext_tags() skip SR-IOV VFs that reside on
virtual buses?

When a VF's bus number differs from its PF's bus, virtfn_add_bus() calls
pci_add_new_bus(bus, NULL, busnr), which links the virtual bus onto
parent->children without setting child->self or bridge->subordinate.
Because __pci_walk_bus() recurses only through dev->subordinate and
pci_configure_tags() does not refresh a PF's VFs when clearing
PCI_EXP_DEVCTL_EXT_TAG on the PF, those VFs keep stale dev->req_tag_bits
values (8 or 10 instead of 5).

When a VF retains a cached req_tag_bits of 10, P2PDMA checks in
drivers/pci/p2pdma.c falsely reject valid mappings against 8-bit Completer
providers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073101.7575=
70-1-cchihchien@google.com?part=3D6

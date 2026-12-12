Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083939;
	b=iZz8JC9Z9nWPHET8sGO6f8Ub6R1fRCjE/t38nkK60+o5coIqLN+yLb15LijnNwE7sdnr
	 DmURuVE3t6s4FDP24kbw9H5/YngFKBvZh/LOvPor1ezAWuLbHqBtDowr+BiHpPVMFXUl4
	 D1mSfK9vgG7JbreswD2PnSFuaQe1vr8TGPQf484EEbTk9+J/yZDJqqrBkwwMix0XdFRzE
	 bFEoPSBi0ujh1gLaKP54PZN4zfooYLaqCL8sGKBrGA6qV/cGLLOcUxOEbg+Q3fnQ3hSqL
	 LIOdBk+KBE5xG/BH5RGTRmwnl8+6FjubXF/7U3ujz/OunFvjw4D2ksBnfNhPcEBIvfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5GMKZ0Lvsrras0d4UheJoWzonq6GhZuKND/5/9AnZic=;
	b=nd9kZx2bIMjRVOlcQzA1Dhvz+7/EFsYghgso0m52z/gO5qWm1/2/n+1yTEZXNpXIt9+2
	 0perw+WG2s6Cy9G0ZLVnjGkhYmgS+ANSZ4tXgkqtQ7tL4UGoiNMBTP93ZFwgF2MxvYGDX
	 zW3lwIVYB4ZH3FngaftyHPJWl4033xSML4Lcd3fCG6tTpC3gu4u24j08jV13/El7Fvf2c
	 9daoxCjoOVfPrL3NgkXznS/lUyHRo0fokABe3pltybrcFuDbGXuijigc+YQjbBEF0cw99
	 niHIpW81Zqe0uv/nAS5kT3k6TexszDmatNkZwGkAMBFW65F3uDUlNK/SG7fGVvq08gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gb1O0oZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923BD606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 13:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gb1O0oZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B3B1F00936;
	Sat, 12 Dec 2026 13:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083939;
	bh=5GMKZ0Lvsrras0d4UheJoWzonq6GhZuKND/5/9AnZic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gb1O0oZ8NVIGE0kuE5v/PhG4It8kTsCjQLDQJTz1ofPzCE4zTVDUDI2JYtyd/wxhl
	 StSQdfxrDS/xIVAlL/JT94FM+rvQZ6o7XNq9fBtAwmszZXmdVIjBDvKPXtbvjUgZrc
	 leHrhkWiNfPOVA7u69bICud/c03mkOHYEOTBjWTHOdv07WBLUTyECK4v8/lq7zXFog
	 vXLIffB1jiLrfg2ILxsendCMIP87oan4SIp6oHatHbWsYj67OJ+S7W8C+t06Y/+8RZ
	 3QuTIArKCTXyc+idF+nHgLHza3PuLNO67rNkXUx4YiWfIXBqhjJVAd3DVnh88K/ZQA
	 wVsyx+oTglqdQ==
Message-ID: <sashiko-outbox-265617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] PCI: Disable native PCIe port services on and
 below Sophgo SG2042 root ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261212-b4-sg2042-port-services-v2-2-1743d0a56c9a@iscas.ac.cn>
References: <20261212-b4-sg2042-port-services-v2-0-1743d0a56c9a@iscas.ac.cn>
 <20261212-b4-sg2042-port-services-v2-2-1743d0a56c9a@iscas.ac.cn>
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
Date: Sat, 12 Dec 2026 13:58:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: SG2042 port-service quirk fails without
  CONFIG_PCI_QUIRKS or DT IDs
- [Medium] PCI: quirk_sg2042_no_port_services() adds unneeded flag
  instead of no_msi
- [Medium] PCI: quirk_sg2042_no_port_services() unconditionally disables
  port services
--

commit 8800904d597fb2b7ded6f37f1fc3d193ca3334c6
Author: Han Gao <gaohan@iscas.ac.cn>

PCI: Disable native PCIe port services on and below Sophgo SG2042 root ports

This commit adds an early PCI bridge quirk for Sophgo SG2042 root ports
and their subordinate PCI-to-PCI bridges that sets
PCI_DEV_FLAGS_NO_PORT_SERVICES to prevent portdrv from consuming the
controller's 16 MSI vectors.

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index 4a02fc80755da..c0feac1bb402e 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -6596,3 +6596,27 @@ static void pci_mask_replay_timer_timeout(struct p=
ci_dev *pdev)
>  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_GLI, 0x9750, pci_mask_replay_timer=
_timeout);
>  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_GLI, 0x9755, pci_mask_replay_timer=
_timeout);
>  #endif
> +
> +#if defined(CONFIG_PCIE_SG2042_HOST) || defined(CONFIG_PCIE_SG2042_HOST_=
MODULE)
> +#define PCI_VENDOR_ID_SOPHGO		0x1f1c
> +#define PCI_DEVICE_ID_SOPHGO_SG2042	0x2042
> +
> +/*
> + * The SG2042 MSI controller provides only 16 vectors. The SG2042 PCIe h=
ost
> + * has no INTx. Each port that portdrv binds allocates one vector, so ke=
ep
> + * portdrv off the SG2042 root ports and all bridges below them.
> + */
> +static void quirk_sg2042_no_port_services(struct pci_dev *dev)
> +{
> +	struct pci_dev *root =3D pcie_find_root_port(dev);
> +
> +	if (!root || root->vendor !=3D PCI_VENDOR_ID_SOPHGO ||
> +	    root->device !=3D PCI_DEVICE_ID_SOPHGO_SG2042)
> +		return;

[Severity: Medium]
Can quirk_sg2042_no_port_services() be silently skipped when
CONFIG_PCI_QUIRKS is disabled or when a device tree omits vendor-id or
device-id?

drivers/pci/Makefile builds quirks.o only under CONFIG_PCI_QUIRKS, which
CONFIG_PCIE_SG2042_HOST does not select.  In addition, vendor-id and
device-id are optional in sophgo,sg2042-pcie-host.yaml; when omitted,
cdns_pcie_host_setup() leaves them unset and portdrv still exhausts MSIs.

Setting a host-bridge policy in sg2042_pcie_probe() and checking it in
get_port_device_capability() would avoid both dependencies and keep
portdrv bridge PM intact.

[Severity: Medium]
As reported by Lukas Wunner on v1 [1], should
quirk_sg2042_no_port_services() disable port services on every SG2042
board regardless of whether a PCIe switch is present?

Non-switch boards such as arch/riscv/boot/dts/sophgo/sg2042-evb-v1.dts
only enable three root ports and do not exhaust the 16 MSI vectors, yet
this SoC-wide match unconditionally drops AER, PME, DPC, hotplug, and
bwctrl with no pcie_ports=3Dnative override in pcie_portdrv_probe().

Scoping this to switch-equipped products or honoring pcie_ports_native
would avoid regressing non-switch SG2042 boards.

> +
> +	pci_info(dev, "SG2042: disabling native PCIe port services\n");
> +	dev->dev_flags |=3D PCI_DEV_FLAGS_NO_PORT_SERVICES;
> +}
> +DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_ANY_ID, PCI_ANY_ID, PCI_CLASS_BRIDGE_P=
CI, 8,
> +			      quirk_sg2042_no_port_services);
> +#endif

[Severity: Medium]
As reported by Lukas Wunner on v1 [2], can this set dev->no_msi =3D 1
instead of introducing PCI_DEV_FLAGS_NO_PORT_SERVICES?

PCI_DEV_FLAGS_NO_PORT_SERVICES takes the last bit of pci_dev_flags_t and
makes pcie_portdrv_probe() return -ENODEV before pci_save_state() and
pci_bridge_d3_possible() runtime PM setup.

With dev->no_msi =3D 1, pci_msi_supported() blocks MSI only on the bridge
itself, leaving downstream endpoints unaffected.  Without INTx,
pcie_init_service_irqs() allocates zero vectors, bridge PM still runs,
and pci_enable_bridge() restores bus mastering for downstream DMA.

Reusing dev->no_msi =3D 1 also makes commit "PCI/portdrv: Add per-device
flag to disable native PCIe port services" unnecessary.

[1] https://lore.kernel.org/r/afZUxYhkCQ0wG0Uu@wunner.de
[2] https://lore.kernel.org/r/acwZOxbEJoAJrvGb@wunner.de

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-sg2042-=
port-services-v2-0-1743d0a56c9a@iscas.ac.cn?part=3D2

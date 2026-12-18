Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600380;
	b=ty5fFVhdy7s3LeoImr9nb/ws03cc+LydtvusVW6KcdxFcJFkjb20v7vpPuoTShEROrCB
	 Tm9B9npUclrRsjdySG8KhnhUc1wNs1vCVrit8qwRL30YDkNcQKX7bMQiiusyvwQ+74zzS
	 ha7VbvlNsZmUtCFnyWJ9DMAh+uKv1dxt449D96Vt5r4WTNhNbazXEjcduQQ6cTSvRkQfb
	 M6iWDDafT3+0Z/vLf/WqjIBHnvdwrFcZPkGMsgkydaU2jvsr74krQgpAXexjsU2sP4blG
	 8l5W59iXGTH/X4Z2d9soQyaNebawX15Qey++4iIeEuoioWfw54jeK0CwgYu7LMKeMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600380;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nk9oSXrxGBm97G1bmidh8F1bpigD+mD2GGo9j9759kc=;
	b=EZgQLVDYwHy7CLWHps5r/YQrFGqL4QcBikvQukFJ/R4DBgPMgHTQDRH/we+3vccrd62S
	 84290iS8G2s6+hslrFr+rG+hHX+V3DHturqhKhU2LHgtsbU3hg8x7mmJPKUMVwXhlecx+
	 zlFEDr+u1lJRFw+OaSA4BJ9BVhD+2FeT4DNXY//t0UvzH/b+6NKPjaW13ej8qPT9Lsi2R
	 8IPE2sKwshVttXahQ5CXqt/f/mLVsrZ8wS1MlaShrO/MsjNKRoZSGj4Ary1h0/niwE9EH
	 xMhhl1UaAU0/uftOKtQyqdrTQ6vUp41/PfwaH4nED19kZ3JupATbTd9ksmk70yAs+Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEgbpb5K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D683606A32D;
	Fri, 18 Dec 2026 13:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEgbpb5K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0126A1F000DD;
	Fri, 18 Dec 2026 13:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600380;
	bh=Nk9oSXrxGBm97G1bmidh8F1bpigD+mD2GGo9j9759kc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZEgbpb5KPeF1XypRNPWCWVQq9ZoAhTSRtG+hc+LYgsizf9FL8EZYVrXwEfNMK50we
	 3V8KvcArWsVlgKrlddrYpENw4LsbedaBfkEdJCcPRlQKk1tWhX4bU5gKgJeIwcbNKx
	 DUiDQyRCSOUWCaNzDK6lek7ejmn6x8PQ9nGxPVPiZm8SrFO1aZafgjVsEHsmtasYhL
	 YYmFS94xiUqvOinC5d9Fgoe0opKa1qwHg8n7xPfwN1bdITXPRFWLjVah/2fk8TiKgO
	 MW5Hx/KE9zfTb2DXaJ4HhyOP/cuzS4Hkqi+jjkLYtdZ1oN/ty9S4rxdpUkWVNJfFEX
	 ApmNKA+37EoKA==
Message-ID: <sashiko-outbox-277775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 1/2] PCI: Add reset quirk for NXP ENETC v4
 VFs (erratum ERR053454)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Manoil" <claudiu.manoil@nxp.com>, linux-pci@vger.kernel.org
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261217132558.2526772-2-claudiu.manoil@nxp.com>
References: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
 <20261217132558.2526772-2-claudiu.manoil@nxp.com>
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
Date: Fri, 18 Dec 2026 13:26:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] pci: unguarded BAR0 MMIO access in reset_nxp_enetc4_vf()
- [High] pci: reset_nxp_enetc4_vf() persists guest-writable
  SIBCAR/SICCAR across FLR
- [Medium] pci: reset_nxp_enetc4_vf() propagates -ENOTTY and falls back
  to bare FLR
--

commit c4b7156afa677185dd286844d0cab84bf4fbf240
Author: Claudiu Manoil <claudiu.manoil@nxp.com>

PCI: Add reset quirk for NXP ENETC v4 VFs (erratum ERR053454)

This commit adds a PCI device-specific reset method for NXP ENETC v4 VFs
that saves the SIBCAR and SICCAR BAR0 registers before performing an FLR
and restores them afterwards.

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index 6ecc38b4b3c71..eab66a1fb4c93 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -4380,6 +4380,47 @@ static int reset_qualcomm_modem(struct pci_dev *pd=
ev, bool probe)

[ ... ]

> +static int reset_nxp_enetc4_vf(struct pci_dev *pdev, bool probe)
> +{
> +	u32 sibcar, siccar;
> +	void __iomem *bar;
> +	int ret;
> +
> +	if (pdev->revision !=3D NXP_ENETC_REV4)
> +		return -ENOTTY;
> +
> +	if (probe)
> +		return pcie_reset_flr(pdev, PCI_RESET_PROBE);
> +
> +	bar =3D pci_iomap(pdev, 0, NXP_ENETC_SICCAR + sizeof(u32));
> +	if (!bar)
> +		return -ENOMEM;
> +
> +	sibcar =3D ioread32(bar + NXP_ENETC_SIBCAR);
> +	siccar =3D ioread32(bar + NXP_ENETC_SICCAR);

[Severity: High]
Can these BAR0 accesses run while memory decoding is disabled or the
device is not in PCI_D0?

pci_dev_save_and_disable() clears PCI_COMMAND_MEMORY before calling
reset_nxp_enetc4_vf() and only restores it in pci_dev_restore().  In a
VFIO guest, vfio_basic_config_write() zaps BAR mappings when
PCI_COMMAND_MEMORY is cleared, so BAR0 reads return 0xffffffff or fault.

If the VF is in D3hot (for example via pcistub_reset_device_state()),
pre-FLR reads also return 0xffffffff, which is then written into SIBCAR
and SICCAR after FLR returns the function to D0.

Checking pdev->current_state =3D=3D PCI_D0, temporarily enabling
PCI_COMMAND_MEMORY as reset_qualcomm_modem() does, and validating the
reads with PCI_POSSIBLE_ERROR() would avoid this.

> +
> +	ret =3D pcie_reset_flr(pdev, PCI_RESET_DO_RESET);
> +	if (!ret) {
> +		iowrite32(sibcar, bar + NXP_ENETC_SIBCAR);
> +		iowrite32(siccar, bar + NXP_ENETC_SICCAR);
> +	}

[Severity: High]
Will saving and restoring SIBCAR and SICCAR across FLR persist
guest-controlled state across VFIO device reassignment?

VFIO exposes VF BAR0 to guest VMs via vfio_pci_core_mmap() and
vfio_pci_bar_rw(), allowing an untrusted guest to modify SIBCAR and
SICCAR.  Saving and restoring the live registers preserves those values
across the FLR that VFIO relies on to scrub guest state.

Since the ENETC v4 VF driver never reprograms SIBCAR or SICCAR
(enetc_configure_si() only writes them for rev1), poisoned values break
DMA coherency for the host or next VM and persist state across tenants.

Capturing the trusted IERB-initialized values once before exposing the VF
to untrusted users would prevent guest writes from surviving FLR.

> +
> +	pci_iounmap(pdev, bar);
> +
> +	return ret;
> +}

[Severity: Medium]
Should -ENOTTY from pcie_reset_flr() be translated here so
__pci_reset_function_locked() does not fall back to bare FLR?

pcie_flr() returns -ENOTTY if pci_dev_wait() times out after FLR is
triggered.  Propagating -ENOTTY causes __pci_reset_function_locked() to
try the next reset method (bare flr), bypassing the workaround and leaving
SIBCAR and SICCAR at their reset defaults if the second FLR succeeds.

Translating -ENOTTY in PCI_RESET_DO_RESET mode to a non-fallthrough error
such as -EIO or -ETIMEDOUT would prevent falling back to bare FLR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217132558.2526=
772-1-claudiu.manoil@nxp.com?part=3D1

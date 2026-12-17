Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493563;
	b=eg7fNlofJ1iIR/X+gUTppi2Fln116m/+VFHylWQTjqczr0k/McIyV7JWN9McpVU6/YDT
	 h04ndyIjn7cAmBHMJKrGjfRsLt6tne5h8sw6JpIZdLAoElYIPU0PABtty7Zvhq8D+lbB5
	 7ldMT62fBIdIs7jXZuHGzyF+r7sI+ney/iaTOtp5wrvB2Efv4+YOjfpLfn+7s8CS2SOT3
	 Hp7psKssKQK88P8PXS5H8wb1xsevgK8PrEPD+YNaOU8HLv/3mBzMeW+ADlfFUsgmerbOb
	 DThrCdyWXzT+CcuXib6+8RmruVrmBeWHb4oVZ3n0I7kQThdu8PS0kRpXxvpQeaD5L8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/TvpCztYWgCRsTDakU5Kk6dwyeL2N8/Wwt7X/EWM9J4=;
	b=0D9IM5/Vs2sF7HDqpVtCG4eg8Iip5WtjdwWM2W0KrZOm8/6ZbXlbDfbH1dqbNGSjzpv5
	 y8UOssi6/4SpqkKQo1wWT2UD9obfsJNFhH3IyJS8s6Hrbgb9PLhcns3xFqNXVd7NG3oog
	 Tf1ZGN6MZ8rrihJ8UwrnbrFpOFcUh/WUWPHI/25U0fTWGwrYKVek58JplItcnjlvc87fD
	 biRWTw3bXXBdCLwp8t486ObkDe68L4VxiWct9Myzl+iFGcFdsOmYg5v1CI5ZFUDA6+Uvo
	 fE7wM/jU0Rl3PyoTu+PMunt/v1PhlKxVRT96D73n5/w87iiM+23CAOjEJQwcBW1U86Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4rtbla2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B24A606A691
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 07:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4rtbla2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB0F51F00936;
	Thu, 17 Dec 2026 07:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493562;
	bh=/TvpCztYWgCRsTDakU5Kk6dwyeL2N8/Wwt7X/EWM9J4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V4rtbla2vtkBV3bq1e+G/fYmRGAqPxmAB65UoFqVGCKCPKJvfVKToQAY7tkO1zmVt
	 4Ofenp9n6w3bw/MO/9Wn8Dt+AIbmpyInhpg+lTZaduqEJ8Fvx51ucs11lG4h9vTO2k
	 hEDfSvxrB7E/AS0KFBxFSdCHCjvxv1Hdy1U8p0LIJ6i8dwhKOx6z96oXczfD5uTxHY
	 +zqEXIANuIBCMJ5ZbXyGYhJ7WqAVb7Lw/p2W6F0WptajrjDGEupialxuiKZplFyuSt
	 7szo04Jgj8PqoYZyKyR15G5dlBbXxMTDhHEEac3dAsMoAlRLdiuwStSWlMVYfExPVP
	 rZoA1yY0QrdrA==
Message-ID: <sashiko-outbox-274725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/portdrv: Don't clear bus mastering enabled before
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lokanadha M R" <lokanadha.r@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com>
References: <20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 07:46:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/portdrv: is_busmaster check misses hardware
  PCI_COMMAND_MASTER
- [Medium] PCI/portdrv: TOCTOU race clearing bus master vs
  pci_enable_bridge()
--

commit 195965f5b7f9696902d2b22fbb7d80a66ecaccf6
Author: Lokanadha M R <lokanadha.r@oss.qualcomm.com>

PCI/portdrv: Don't clear bus mastering enabled before probe

This commit records dev->is_busmaster before pcie_port_device_register()
calls pci_set_master() and skips pci_clear_master() on the no-services
path if bus mastering was already enabled.

> diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
> index f1beb440a3dce..8c46c26968b21 100644
> --- a/drivers/pci/pcie/portdrv.c
> +++ b/drivers/pci/pcie/portdrv.c

[ ... ]

> @@ -338,6 +339,13 @@ static int pcie_port_device_register(struct pci_dev =
*dev)
>  	if (!capabilities)
>  		return 0;
> =20
> +	/*
> +	 * A driver below this port may already have enabled bus mastering on
> +	 * it via pci_enable_bridge(), e.g. when this probe was deferred until
> +	 * the IOMMU was ready. The port must keep forwarding that device's DMA.
> +	 */
> +	bm_enabled =3D dev->is_busmaster;
> +
>  	pci_set_master(dev);

[Severity: Medium]
Can this still clear hardware PCI_COMMAND_MASTER when bus mastering was
already enabled before probe?

dev->is_busmaster starts at 0 in pci_alloc_dev() and is not initialized
from hardware during enumeration.  A bridge preserved across kexec Live
Update keeps PCI_COMMAND_MASTER set across pci_device_shutdown(), while
pci_liveupdate_setup_device() leaves dev->is_busmaster at 0.

When pcie_init_service_irqs() or all pcie_device_init() calls fail,
bm_enabled is false and pci_clear_master() disables PCI_COMMAND_MASTER in
hardware, breaking active upstream DMA for preserved downstream devices.

Deferring pci_set_master() until after pcie_init_service_irqs() succeeds,
or reading PCI_COMMAND_MASTER from hardware, would avoid clearing
pre-existing bus mastering.

[ ... ]

> @@ -369,7 +377,8 @@ static int pcie_port_device_register(struct pci_dev *=
dev)
>  	 */
>  	if (!capabilities) {
>  		pci_free_irq_vectors(dev);
> -		pci_clear_master(dev);
> +		if (!bm_enabled)
> +			pci_clear_master(dev);
>  	}
> =20
>  	return 0;

[Severity: Medium]
Does this race with a downstream driver probing concurrently and calling
pci_enable_bridge()?

pci_dev_type does not set need_parent_lock, so a downstream driver such
as an asynchronously probed NVMe controller can call pci_enable_bridge()
on the parent port without holding device_lock(&port->dev):

CPU0                                 CPU1
pcie_port_device_register(port)
  pci_enable_device(port)
  bm_enabled =3D port->is_busmaster    /* false */
  pci_set_master(port)               /* is_busmaster =3D 1 */
  pcie_init_service_irqs(port)
    ...
                                     pci_enable_device(child)
                                       pci_enable_bridge(port)
                                         pci_is_enabled(port) /* true */
                                         port->is_busmaster   /* true */
                                         return
                                     /* child starts DMA */
  /* IRQ init fails */
  if (!bm_enabled)
    pci_clear_master(port)           <-- breaks child DMA

Because CPU0 already enabled the port and set is_busmaster,
pci_enable_bridge() returns early without recording another user, and
CPU0 later clears PCI_COMMAND_MASTER based on the stale bm_enabled value.

Separately, __pci_set_master() updates PCI_COMMAND and dev->is_busmaster
without locking.  A concurrent pci_set_master() and pci_clear_master()
can leave hardware PCI_COMMAND_MASTER cleared with dev->is_busmaster set,
so later downstream devices also skip pci_set_master().

Avoiding pci_clear_master() on bridges would prevent tearing down shared
downstream DMA forwarding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-portdrv-ke=
ep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com?part=3D1

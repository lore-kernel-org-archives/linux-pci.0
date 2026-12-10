Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888990;
	b=qjmIlbjK+FqiYwiHUbHoFpoyj9Jk2DBJixPqDnevy0zvGm4BxnY80JV3h4gNLunTFTGi
	 1f7EDlkO7y1mTeRi4hxI8jFUDArFqpHcmFDhPWU1SseoLxNnUPiJaYtdQVLOo7gPVLEa/
	 rRzX47sMMFty6pBdNRVw2HhxtmRNmN80PxZdgtMMr7DkfuBdN4uLeVtbIlGPOImrjnCju
	 2+W06bM29ih0Y8L9xQ/qL5hGYxpYZGFzQUk0z1tZJgF/L7lxj9dLyGqRFi6NnDFFU+sol
	 nraoga2K3S9QVRbvMtKWZ1kbiPgaA+E49ha9c7jjAFyICjghof/cdwLy1BtKDIvpcPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QppFVIoMzz9aRbmo/qpR+PUNcNNiK0r9d3gWfDzaBJU=;
	b=dcYwgiG+XdmNMwc1BNSM2hmF3K/y1sjy0NMjX2IMvierIOQh46Ak5xe00SXS3jg3Awu8
	 uFNCmsjbej54iNFdH2xxEV8CYiJ/7iYT65oWnszBlnzJqlA5fCYUhvI9/iKBJpz18fDV8
	 zQMuL7FznF1XCAIjuqkVa09mGVSyCnrYqslWCckJFjZ+CuvHvhYvEw/TUs9wPGy7alnG/
	 ubsXp2jsbuM7HGmTzRxF7q7/izOsUVKBWmx42SDoQvVmyen/GjZJJMiUUZtYWpb5hVLbT
	 uoHq1txtt9mkl7vzKmXgOOlB4VHPpAyeAMtk/oaF0/RGmbmrlQ98m3pOW6xenz7mrMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNyo8eCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1D0606C1B5;
	Thu, 10 Dec 2026 07:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNyo8eCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7A311F00A10;
	Thu, 10 Dec 2026 07:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888990;
	bh=QppFVIoMzz9aRbmo/qpR+PUNcNNiK0r9d3gWfDzaBJU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nNyo8eCO/sEAP6iwIyUDZkkjdMBJzLfFYaeZhrnwmhQdKGuxO8Xt+FyyRZX9nba5M
	 qiL/1qC+CeXMbgwfXMMoBUbkeK/AEw4zsjgD+ZMKLYUIXlmQCMqrwXAASNXVL0AtbQ
	 8WunmnM/03wu9nRDKbHuuWzIKhczVxNoI+I1+KZUQ8oV4b0rc4wnTW4IFu+MALNOys
	 niG5OsmA6NPGcb2pWnEFXhlsTk/uZf2V++nMp0XLrBjw55M8DqE3MzOyeVIDkNlSB3
	 KFYzqyV1Mg/QyRv5eVmzBOrTAqXMwNqWrf5VvZPEtGkFdYK92sTe/4qMaNOVjkwdAd
	 g8ZT3YK8Q2vZA==
Message-ID: <sashiko-outbox-260443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 14/17] PCI: rcar-gen4: Route Root Port PME and
 bandwidth notifications
Reply-To: sashiko-reviews@lists.linux.dev
To: "Koichiro Den" <den@valinux.co.jp>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210072951.3662349-15-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
 <20261210072951.3662349-15-den@valinux.co.jp>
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
Date: Thu, 10 Dec 2026 07:49:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: rcar-gen4: APP MMIO in
  rcar_gen4_pcie_app_irq_sync_locked() when reset
--

commit 515e400fb00f4de850eaabf53fb1c4d8b2ffac30
Author: Koichiro Den <den@valinux.co.jp>

PCI: rcar-gen4: Route Root Port PME and bandwidth notifications

This commit routes Root Port PME and link bandwidth notifications from
intreq_pcim_sub ("msi") to the virtual Root Port IRQ, enabling them in
PCIEINTSTS0EN while the Root Port IRQ is unmasked and adding their
MSI-form latches to RP_LATCHED_MASK.

> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/co=
ntroller/dwc/pcie-rcar-gen4.c
> index 82b82e1d75310..a930aa13130bc 100644
> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c

[ ... ]

> @@ -579,7 +590,7 @@ static void rcar_gen4_pcie_app_irq_sync_locked(struct=
 rcar_gen4_pcie *rcar)
>  	lockdep_assert_held(&rcar->app_lock);
> =20
>  	val =3D readl(rcar->base + PCIEINTSTS0EN);
> -	val &=3D ~(MSI_CTRL_INT | RP_AER_MASK);
> +	val &=3D ~(MSI_CTRL_INT | RP_AER_MASK | RP_SUB_MASK);
>  	/*
>  	 * Note that rcar->rp_events_armed is not checked here because device
>  	 * removal may still need iMSI-RX interrupts after Root Port events have
> @@ -589,6 +600,8 @@ static void rcar_gen4_pcie_app_irq_sync_locked(struct=
 rcar_gen4_pcie *rcar)
>  		val |=3D MSI_CTRL_INT;
>  	if (rp_events && rcar->rp_irq_enabled && rcar->aer_irq > 0)
>  		val |=3D RP_AER_MASK;
> +	if (rp_events && rcar->rp_irq_enabled)
> +		val |=3D RP_SUB_MASK;
>  	writel(val, rcar->base + PCIEINTSTS0EN);
> =20
>  	val =3D readl(rcar->base + PCIERSTSTSEN);

[Severity: Medium]
Can rcar_gen4_pcie_app_irq_sync_locked() access PCIEINTSTS0EN and
PCIERSTSTSEN while DW_PCIE_CORE_RST is asserted and dw->core_clks are
disabled?

If dw_pcie_resume_noirq() fails (for example, when
dw_pcie_wait_for_link() times out), its error path calls
rcar_gen4_pcie_common_deinit(), leaving DW_PCIE_CORE_RST asserted and
dw->core_clks disabled.

Immediately afterward, dpm_resume_noirq() calls resume_device_irqs(),
which reaches rcar_gen4_pcie_rp_irq_unmask() ->
rcar_gen4_pcie_app_irq_sync_locked() if rcar->rp_irq was masked during
suspend.

Accessing these registers while the controller is in reset and unclocked
can cause an SError or bus hang.  Tracking whether the controller is
initialized under rcar->app_lock and skipping the MMIO sync while powered
down (re-syncing on the next host init) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210072951.3662=
349-1-den@valinux.co.jp?part=3D14

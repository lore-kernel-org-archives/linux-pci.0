Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889641;
	b=CjnZpbVJZhe3mHMzNCdiUmOPoS9fmQ6fHsmlOKUIGdvsBb+3GHPoIAUWYi7hYfIu0m+q
	 VmsI8ErQCAp0vC0HxtGpsm/uwn4DHasM4bHORg+kHhbLS2JPKT5GGW59vfisG1zWGS2CU
	 D7/21aCDIzxYWxhqH8RukmEi6HJppCpDPf5uq1fYi1n+AX+UofoYUGDXbvdbxsKb2M1vO
	 gsdab3jADbpcOiMWtbP/cQztKTnvcy72IKDOXHo8JNsT4IfOwU2K7+EDS6Id5sB6pifa7
	 M2KSB5rjV6JLwxSSimUBVai0vGkujHZQHu8uemEXkTsAYVz/lxLpN4xRRzQYW0QybbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YFhaQ5xHeuuYn5jmHqhED9FfUJLUAXcyyNcR7xNT3I8=;
	b=LWegA/OJxu/PDbYAqGBtd0hBFTzdjkeoSYuE87KFLmQafVexo+v43XEaTOhpA3zLqbL1
	 Lt3gOBK4Hq1TVR0HIayScREH97YjDztNjV19gPOnBGOJQElli6R2KOWRlVAreu+m+waVG
	 Uk2dQl2Rzzwkd7f0FYxw9G87psGpIH7d7b93uxM4dHBKMGpvK7QqE8lY0G5D6qGH9lyCp
	 kil8QyHvmi7YmfgF+E28g9AzC3XGsJ+vw2II8rka1OM875Gi/kdjmw88fxm7B4lYukD/w
	 Q/4HaWs/FCayYCNFb8gRLlgX1Nhy/wU1YCGHf7A9aUGqvJmxKCq3jkxRMgjsS6b4WgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+JGWLlx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264B6606A31A;
	Thu, 10 Dec 2026 08:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+JGWLlx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687891F0092B;
	Thu, 10 Dec 2026 08:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889640;
	bh=YFhaQ5xHeuuYn5jmHqhED9FfUJLUAXcyyNcR7xNT3I8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P+JGWLlx/ViHgYGIq9DMf/PVI+/fYBaVaMIviykpL40yGjaDV8ZLIRzkxWyLfPcuC
	 KLXfrsydDrGZH26cGMfa273DYGjCtCn5fXCo4EVAd7fUZNFB7UOThcANx4xfFmYXul
	 V2r9WEvSAWFQCcJURvLWLiXJl8KTi1B1/tH64mgKGVgF3fovRpo6gTIt9SHWcIRXay
	 F4Sz15phLLZ5YCIz0nxGdlCkjGKVHQQDixbUfJ7X8wHmV85r0/bdrbLKtCNk7xuSkm
	 gV2b+Tn09Try3wxcv7DkOSqwZn+FH6mt4yURKDeDHV3t0nCgybcpjF0zXirOUwMJMf
	 elSIMowV7JfIQ==
Message-ID: <sashiko-outbox-260458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 13/17] PCI: rcar-gen4: Route Root Port AER to a
 virtual Root Port IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Koichiro Den" <den@valinux.co.jp>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210072951.3662349-14-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
 <20261210072951.3662349-14-den@valinux.co.jp>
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
Date: Thu, 10 Dec 2026 08:00:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] PCI: rcar-gen4: rcar_gen4_pcie_quiesce_irqs() misses child
  rp_irq threads
- [Medium] PCI: rcar-gen4: APP MMIO access in rp_irq mask/unmask while
  in reset
--

commit 3a39f69e015ca96ac5c969127fd1f5e458ce4435
Author: Koichiro Den <den@valinux.co.jp>

PCI: rcar-gen4: Route Root Port AER to a virtual Root Port IRQ

This commit hides the Root Port MSI/MSI-X capabilities and routes Root
Port AER notifications from the optional "aer" platform interrupt to a
virtual Root Port INTx IRQ shared by PCIe port services.

> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/co=
ntroller/dwc/pcie-rcar-gen4.c
> index c8523664ed697..82b82e1d75310 100644
> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c

[ ... ]

> @@ -769,6 +794,162 @@ static void rcar_gen4_pcie_rp_events_disarm(struct =
rcar_gen4_pcie *rcar)
>  	cancel_work_sync(&rcar->link_down_work);
>  }
> =20
> +static void rcar_gen4_pcie_rp_irq_mask(struct irq_data *d)
> +{
> +	struct rcar_gen4_pcie *rcar =3D irq_data_get_irq_chip_data(d);
> +
> +	guard(raw_spinlock_irqsave)(&rcar->app_lock);
> +	rcar->rp_irq_enabled =3D false;
> +	rcar_gen4_pcie_app_irq_sync_locked(rcar);
> +}
> +
> +static void rcar_gen4_pcie_rp_irq_unmask(struct irq_data *d)
> +{
> +	struct rcar_gen4_pcie *rcar =3D irq_data_get_irq_chip_data(d);
> +
> +	guard(raw_spinlock_irqsave)(&rcar->app_lock);
> +	rcar->rp_irq_enabled =3D true;
> +	rcar_gen4_pcie_app_irq_sync_locked(rcar);
> +}

[Severity: Medium]
Can rcar_gen4_pcie_rp_irq_mask() and rcar_gen4_pcie_rp_irq_unmask()
access APP MMIO registers while the controller is held in reset with
core clocks disabled?

If dw_pcie_resume_noirq() fails, rcar_gen4_pcie_common_deinit() asserts
DW_PCIE_PWR_RST and DW_PCIE_CORE_RST and disables dw->core_clks.  Any
later port-service unbind or shutdown (pcie_portdrv_shutdown() ->
free_irq()) then calls irq_shutdown() -> rcar_gen4_pcie_rp_irq_mask().

Both callbacks unconditionally call rcar_gen4_pcie_app_irq_sync_locked(),
which reads and writes PCIEINTSTS0EN and PCIERSTSTSEN.  Touching those
APP registers while in reset with clocks off risks a bus hang or SError
on R-Car Gen4 and Gen5 SoCs.

Guarding the rcar_gen4_pcie_app_irq_sync_locked() call on
rcar->rp_events_armed && !rcar->reinit_pending avoids APP MMIO accesses
while keeping rcar->rp_irq_enabled in sync for re-arming.

[ ... ]

> @@ -869,6 +1057,8 @@ static void rcar_gen4_pcie_quiesce_irqs(struct rcar_=
gen4_pcie *rcar)
> =20
>  	/* The MSI status lives in DBI; keep the handler away during the reset.=
 */
>  	disable_irq(rcar->msi_irq);
> +	if (rcar->aer_irq > 0)
> +		disable_irq(rcar->aer_irq);
>  }

[Severity: High]
Does rcar_gen4_pcie_quiesce_irqs() leave threaded handlers on
rcar->rp_irq running during a Root Port reset?

rcar->aer_irq uses IRQF_NO_THREAD, so disable_irq(rcar->aer_irq) only
waits for rcar_gen4_pcie_aer_irq_handler() and does not drain IRQ
threads on rcar->rp_irq (aer_isr() on all kernels, plus force-threaded
primary handlers under PREEMPT_RT or threadirqs):

CPU0 (link_down_work)             CPU1 (aer / rp_irq)
                                  rcar_gen4_pcie_aer_irq_handler()
                                    generic_handle_domain_irq()
                                      aer_irq() -> IRQ_WAKE_THREAD
rcar_gen4_pcie_reset_root_port()
  rcar_gen4_pcie_quiesce_irqs()
    disable_irq(rcar->aer_irq)
  rcar_gen4_pcie_common_reinit()
    rcar_gen4_pcie_reset()
      assert DW_PCIE_PWR_RST
                                  aer_isr() (IRQ thread)
                                    is_error_source()
                                      pci_bus_read_config_dword()
                                        <-- DBI access during reset

aer_isr() reads Root Port config space with only pci_lock held,
bypassing the link-down check in rcar_gen4_pcie_rp_irq_dispatch().  DBI
access after link down can hang the host on R-Car S4, and DBI access
while DW_PCIE_PWR_RST is asserted or settling causes an SError on V4H.

Note that calling disable_irq(rcar->rp_irq) directly here would deadlock
when aer_isr() itself invokes pcie_do_recovery() ->
rcar_gen4_pcie_reset_root_port(), so synchronization or DBI gating will
need to account for that path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210072951.3662=
349-1-den@valinux.co.jp?part=3D13

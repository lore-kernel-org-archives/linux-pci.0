Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889225;
	b=DY9zRn0icfYm6ucq/A0sG8KefvNAsxM3kdzlz1Ubjd1TGrjLZ7bMOBVBrAGVWJj5Q2vg
	 alQGkyZHMY7fltWefr0jqvNVc93nJ3VJj208dFFXFxcG8iJfmOGaTBaawOruUjpfvy6E4
	 RAOIOBSziOQd2YpNjIKyMZBw9UjnFVXWVgFJHLK4I0IFDUNK7XHt7weDoXHbnpqW3QQTO
	 O+zZrbHW9nOWZsNm8/pUnTp6soKbVvlRwE9AQ60RfrTPGGt4kcqTfSIY8n1peoSQQx+Ml
	 pTZZIsHxVBzOGiA8hEJWrzM0qmwFM4sVZNjxf0TukSniY4kVLsSzSVJqPXDYTFX6AQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4MDBl1E9bZjhaxzJMMOGOnmf1TGCqbON8Whuy/TC2Yk=;
	b=EmG6aTmdxCAdOcbj34H5zzHqPSsYMcUXRdRbtIqxNUTLv8j7C+aSA2AW3ZKjloL2toP2
	 nsPRYYLagBjbCcwvzynXJc4HLJdqQBdYNVGLi9YRdo0iCGqtfdqGuke4D46N1iepfWsXh
	 hGyOLLXj+Rb+J08u09X9mcFvf+iQ1EIvQGgwaYlClumq31Ny3AFYzoLJNyYnB0fo9NDqd
	 2spSgeFSr03Icy7rh1sUVBCS9N6/ZUeAxnZUnW5NIRvt90CPsbb5+gra+BQYHxeIFl/mo
	 ErDZfhuW77J/t7ND7vMIEPwUtl6/YKVeSL8VEs68hEeGUIA0/LBtPsXQChA6Xo+oEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asHcUAyx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F864606A31A;
	Thu, 10 Dec 2026 07:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asHcUAyx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C768F1F00936;
	Thu, 10 Dec 2026 07:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889225;
	bh=4MDBl1E9bZjhaxzJMMOGOnmf1TGCqbON8Whuy/TC2Yk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=asHcUAyxRQbCZ5abqM+QsnJO2R4i5DAO2VHO3enqo/4QTNYP+Fv6Btx7CswolmOUw
	 MLP3AHWYTXvRL06TqqpuBFkcc39oN2z+bPG5nP+C09nRNXr8Kovd+K7MyjNNAZYZVy
	 hqYoVo8UTZuVJRU5yx5JBbDEzLkNhp7BZCqaffM7cm3fQuVZGIM3FIvqhquIxNwx7b
	 4lBWOWaGekZ0NJaqH5hJ01Ab4IkpuI23ZO72i4me1nOLDIgH3Z6pQ3Gak1iNsbntJ8
	 skdGpvfysCxykdnXSXbMrMy343oKP4BSOf9kycG69P8dN2dDUoenUwHqtjgBav150O
	 QlO75vJK1D0Ww==
Message-ID: <sashiko-outbox-260446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/17] PCI: rcar-gen4: Recover the Root Port on link
 down
Reply-To: sashiko-reviews@lists.linux.dev
To: "Koichiro Den" <den@valinux.co.jp>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261210072951.3662349-13-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
 <20261210072951.3662349-13-den@valinux.co.jp>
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
Date: Thu, 10 Dec 2026 07:53:44 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] PCI: rcar-gen4: pre-reset DBI access in link-down work risks
  R-Car S4 hang
- [Medium] PCI: rcar-gen4: reinit_pending can stay stuck true after
  link-down recovery
- [Medium] PCI: rcar-gen4: TOCTOU race in
  rcar_gen4_pcie_link_down_work() causes bus UAF
- [Low] PCI: rcar-gen4: unconditional lock in
  rcar_gen4_pcie_handle_link_down()
--

commit eda0daa67f72e2c032f821e1f27f21964c60db09
Author: Koichiro Den <den@valinux.co.jp>

PCI: rcar-gen4: Recover the Root Port on link down

This commit detects latched PCIe link-down reset requests in the R-Car
Gen4 interrupt handler before DBI is accessed, masks the APP interrupt
sources, and schedules a freezable work item to recover or reset the
Root Port.  It also arms and disarms Root Port events around enumeration,
teardown, and suspend/resume, aborting suspend while recovery is pending.

> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/co=
ntroller/dwc/pcie-rcar-gen4.c
> index 78ad454083d08..c8523664ed697 100644
> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c

[ ... ]

> @@ -615,6 +651,50 @@ static int rcar_gen4_pcie_host_msi_init(struct dw_pc=
ie_rp *pp)
>  	return ret;
>  }
> =20
> +/*
> + * Consume a latched reset request and start recovery. Returns true if D=
BI
> + * must be left alone: a request was just consumed or recovery is pendin=
g.
> + */
> +static bool rcar_gen4_pcie_handle_link_down(struct rcar_gen4_pcie *rcar)
> +{
> +	u32 status;
> +
> +	guard(raw_spinlock_irqsave)(&rcar->app_lock);
> +
> +	status =3D readl(rcar->base + PCIERSTSTS) &
> +		 readl(rcar->base + PCIERSTSTSEN) & LINK_DOWN_RESET_MASK;

[Severity: Low]
Can this avoid taking rcar->app_lock and reading PCIERSTSTSEN on the
steady-state fast path?

When pp->use_imsi_rx is enabled (on DTBs without msi-parent or msi-map),
rcar_gen4_pcie_msi_irq_handler() calls this on every endpoint MSI
interrupt.  In steady state, reading PCIERSTSTS and checking
READ_ONCE(rcar->reinit_pending) before taking app_lock would avoid the
per-MSI spinlock and second APP MMIO read.

> +	if (status) {
> +		/* The sources are only enabled while armed with no reinit pending. */
> +		rcar->reinit_pending =3D true;
> +		rcar_gen4_pcie_app_irq_sync_locked(rcar);
> +		writel(status, rcar->base + PCIERSTSTSCLR);
> +		/* Keep recovery outside device suspend/resume. */
> +		queue_work(system_freezable_wq, &rcar->link_down_work);
> +	}
> +
> +	return rcar->reinit_pending;
> +}

[Severity: High]
Can scheduling link_down_work immediately still issue DBI reads inside
the ~300 us post-link-down hazard window on R-Car S4?

On SMP, the worker can run well within 300 us and enter
pci_host_handle_link_down() -> pcie_do_recovery().  Before
reset_subordinates() resets the controller, pcie_do_recovery() runs
pci_pm_runtime_get_sync() and report_frozen_detected() across the
hierarchy.

If the Root Port or a downstream device is runtime-suspended (or an
error_detected() callback accesses config space), Root Port config
accesses hit DBI directly, and downstream config accesses call
rcar_gen4_pcie_link_up() -> dw_pcie_link_up_debug_check() ->
dw_pcie_readl_dbi(pci, PORT_LINK_DEBUG1) because RDLH_LINK_UP and
SMLH_LINK_UP stay latched in PCIEINTSTS0.  Issuing those DBI reads
within ~300 us of link down can hang the R-Car S4 host.

> +
> +static void rcar_gen4_pcie_link_down_work(struct work_struct *work)
> +{
> +	struct rcar_gen4_pcie *rcar =3D
> +		container_of(work, struct rcar_gen4_pcie, link_down_work);
> +	struct pci_host_bridge *bridge =3D rcar->dw.pp.bridge;
> +	struct pci_dev *port;
> +
> +	/* Serialize the absence check and controller reset against rescans. */
> +	pci_lock_rescan_remove();
> +	port =3D pci_get_slot(bridge->bus, PCI_DEVFN(0, 0));
> +	if (!port)
> +		bridge->reset_root_port(bridge, NULL);
> +	pci_unlock_rescan_remove();
> +
> +	if (port) {
> +		pci_host_handle_link_down(port);
> +		pci_dev_put(port);
> +	}
> +}

[Severity: Medium]
Can rcar->reinit_pending stay stuck true if pci_host_handle_link_down()
returns without calling bridge->reset_root_port()?

Inside pci_host_handle_link_down() -> pci_host_reset_root_port() ->
pci_bus_error_reset() -> pci_reset_bridge(), bridge->reset_root_port()
is skipped with -ENOTTY if any downstream device has
PCI_DEV_FLAGS_NO_BUS_RESET set (failing pci_bus_resettable() in
pci_bus_reset()), or if concurrent Root Port removal cleared
port->subordinate.

When that happens, rcar->reinit_pending is never cleared, leaving
MSI_CTRL_INT and LINK_DOWN_RESET_MASK permanently masked and causing
rcar_gen4_pcie_suspend_noirq() to permanently reject suspend with
-EBUSY.  Checking rcar->reinit_pending after pci_host_handle_link_down()
and falling back to bridge->reset_root_port() would prevent the
controller from wedging.

[Severity: Medium]
Does dropping pci_rescan_remove_lock before pci_host_handle_link_down()
leave a use-after-free race on port->subordinate?

Holding a reference on port keeps struct pci_dev alive, but does not
prevent a concurrent sysfs removal from freeing port->subordinate while
pcie_do_recovery() walks the bridge without pci_rescan_remove_lock or
pci_bus_sem:

CPU0 (kworker)                    CPU1 (sysfs remove)
rcar_gen4_pcie_link_down_work()
  pci_lock_rescan_remove()
  port =3D pci_get_slot(...)
  pci_unlock_rescan_remove()
                                  pci_stop_and_remove_bus_device_locked()
                                    pci_remove_bus_device(port)
                                      pci_remove_bus(port->subordinate)
                                        ... -> kfree(bus)
  pci_host_handle_link_down(port)
    pcie_do_recovery(port, ...)
      pci_walk_bridge(port, ...)
        pci_walk_bus(port->subordinate, ...)  <-- use-after-free
                                      port->subordinate =3D NULL

If port->subordinate becomes NULL between the pci_pm_runtime_get_sync
and pci_pm_runtime_put walks in pcie_do_recovery(), the runtime PM
reference count on the Root Port also becomes unbalanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210072951.3662=
349-1-den@valinux.co.jp?part=3D12

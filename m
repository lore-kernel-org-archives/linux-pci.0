Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023712;
	b=m9FCb6j3Gu7mKjNZC28HUqbIMW7Q6ijrBE8MXhfSKwqRwR7KA8PEvyy+ZgQInYJl4prZ
	 /nc6FUAsIlcmi1HCGZbdkeVeXIpo7jxyEqrunKwxEW34Mg77nbfS7XoE3gUEJ0SvAjVVc
	 FQiuEZSXWZP9Wd5fcQ5Hv8JJzBkfiwdqPZ5jMsghV2NPshyCP/OvKUckiNerJDagUNkuw
	 JTF8rkpbPQrROYJJHWYTesRavRB0Q0GaEWjBnLdYzXAKSL+84KJfgeEJklJkvNtGoNMqm
	 fD6H3BjnZBTxLR1h6e4GxEGW8iZANJ1WtyEZXTuIdhMsOgvsqNOEBQ47r4sORwHPPlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=BrL0g3iq49QcnBweZbuE0kIvG/PGNu1I9yv6x6jnd38=;
	b=euP/b7QR/T686NOLsOjZJBNQhU1cN2oLwvyYLsNQE/CdgpwQhenLxdykGVwlP6hloHUi
	 FymQV4eJH8LLpjrPLvI9+KYCQ/zjlHDzFpvGbwH8T0cR1rAjPMvA4TLWj2ks8+o8vDFxs
	 hkhlqTIzW17/5gnbzTRyTYy0Gin4clrqDNGeCkJafhdnZECv2DjccZV6Ui6zGtTb1mJgT
	 wJ8WDnR0RfPHrVOgeUKZREav9jP7eoRTxbuixFxEdxr9Cd6HH+JnjuId37t/lBIrO0RvY
	 Ud2v1nipS500ZPD+J/PIwEusMKblnY7R6nFs+v909RuHvYsWn7zu3lM8Y+evPIWUCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2MC6Abm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526C6606A332;
	Mon, 30 Nov 2026 07:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2MC6Abm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A783C1F00924;
	Mon, 30 Nov 2026 07:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796023711;
	bh=BrL0g3iq49QcnBweZbuE0kIvG/PGNu1I9yv6x6jnd38=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W2MC6Abm1AKNDCnWHMtJBaYpHAuP/tZNZwVq/wQPPocL+YxulPay51owR8QeXv/VT
	 lfJTa4oakR0QUgMLTQu8bvikSeQcc/f1O4APYLHUQy3wdB7m7eEGNuIwxeDkUsRybz
	 mGV3C8vKs6C8n3NAcQcEiuJRkDLWGv/j8k3u/Y5OXAr02g4+l6/REjSfzZLxjLMHlA
	 wHs872zBQ91mG1ZCxaz4MD/mWoAERrr3+Qvovg65Q/83zuwCbAfU7WbeWpGY7QJoo5
	 F6VT9OIvDGUIoXDUbZ7gwXFA081rsKzjrLWhqBhPWCockIms0YtMLEzuQs6y5CmGS6
	 JSkPZZ+Ng6RBw==
Date: Mon, 30 Nov 2026 12:58:22 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Claudiu Beznea <claudiu.beznea@kernel.org>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
	bhelgaas@google.com, p.zabel@pengutronix.de, geert+renesas@glider.be, 
	magnus.damm@gmail.com, claudiu.beznea@tuxon.dev, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	John Madieu <john.madieu.xa@bp.renesas.com>, Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: Re: [PATCH v7 13/14] PCI: rzg3s-host: Re-enumerate the bus on PCIe
 link-state changes
Message-ID: <aw0j5Q5ibW-oacyI@debian>
References: <20261019065025.2146539-1-claudiu.beznea@kernel.org>
 <20261019065025.2146539-14-claudiu.beznea@kernel.org>
 <179562719476.5580.14610373538848505541.b4-reply@b4>
 <2618cc81-4594-4ecb-8dda-acb3ab7fafaa@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2618cc81-4594-4ecb-8dda-acb3ab7fafaa@kernel.org>

On Thu, Nov 26, 2026 at 07:40:41PM +0200, Claudiu Beznea wrote:
> 
> 
> On 11/25/26 19:19, Manivannan Sadhasivam wrote:
> > On 2026-10-19 09:50 +0300, Claudiu Beznea wrote:
> > > From: John Madieu <john.madieu.xa@bp.renesas.com>
> > > 
> > > The RZ/G3{E, S}, RZ/V2{H(P), N} PCIe controllers do not expose the
> > > standard PCIe Slot Capability registers, so the generic pciehp driver
> > > cannot be used. The only link-state signal the hardware provides is the
> > > DL_UpDown bit in the PEIS0 event status register, which is raised on every
> > > Data Link layer up/down transition.
> > > 
> > > Enable DL_UpDown in PEIE0 and hook up an interrupt handler so the driver
> > > can react to link-state changes: a device that trains after boot gets
> > > enumerated, and a device that disappears on link loss is removed. This
> > > provides hotplug-like behavior without the PCI hotplug core, which is
> > > unavailable for the reason above.
> > > 
> > > On a DL_UpDown event the handler acks the W1C status bit and inspects
> > > PCSTAT1.DL_DOWN_STS:
> > > 
> > > - Link up: re-run max link speed negotiation, wait for the link to settle
> > >    and rescan the root bus. To cover the case where the device is replaced
> > >    or removed while the system is suspended add the
> > >    rzg3s_pcie_device_replaced(). It reads the vendor ID, device ID,
> > >    revision ID and class code of the device behind the root port and
> > >    compares them against the values cached in the corresponding
> > >    struct pci_dev, along with the Device Serial Number cached in
> > >    struct rzg3s_pcie_host::con_dev_dsn, mirroring pciehp_device_replaced().
> > >    If the device is detected as replaced (or no longer present),
> > >    pci_dev_set_disconnected() is called for all the devices on the bus
> > >    below the root port, so that the teardown of the old devices does not
> > >    end up accessing the newly connected device, and the devices are then
> > >    removed. If a link up/down cycle occurred while devices are on the bus
> > >    (fast link transitions coalesced into a single DL_UpDown event), the
> > >    devices are removed and re-enumerated even if the connected device did
> > >    not change.
> > > - Link down: walk the bus in reverse and pci_stop_and_remove_bus_device()
> > >    each child.
> > > 
> > > Both paths take pci_lock_rescan_remove() to serialize against the PCI
> > > core.
> > > 
> > > Link events are processed only after the controller has been fully
> > > initialized.
> > > 
> > > Add rzg3s_pcie_pm_notifier() to avoid the link event interrupt interfering
> > > with the suspend/resume of the other PCIe devices in the topology, and to
> > > avoid deadlocks caused by pci_dev_lock() being taken from the link event
> > > handler while suspend/resume is in progress. The notifier disables the link
> > > event interrupt before suspend and enables it and rescans the bus, on
> > > resume, to pick up devices that may have been plugged or unplugged while
> > > the system was suspended. struct rzg3s_pcie_host::started was added to
> > > avoid touching the controller registers in case the resume failed.
> > > 
> > > While at it, make probe tolerant of an absent device. Previously, if the
> > > link failed to come up during rzg3s_pcie_host_setup(), probe tore the
> > > controller back down and failed. Ignore the timeout returned by
> > > rzg3s_pcie_wait_for_link_up(), leave the controller and refclk running,
> > > and let the link-up path enumerate the device once it appears.
> > > 
> > 
> > This patch is doing too much things at once which makes it hard to follow.
> > I can easily say that you've combined 4-5 patches into one.
> 
> If doing otherwise different bits of this functionality will not work as
> expected. E.g., I you are referring to the code behind
> rzg3s_pcie_device_replaced() and/or rzg3s_pcie_pm_notifier(): these were
> pointed out by Sashiko and I tried to address them. W/o these the
> functionality that the patch tried to cover will not fully work for suspend
> to RAM. I tried to avoid sets like:
> 
> patch 1: add functionality X
> patch 2: address corner case Y for functionality X
> 

Why don't you have patches addressing the corner cases in preparation of the
functionality first?

> > And even worse, you
> > add code to remove devices in this patch and add recovery in the next patch.
> 
> This split was requested by you in the previous review round:
> https://lore.kernel.org/all/a7koqtuhya3psx7mmest3io5h775jxscivumouv64kbu23pssv@xkkqondobxui
> 

I'm not complaining about the split, but just the fact that you are removing the
devices despite recovering the link.

> Please let me know if I misunderstood your request.
> 
> > If
> > you are recovering the link, why do you need to throw the devices away?
> 
> The controller don't support native hotplug, but has only IRQ support for
> link up/down events. The idea behind this work was to treat the IRQ link
> up/down events as hotplug events.
> 
> The .reset_root_port() was added since it was noticed that on RZ/G3S, the
> NVME connected to PCIE_SLOT don't work after a link down/up sequence w/o it.
> 

Ideally, I would expect the link to retrain in the event of LDn and bring back
the devices to working state again. I don't like removing the PCI devices and
adding them back. If you look at existing drivers supporting reset_root_port()
callback, none of them do these.

But that being said, there is an inherent race in this approach. Since the
recovery happens behind the back of the PCI client driver, it doesn't know when
not to poke the device. So if the driver tries to access the device when
recovery is being done (or before), then it can result in completion timeouts.
For addressing this issue, we need a callback that tells the drivers to quiesce,
but adding such callback is a separate discussion.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

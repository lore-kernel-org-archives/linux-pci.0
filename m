Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626193;
	b=xGPe/Z2XCmOIprTEHx7A5Lygt24LfW4zH3m+BTGGRjekOcochi4jz8+hEyXIxzOfqrx5
	 NkuEfBkvSXyyTtk3zFsgTERGuCNxstfVqMwKaIqe7PfI+eefaYSbR53SKvFcc4DXGq5TC
	 XGkLroG6SZQmKaHg3lhnTJwIgAzpnchUZWZLlCqQAEYtwIjFliFS06hNd80r60djDIeK/
	 KEumGKb52gSYDWSj7sVuvDXGe1HfHDgyv/3lqnQ8UviygSlws5UOkWhXMbu49jj+Wne7o
	 0ETjUCMUWSE+Z3nn66ExZ8kDZJ+n/5+WxXrRrE4HVDe6cc1iqnNTcnND5rJpPpAbwMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WEQ0TenD5djTQIVlBtlIdqVlXYBhiheosQnyoj595ok=;
	b=jeFxqlSjUHcIPkotjfgC0DR6UHgv36LjprcUdoDCWCkrHuEm2mJao1b89eF2jpHhwmG5
	 IRhGEFO0C3EcZSXaa7ljxrDhuT7H+ZBWj5Mq++p3+5b16xuQMZx/7/JfATPW1OttBpmUZ
	 SDBatyB1DH5NCK4+HBXaC4kyTKkBPJYtAka5wCRNrwhzaqQvYXQsUbqpsmD7Ey/63CHVV
	 9nyH1AwzGf21NEYY7e8pA9jdHDkqVlHvjBaaFAaRQHEi/ZAA7aRVVyhGoHPibK2hi5mGM
	 MEzWx/W79AfqRA1TxSIR+gcbwIzvPloYGqXR4TaZBYm0njRpw+4If9bK1y9Bh0GM8eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcaxUiBF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA7D606A32E;
	Fri, 18 Dec 2026 20:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcaxUiBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90C5E1F000DB;
	Fri, 18 Dec 2026 20:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797626193;
	bh=WEQ0TenD5djTQIVlBtlIdqVlXYBhiheosQnyoj595ok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BcaxUiBFroXHgMSh+WC2EHbNl+fu0Hj7vRCYCMvSg9k4QlGMkH56ieLWp6549BrxS
	 xRynTuA9YCeoZbWMl7+ct5mfPf+G9dlPFCrAXJU/q5fOFh1idfynmrHVerSTE/ZDC3
	 H6eyHsvychh9Y2eRiCOkHNB64oPatCNQOXwt4ZD0UDeKLjPF3wPDp1ix3haj8Pqf26
	 OmlqgnBB/SScEUiaXauX3LL5M6bTrTEy95cCDubfbnX6xBB34iRgJf3hJJU3knKoWR
	 SdtTBTsXOHs7PnJu3QL2bwEOkF20AmkCQpA3ZBvaSeF8ZGSOMxClBjtLloB81E0o+T
	 5nfj2e9N5kAeg==
Message-ID: <sashiko-outbox-278645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] PCI: Extend link-up delay for AMD Pensando
 Vulcano upstream port
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brett Creeley" <brett.creeley@amd.com>
Cc: linux-pci@vger.kernel.org, kvm@vger.kernel.org
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com>
 <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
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
Date: Fri, 18 Dec 2026 20:36:33 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] PCI/DPC: pci_dpc_recovered() 4 s timeout breaks 20 s
  link_up_delay recovery
- [Medium] PCI: bridge->link_up_delay set for Pensando Vulcano never
  cleared on removal
- [Medium] PCI: 20s link_up_delay amplified to 40-60s in
  pcie_failed_link_retrain()
- [Low] PCI: data race on bridge->link_up_delay during hotplug and
  concurrent resets
- [Low] PCI: fixed msleep(1) loop polls pci_lock for 12-20s with
  Pensando link delay
--

commit fadf1315cd0cfb88066b5cb2895970ce14b3be57
Author: Brett Creeley <brett.creeley@amd.com>

PCI: Extend link-up delay for AMD Pensando Vulcano upstream port

This commit adds a PCI final fixup for the AMD Pensando Vulcano upstream
port (1dd8:1478) that sets link_up_delay to 20000 ms on its upstream
Downstream Port so link-up waits cover ~12-second SoC resets.

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index 2fae23f656914..138211d6c85df 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -6626,6 +6626,21 @@ static void pci_fixup_d3cold_delay_1sec(struct pci=
_dev *pdev)
>  }
>  DECLARE_PCI_FIXUP_FINAL(0x5555, 0x0004, pci_fixup_d3cold_delay_1sec);
> =20
> +/*
> + * The link to an AMD Pensando Vulcano 800 AI NIC can stay down for up to
> + * ~12 seconds after the card's SoC is reset.  The wait for it happens o=
n the
> + * Downstream Port above the card, so set the delay there.
> + */
> +static void pci_fixup_pensando_link_up_delay(struct pci_dev *pdev)
> +{
> +	struct pci_dev *bridge =3D pci_upstream_bridge(pdev);
> +
> +	if (bridge)
> +		bridge->link_up_delay =3D 20000;

[Severity: High]
Does setting bridge->link_up_delay to 20000 ms break DPC coordination with
pciehp?

dpc_reset_link() holds PCI_DPC_RECOVERING across
pci_bridge_wait_for_secondary_bus() for up to 20 seconds, but
pci_dpc_recovered() waits with a hardcoded 4-second timeout:

drivers/pci/pcie/dpc.c:pci_dpc_recovered() {
    ...
	wait_event_timeout(dpc_completed_waitqueue, dpc_completed(pdev),
			   msecs_to_jiffies(4000));

	return test_and_clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
}

On a hotplug-capable Downstream Port during a ~12-second Vulcano reset under
EDR, pciehp_ist() times out in pci_dpc_recovered() after 4 seconds and falls
through to pciehp_handle_presence_or_link_change(), tearing down the slot
mid-recovery.

If PRSNT# remains asserted, pciehp also re-enumerates new devices
concurrently with pcie_do_recovery(), which then calls pci_pm_runtime_put()
on them and unbalances runtime PM.  When dpc_reset_link() later succeeds,
PCI_DPC_RECOVERED is left set unconsumed and can cause a subsequent
link-down or surprise removal to be ignored.

Should pci_dpc_recovered() factor pdev->link_up_delay into its wait timeout?

[Severity: Medium]
Is bridge->link_up_delay ever cleared when the Vulcano card is removed?

Unlike d3cold_delay, which lives on the downstream pci_dev and is queried
via pci_bus_max_d3cold_delay(), link_up_delay is stamped on the persistent
upstream Downstream Port and pci_destroy_dev() never resets it.

After hot-unplugging the card, any later presence or link event on that port
makes pciehp_ist() -> pciehp_check_link_status() -> pcie_wait_for_link()
stall for 20 seconds while holding ctrl->reset_lock, and any replacement
card inherits the 20-second timeout.

Storing link_up_delay on the child device and querying the subordinate bus,
or clearing it on removal, would avoid leaking the delay onto the bridge.

[Severity: Medium]
Can pcie_failed_link_retrain() multiply this 20-second delay into a 41 to 60
second stall while holding pcie_bwctrl_setspeed_rwsem?

pcie_wait_for_link_status() applies link_up_delay whenever active && !use_l=
t,
which also covers pcie_retrain_link(port, false).  On a Gen3+ port where
PCI_LINK_LBMS_SEEN is set, a failed 20-second wait in
pcie_wait_for_link_delay() immediately calls pcie_failed_link_retrain().

That invokes pcie_set_target_speed(..., false) -> pcie_retrain_link(port,
false), adding one or two more 20-second waits while holding the global
pcie_bwctrl_setspeed_rwsem for read and blocking pcie_bwnotif_probe() and
pcie_bwnotif_remove() on all other PCIe ports.

[Severity: Low]
Will extending pcie_wait_for_link_status() to 20 seconds cause excessive
polling and pci_lock contention?

pcie_wait_for_link_status() polls PCI_EXP_LNKSTA in a fixed msleep(1) loop
with no backoff across the 12 to 20 second wait.  On non-x86 hosts without
CONFIG_PCI_LOCKLESS_CONFIG (such as arm64), each of those thousands of
config reads takes the global IRQ-disabling raw spinlock pci_lock.

Adding exponential backoff to pcie_wait_for_link_status() (as in
pci_dev_wait()) would avoid tight polling over multi-second delays.

> +}
> +DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_PENSANDO, 0x1478,
> +			pci_fixup_pensando_link_up_delay);

[Severity: Low]
Is there a data race on bridge->link_up_delay when this runs as a
DECLARE_PCI_FIXUP_FINAL quirk during hotplug?

CPU0 (pciehp)                     CPU1 (DPC)
pciehp_configure_device()
  pci_device_add()
  up_read(&ctrl->reset_lock)
  pci_bus_add_devices()
    pci_fixup_final
      bridge->link_up_delay =3D     dpc_reset_link()
        20000;                      pci_bridge_wait_for_secondary_bus()
                                      if (dev->link_up_delay) <-- data race

pciehp_configure_device() releases ctrl->reset_lock before
pci_bus_add_devices() invokes pci_fixup_final under only
pci_rescan_remove_lock, while dpc_reset_link() reads link_up_delay twice
without READ_ONCE() or pci_rescan_remove_lock.

This can trigger KCSAN warnings and leaves a hotplug window where a
concurrent DPC reset sees 0 and times out after 1 second.  Using
DECLARE_PCI_FIXUP_HEADER (before publication) or WRITE_ONCE()/READ_ONCE()
would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-pci-lin=
k-up-timeout-v2-0-4a120cfcc83f@amd.com?part=3D3

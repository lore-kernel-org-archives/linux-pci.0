Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626193;
	b=zbQr4DXQalI47wblsTLEcNTf0Xg7DIt9/iEtsOBm+YcAIgBAoftVXFNDFT24lNazyMxw
	 LzLIGncOLPhXF/DZmJHS4A7zbkQXsUfYBnncGsN+K/hsFcqLnE+coZIfpqQ3BzCB4RGJv
	 lHtcGEQFuzVKFui5ImKKmYYhRqNPzZ3phPOIaeCPpxRVqoR6BeeFrfGQZxyDMbOQluHIM
	 WVag+GagXAaZo8Pnu/pJCx9HxOaVgJwJ81ozDq7ksejVBwFjgj/2SY1N8fRjG+XNCmnvg
	 0CjJLlQMg70+5wNvejY2reTFfFJ/Oua7rDB7E/AQDYGkcPGoT0Mc1osl+0FjaPapPgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NyLt5NfsmM8WyLntsj7OVEmG2Qg64re823SLdhX8/DA=;
	b=ovKAeq4Eg6MfvR1zvQzKrbTlmKDN+sA7NiZ9LoLm3+Q/UaNEqCE52gq9rcYypRS0Q071
	 MA73Ibpi/gwni+FciNRnqeBlszcp6m7/mpnI4j1Hwkvh0pZ/o5A/vtfAQKcXkVFo9C+gn
	 i4w1SYshvFGyFKAtcjBsxKouGT8YqFQuTxD9NKIuYPJVi6Aub4XSGYBM58aPHBrAS6ZOI
	 3lVxvGFpsdyybCNoC5wCZEGmyifePD7XwVpLT3DmLtJXKKqryNl+YByGrUR8a36uzbOKH
	 Gt0WLmnVoxm7Z2FY/dXf2xNoQqt2EEwFssGRmiz5dDw8BVTtyVii4Eb/ElWvv2lNTsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3989DXY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7DB606A32F;
	Fri, 18 Dec 2026 20:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3989DXY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04C681F000DA;
	Fri, 18 Dec 2026 20:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797626193;
	bh=NyLt5NfsmM8WyLntsj7OVEmG2Qg64re823SLdhX8/DA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e3989DXY6GwYiJrinlBXN6+YxHXPKsf5OrYHt9TgIiwQDezTwKsOZHkbM+rsSB9vB
	 FUhz6X3dJoU259HHftOIpla+yEWM1d5pxnikUOpSCrbLvHgSdlwl388deVkZOcG27o
	 MVFoi+ZKbFFKHX6aaxUEzACRcJ5dxPzd5SWkWCWL4C+2djy/ndl9OwuEISk75MpGNu
	 njPIbFD6FgN+J6xKgp5LNoTKEAgpeneoqb1jWNpAqH+hwEllUQ3CwoFyA9pWPZQpy4
	 aQbOeSJpuvNG7UJ1Q6NUrzmx9M3B5VaIAyWPJxraGDXOLhYQ3sWhvjVI5R+ocvAFpM
	 1BDuVkmASh66g==
Message-ID: <sashiko-outbox-278644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] PCI: Allow quirks to extend the link-up wait
 after reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brett Creeley" <brett.creeley@amd.com>
Cc: linux-pci@vger.kernel.org, kvm@vger.kernel.org
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-2-4a120cfcc83f@amd.com>
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com>
 <20261217-b4-pci-link-up-timeout-v2-2-4a120cfcc83f@amd.com>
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
Date: Fri, 18 Dec 2026 20:36:32 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] PCI/DPC: hardcoded 4 s timeout in pci_dpc_recovered() breaks
  link_up_delay
- [Medium] PCI: pcie_wait_for_link_delay() ignores link_up_delay without
  DLLLARC
- [Medium] PCI: zero d3cold_delay bypasses link_up_delay on secondary
  bus wait
- [Medium] PCI: pcie_wait_for_link_status() multiplies link_up_delay on
  retrain
- [Medium] PCI: Downstream Port link_up_delay persists stale after child
  removal
--

commit 5a5ad7e3798c7a76ce733e990fab9608aefa96cd
Author: Brett Creeley <brett.creeley@amd.com>

PCI: Allow quirks to extend the link-up wait after reset

This commit adds a link_up_delay field to struct pci_dev so quirks on a
Downstream Port can override the 1 s PCIE_LINK_RETRAIN_TIMEOUT_MS limit
when pcie_wait_for_link_status() waits for the link to become active.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index d12a793ea8560..4b6b4955217a2 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -4597,11 +4597,13 @@ static int pci_pm_reset(struct pci_dev *dev, bool=
 probe)
>   * @active: Waiting for active or inactive?
>   *
>   * Return 0 if successful, or -ETIMEDOUT if status has not changed within
> - * PCIE_LINK_RETRAIN_TIMEOUT_MS milliseconds.
> + * PCIE_LINK_RETRAIN_TIMEOUT_MS milliseconds, or @pdev->link_up_delay
> + * milliseconds if set when waiting for the link to become active.
>   */
>  static int pcie_wait_for_link_status(struct pci_dev *pdev,
>  				     bool use_lt, bool active)
>  {
> +	unsigned int timeout_ms =3D PCIE_LINK_RETRAIN_TIMEOUT_MS;
>  	u16 lnksta_mask, lnksta_match;
>  	unsigned long end_jiffies;
>  	u16 lnksta;
> @@ -4609,7 +4611,11 @@ static int pcie_wait_for_link_status(struct pci_de=
v *pdev,
>  	lnksta_mask =3D use_lt ? PCI_EXP_LNKSTA_LT : PCI_EXP_LNKSTA_DLLLA;
>  	lnksta_match =3D active ? lnksta_mask : 0;
> =20
> -	end_jiffies =3D jiffies + msecs_to_jiffies(PCIE_LINK_RETRAIN_TIMEOUT_MS=
);
> +	/* A quirk may allow more time only for the link to come up */
> +	if (active && !use_lt && pdev->link_up_delay)
> +		timeout_ms =3D pdev->link_up_delay;
> +
> +	end_jiffies =3D jiffies + msecs_to_jiffies(timeout_ms);
>  	do {
>  		pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta);
>  		if ((lnksta & lnksta_mask) =3D=3D lnksta_match)

[Severity: High]
Does pci_dpc_recovered() still time out after 4000 ms when link_up_delay
extends DPC recovery past 4 seconds?

On a port with both DPC and native PCIe hotplug, dpc_reset_link() does not
hold pciehp's ctrl->reset_lock.  pciehp_ist() synchronizes with DPC solely
through pci_dpc_recovered(), which waits on dpc_completed_waitqueue with a
hardcoded 4000 ms timeout.

dpc_reset_link()                    pciehp_ist()
  set PCI_DPC_RECOVERING
  pci_bridge_wait_for_secondary_bus()
    pcie_wait_for_link_status()
      (waits > 4000 ms)             pci_dpc_recovered()
                                      wait_event_timeout(..., 4000 ms)
                                      returns false  <-- times out early
                                    pciehp_handle_presence_or_link_change()
                                      pciehp_disable_slot()

Once link training exceeds 4 s, pciehp_ist() tears down and powers off the
slot while dpc_reset_link() is still waiting.  If dpc_reset_link() then
succeeds later, PCI_DPC_RECOVERED is left set with no waiter to clear it
and can suppress a later unrelated link-down event.  Scaling the timeout
in pci_dpc_recovered() with pdev->link_up_delay would keep the two in sync.

[Severity: Medium]
Should link_up_delay apply inside pcie_wait_for_link_status(), where
pcie_retrain_link(pdev, false) also inherits it?

pcie_retrain_link(pdev, false) passes (false, true) to
pcie_wait_for_link_status(), breaking its kernel-doc contract of
PCIE_LINK_RETRAIN_TIMEOUT_MS.  After pcie_wait_for_link_delay() times out
on a full link_up_delay wait, it calls pcie_failed_link_retrain().

On a port with LBMS seen, pcie_failed_link_retrain() calls
pcie_set_target_speed(..., false) -> pcie_retrain_link(..., false) up to
twice, turning a dead-device recovery stall into 2x to 3x link_up_delay.
Passing the timeout explicitly to pcie_wait_for_link_status() avoids both.

> @@ -4876,6 +4882,9 @@ int pci_bridge_wait_for_secondary_bus(struct pci_de=
v *dev, char *reset_type)
>  				    PCIE_RESET_READY_POLL_MS - PCI_RESET_WAIT);
>  	}
> =20
> +	if (dev->link_up_delay)
> +		pci_dbg(dev, "allowing up to %u ms for downstream link to come up\n",
> +			dev->link_up_delay);
>  	pci_dbg(dev, "waiting %d ms for downstream link, after activation\n",
>  		delay);
>  	if (!pcie_wait_for_link_delay(dev, true, delay)) {

[Severity: Medium]
Does pcie_wait_for_link_delay() ignore link_up_delay when the port does
not support Data Link Layer Link Active reporting?

When !pdev->link_active_reporting, pcie_wait_for_link_delay() sleeps
PCIE_LINK_RETRAIN_TIMEOUT_MS + delay and returns true without calling
pcie_wait_for_link_status().  Despite the pci_dbg() above, downstream
config accesses start after 1000 ms + delay instead of link_up_delay.

pciehp_check_link_status() hits the same branch on hotplug ports without
link_active_reporting and can fail slot bring-up while the link is still
training.  Sleeping (pdev->link_up_delay ?: PCIE_LINK_RETRAIN_TIMEOUT_MS)
+ delay when active is true would honor the quirk.

[Severity: Medium]
Can an early return in pci_bridge_wait_for_secondary_bus() bypass
dev->link_up_delay when downstream d3cold_delay is 0?

Earlier in pci_bridge_wait_for_secondary_bus(), if
pci_bus_max_d3cold_delay(dev->subordinate) returns 0, the function returns
0 immediately without calling pcie_wait_for_link_delay().

On ACPI systems where pci_acpi_optimize_delay() sets d3cold_delay to 0
(for example when host-bridge _DSM Function 8 sets ignore_reset_delay),
reset and resume skip the link-up wait and fail downstream accesses.
Checking if (!delay && !dev->link_up_delay) would avoid skipping the wait.

> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index 84056ae028859..b1aec132e4165 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -437,6 +437,7 @@ struct pci_dev {
>  	unsigned int	no_bw_notif:1;	/* BW notifications may cause issues */
>  	unsigned int	d3hot_delay;	/* D3hot->D0 transition time in ms */
>  	unsigned int	d3cold_delay;	/* D3cold->D0 transition time in ms */
> +	unsigned int	link_up_delay;	/* Max link-up wait in ms, 0 =3D default */
> =20
>  	u16		l1ss;		/* L1SS Capability pointer */
>  #ifdef CONFIG_PCIEASPM

[Severity: Medium]
Does storing link_up_delay on the Downstream Port leave a stale timeout
after the quirked child device is removed?

When a downstream device is hot-unplugged or removed via sysfs, neither
pci_destroy_dev() nor pciehp's remove_board() clears or recalculates
link_up_delay on the parent port.  Subsequent empty-slot checks or resets
for a different replacement card in that slot inherit the old multi-second
timeout.

Since child struct pci_dev entries already persist across DPC, Secondary
Bus Reset, and D3cold->D0 transitions, storing link_up_delay on the child
and aggregating it like pci_bus_max_d3cold_delay() (or clearing it on
removal) would avoid leaking quirk state across devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-pci-lin=
k-up-timeout-v2-0-4a120cfcc83f@amd.com?part=3D2

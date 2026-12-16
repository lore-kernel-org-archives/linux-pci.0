Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423536;
	b=B+Gu8dhfCmPm30BnyAmcuZCNtboxLJVpfKsWWc51jlFu8LNkGnzwLdTEJ5Znwe54EVG4
	 f7wwPIt/9G9PdfgIB6AZWs+xJ9JFcNoYO7f2jJ71zfGayfD3a9v4aljI9pBI3wvtYzNtu
	 LEvYdWOuDUxK/DwazpRR/aikV/wzOBpSV3PV/tR2Y7jZnJgLEcQXju41c2DfoxyurcUJD
	 LSB0h+dgnbj3vez6llFtaxvPThQuc7ZSCXJbX+P+Zxig9RpdPnwCfcpg1AG1SgJeplwXR
	 jldua/toZY0aeRAaWQhWzEMZIcBpyWz7eDyO6ofb0w/iLWT6YMsCd5va/Z+vaJgi5Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MGnru7OJrcZmwLLws6rFsflPuyIPpM3laJLEBY6O+Ps=;
	b=1HkwLsNUpFlqNhnrbsPdA6GJx/Cfg7nWCXz99fkbtbZbjWvIdLpr7Egq23OptkYcng7R
	 axMFQjZkpeu+HZlIAFSU5BkZEXRy+hGyPlJpv4lORurPPCxzUw5qtXO6eDWok73zzi7u2
	 i0rpBBluVsGeAUQLW8YM54b/6u1gwm2Vv9la6+qNYJX6aT+vXZlNDibGZvsC6yWa2js1x
	 YptBkWjlz+2W28+5LRhOY4J3uwSqcN617gy1kW426WtDik4h8PXTlCNV5nZhc9bIR47L6
	 f5tzY93ozLTCkdIPtReuS16vbQFHmqljPvxB1rTXdUBJfk5SSv8n4b/Ovw47ItbXKfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cegJUt6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AA5606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 12:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cegJUt6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0001F01565;
	Wed, 16 Dec 2026 12:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423535;
	bh=MGnru7OJrcZmwLLws6rFsflPuyIPpM3laJLEBY6O+Ps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cegJUt6K0byJwcbqop6w+QydMHaUW8+RKNkU7bjSWqdgUqhtG5wLTIarlxUoDpoq4
	 FR2SHON9n+URc4/eK9X1G0Pu0FApELvGlAZQOtfKjAEbyOy5DcgzCCTVenRXgFcry8
	 NszR+q7Dz+5XCZknUl6RNHPnNrAbs/u3jskzXlNooBBf6Fx2XIPFniVTpngaLsKyh8
	 70gtEgSg3bllXqPA65DOiYXqa1MuD7fAXg6d2531pLaKAjBwJhoiBLvCagMjEtvQfG
	 xBZmTgZGSg1JWFJnAxXQnihJyZWBZ1LSReBzCP73DeSBUL6FZGlF9pIxvqgrlq4cY+
	 hEPOzvC9lKD4Q==
Message-ID: <sashiko-outbox-273003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] PCI/PM: Let EARLY fixups mark PME from
 D3hot/D3cold as broken
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aviv Bakal" <avivb@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216120436.3025160-3-avivb@amazon.com>
References: <20261216120436.3025160-1-avivb@amazon.com>
 <20261216120436.3025160-3-avivb@amazon.com>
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
Date: Wed, 16 Dec 2026 12:18:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/PM: pci_bridge_d3_possible() bypasses no_pme_d3 on
  ACPI/Thunderbolt ports
- [Low] PCI/PM: pci_pm_init() skips clearing PMCSR PME bits when
  no_pme_d3 zeros pmc
--

commit c7cb1302f107c7cb60897914abfc6f26ad600cf0
Author: Aviv Bakal <avivb@amazon.com>

PCI/PM: Let EARLY fixups mark PME from D3hot/D3cold as broken

This commit adds a no_pme_d3 flag to struct pci_dev for EARLY quirks and
masks out PCI_PM_CAP_PME_D3hot and PCI_PM_CAP_PME_D3cold in pci_pm_init()
when it is set.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 20eedbce00297..77c5f6da5d9a0 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -3268,6 +3268,8 @@ void pci_pm_init(struct pci_dev *dev)
>  	}
> =20
>  	pmc &=3D PCI_PM_CAP_PME_MASK;
> +	if (dev->no_pme_d3)
> +		pmc &=3D ~(PCI_PM_CAP_PME_D3hot | PCI_PM_CAP_PME_D3cold);
>  	if (pmc) {
>  		pci_info(dev, "PME# supported from%s%s%s%s%s\n",
>  			 (pmc & PCI_PM_CAP_PME_D0) ? " D0" : "",

[Severity: Medium]
Can pci_bridge_d3_possible() still enable D3 on a no_pme_d3 hotplug port
and leave it unable to wake up on slot events?

In pci_bridge_d3_possible(), bridge->is_thunderbolt and
platform_pci_bridge_d3(bridge) both return true before the
!pci_pme_capable(bridge, PCI_D3hot) check:

drivers/pci/pci.c:pci_bridge_d3_possible() {
    ...
		if (bridge->is_thunderbolt)
			return true;

		/* Platform might know better if the bridge supports D3 */
		if (platform_pci_bridge_d3(bridge))
			return true;

		if (bridge->is_pciehp && !pci_pme_capable(bridge, PCI_D3hot))
			return false;
    ...
}

On an ACPI system where acpi_pci_bridge_d3() returns true (for example, an
ACPI power-manageable port without _S0W <=3D D2), dev->bridge_d3 still
becomes true despite no_pme_d3.

On runtime suspend, pciehp_runtime_suspend() masks the hotplug interrupt
and pci_finish_runtime_suspend() passes pci_dev_run_wake(dev) to
__pci_enable_wake().  With the D3 bits stripped from dev->pme_support,
pci_dev_run_wake() returns false before checking device_can_wakeup().

__pci_enable_wake() then skips platform_pci_set_wakeup(dev, true), so ACPI
GPE wakeup is never enabled, while pci_set_power_state() still puts the
port into D3.  Hotplug slot events can no longer wake the port.

[Severity: Low]
Does masking D3hot and D3cold out of pmc before the if (pmc) check skip
clearing PME_En and PME_Status in PMCSR?

If a no_pme_d3 device only advertises PME support from D3hot or D3cold,
masking those bits zeroes pmc and skips pci_pme_active(dev, false).
Because dev->pme_support stays 0, __pci_pme_active() and other PM helpers
return early without touching PCI_PM_CTRL.

When the device is already in D0, the poweron path skips
pci_set_full_power_state() (and pci_power_up() writing 0 does not clear
RW1C PME_Status anyway), leaving stale PME_En or PME_Status from firmware
or kexec latched.

Disabling PME_En and clearing PME_Status whenever the raw PME_Support bits
are non-zero would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216120436.3025=
160-1-avivb@amazon.com?part=3D2

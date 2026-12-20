Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727469;
	b=4xAVPMO1xMEFQ59QexdE/b0ZnLJtRrsR9KIbFLy1PMwdp7aafw5kPnUnWUa62SCRVYHp
	 kZpkYyzW3Io4ukSoseKIiNKu+jM95rce88mG0D5sOTwl7P+KUC25V2zbIeu5IjVyiPjeL
	 tymvQNrfLalrAz3lZMQzEOxZLb3AV6hvNrdADNCt6kOBwjopnBebqvFYSrjOEd2TBPh3R
	 dlM+GHe4Ew00PTdz0YgykE9b5lzQrl5cwXxQ4kabdiOJ2k5zCXd05Zqhp9ven6K2sgeUV
	 +z0FLirI/YKF8Bq73rUaxFEJrm6PFFBZDzHxIBXOFuEkgCWbbLDE+hvd98ocC34IGkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727469;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QyZbEp597pXO+6t8fKOtpmKim66NXwa4+PcIjKA2cqk=;
	b=fo87NZHzTAVgCz4ZfO5gqo2t2JBUiygtK99GfrEX59w7K/1/O01PO+6eIq0jzYC09bKr
	 pdAzIVf3cggnphCgvI71Kj2Jpuf2SoxgC7UJxMo37fiCsSFK7cY5UxOhses6miCTHTWhn
	 b0bUG9TZigwQj3MQKEl9HxdpqMrJ/ALfQnL9bfZpDySoFStfhxjaFCOgmCN73dycj9yxz
	 Zc5r62LFIzdcaIhTYeycINEgPk8eAmRJqgcs4fX0tnqiJYrsey8BSnkYQIsIycJ//Oooy
	 RduuxyJlKKlgeXDIFyCqTqtz+/lZQV+5G4nUpnqTCWlUFvOWYx8GKJCjs6iJUf6Ze/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwZuOrLO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03643606A687;
	Sun, 20 Dec 2026 00:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwZuOrLO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8F51F000DB;
	Sun, 20 Dec 2026 00:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727468;
	bh=QyZbEp597pXO+6t8fKOtpmKim66NXwa4+PcIjKA2cqk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dwZuOrLO2Eg07N6WFgkpWWLpLB3dzrCRrzL9pbnB4Y3o0iNNtN99DmzS8e1nWKodr
	 b79khQnlVxkLRMD7HVuhu1raE7k9wPzKxAGC71094LgiCynzZop5X/FOiV+dB1099L
	 eDqyTQ8i+BkPgPLygKBM/dIc3cfSmsG3J/DV8ZrIyuuAeT2aJn+v/PbWqOMUF9o8zA
	 JreMr/ZiJ7yHTK/+twdn3hfdAiNnVMAinxSH4j5OGhQ4PkwOk+4o7UWbHam4QWDwnq
	 GiS3FuH3NSQb//0znzAD3NuI8pe2FnUHy9i28yvRR2nj1EynZPeZX9tUWCVzor4QTq
	 ptoWSMhDlaxIQ==
Subject: Re: [PATCH net-next v2 2/2] net: enetc: Reset ENETC v4 VFs through
 the PCI core at probe
From: netdev-bot+sashiko@kernel.org
To: claudiu.manoil@nxp.com
Cc: linux-pci@vger.kernel.org, netdev@vger.kernel.org, bhelgaas@google.com,
 vladimir.oltean@nxp.com, wei.fang@nxp.com, xiaoning.wang@nxp.com,
 imx@lists.linux.dev, s32@nxp.com, kuba@kernel.org
Date: Sun, 20 Dec 2026 00:44:27 +0000
Message-ID: <179772746797.3147.15042610659115254521@kernel.org>
In-Reply-To: <20261217132558.2526772-3-claudiu.manoil@nxp.com>
References: <20261217132558.2526772-3-claudiu.manoil@nxp.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: enetc: VFIO guest can persist poisoned SIBCAR/SICCAR across
  VF resets
- [Medium] In enetc_pci_probe()
  (drivers/net/ethernet/freescale/enetc/enetc.c:3787-3798), the new…
- [Low] This commit has a Fixes: tag (24579bb24660 "net: enetc: Enable
  probing of version 4.4 devices"), so stable tooling will pick it up.
- [Low] Every probe of an ENETC v4 VF now logs two KERN_WARNING messages,
  "resetting" and "reset done".

--

net: enetc: Reset ENETC v4 VFs through the PCI core at probe

This commit replaces the unconditional pcie_flr() in enetc_pci_probe()
with pci_reset_function_locked() for ENETC v4 VFs. The PCI core then
uses the device specific reset quirk for erratum ERR053454. The probe
now fails if that reset returns an error, and all other ENETC devices
keep using pcie_flr().

> Depends on "PCI: Add reset quirk for NXP ENETC v4 VFs (erratum
> ERR053454)".
>
> Fixes: 24579bb24660 ("net: enetc: Enable probing of version 4.4 devices")

[Severity: Low]
This patch has a Fixes: tag, so stable tooling will pick it up. The PCI
quirk commit it needs has no Fixes: tag and no Cc: stable annotation.
The dependency is recorded only as free text.

If this patch is backported on its own, pci_reset_function_locked() will
not find a device specific method for these VFs. It will fall back to
pcie_reset_flr(), ERR053454 still hits, and the VF still does not work.
The backport would only add the new fatal probe error path.

Could the quirk commit carry the same Fixes: tag? Alternatively, the
dependency could use the stable prerequisite form, for example
"Cc: stable@vger.kernel.org # <ver>: <sha>: <subject>".

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index d72e7dcbe6060..a8a946254857c 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -3784,7 +3784,19 @@ int enetc_pci_probe(struct pci_dev *pdev, const char *name, int sizeof_priv)
>  	size_t alloc_size;
>  	int err, len;
>  
> -	pcie_flr(pdev);
> +	if (pdev->revision == ENETC_REV4 &&
> +	    pdev->device == NXP_ENETC_VF_DEV_ID) {
> +		/* Reset through the PCI core, so that the device specific
> +		 * reset method applies the ERR053454 workaround.
> +		 */
> +		err = pci_reset_function_locked(pdev);

[Severity: High]
Does the save/restore in the quirk trust values that a previous owner
of the VF could have changed?

reset_nxp_enetc4_vf() from the prerequisite patch reads SIBCAR and
SICCAR out of VF BAR0 right before the FLR and writes the same values
back afterwards:

drivers/pci/quirks.c:reset_nxp_enetc4_vf() {
    ...
	sibcar = ioread32(bar + NXP_ENETC_SIBCAR);
	siccar = ioread32(bar + NXP_ENETC_SICCAR);

	ret = pcie_reset_flr(pdev, PCI_RESET_DO_RESET);
	if (!ret) {
		iowrite32(sibcar, bar + NXP_ENETC_SIBCAR);
		iowrite32(siccar, bar + NXP_ENETC_SICCAR);
	}
    ...
}

Take a v4 VF that is assigned to a guest through vfio-pci. BAR0 is
mapped into the guest, and nothing stops the guest from writing
offsets 0x40 and 0x48. When the VM goes away, vfio_pci_core_disable()
calls __pci_reset_function_locked(). The quirk runs and writes the
guest's values back after the FLR. The same thing happens on every
later reset, including when the VF is handed to the next VM.

Suppose the VF is then bound to enetc_vf on the host. The
pci_reset_function_locked() call added here keeps the guest values
again. Nothing later in the probe fixes them. enetc_configure_si()
writes ENETC_SICAR0/ENETC_SICAR1 only when is_enetc_rev1(si) is true,
so a v4 VF never reprograms its cache attributes.

The cache attributes chosen by the guest therefore survive every VF
reset, every reassignment and every host re-probe. Only a PF or SoC
reset clears them. On a hardware coherent interconnect, host DMA that
skips cache maintenance could then read stale data or corrupt memory.
The VF might also simply not work.

This undercuts the commit message statement that a VF is "never used
with the wrong cache attributes". It also defeats the FLR that VFIO
relies on to clean up a VF between owners.

Could the quirk restore known good values instead? For example, it
could capture them at enumeration time, before any driver binds, or
read them from the IERB through the PF. Or could the v4 VF probe
program SIBCAR/SICCAR itself, as is already done for rev1?

[Severity: Low]
Will this print two warnings every time an ENETC v4 VF probes?

local_pci_probe() sets pci_dev->driver before it calls ->probe().
enetc_vf_driver in enetc_vf.c has no .err_handler, so both of these
branches are taken:

drivers/pci/pci.c:pci_dev_save_and_disable() {
    ...
	if (err_handler && err_handler->reset_prepare)
		err_handler->reset_prepare(dev);
	else if (dev->driver)
		pci_warn(dev, "resetting");
    ...
}

drivers/pci/pci.c:pci_dev_restore() {
    ...
	if (err_handler && err_handler->reset_done)
		err_handler->reset_done(dev);
	else if (dev->driver)
		pci_warn(dev, "reset done");
    ...
}

The old pcie_flr() call printed nothing. Each bind of a v4 VF now logs
"resetting" and "reset done" at warning level.

> +		if (err)
> +			return dev_err_probe(&pdev->dev, err,
> +					     "VF reset failed\n");

[Severity: Medium]
This reset now follows the sysfs reset_method setting. Can that change
what happens at probe?

Suppose an administrator writes an empty string to
/sys/bus/pci/devices/<vf>/reset_method. reset_method_store() clears
pdev->reset_methods[0], and pci_reset_function_locked() returns early:

drivers/pci/pci.c:pci_reset_function_locked() {
    ...
	if (!pci_reset_supported(dev))
		return -ENOTTY;
    ...
}

No FLR happens and SIBCAR/SICCAR are not touched, but enetc_pci_probe()
now fails with "VF reset failed". Before this patch, pcie_flr() ignored
reset_methods and the VF probed normally. Should -ENOTTY be non-fatal
here?

The opposite case is when "flr" is written, or any order that does not
put device_specific first. __pci_reset_function_locked() walks
dev->reset_methods[] and calls pcie_reset_flr() directly, so
reset_nxp_enetc4_vf() is skipped. The reset returns 0 and the probe
succeeds. SIBCAR/SICCAR are left holding the register map reset values.

The commit message says:

    Fail the probe if the reset fails, so that a VF is never used with
    the wrong cache attributes.

Is that guarantee accurate given the two cases above? It, and the code
comment above, seem to hold only for the default reset_methods order.

Would it make sense to check SIBCAR/SICCAR after the reset? Or should
the commit message mention this limitation?

> +	} else {
> +		pcie_flr(pdev);
> +	}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217132558.2526772-1-claudiu.manoil%40nxp.com

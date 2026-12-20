Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727468;
	b=kb+9aJDPR6qX1PLtero+bK8UyXwJjLqJyIEezgfuz8dR6UQPc/zn/VuitQ80fJRqcGC3
	 9cen1epwcAqR9JYsfg7Wmleyq9R4KRqFjpwPLsUxzMfXUKXfOml3dQUJj0DC7QZ0L8MPL
	 aEm5RqQQNdj83KU/4OFYhn0cxZDnsB4qIskCMOWjidM66eIngdnL6o34G9S7GK2Yy2ZtC
	 2MO71BuFqvKn4/c7jmjGwhZCaUYA45aNXn9AKLIyRzGWQOCks7CMdIU+eI+fGMl6oeIzl
	 eywgTuqwBcmqQbU9YN0K1ZqSkNW5/hv8hDR2aE8qb/bJJfKbgSpWsGEQX0kk8WCJ93A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727468;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=i5qYPsQQTxYNr0Bx6s2eNvbWAvuMDj/qII+hmH0c66E=;
	b=Y25E7Qykoiwrkapx+f5g4fm6V5CpZFTK88TeAbtrBBbQ7gAiwHlWVbH7WEVwfCci8cOQ
	 k+LCPm2bqAmSE41n2RqX6PLO2Zy0WjMnfaLjJl4VbHewzQ35NnzmIBTQKNUU+X7SgJW5L
	 mXDhsmvrV1OidU+QFgS7us2JbeVGjcoZMttZ/VOW4nGv5ueENk7FcLjUUOb8W65Ly2oQH
	 2Jujg+QwbMsIhuf0Q2VuwPVb6iqwlbrpflW7UOTbZBkmXGdchQFm7ESFnmr5cjWPxwjUq
	 D58rvpaf/N563WK3TjP9G+CLQ9apUwJITFNRUzgkeKhTa5z5xw6gj91AFfgxWeXHw5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S89/w4+2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E95606A332;
	Sun, 20 Dec 2026 00:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S89/w4+2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365E11F000D9;
	Sun, 20 Dec 2026 00:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727467;
	bh=i5qYPsQQTxYNr0Bx6s2eNvbWAvuMDj/qII+hmH0c66E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S89/w4+2YrQAygonJizPpjh/BNPu1cogdRoh7qEJ1ass1gd9invq6K1muLwp/VwaA
	 zDSnWuWFsQN+l7fR/uc2dakaEbn7h+06gbdcKz4s+54hc3T/UjJ4aC03S7/83aMiXL
	 BnkkW7+hq3L3gZSUY1Luq41JuTJLIgFeAHXCZnyGLOaeRN8EsZhFr8RTH78eg7ycVm
	 WOKuhDDHnIFLYY9KKaeYDMTJ+abzVTO3+O7pAR8bPaiEC0aOopkJeIbpIQgmEYW6UX
	 gDzDfV//BV3Tg0tw2emqe93mOMVudKNlLKN3NeOWZHzlnwHYiEjPYBk+MnV/6Ckyfw
	 5wBW8/A1WLMIg==
Subject: Re: [PATCH net-next v2 1/2] PCI: Add reset quirk for NXP ENETC v4 VFs
 (erratum ERR053454)
From: netdev-bot+sashiko@kernel.org
To: claudiu.manoil@nxp.com
Cc: linux-pci@vger.kernel.org, netdev@vger.kernel.org, bhelgaas@google.com,
 vladimir.oltean@nxp.com, wei.fang@nxp.com, xiaoning.wang@nxp.com,
 imx@lists.linux.dev, s32@nxp.com, kuba@kernel.org
Date: Sun, 20 Dec 2026 00:44:26 +0000
Message-ID: <179772746673.3147.15996060075917193431@kernel.org>
In-Reply-To: <20261217132558.2526772-2-claudiu.manoil@nxp.com>
References: <20261217132558.2526772-2-claudiu.manoil@nxp.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] pci: unguarded BAR0 MMIO access in reset_nxp_enetc4_vf()
- [Medium] reset_nxp_enetc4_vf() (drivers/pci/quirks.c) returns -ENOTTY
  unchanged when the FLR it issued times out.
- [Medium] reset_nxp_enetc4_vf() (drivers/pci/quirks.c) reads the live
  SIBCAR (0x40) and SICCAR (0x48) values from the VF's own BAR0 just…

--

PCI: Add reset quirk for NXP ENETC v4 VFs (erratum ERR053454)

This adds a device-specific reset method for NXP ENETC v4 VFs. It reads
SIBCAR and SICCAR from BAR0 before the FLR and writes them back after it.
This works around erratum ERR053454, where a VSI FLR loads the register
map reset values instead of the values programmed in the IERB.

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index 6ecc38b4b3c71..eab66a1fb4c93 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -4380,6 +4380,47 @@ static int reset_qualcomm_modem(struct pci_dev *pdev, bool probe)

[ ... ]

> +static int reset_nxp_enetc4_vf(struct pci_dev *pdev, bool probe)
> +{

[ ... ]

> +	bar = pci_iomap(pdev, 0, NXP_ENETC_SICCAR + sizeof(u32));
> +	if (!bar)
> +		return -ENOMEM;
> +
> +	sibcar = ioread32(bar + NXP_ENETC_SIBCAR);
> +	siccar = ioread32(bar + NXP_ENETC_SICCAR);

[Severity: High]
Is BAR0 guaranteed to be decoded when these accesses happen?

Every PCI core reset entry point (pci_reset_function(),
pci_reset_function_locked() and pci_try_reset_function()) calls
pci_dev_save_and_disable() before __pci_reset_function_locked().
That writes only PCI_COMMAND_INTX_DISABLE to PCI_COMMAND, so
PCI_COMMAND_MEMORY stays clear until pci_dev_restore() runs after the
reset method returns. vfio_pci_core_disable() clears the command
register the same way before its reset.

On the host this is hidden, because a VF's memory decode follows the
VF MSE bit in the PF. However, the commit message names VFIO
assignment as a target. In a guest, the assigned VF still matches
0x1131:0xef00, so this quirk applies there, while VFIO virtualizes the
command register. When the guest clears PCI_COMMAND_MEMORY,
vfio_basic_config_write() zaps the BAR mappings.

The guest's ioread32() calls then hit a disabled BAR. They either
return all-ones or fault (on arm64 this can be a synchronous external
abort), and the iowrite32() calls after the FLR have the same problem.
The follow-up patch calls pci_reset_function_locked() from
enetc_pci_probe() before pci_enable_device_mem(), so an ordinary guest
probe goes through this path.

There is no D0 check either. pcistub_reset_device_state() in
xen-pciback calls __pci_reset_function_locked() directly, and
pci_dev_save_and_disable() ignores a failure from
pci_set_power_state(dev, PCI_D0). If the VF is in D3hot, the BAR
reads return 0xffffffff while config space still works.
pcie_reset_flr() then succeeds and brings the function back to D0,
and the quirk writes 0xffffffff into SIBCAR and SICCAR.

reset_qualcomm_modem() refuses to run unless current_state is PCI_D0.
It also sets PCI_COMMAND_MEMORY around its BAR access and restores the
old command value afterwards. nvme_disable_and_flr() also enables
memory decode before it touches BAR0.

Should this quirk do the same, both before the reads and again after
the FLR before the writes? Should it also check sibcar and siccar with
PCI_POSSIBLE_ERROR() and refuse to write them back when the reads
returned all-ones?

[Severity: Medium]
Because the live values are saved here, does whoever owned the VF before
the reset get to choose the cache attributes it has afterwards?

The VF's own BAR0 can write these registers. The restore in this quirk
depends on that, and enetc_configure_si() writes ENETC_SICAR0 the same way
on rev1. A VFIO user can mmap BAR0 and write any values to offsets 0x40
and 0x48.

When the device is released, the reset goes through this quirk:

vfio_pci_core_disable()
  __pci_reset_function_locked()
    pci_dev_specific_reset()
      reset_nxp_enetc4_vf()

So the tenant's values are read here and written back after the FLR. A
correct FLR would have loaded the IERB values instead. VFIO_DEVICE_RESET
reaches the same path through pci_try_reset_function().

On rev 4 the next owner does not reprogram them. enetc_configure_si() only
writes the SI cache attributes for rev1:

	if (is_enetc_rev1(si)) {
		/* set SI cache attributes */
		enetc_wr(hw, ENETC_SICAR0,
			 ENETC_SICAR_RD_COHERENT | ENETC_SICAR_WR_COHERENT);
		enetc_wr(hw, ENETC_SICAR1, ENETC_SICAR_MSI);
	}

The reverse case also looks like a problem. Some resets skip this quirk:
an admin who picks "flr" in reset_method, or aer_root_reset() calling
pcie_reset_flr() directly if the VF is an RCiEP. Those leave the register
map defaults in place, and every later quirk reset would save and restore
the wrong defaults.

Could the known-good values be captured once at enumeration instead? For
example, a PCI fixup that runs before any driver or VFIO binding could
record them, or they could come from the IERB/PF side. The quirk would
then restore those values after every reset.

> +
> +	ret = pcie_reset_flr(pdev, PCI_RESET_DO_RESET);
> +	if (!ret) {
> +		iowrite32(sibcar, bar + NXP_ENETC_SIBCAR);
> +		iowrite32(siccar, bar + NXP_ENETC_SICCAR);
> +	}
> +
> +	pci_iounmap(pdev, bar);
> +
> +	return ret;

[Severity: Medium]
What happens if the FLR times out? pcie_flr() returns the result of
pci_dev_wait(), and that is -ENOTTY when the device is still not ready:

	if (delay > timeout) {
		pci_err(dev, "not ready %dms after %s; giving up\n", ...);
		return -ENOTTY;
	}

Then the restore is skipped and -ENOTTY goes back to
__pci_reset_function_locked(). That function reads -ENOTTY as "method not
supported" and tries the next method:

		rc = method->reset_fn(dev, PCI_RESET_DO_RESET);
		if (!rc)
			return 0;
		...
		if (rc != -ENOTTY)
			return rc;

The next method is normally the generic "flr" one, because this quirk's
probe path only succeeds when FLR is supported. If that second FLR
completes, the reset returns 0 while SIBCAR and SICCAR hold the register
map reset values. That is the erratum state this quirk is meant to
prevent.

The follow-up patch "net: enetc: Reset ENETC v4 VFs through the PCI core
at probe" relies on this return value in enetc_pci_probe(), so that a VF
is never used with the wrong cache attributes:

		err = pci_reset_function_locked(pdev);
		if (err)
			return dev_err_probe(&pdev->dev, err,
					     "VF reset failed\n");

In this case it would get 0 and continue probing. VFIO and sysfs resets
take the same path.

Once the FLR has actually been issued, should the quirk return an error
other than -ENOTTY, such as -ETIMEDOUT? The core would then not retry
with a method that ignores the erratum.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217132558.2526772-1-claudiu.manoil%40nxp.com

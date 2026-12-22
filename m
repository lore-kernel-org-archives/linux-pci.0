Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911129;
	b=apcSFh4M9Ofof5Qzd+DVMekzm3g5r44f+tW2Yg/f0DtEz+MObdAro05OvVLpDl5BJN4K
	 lBotzsOklNXYrOiZxEGTLNxb7NWHp5aHhkqR4LWUuqBFBRk5O48yoiBnfYnm7Xy0pxTyY
	 o6EuCi44H+zc2s8HnoOwMJ57neO2Z5LaOYopW84CQeDkRbAUWsLqlRh2P5Vmbh7tRDVa1
	 I8m+HK/aoQrpQ7i5uMtShJ5259kWRP7UFUTwgymxoUo1EDQokLpFkqYzmzLckqap7IrXH
	 bP5R0LXJwMKMa2O5pRtl6SVdqe/O0urGjWnKW7sPosJSRsfak02nX+/1cWpxxlTZXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XrW+YqKqB96DNla5VoyBtcsKQCF4OSG/oM0eKznIeek=;
	b=OZGA2Smahlut4naVbGo3kfFJgDa4TrrnZTHWW1XMn3sPYXQ6DuEzzqA2vH+FavecpVgt
	 Gay0R2gqmFt6yo3JDLSaV6v/zSWrk1jm9DPiYFJwwhoU0MJUcY/J0rEOTcuoZj5qlRXeZ
	 GFcfuBlt1awru4MgrPVAf7+vlqxCio01v0CN/IIxgE4LWtkRJcXgt26rDbBulF9kKgGdM
	 B2UJheNJFL4gs2D80WdDnUFTZMBCcv/9FS6HqqainBrMwK6np2dtczd2dPlvBgk0CJ0QR
	 eJpQIKc1WS7BioKnWnDh8pFSSMlLMYD2pZjFFnFEMbkPL1AUjEZd8rbrWVmpelMDI+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SB8PFkB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12705606A31A;
	Tue, 22 Dec 2026 03:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SB8PFkB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 794271F000D9;
	Tue, 22 Dec 2026 03:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911128;
	bh=XrW+YqKqB96DNla5VoyBtcsKQCF4OSG/oM0eKznIeek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SB8PFkB2JkQ6mzSaxuq6uEvM9AxCHxEB3wg2XX9YLlgR28ZsJWb+6uLpL9dJT4FD7
	 tKMr+/VqSbg7R73O3oEtUzYwYr/M9OyMnLSSrMi4zoKF1tHFN7m1x/BljUac4HAD5m
	 n9ChG+LEJw+fON5T+pdaKFs1tx0gsMGq3LvPOHtM7Sw0dExofq4RfQHhJCisYUia9w
	 oOB37cCkkoj8eVQ1zN/YN2w7iWj7U6YzReQBkcyT2Kk1rN19Kr7on5cbgwMh1nnhhX
	 nrrkucWaxFmoTINbbxKliYsmyTAMu8+Tkj5RC/J5VktPTL6CQQ6w4DmduXCg7Z3ggb
	 01O6nAgPaObqQ==
Message-ID: <sashiko-outbox-283714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] PCI: Resume ports with dedicated WAKE# IRQs before
 system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2hlcnJ5IFN1biAoT1NTKQ==?= <sherry.sun@oss.nxp.com>
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261222-pci_wake-v1-2-1079aef6697d@nxp.com>
References: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
 <20261222-pci_wake-v1-2-1079aef6697d@nxp.com>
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
Date: Tue, 22 Dec 2026 03:45:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pci: pci_dev_need_resume() defeats smart suspend instead of
  fixing PM core
- [Medium] pci: pci_dev_need_resume() wake IRQ filter misses endpoints
  and failed resumes
- [Medium] pci: pci_dev_need_resume() defeats smart suspend and adds
  D3hot sleep delays
--

commit 3bbc626f11d397c752924c64ef0cbe1948887b76
Author: Sherry Sun <sherry.sun@nxp.com>

PCI: Resume ports with dedicated WAKE# IRQs before system sleep

This commit makes pci_dev_need_resume() return true for PCIe Root,
Upstream, and Downstream Ports that have a dedicated WAKE# GPIO so
system suspend runs a runtime resume before arming system wake IRQs.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index ab4d40500bf9c..10c538931466a 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -2980,17 +2980,28 @@ EXPORT_SYMBOL_GPL(pci_dev_run_wake);
>   *
>   * Return 'true' if the device is not runtime-suspended or it has to be
>   * reconfigured due to wakeup settings difference between system and run=
time
> - * suspend, or the current power state of it is not suitable for the upc=
oming
> - * (system-wide) transition.
> + * suspend, it is a PCIe port with a dedicated WAKE# IRQ, or its current
> + * power state is not suitable for the upcoming system-wide transition.
>   */
>  bool pci_dev_need_resume(struct pci_dev *pci_dev)
>  {
>  	struct device *dev =3D &pci_dev->dev;
> +	int type =3D pci_pcie_type(pci_dev);
>  	pci_power_t target_state;
> =20
>  	if (!pm_runtime_suspended(dev) || platform_pci_need_resume(pci_dev))
>  		return true;
> =20
> +	/*
> +	 * Resume ports with a dedicated WAKE# IRQ so runtime PM disables the
> +	 * IRQ it enabled.  Otherwise smart suspend can leave it enabled when
> +	 * system resume sets the port to RPM_ACTIVE without a runtime resume.
> +	 */
> +	if (pci_dev->wake && (type =3D=3D PCI_EXP_TYPE_ROOT_PORT ||
> +			      type =3D=3D PCI_EXP_TYPE_UPSTREAM ||
> +			      type =3D=3D PCI_EXP_TYPE_DOWNSTREAM))
> +		return true;

[Severity: Medium]
Should this wake IRQ state mismatch be fixed in the PM core instead of
working around it in PCI?

In device_resume_noirq(), pm_runtime_set_active() switches a
smart-suspended device to RPM_ACTIVE without disabling its
runtime-enabled dedicated wake IRQ, and dev_pm_disarm_wake_irq() then
skips disable_irq_nosync() because WAKE_IRQ_DEDICATED_ENABLED is still
set.  Working around this only in pci_dev_need_resume() leaves non-PCI
smart-suspend drivers such as intel-lpss and i2c-designware-platdrv
exposed to the same unbalanced wake IRQ enable when a dedicated wake IRQ
is attached.

Reconciling the dedicated wake IRQ state when device_resume_noirq()
transitions a smart-suspended device to RPM_ACTIVE would fix the issue
for all subsystems without forcing runtime resumes.

[Severity: Medium]
Does restricting this check to pci_dev->wake and the three PCIe port
types leave smart-suspend PCIe endpoints exposed to the same unbalanced
enable_irq() warning?

pci_configure_of_wake_gpio() attaches pci_dev->wake and a
level-triggered dedicated wake IRQ to endpoints as well as ports, so
smart-suspend endpoint drivers like intel-lpss-pci or amdgpu can still
be transitioned to RPM_ACTIVE in device_resume_noirq() with the WAKE#
IRQ left enabled in D0.

Checking pci_dev->wake instead of dev->power.wakeirq also misses PCI
devices that register a dedicated wake IRQ directly via
dev_pm_set_dedicated_wake_irq().  In addition, pci_pm_suspend() and
pci_pm_poweroff() ignore errors from pm_runtime_resume(), so a failed
runtime resume re-enables the wake IRQ in RPM_SUSPENDED and
device_resume_noirq() still forces RPM_ACTIVE.

[Severity: Medium]
Does returning true unconditionally here defeat DPM_FLAG_SMART_SUSPEND
on PCIe ports and add a redundant D3hot power cycle on every system
sleep?

pcie_portdrv_probe() sets DPM_FLAG_SMART_SUSPEND so runtime-suspended
ports stay in D3hot across system sleep.  With this check,
pci_pm_suspend() and pci_pm_poweroff() run pm_runtime_resume(), which
powers each D3hot port up to D0 via pci_power_up() (incurring a 10 ms
pci_dev_d3_sleep()), only for pci_pm_suspend_noirq() to power it back
down to D3hot via pci_set_low_power_state() (another 10 ms delay) just
to disable a software wake IRQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-pci_wake-v=
1-0-1079aef6697d@nxp.com?part=3D2

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772788;
	b=sjeFBjZatCcKWb243ESL5xLUgYhvj5YYupR5pDqEfuuaEQLa4FI7PioXoBSaIcs378aS
	 xAzqpJUCSgL7mWT1P3ktGUkJ2q1ORPnONjkK5LCgSIUhr2sOy0CGg3aQLRoGPC1bMAi48
	 guaUc/vvsCEvhA5Fa3oI7U+3JvZxfDydPDFDOgsw50O6J4YQ3YdrmQff9V1ugF+6TpcmW
	 HK6vRZRQJTNuV216MLVNN+Ycw7t2gppLdLnjS3l+aeLG/4XfxhKC6ZZh3Yzylxus9Ccd3
	 ndba/XGaHMyMiKVtsyUd/rIy6ylQ2Ps5mo+7WbudhyNdDL4SEgsl2crW53nNuwqRyBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772788;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1vWsfSKaoNzaZ5fFU2hoieiWn79iZ3AWPBLPS/uIroE=;
	b=338DVJUd0OIbnbnGUZliGmSe45QosJcUE6f5xrZc4cSQvcJ+Uca5yJ2krU5WFwyGQM8x
	 +xdnTFAbnzb53z2vQp3v4YeT1Bl27TeguwTkJPSeM4tY0461SiQUMv381qYPvLAmfwzt/
	 rJE2tWscqzymqMNkchi0rS2+3wRz5LdkrxSXqIevoGSmIcXE/cKnydtPxl2ytiShFlKy5
	 7iGAuCwMa1d+1eX6KczEhnTZwIdABDDq9l+c+nIglhf0BC3FKsbn1pdvIkCa5tlQOt3pq
	 HGNWQ6siePmAtLSuUC7wETwnpEm+BNhqR2Z2LsEcuH3ajW8HMUKmdooct7TAPG3tgUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LELc0bcm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F32606A31D;
	Tue,  8 Dec 2026 23:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LELc0bcm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72F841F00A12;
	Tue,  8 Dec 2026 23:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796772787;
	bh=1vWsfSKaoNzaZ5fFU2hoieiWn79iZ3AWPBLPS/uIroE=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=LELc0bcmOm8xwhEW3xIldt1RmMWwPHYaMA4xoJnjBlwmvHrKMtF2JMb2bLtvUvFrr
	 kKOm2Adjbm6Q1Zx+2d3exlq0Q69o9H+qYDC8WGFyIFxL8bEYprIYSuHWibV4MFxvGE
	 M5AInkbyMjGprHPT27AK4aFrKxMblQEZzmmqXCJ6oP+BOMRUtwMphyN2xrJMuYKUiH
	 pFYdVrpKRnR/YFWOEAaJ6ZaPLFPJlyHWmZIKU3HmuwcOtrQ0dJWpFzAbW/dQceMpF6
	 e6xk2zCRph4ViHBtEYDcDXWyn4ZqPsMRJ5C1+WJvzVg3dTHHe5dltvf+pHSGpdB5/l
	 2NWF9lGYdfLpw==
Date: Tue, 8 Dec 2026 17:33:06 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Mikko Perttunen <mperttunen@nvidia.com>, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 2/5] PCI/pwrctrl: Add the Tegra264 iGPU to the generic
 match table
Message-ID: <20261208233306.GA1611055@bhelgaas>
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
In-Reply-To: <sashiko-outbox-249047@kernel.org>

On Fri, Dec 04, 2026 at 03:27:42AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] PCI/pwrctrl: slot_pwrctrl_power_on/off() lack power-domain
>   control

Will wait for resolution of this...

> --
> 
> commit 1bafcd2e006741d3689d96eb13759cb82bf489d9
> Author: Mikko Perttunen <mperttunen@nvidia.com>
> 
> PCI/pwrctrl: Add the Tegra264 iGPU to the generic match table
> 
> This commit adds "pci10de,2b00" to slot_pwrctrl_of_match[] so the generic
> PCI power-control driver binds to the Tegra264 GB10B GPU platform device.
> 
> > diff --git a/drivers/pci/pwrctrl/generic.c b/drivers/pci/pwrctrl/generic.c
> > index 04aa52ef7fe2b..9c0d3baafb95e 100644
> > --- a/drivers/pci/pwrctrl/generic.c
> > +++ b/drivers/pci/pwrctrl/generic.c
> > @@ -118,6 +118,10 @@ static const struct of_device_id slot_pwrctrl_of_match[] = {
> >  	{
> >  		.compatible = "pciclass,0604",
> >  	},
> > +	/* NVIDIA Tegra264 GB10B GPU */
> > +	{
> > +		.compatible = "pci10de,2b00",
> > +	},
> >  	/* Renesas UPD720201/UPD720202 USB 3.0 xHCI Host Controller */
> >  	{
> >  		.compatible = "pci1912,0014",
> 
> [Severity: High]
> Does binding pci-pwrctrl-generic to pci10de,2b00 break the Tegra264 GPU
> across system suspend and resume because generic.c does not manage power
> domains?
> 
> slot_pwrctrl_power_on() and slot_pwrctrl_power_off() only handle pwrseq,
> regulators, and clocks.  TEGRA264_POWER_DOMAIN_GPU is therefore powered on
> only as a side effect of platform_probe() calling dev_pm_domain_attach(),
> which leaves genpd's noirq sleep callbacks hooked to the pwrctrl device.
> 
> On system suspend (s2idle or mem), genpd_suspend_noirq() ->
> genpd_finish_suspend() -> genpd_sync_power_off() powers off the GPU domain
> while the PCIe link is active, because tegra264_pcie_driver has no system
> PM ops to quiesce the link or retrain it on resume.
> 
> Under s2idle when the GPU stayed in D0, pci_pm_resume_noirq() also skips
> pci_pm_default_resume_early(), leaving the cold-powergated GPU with
> uninitialized PCI configuration space.
> 
> More broadly, because pci_pwrctrl_create_device() registers the pwrctrl
> device as a child of the PCI host controller, implicit genpd noirq
> callbacks cut endpoint power before the parent's suspend_noirq quiesces
> the link and restore it after resume_noirq calls slot_pwrctrl_power_on().
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com?part=2

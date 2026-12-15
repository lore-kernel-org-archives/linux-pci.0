Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374145;
	b=4iF6cl4QR3RbbzfYXaLwn7b59aqrFgcS8HlIL2K0hKCEc4JrqE+jKoeE9c7deSS3BJJv
	 Gh88wHg/rlEQQSYjofCegAJ0RDY0vNONwRp5w/A6gXpUNgPU0POU1werwDmJ/hUTp8l75
	 gPIC1iyjm4iLkw3sHKFWxyXanKDD3uD9yROicJPJPAgAqVqI6Po1jdttc7v2/pRXkpv0G
	 ggGv5xLX6oZNGp7GQw+rjCFuk2v/t5b6snaWl3nP9xG8fHwOw6OrHMr7KY1BAUUiveFmH
	 Itx8VtO17jrxXCmK4hcZv44xnFmw2MCRr7Uu1q4KQeqMKTdwgP4wJkPKeZnx3X6LlOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374145;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2xK6HAQqY15zHOq8XyS5+T4I7qtfo7fqV5dVjosD8+U=;
	b=J0m7fw+uQrdLoeClDNEZuk14qEddm3adWAQ8NUYovhERY/YxMRSz+/Gt7wDQlKlrjRa/
	 5HustNkK0xYR2rhbvKm6wxMjunO6fdKEf6gbIEGXHjQikaV/qQPYKGEJFhLTaoEvu5s0L
	 eoWqnpBLrdUO65PzN+MEdCLCqeo21lWPqKWOt0o2XNzb9cjg6ZM68+p+rCD9oJCcPRz4L
	 zTmhI6BIfm45T/EoUFO+nfDysOPCe6zmVzIhJwy62i3hAJ1K4Rnl4ig9Y+rW7pIhLstr2
	 2UMfgy3Wu3vUM2TUrlD/KrQttkWw+6XDmG19tBbPsmWBuwPUnrIQ7vuTQg40TSE/fpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S53gHDVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EE4606A31D;
	Tue, 15 Dec 2026 22:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S53gHDVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7431F00936;
	Tue, 15 Dec 2026 22:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374145;
	bh=2xK6HAQqY15zHOq8XyS5+T4I7qtfo7fqV5dVjosD8+U=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=S53gHDVSBTx3pir+t5/Q1LkFgTwkaYW/c1w4SP8Ff6AwP5VkKy5GdisA+JdfvUzaA
	 CU/Rql6z8ojHoT7kmmh859oh9Tfpscs0wU6mXDKE5xaGFOEkVk5j7jm76+o7k4lSRR
	 qpwVqRI/00T4xKJhaEUmqAlpT8NV0A19g7OcRzB8vLPl5uc5XzAhzy5SZ1WqorZ/Q2
	 Cd/uxBX5kSpnK/ZsBqufYSEOenYYYahYvUSDtiExcATGhZfpz2AHYHk7j7VCuVgl1w
	 ACuOL0IMK8bGa1QeUWMXlzjPD5JZEwPtar+Ne/LVmgP2kU7ygnIcamBqWtspdT6Nhd
	 3M+7WHyLpajJw==
Date: Tue, 15 Dec 2026 16:35:43 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Yifan Zhang <yifan1.zhang@amd.com>
Cc: bhelgaas@google.com, Alexander.Deucher@amd.com,
	amd-gfx@lists.freedesktop.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe
 switch upstream port
Message-ID: <20261215223543.GA2618647@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207082844.3937459-1-yifan1.zhang@amd.com>

On Mon, Dec 07, 2026 at 04:28:44PM +0800, Yifan Zhang wrote:
> The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock
> fast enough when the link above the switch upstream port [1002:1478]
> exits L1.  The link enters L1 whenever that port is in D3hot and exits
> it for any traffic, so putting the port into D3hot can hang the system.
> 
> Do not put the port into D3 at runtime.  It can still runtime suspend:
> the PCI core then saves its config space and sets up wakeup as usual,
> but leaves it in D0. System suspend is not affected due to different
> power sequence and still uses D3.
> 
> Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
> Reviewed-by: Alex Deucher <alexander.deucher@amd.com>

Applied to pci/pm for v7.5, thanks!

> ---
>  drivers/pci/quirks.c | 57 ++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 57 insertions(+)
> 
> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index b09f27f7846f..b83f8c077544 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -2085,6 +2085,63 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e0, quirk_ryzen_xhci_d3hot);
>  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1, quirk_ryzen_xhci_d3hot);
>  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1639, quirk_ryzen_xhci_d3hot);
>  
> +/*
> + * The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock fast
> + * enough when the link above the switch upstream port [1002:1478] exits L1.
> + * The link enters L1 whenever that port is in D3hot and exits it for any
> + * traffic, so putting the port into D3hot can hang the system.
> + *
> + * Do not put the port into D3 at runtime.  It can still runtime suspend: the
> + * PCI core then saves its config space and sets up wakeup as usual, but
> + * leaves it in D0.  System suspend is not affected and still uses D3.
> + *
> + * The switch has the same device ID on all Navi cards, so the affected ones
> + * are identified by the major and minor revision of the port, which are the
> + * upper and lower nibble of the PCI Revision ID.
> + */
> +#define AMD_NAVI_SWUS_REV_MAJOR		GENMASK(7, 4)
> +#define AMD_NAVI_SWUS_REV_MINOR		GENMASK(3, 0)
> +
> +static bool quirk_amd_gfx12_swus_match(struct pci_dev *pdev)
> +{
> +	u8 major = FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision);
> +	u8 minor = FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision);
> +
> +	/* gfx v12 sw.us revision id 2.4 - 2.5 */
> +	return major == 2 && minor >= 4 && minor <= 5;
> +}
> +
> +/* Only log that the quirk applies, the suspend fixup below handles the flag */
> +static void quirk_amd_gfx12_swus_no_d3(struct pci_dev *pdev)
> +{
> +	if (!quirk_amd_gfx12_swus_match(pdev))
> +		return;
> +
> +	pci_info(pdev,
> +		 "Switch upstream port (rev %lu.%lu), disabling runtime D3\n",
> +		 FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
> +		 FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision));
> +}
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478, quirk_amd_gfx12_swus_no_d3);
> +
> +/*
> + * pci_fixup_suspend runs before the PCI core selects the power state, for
> + * runtime suspend as well as for system suspend.  Keep the port out of D3
> + * only for the former.
> + */
> +static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev)
> +{
> +	if (!quirk_amd_gfx12_swus_match(pdev))
> +		return;
> +
> +	if (pm_suspend_in_progress())
> +		pdev->dev_flags &= ~PCI_DEV_FLAGS_NO_D3;
> +	else
> +		pdev->dev_flags |= PCI_DEV_FLAGS_NO_D3;
> +}
> +DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478,
> +			  quirk_amd_gfx12_swus_suspend);
> +
>  #ifdef CONFIG_X86_IO_APIC
>  static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)
>  {
> -- 
> 2.53.0
> 

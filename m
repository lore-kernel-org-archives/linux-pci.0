Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379441;
	b=tLcGWIOJMWPjjItpJo5Wi6ydGkBsr6/JjB62VOKsm/dukaFWHKxz+OxoC4sjvAyQUtCC
	 GSLuDDYG54MtnYlkcwX/izhwofHnniUq6Yf/i3F3JLSFMivk6+gF8W/5N4araOyTcfjyO
	 bCMb03KEjTeZu03GkSWod+EjuGiQAJRZCIDZGjpsybHNs8nnqtSXktvJBKv5tUef4D1DB
	 S9aWQpzZC9m+RcEe6s0sjLI6e11rGqEMa0J4bU8WripnxeWh4+Ljm+VdUcZRUNT48epYh
	 dJSlcYeyF6EY8JwDNbFKDg11nH+yzggBJwrnwpR5ubjf+fScrE9xgNRkom3iWG4wjQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379441;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hDpZzKgZChKa1VFDZhfa9WKXH/upXEpZkex87b5H9Sc=;
	b=I143KRU2jvlp1cDUTBPwAdNBK21OpR0l9godP3GaqRHktohFOmf9HtlBWNSaWLancFWL
	 PiQHNcl6DrXgl1lmfjtMKmGYEBQLMUMke4t0kYK3+Y0IRQtndKy+OJ+EISgE6E1d9BFqw
	 5taYPJ5rEkwpRBV+4oMjureLZc67cEY6vm2wBdES1aUqKJ8XmbScP1v7xlgsjW2nPLPbg
	 sH4Cvn3br+2IeVLBKBHzC0QG1cd5cGYR51lC/IISPvOAm/+B/Ceeys3sgvFT4Vzb3f+Hc
	 /ZAY2KcUMnRBwK5qJQd9Zub5KJq7Ibqtdem3099ESQqG1fgW/zS4Vyxm1Dry9IFcmzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cc4U+rxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2318E60A2603;
	Wed, 16 Dec 2026 00:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cc4U+rxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1DAF1F01566;
	Wed, 16 Dec 2026 00:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379440;
	bh=hDpZzKgZChKa1VFDZhfa9WKXH/upXEpZkex87b5H9Sc=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=cc4U+rxi9fUAQYcv3VQG5OYgpk2rfWI7pGtfV0Pd7tiw02TCKUbKWWBXoIR/mFpW2
	 3ep32ea/rj7vELkMz68q/YuydE/q0C+BU+E3347uupssy9v+zTmcFZk2onYDlFtiLU
	 D9lxPHFVP6VP6vRvYxl8K/XSlFA25DmF/CUnY7LAvG9oYsyXZlHj2KBt2TG5MVYwd8
	 RrBUmd3QbufThMzUC4D8WfwzycqoIVzlmoVm1vOJt45o6gnkLcyPM0ypN34aW66mLe
	 r2pNneMgn6DBt5FUrcreAafKFTx7RycKGW5K/lneT+4MSFbFb4VkiHCgR7shC7ZP1p
	 Re8TT/O2Di3Wg==
Date: Tue, 15 Dec 2026 18:03:59 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Yifan Zhang <yifan1.zhang@amd.com>
Cc: bhelgaas@google.com, Alexander.Deucher@amd.com,
	amd-gfx@lists.freedesktop.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe
 switch upstream port
Message-ID: <20261216000359.GA2630299@bhelgaas>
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
In-Reply-To: <20261215223543.GA2618647@bhelgaas>

On Tue, Dec 15, 2026 at 04:35:43PM -0600, Bjorn Helgaas wrote:
> On Mon, Dec 07, 2026 at 04:28:44PM +0800, Yifan Zhang wrote:
> > The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock
> > fast enough when the link above the switch upstream port [1002:1478]
> > exits L1.  The link enters L1 whenever that port is in D3hot and exits
> > it for any traffic, so putting the port into D3hot can hang the system.
> > 
> > Do not put the port into D3 at runtime.  It can still runtime suspend:
> > the PCI core then saves its config space and sets up wakeup as usual,
> > but leaves it in D0. System suspend is not affected due to different
> > power sequence and still uses D3.
> > 
> > Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
> > Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
> 
> Applied to pci/pm for v7.5, thanks!

If this can hang the system, it sounds like this might be a candidate
for a stable tag?  Are there user reports of this we can reference?
Any public erratum for this?

What is the spec requirement for the time to exit L1?

> > ---
> >  drivers/pci/quirks.c | 57 ++++++++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 57 insertions(+)
> > 
> > diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> > index b09f27f7846f..b83f8c077544 100644
> > --- a/drivers/pci/quirks.c
> > +++ b/drivers/pci/quirks.c
> > @@ -2085,6 +2085,63 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e0, quirk_ryzen_xhci_d3hot);
> >  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1, quirk_ryzen_xhci_d3hot);
> >  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1639, quirk_ryzen_xhci_d3hot);
> >  
> > +/*
> > + * The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock fast
> > + * enough when the link above the switch upstream port [1002:1478] exits L1.
> > + * The link enters L1 whenever that port is in D3hot and exits it for any
> > + * traffic, so putting the port into D3hot can hang the system.
> > + *
> > + * Do not put the port into D3 at runtime.  It can still runtime suspend: the
> > + * PCI core then saves its config space and sets up wakeup as usual, but
> > + * leaves it in D0.  System suspend is not affected and still uses D3.
> > + *
> > + * The switch has the same device ID on all Navi cards, so the affected ones
> > + * are identified by the major and minor revision of the port, which are the
> > + * upper and lower nibble of the PCI Revision ID.
> > + */
> > +#define AMD_NAVI_SWUS_REV_MAJOR		GENMASK(7, 4)
> > +#define AMD_NAVI_SWUS_REV_MINOR		GENMASK(3, 0)
> > +
> > +static bool quirk_amd_gfx12_swus_match(struct pci_dev *pdev)
> > +{
> > +	u8 major = FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision);
> > +	u8 minor = FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision);
> > +
> > +	/* gfx v12 sw.us revision id 2.4 - 2.5 */
> > +	return major == 2 && minor >= 4 && minor <= 5;
> > +}
> > +
> > +/* Only log that the quirk applies, the suspend fixup below handles the flag */
> > +static void quirk_amd_gfx12_swus_no_d3(struct pci_dev *pdev)
> > +{
> > +	if (!quirk_amd_gfx12_swus_match(pdev))
> > +		return;
> > +
> > +	pci_info(pdev,
> > +		 "Switch upstream port (rev %lu.%lu), disabling runtime D3\n",
> > +		 FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
> > +		 FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision));
> > +}
> > +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478, quirk_amd_gfx12_swus_no_d3);
> > +
> > +/*
> > + * pci_fixup_suspend runs before the PCI core selects the power state, for
> > + * runtime suspend as well as for system suspend.  Keep the port out of D3
> > + * only for the former.
> > + */
> > +static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev)
> > +{
> > +	if (!quirk_amd_gfx12_swus_match(pdev))
> > +		return;
> > +
> > +	if (pm_suspend_in_progress())
> > +		pdev->dev_flags &= ~PCI_DEV_FLAGS_NO_D3;
> > +	else
> > +		pdev->dev_flags |= PCI_DEV_FLAGS_NO_D3;
> > +}
> > +DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478,
> > +			  quirk_amd_gfx12_swus_suspend);
> > +
> >  #ifdef CONFIG_X86_IO_APIC
> >  static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)
> >  {
> > -- 
> > 2.53.0
> > 

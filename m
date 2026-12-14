Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270460;
	b=WkSyqZBtW6u16bFB61T0tPip6kk9Nqi2m7OMwUm6JS4W93vaVhdkUb08YKawgR8sdiPW
	 4zX0ZxHHMkq9EotxTFAHfNJ1bqEIIRljEB1bgVNTWUMs/qhnZUnmxbdC2f7QDoQjb3laV
	 6IHfSISdYf1Clr7cG3WtuOO34Jw8UjP536IKLs4P3fvawzQWPg5jzmWirvZJIq5N1ZbT4
	 Es+JFKwZeAjBhY6fdnldpYyy7K4nP6ahS7dTDrODr6VA1cQqhQISoxi8IWTSmRd5b6CVA
	 5o4icJhP/oSGwkt5n86i3njpVqvw65xy8zKRCy3cjP/aZQzpdG7gyOXuh2dnYUOevyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270460;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NzFKItHidp4r8tv50CnEZ3vi0J9RgGz936GeImR4UG0=;
	b=ZscEo0Iu00F9ct3v0OIG7PxpclF6iry1zog2me5jw2Z23M3deCphDzwP9iHLsoYl045/
	 hELXgQvOdRKrq7EWlIM0AwbGBP7TI4cUGiyLQPHY8WEQ71uOYX2jMuvxMXeOhKj/Ek5kb
	 sYW57jFxrjZSjq1jWLRyHZOsXEzZCrqAfLKNa501HlVPqg6HsVB9jCvadAxm9ovVNGj7B
	 Zgh8Smaxcm/NbooFRrPNVuTOEUJ1ODRBN821pyBKmu4mBg7gANlhEmqM0xQNhFNbwDbI2
	 Zw7eGM/JCySEVhegNDl0msNs8lp44oBM0M1nMrv/GlZs/4hYV3EaVM9NVmC09MpBo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4F1606A33D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 17:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4F1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id 8BBDB1752;
	Mon, 14 Dec 2026 18:47:30 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 5A10E6031921; Mon, 14 Dec 2026 18:47:30 +0100 (CET)
Date: Mon, 14 Dec 2026 18:47:30 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Riana Tauro <riana.tauro@intel.com>, linux-pci@vger.kernel.org,
	dave.jiang@intel.com, anshuman.gupta@intel.com,
	aravind.iddamsetty@linux.intel.com, mattc@purestorage.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, yurypm@arista.com,
	terry.bowman@amd.com, intel-xe@lists.freedesktop.org,
	raag.jadav@intel.com, badal.nilawar@intel.com,
	soham.purkait@intel.com
Subject: Re: [PATCH] PCI/AER: Make pcie_aer_is_native() a static inline helper
Message-ID: <ayArsursCf0zSLRF@wunner.de>
References: <20261207053236.250114-2-riana.tauro@intel.com>
 <20261210174713.GA1745673@bhelgaas>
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
In-Reply-To: <20261210174713.GA1745673@bhelgaas>

On Thu, Dec 10, 2026 at 11:47:13AM -0600, Bjorn Helgaas wrote:
> On Mon, Dec 07, 2026 at 11:02:37AM +0530, Riana Tauro wrote:
> > Commit 49f776724e64 ("PCI/AER: Export pcie_aer_is_native()") exported
> > pcie_aer_is_native() to the "CXL" symbol namespace so that the CXL
> > driver could check whether the operating system owns AER.
> > 
> > After the rework in [1], the helper is a trivial wrapper around the
> > native_aer flag of the host bridge. There is now a use case outside of
> > CXL: Xe driver needs to check whether the OS owns AER before programming
> > the AER registers of a device directly [2].  Requiring such drivers to
> > import the CXL symbol namespace for a generic PCI check is not
> > appropriate.
> 
> I'm hesitating here because I think the PCI core should provide
> higher-level interfaces for whatever AER things drivers need, so it's
> not clear to me that drivers should care about this.

We already have pci_aer_unmask_internal_errors().  It doesn't check
ownership of the AER Extended Capability but requires the caller to do
that in advance.  Additionally, the function is only exported to the
"cxl_core" module.  To be able to use it in the xe driver, the export
needs to be extended and the AER ownership check needs to be added in
the function.

The xe driver would need a separate pci_aer_downgrade_internal_errors()
helper to change the severity to Non-Fatal.  This is done to avoid DPC
triggering on Internal Errors.  Also, when pcie_do_recovery() is called
by the AER driver, it currently allows an opt-in to a Secondary Bus Reset
on Non-Fatal Errors, but no opt-out yet on Fatal Errors.  Not all Internal
Errors require a Secondary Bus Reset, this is decided by the xe driver
in concert with the hardware and the xe driver votes for or against a
reset accordingly.

Thanks,

Lukas

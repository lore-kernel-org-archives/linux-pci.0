Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615785;
	b=p6XZ4fBe4tUrE6/r7PwbAybm/zm5cPL4APG3ipj6PlEDAi+VUNs1mSH4S+Aeeb5TZyo8
	 /MS6RkDI+VRmIlVlYMbJASxCpFkFcfVBZPSdMpb6+Lgiy13lCIhBGqW3X54Q2fnUv0Ady
	 X4BVZOq2GSvwpnTiqNmuNaK1N/nV/+0mNY7kQYcS9vhFr7EfRllE35B/KOHf415AWWlxk
	 XRj916k+TxLU8csxTuZmxZi+HsuYBc601adsMx+R7PbSYWlgYgwcab1TsyRM5N/ioV5zH
	 7pNA38b5mS36qS+L1XAymQi/iSrkgwc72+tIwjAeKSZw7ZSQJmCODXdEIqJ1XZdta8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615785;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=u6nrnZJksGisyQB5pCYchytTiRMSruQZDMpFT5yVNNw=;
	b=bzICUGNSVekRKL5IkiaWoBZdalVejrvwgfhbZ71Wdxzfl6MjRPldRoNmZEFQh1su0/K2
	 ZqkvcAIt0EaM80/PyuVpYJpYE05kVStyBnT/Kg1thKFgSLEfXCZyX8uejTAF5beBkntS+
	 ASn4LlLyKuC82dkTOTT9ry+5CS4zh8CRaEe1+/oT/0BkqbkwhCumlVjhw36JQQA/Alb7c
	 VfcWEPZWjTmN7JEwoqV8KsXgQeJwfBvc6KRM3lClZ3qhhja+t1btfksWsTijSjK1/Th2B
	 AQUtUilD8KXKwlzmmfqHWBZP2YNO2Ty2WhT5DMXH5NpAPPfwJM6JmtuEfM1oaZC482Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejilZow5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745F5606A31F;
	Wed, 30 Dec 2026 07:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejilZow5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892551F000DB;
	Wed, 30 Dec 2026 07:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798615785;
	bh=u6nrnZJksGisyQB5pCYchytTiRMSruQZDMpFT5yVNNw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ejilZow5PZRIsRrtqhLrNergkY8snSp/Fn49602ij2SiMT5w8FDEekb2zROcMHFdb
	 B4C1asvdiZNrwCuZS1JaC+ajQKVxTFgWF1LVUwwPJ8Xu1wdbP9L1ZVScGmtD/D/LYC
	 ZGZ+ExOgESSXSabKpWlOTEPlA3+lmVi612vJhGk3pOA/7U/GjcI2Z/HF5qpVJ/GMnv
	 izY2rDtO2jvZDIiys87RW/fkrEWPgIR4RFQjyUbX2l/kIEcDU+CFNewAGzdZ0CXnvu
	 yz9ZhvPM6kl0HxUp0wOIhon0T7vfkb2RAOM7go2OE7nznHu9ociMX7r1nlCJVBgaL9
	 bp0NZguwctOUQ==
Date: Wed, 30 Dec 2026 12:59:37 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>, 
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v4 3/3] PCI: qcom: Reinitialize MSI on resume for
 firmware-managed controllers
Message-ID: <azSygbG-fQS78OIn@debian>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
 <20261222-pcie-controller-reset-v4-3-e95dc45e9ea2@oss.qualcomm.com>
 <sashiko-outbox-283303@kernel.org>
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
In-Reply-To: <sashiko-outbox-283303@kernel.org>

On Mon, Dec 21, 2026 at 08:50:48PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] PCI: qcom: unlocked dw_pcie_msi_init() race in
>   qcom_pcie_resume_noirq()
> - [Low] PCI: qcom: missing Fixes trailer for firmware-managed MSI resume
>   fix
> - [Low] PCI: qcom: redundant of_device_get_match_data() in
>   qcom_pcie_resume_noirq()
> --
> 
> commit 2ffcae5d28d3f9fa8c83c954ee37358310daae8f
> Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> 
> > PCI: qcom: Reinitialize MSI on resume for firmware-managed controllers
> >
> > On firmware-managed PCIe controllers, hardware context is lost across
> > system suspend. While firmware reinitializes the controller through
> > the power domain framework during resume, the DesignWare MSI registers
> > are not preserved across the power cycle and must be reprogrammed by
> > the driver.
> >
> > Reinitialize the DesignWare MSI configuration during resume for
> > firmware-managed controllers to restore MSI functionality after
> > the controller is power-cycled.
> >
> > Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
> 
> [Severity: Low]
> This fixes broken MSI delivery after resume on firmware-managed
> controllers.  Should it include:
> 
>   Fixes: 5af84e8928cb ("PCI: qcom: Skip system suspend/resume for firmware-managed PCIe")
> 

Correct.

> > diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
> > index 23acb564ae8ae..afe06dea44600 100644
> > --- a/drivers/pci/controller/dwc/pcie-qcom.c
> > +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> > @@ -2608,13 +2608,15 @@ static int qcom_pcie_resume_noirq(struct device *dev)
> >  	int ret;
> >  	const struct qcom_pcie_cfg *pcie_cfg = of_device_get_match_data(dev);
> >  
> > -	if (pcie_cfg && pcie_cfg->firmware_managed)
> > -		return 0;
> > -
> >  	pcie = dev_get_drvdata(dev);
> >  	if (!pcie)
> >  		return 0;
> >  
> > +	if (pcie_cfg && pcie_cfg->firmware_managed) {
> 
> [Severity: Low]
> Now that dev_get_drvdata(dev) is checked first, is the
> of_device_get_match_data(dev) lookup still needed?  Both
> platform_set_drvdata() sites populate pcie->cfg before publishing
> drvdata, so checking pcie->cfg->firmware_managed directly would match
> qcom_pcie_shutdown() and drop the redundant match-table walk.
> 

Correct.

> > +		dw_pcie_msi_init(&pcie->pci->pp);
> > +		return 0;
> > +	}
> 
> [Severity: Medium]
> Can this dw_pcie_msi_init() call race with MSI mask/unmask updates on
> pp->irq_mask[] and PCIE_MSI_INTR0_MASK?
> 

Same issue reported in previous patch and a fix was proposed.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

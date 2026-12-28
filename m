Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446177;
	b=TIgIM/wE8MNRfX4DIZD52ef7JnFF61LH1kWwJHSSzU0RRuMrlh0PoBJVgmdZP8XoJZZL
	 JyDBr1K0znvcXmqZlqSmHW7b5JJZvlu1Gj27sXt9JQnZ3Iy/SgzdhOvm4+mfuA5xKXsyk
	 JYc/RvAYbzzG9khoB4MJlS20bRj4V0IyxJSdTWLxN89qmbra3+U+zcpW3Fmzcql3CEm+n
	 Y3uNlpCJJjXanx7ejSDl+mbH2cFaLwHya01XXCsBjY0e2qm0aD5nbFCEtZLIIRDh9jHZ6
	 NBX6UJMF0kJpGhHqXxIscVAlFjgAVGhX+f3/fxOpQkZaLEtS89gensZOeHxvUU5SRnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446177;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=JAU1gO45R+5yO2dmvk6UCf05T3NDgOcBBvIwJh2jYv4=;
	b=k3lXZclVh64kCCBiweZYraICoEl7hoO5+A/J0fB+YnOb3dtnDzaAhaeN+9CQ1DD68Dd6
	 tpXDAYuyMAbdyWB4siv8dPyK834UijCfXMT/xSdLUl4WYBqkgAPwG6LoH3oudVuR75v1g
	 dlI1r2TDi5m6HyLHM042xnLYHUjsJ0/85GRQUoOZV2xkf3MjNNmkUpNTkkcRaKQlhhBVh
	 yT8vhApby9rZRQMH/YheQr0Dt3j7ebDmAAL8jG1IHMSxFp+TV+BO8gj2wZFKvjF9Z3bHd
	 Kax6K3u0LwfWT2NucyMSCapWb++J8hV/FWaER6+9rlY6FuDscOGz+eU634+7oZZ0rvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHE2Trfs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC86606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 08:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHE2Trfs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D708C1F000D9;
	Mon, 28 Dec 2026 08:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798446176;
	bh=JAU1gO45R+5yO2dmvk6UCf05T3NDgOcBBvIwJh2jYv4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eHE2TrfsJIR+VWJCxEq/jISZ9ybgAA1Z5y3NDx6FMJUCTe/KU8qlgZnhqsrqmWGQd
	 ioYPf+Dv+taQbGLP0XyHBsy/4rkERxpY5IIA4eVZfQ41youRTy2H4wmaujgaS+YOTf
	 S5lLS29RbzWJ8OvCIDOODBkus2Z/wf9KDT9etovwihOMdjhuV+DRQPOQzrjQAHgPW4
	 8kFtqoGPCLhP6U8U86L6q9XJmN7GTSzWJJmcTAD5gWyJKydqgpLRwXieznfYUGd09Z
	 TWw6dr85+Cdxi7YE/itrqf8d87ivpofw8Z1dX4Oi6GPBaRsV/U52RZOe3Xd0Q8AbI3
	 xu/TOcmx6tKxg==
Date: Mon, 28 Dec 2026 13:52:48 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Lukas Wunner <lukas@wunner.de>
Cc: Lokanadha M R <lokanadha.r@oss.qualcomm.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Brian Norris <briannorris@chromium.org>, 
	linux-pci@vger.kernel.org, venkata.kakani@oss.qualcomm.com, 
	ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com, 
	ashok.raj@oss.qualcomm.com, rathodpriyank@google.com
Subject: Re: [PATCH v3] PCI/portdrv: Don't clear bus mastering enabled before
 probe
Message-ID: <azIU4ZiO0OGGyJmO@debian>
References: <20261228-portdrv-keep-bus-master-v3-1-92af953ba2cd@oss.qualcomm.com>
 <azH_3apYE3UXsaGo@wunner.de>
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
In-Reply-To: <azH_3apYE3UXsaGo@wunner.de>

On Mon, Dec 28, 2026 at 07:21:17AM +0100, Lukas Wunner wrote:
> On Mon, Dec 28, 2026 at 10:26:49AM +0530, Lokanadha M R wrote:
> > +++ b/drivers/pci/pcie/portdrv.c
> > @@ -364,12 +369,14 @@ static int pcie_port_device_register(struct pci_dev *dev)
> >  
> >  out:
> >  	/*
> > -	 * With no child services, we shouldn't need bus mastering or any IRQ
> > -	 * vectors we allocated.
> > +	 * With no child services, we shouldn't need any IRQ vectors we
> > +	 * allocated. Clear bus mastering only if it wasn't already enabled
> > +	 * before probe.
> >  	 */
> >  	if (!capabilities) {
> >  		pci_free_irq_vectors(dev);
> > -		pci_clear_master(dev);
> > +		if (!bme_set)
> > +			pci_clear_master(dev);
> >  	}
> 
> This looks more complicated than necessary.  You want to keep BME set
> if there are child devices, so just use:
> 
> 		if (list_empty(dev->subordinate->devices))
> 			pci_clear_master(dev);
> 
> Then you don't need a register read or the bme_set variable,
> the intention of the if-condition becomes obvious and
> the probe order becomes irrelevant.
> 

This will end up enabling BME on the Root Port/bridge even if the drivers of the
downstream devices are not yet bound ('dev->subordinate->devices' is populated
during enumeration before pci_bus_add_devices()). This is a security hole IMO,
because if a rogue device issues DMA requests, those requests will be forwarded
by the bridge instead of being terminated with UR when the driver is not bound.

BME for the bridge should be enabled either by the bridge itself when it needs
MSIs for the services or by the downstream device drivers.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

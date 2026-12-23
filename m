Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997718;
	b=Ng0pj87o7OWDraO2ANxDos9U3SLr336JSlgAT01VVKz/mpLK65zm86OLTyZ7oJ82yaRG
	 tcxJsTEnGw3zx/IDHQV7Tg5Q3U3YKdUU93JrYpda6qkPNAUd6k/HBBPaoRVg5Q5lHwGRx
	 +SGM2mPtZ4sMZkb4cS59GO7M8XVipXugTWArl4vOeKqOR11dQNj+mD09pr5eCK/n0Vo24
	 Ey4v4MBXeqiIcHKOuQascx5hdP88pQrb+Xh2kRBiJTnHKjmNhI6ym8vcRrKcd1zk+CXfy
	 OgUu80CTCeoQrE5WzXJOi/3RnxN8peGXuxPc41N3VI5BRQvB3jd1mNSEaqGryzqGP6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997718;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UVDWoqRzLdnYqvDLss6vi0B/75ly8YMoknHgT8XNl44=;
	b=SP9CYgrYNL6uZifvUyrQEkwAmOe5VNMUVyM2Pw1X9TWwlUjQ6R//Dp1P8zNviXLedn0R
	 mnne7ct5PNnEWpNPtGl8A0atYe9Z+2uXjPZT9o0zIMabMg35DkJwOnkludi2t1EbvcR9k
	 7u9PH6xKkfE+DytJCArGU3eIrF5tykSgRKQXz/FiWpE/2yQ1SfLNTl63w9gh41GN9O+PB
	 3r6iHSROSk/3TRdr2S0MDCML05uhjAHcyGVd6KfF2MHbamPxceVSsY85FMB2xS8AhdcrT
	 hSfLITBtrzgThUMXIb0QPjGM+FH4O72O4ezGKH5+sagK+1pqBieciwhtuBoL2FrTUZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hShJLhIZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BFE606A31A;
	Wed, 23 Dec 2026 03:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hShJLhIZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45B931F000D9;
	Wed, 23 Dec 2026 03:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997717;
	bh=UVDWoqRzLdnYqvDLss6vi0B/75ly8YMoknHgT8XNl44=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=hShJLhIZm4FcXeKu1hnj8A08rC/kZ5J2ijxY2kkisO9gR8us0i70O2Mt/0h7lJabh
	 43mdRwkDyvYfuZdRa3Ju01ud9mm01isg0u9rGHmvo6hvgxAUXExjcR+m6TdUUItzmq
	 yG1DEJyAKs6qLP/oGFWUcO0q5Y6ITYNHLL/1BnH4A2LcbgQRAVjG8o5dTBHp70ASuH
	 3iXt7un+bQjLxKTC3TnLw7FAR1PIYb0jUyPtX9tWq4Ft2GbGaOWbksM67xQM0DHDpm
	 J4RhdEXRtXE+NuEW3SjZcobXSptrxjWGmKwPXFTDgxAmo9vWys47FrN4wNSF1BMrt9
	 mV6TQHrcLeIPQ==
Date: Tue, 22 Dec 2026 21:48:36 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	Jonathan Derrick <jonathan.derrick@linux.dev>,
	konrad.dybcio@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v10 3/4] PCI: dwc: Add dw_pcie_mask_msi() to mask chained
 MSI without freeing domain
Message-ID: <20261223034836.GA3606770@bhelgaas>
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
In-Reply-To: <92dafde7-4761-4153-b7c2-734b701c9596@oss.qualcomm.com>

On Wed, Dec 23, 2026 at 08:44:37AM +0530, Krishna Chaitanya Chundru wrote:
> 
> 
> On 12/22/2026 2:58 AM, Bjorn Helgaas wrote:
> > [+cc Nirmal, Jonathan]
> >
> > On Thu, Nov 26, 2026 at 10:47:01AM +0530, Krishna Chaitanya Chundru wrote:
> >> dw_pcie_free_msi() detaches the chained MSI handler(s) and then removes
> >> the MSI IRQ domain via irq_domain_remove(). That is correct for the
> >> dw_pcie_host_deinit() teardown path, where PCI devices have already been
> >> removed and no MSI mappings remain.
> >>
> >> It is not safe to call from the shutdown()/reboot path. device_shutdown()
> >> does not remove PCI devices or tear down their per-device child MSI
> >> domains, so endpoint drivers that do not free their MSI vectors in a
> >> shutdown callback leave live MSI descriptors parented to the domain.
> >> Removing the domain there orphans those descriptors and leaves dangling
> >> references to freed memory: during a subsequent kexec CPU teardown, IRQ
> >> migration walks irq_data->parent_data and can dereference the freed
> >> msi_irq_domain.
> > This sounds like a fairly generic issue, not anything qcom- or even
> > DWC-specific.  There are several other drivers that implement
> > .shutdown(); did you audit them for similar issues?
> >
> > vmd_shutdown() does call irq_domain_remove().
>
> Yes Bjorn, we checked it, Since device_shutdown() does not remove PCI devices,
> some endpoints may remain in D0 with their MSI vectors allocated. Even
> endpoints transitioned to D3hot may retain their MSI mappings. Therefore,
> removing the parent MSI IRQ domain during shutdown is potentially unsafe.

Thank you for checking it!

> >> Add dw_pcie_mask_msi(), which clears the chained handler on the MSI
> >> parent interrupt line(s) via irq_set_chained_handler_and_data(). That
> >> masks the line(s) at the irqchip under desc->lock while leaving the IRQ
> >> domain and the downstream MSI mappings intact. disable_irq() is not used
> >> here: the parent lines are chained handlers, so the standard flow-handler
> >> disabled-check never runs, and on irqchips without .irq_disable (e.g.
> >> GIC) a lazy disable would leave the line unmasked and a late MSI could
> >> still reach dw_handle_msi_irq() and touch unclocked DBI registers.
> >>
> >> dw_pcie_free_msi() now reuses the helper, so it is exactly the shutdown
> >> masking plus irq_domain_remove().
> >>
> >> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> >> ---
> >>  drivers/pci/controller/dwc/pcie-designware-host.c | 17 ++++++++++++++++-
> >>  drivers/pci/controller/dwc/pcie-designware.h      |  4 ++++
> >>  2 files changed, 20 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
> >> index 0837bb9e67e0..c81424e2f95c 100644
> >> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
> >> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
> >> @@ -227,7 +227,16 @@ int dw_pcie_allocate_msi_domains(struct dw_pcie_rp *pp)
> >>  }
> >>  EXPORT_SYMBOL_GPL(dw_pcie_allocate_msi_domains);
> >>  
> >> -void dw_pcie_free_msi(struct dw_pcie_rp *pp)
> >> +/**
> >> + * dw_pcie_mask_msi - Detach and mask the chained MSI parent interrupt(s)
> >> + * @pp: DWC PCIe RP private data
> >> + *
> >> + * Detach the chained MSI handler(s), which masks the parent IRQ line(s),
> >> + * while leaving the MSI domain and downstream mappings intact (unlike
> >> + * dw_pcie_free_msi()). Safe for the shutdown() path, where PCI devices
> >> + * and their MSI descriptors are not removed.
> >> + */
> >> +void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
> >>  {
> >>  	u32 ctrl;
> >>  
> >> @@ -235,6 +244,12 @@ void dw_pcie_free_msi(struct dw_pcie_rp *pp)
> >>  		if (pp->msi_irq[ctrl] > 0)
> >>  			irq_set_chained_handler_and_data(pp->msi_irq[ctrl], NULL, NULL);
> >>  	}
> >> +}
> >> +EXPORT_SYMBOL_GPL(dw_pcie_mask_msi);
> >> +
> >> +void dw_pcie_free_msi(struct dw_pcie_rp *pp)
> >> +{
> >> +	dw_pcie_mask_msi(pp);
> >>  
> >>  	irq_domain_remove(pp->msi_irq_domain);
> >>  }
> >> diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
> >> index f774fc6d2a24..677e5423c5e4 100644
> >> --- a/drivers/pci/controller/dwc/pcie-designware.h
> >> +++ b/drivers/pci/controller/dwc/pcie-designware.h
> >> @@ -908,6 +908,7 @@ void dw_handle_msi_irq(struct dw_pcie_rp *pp);
> >>  void dw_pcie_msi_init(struct dw_pcie_rp *pp);
> >>  int dw_pcie_msi_host_init(struct dw_pcie_rp *pp);
> >>  void dw_pcie_free_msi(struct dw_pcie_rp *pp);
> >> +void dw_pcie_mask_msi(struct dw_pcie_rp *pp);
> >>  int dw_pcie_setup_rc(struct dw_pcie_rp *pp);
> >>  int dw_pcie_host_init(struct dw_pcie_rp *pp);
> >>  void dw_pcie_host_deinit(struct dw_pcie_rp *pp);
> >> @@ -938,6 +939,9 @@ static inline int dw_pcie_msi_host_init(struct dw_pcie_rp *pp)
> >>  static inline void dw_pcie_free_msi(struct dw_pcie_rp *pp)
> >>  { }
> >>  
> >> +static inline void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
> >> +{ }
> >> +
> >>  static inline int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
> >>  {
> >>  	return 0;
> >>
> >> -- 
> >> 2.34.1
> >>
> 

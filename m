Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837061;
	b=23nDVGLQFvGESqyX4bYGxulb10kSL7FvT5EMWOB2ue3HaDe2Rg/WZKhZa7l3G/gzZ2iM
	 NXrHMsCs6tnCzLyXGnLua1Bbu8DC9omSdiNkkFVPHU0P8v/UWrY6jXLE0uWnEnAx1d5lB
	 b4ReeJIN4g538BBwRcwiD0TAtMQWfVC+v0pBfwp1cfOiY7XwCbaoEUab3dd5sAbF5zHyV
	 wroaRblj9Yo3NRUExkZFpD66gKZ5P83ANQ9vetaQfk7gBvaHENj3YZOgSJ5puPjEXHdDt
	 u+9QxBm0239a5vkBR0heyi3YaSFA+nzJt+xzpZinBcZlZFpUa2Pb2bEAKnQDiNxdS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837061;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TgbN3L2bdUCXmhVxyPB9GwrbVeGJXr4kHIwcy+RxL6g=;
	b=E5ka6EqhJbbRTXka3KUpjuo0zN8WMHj330NSWc7imust1mueehar9Ger3DtWUsu1kkgi
	 D9IZtOArPSss8alOb0pmtIyj50y5kMBwo6RF1SqfHAUE95djxnuUKTyYc3HXP0cp7EVd/
	 yzwZTGHD0AUc3loHX+ju2gRviwQXET+rWjuicacl0kmgzKs1+aEUtpa+YTE40sAVhK+qR
	 M16SRH2/9byfVXmRs9N43mfCU8yHRHyXiRGym3g4wNgSYcFwAyxGf9/J1109BsjsUL0La
	 qMkhOaCV/UF1UZB89yob4jiCALx9Y0TKDYTm9E3Ycocw6d+ChTmD6P8Q2Y6+BwtS+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoPwprAc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2755606A31D;
	Wed,  9 Dec 2026 17:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoPwprAc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41E471F00936;
	Wed,  9 Dec 2026 17:24:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837061;
	bh=TgbN3L2bdUCXmhVxyPB9GwrbVeGJXr4kHIwcy+RxL6g=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=VoPwprAcFGG/+yjhjDVNCWOUL0F2bBBzoJrNiK15F/8GLROjPifRIdQu6wGxHpL85
	 AJOg5FlDUXd49Ufis9v2SUveOK5drUGvrJK7WqFcPVTfG3b4dspjr5ezhn7agP2wvx
	 8tgne+kDMokAupo77K3ae4yVkJj9FlwxDC45eBFviZ1km0p+BkzK2t1vWRfP5uUP54
	 2ibKbAnP0FcJ42UiQP61l9ufPvz/CY9X+gU2uzsYojMEOcczznbfxde7nDNFICYI9Q
	 nGA0ATl6XrXD5nM8Tn0n25JhQ49ILKrkH+93V06vNhKAARhHbKX6/DXlzZK9TlBzy4
	 AmbxSgp398/AQ==
Date: Wed, 9 Dec 2026 11:24:20 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Alex Elder <elder@riscstar.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, bhelgaas@google.com,
	krzk+dt@kernel.org, conor+dt@kernel.org, daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
	linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrea della Porta <andrea.porta@suse.com>,
	Rob Herring <robh@kernel.org>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>
Subject: Re: [PATCH v4 2/2] PCI: of: introduce
 of_pci_update_endpoint_node_ranges()
Message-ID: <20261209172420.GA1662172@bhelgaas>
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
In-Reply-To: <1c471d35-24fc-442e-b5a2-52ab03e90296@riscstar.com>

On Wed, Dec 09, 2026 at 10:25:36AM -0600, Alex Elder wrote:
> On 12/8/26 12:16 AM, Manivannan Sadhasivam wrote:
> > On Mon, Dec 07, 2026 at 06:12:21PM -0600, Bjorn Helgaas wrote:
> > > [+cc Ilpo, resource assignment expert; thread at
> > > https://lore.kernel.org/all/20261105212412.591931-1-elder@riscstar.com]
> > > 
> > > On Mon, Dec 07, 2026 at 02:56:51PM -0600, Alex Elder wrote:
> > > > On 12/5/26 5:34 PM, Bjorn Helgaas wrote:
> > > > > On Thu, Nov 05, 2026 at 03:24:12PM -0600, Alex Elder wrote:
> > > > > > Commit 407d1a51921e9 ("PCI: Create device tree node for bridge")
> > > > > > introduced the PCI_DYNAMIC_OF_NODES Kconfig option, which creates
> > > > > > a devicetree node for a PCI bridge as part of pci_bus_add_device().
> > > > > > Its successor commit ae9813db1dc5a ("PCI: Add quirks to generate
> > > > > > device tree node for Xilinx Alveo U50") shows how to use a PCI final
> > > > > > fixup quirk to also create a devicetree node for a non-bridge PCI
> > > > > > device.  In both cases, of_pci_make_dev_node() uses an OF changeset
> > > > > > to dynamically create a node populated with appropriate properties
> > > > > > and apply it to the live devicetree.
> > > > > > 
> > > > > > The dynamic devicetree node for a PCI device will include a "ranges"
> > > > > > property, and a new type of 3-cell address is introduced for use
> > > > > > within an endpoint.  The endpoint's ranges property will contain a
> > > > > > range entry for each of the endpoint's BARs.  The "child address"
> > > > > > portion of each range will use the BAR number in the "flags" (first)
> > > > > > cell in the address.  This allows addresses within the endpoint to
> > > > > > be expressed relative to whatever address gets assigned to each BAR.
> > > > > > 
> > > > > > Unfortunately, if a PCI endpoint device had a devicetree node set
> > > > > > up statically, its "ranges" property (if present) will be static,
> > > > > > and it cannot contain the addresses assigned to the endpoint's BARs
> > > > > > during enumeration.
> > > > > 
> > > > > It looks like this can update the DT "ranges" at the time of
> > > > > pci_bus_add_device(), but what about BARs assigned by
> > > > > pci_assign_unassigned_resources() and other later changes like ReBAR?
> > > > 
> > > > This is something maybe you can help me with.  I was quite a lot
> > > > for me just to track down why things weren't working for the
> > > > system we were using.  I don't really have knowledge about when
> > > > BARs have been assigned at different times than this, and if
> > > > they are, whether this issue would arise.  The code I wrote
> > > > makes this apply *only* to PCIe endpoints, and *only* if they
> > > > have a "pci-ep-bus" sub-node.
> > > 
> > > The pci_bus_address() in of_pci_build_prop_ranges() (previous patch)
> > > computes the bus address, i.e., the value in a BAR, from the CPU
> > > address in pdev->resource[n].  pci_update_resource() is where I would
> > > start looking -- if we change BAR values, I think that's where we
> > > eventually end up.
> > > 
> > 
> > pci_assign_unassigned_resources() assigns the unassigned resources for each Root
> > bus hierarchy and it not called directly for DT platforms this series targets.
> > But for DT platforms, pci_host_probe() is already calling
> > pci_assign_unassigned_root_bus_resources() directly for each Root bus during
> > host bridge probe and it assigns addresses for each device's BAR. And once
> > address for BAR has been assigned properly, it is not updated without ReBAR
> > dynamically. But none of the PCI Endpoint devices supporting this pci-ep-bus
> > topology has ReBAR capability I believe. Atleast I can confirm for TC9563 which
> > is targeted by this series.
> > 
> > So IMO, we do not need to worry about BAR address getting updated dynamically
> > for this series. Maybe worth adding a TODO to fix it in future, if we ever end
> > up supporting an Endpoint that exposes its internal peripherals over pci-ep-bus
> > and also supports ReBAR capability (can't imagine why someone would do that
> > though).
> 
> I know Bjorn offered a place to go start digging in to this.  But
> based on Mani's assessment here I'm not going to do that (at least
> not right now).
> 
> If I had hardware on which I could test further modifications
> (e.g., related to ReBAR) I'd be much more comfortable working
> on generalizing this.
> 
> But maybe that can be addressed whenever the need actually
> presents itself?

OK by me.

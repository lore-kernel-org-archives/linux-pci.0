Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710582;
	b=nes6xbr74/vUFtSwZbv1TYbMrq0Uuc/3gF9TwiFrXxli2g4tvJ78Il7zcMiWMMcTfQdx
	 QYmSOeMx8ETTzyrd1u1b5+fooLUoKTc+Q4jswmrV1DiVmHWmkj9XElyp3K23XR1G+hDx/
	 4BWFVp3um4l+RgZE1JltdWs1uynZPtyKc2A8RdKML17KNqnLLyvSGRkQ4zkmLgm1djJs2
	 WMyzN0ZhVCNlB4e/YjhmziIsGOwo29PtZ0RvHps89YBXHgPsyBtZrC8OjLfURhpdgCWbI
	 zhdKB+5WnPM3u4lXVLBHiDY+f8ZppPay7cOlQu9WoluFMuX5JjOIq4557+hHxteBINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710582;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1chAkehCU9aoU/Y0qdfhOFIocQI3irUP5+y34tdW130=;
	b=rlKuNt/RIzCQ3g33n2v/KzYT9w3+jwfdJp1H9i5yNENPH2t6dHd3Sp322XiP4xw8ZvVK
	 0hVV6Dh53U6+kG1jULj8OT/9BcBMtF1u72W0iSyZ4ZWwxDfcdwAKsU31/23nIpxvGR8rH
	 rDtfZUHE7HJmw8DA0Xx42JhiKzwrShEXQGfcNViDaZPLxHqCsV1lMEUAOloBFoy+6rT8E
	 PyIc2ULwcDH+kxfHAC3IGlqD4bngkuidIdMuG6pBOyWSaAM+hKBsk9H7krV2wk52ZN9Ot
	 AuQPuUdBJ1Ahz5r4DS/Ds/2YtK7NpDwhesefLZyOGpbNAmZW3o6eBvj1nB86ZckGc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oK/30V3z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C37E606A31D;
	Tue,  8 Dec 2026 06:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK/30V3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0EF1F00A04;
	Tue,  8 Dec 2026 06:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796710582;
	bh=1chAkehCU9aoU/Y0qdfhOFIocQI3irUP5+y34tdW130=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oK/30V3zKgqpb8U9oUztGg15tbC+903Vf1HcGMnDaC/c9xNw4zD88GQa/1pc2iQcQ
	 OA3vCcjloFXil7+TSOLR4SGhqM6zsgVa7IoPj9IKrmHqBsvAMFndPJYpJsgUN5Raxi
	 XfjvnI4DVhMfGMnsrNUd/A0j5S43kG+HhsC3uctRWhAnXTektO3/n/VKdkU5mJmAMt
	 CeH/0cVgsCRb4b5EC/rt6eDoMCJ8vMdRqtqLgir4h7/hmwTKtVENYZX+6h/5xwkRro
	 Fjlvy1CqJ0wUWuUTO5rUTK7JEeux90fQbVkmQdduO3tqaea5VzTh0wVEHpOzmU+L6O
	 wOXf8Z8AFBY3w==
Date: Tue, 8 Dec 2026 11:46:11 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Alex Elder <elder@riscstar.com>, bhelgaas@google.com, 
	krzk+dt@kernel.org, conor+dt@kernel.org, daniel@riscstar.com, 
	mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Andrea della Porta <andrea.porta@suse.com>, Rob Herring <robh@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>
Subject: Re: [PATCH v4 2/2] PCI: of: introduce
 of_pci_update_endpoint_node_ranges()
Message-ID: <axeedeKSr-6sZ45M@debian>
References: <465a7126-ecd8-4bf7-ac8e-acdc068176aa@riscstar.com>
 <20261208001221.GA1519947@bhelgaas>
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
In-Reply-To: <20261208001221.GA1519947@bhelgaas>

On Mon, Dec 07, 2026 at 06:12:21PM -0600, Bjorn Helgaas wrote:
> [+cc Ilpo, resource assignment expert; thread at
> https://lore.kernel.org/all/20261105212412.591931-1-elder@riscstar.com]
> 
> On Mon, Dec 07, 2026 at 02:56:51PM -0600, Alex Elder wrote:
> > On 12/5/26 5:34 PM, Bjorn Helgaas wrote:
> > > On Thu, Nov 05, 2026 at 03:24:12PM -0600, Alex Elder wrote:
> > > > Commit 407d1a51921e9 ("PCI: Create device tree node for bridge")
> > > > introduced the PCI_DYNAMIC_OF_NODES Kconfig option, which creates
> > > > a devicetree node for a PCI bridge as part of pci_bus_add_device().
> > > > Its successor commit ae9813db1dc5a ("PCI: Add quirks to generate
> > > > device tree node for Xilinx Alveo U50") shows how to use a PCI final
> > > > fixup quirk to also create a devicetree node for a non-bridge PCI
> > > > device.  In both cases, of_pci_make_dev_node() uses an OF changeset
> > > > to dynamically create a node populated with appropriate properties
> > > > and apply it to the live devicetree.
> > > > 
> > > > The dynamic devicetree node for a PCI device will include a "ranges"
> > > > property, and a new type of 3-cell address is introduced for use
> > > > within an endpoint.  The endpoint's ranges property will contain a
> > > > range entry for each of the endpoint's BARs.  The "child address"
> > > > portion of each range will use the BAR number in the "flags" (first)
> > > > cell in the address.  This allows addresses within the endpoint to
> > > > be expressed relative to whatever address gets assigned to each BAR.
> > > > 
> > > > Unfortunately, if a PCI endpoint device had a devicetree node set
> > > > up statically, its "ranges" property (if present) will be static,
> > > > and it cannot contain the addresses assigned to the endpoint's BARs
> > > > during enumeration.
> > > 
> > > It looks like this can update the DT "ranges" at the time of
> > > pci_bus_add_device(), but what about BARs assigned by
> > > pci_assign_unassigned_resources() and other later changes like ReBAR?
> > 
> > This is something maybe you can help me with.  I was quite a lot
> > for me just to track down why things weren't working for the
> > system we were using.  I don't really have knowledge about when
> > BARs have been assigned at different times than this, and if
> > they are, whether this issue would arise.  The code I wrote
> > makes this apply *only* to PCIe endpoints, and *only* if they
> > have a "pci-ep-bus" sub-node.
> 
> The pci_bus_address() in of_pci_build_prop_ranges() (previous patch)
> computes the bus address, i.e., the value in a BAR, from the CPU
> address in pdev->resource[n].  pci_update_resource() is where I would
> start looking -- if we change BAR values, I think that's where we
> eventually end up.
> 

pci_assign_unassigned_resources() assigns the unassigned resources for each Root
bus hierarchy and it not called directly for DT platforms this series targets.
But for DT platforms, pci_host_probe() is already calling
pci_assign_unassigned_root_bus_resources() directly for each Root bus during
host bridge probe and it assigns addresses for each device's BAR. And once
address for BAR has been assigned properly, it is not updated without ReBAR
dynamically. But none of the PCI Endpoint devices supporting this pci-ep-bus
topology has ReBAR capability I believe. Atleast I can confirm for TC9563 which
is targeted by this series.

So IMO, we do not need to worry about BAR address getting updated dynamically
for this series. Maybe worth adding a TODO to fix it in future, if we ever end
up supporting an Endpoint that exposes its internal peripherals over pci-ep-bus
and also supports ReBAR capability (can't imagine why someone would do that
though).

- Mani

-- 
மணிவண்ணன் சதாசிவம்

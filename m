Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453787;
	b=ggyH2UlY/kaRaGW2X5qzyR4P9Drp8pYDW/wb8xw4FHWHRxvNpE/z2nILPZkEQ/ETkbuI
	 2JNaZ1U9MoZdo38gbUNq2m+7HwMWQc/Fh++MVYyukP147NYTIqdqLZdJcj/gmRP6eJI3P
	 FEqnNahPreI9B5Cs2Of0+MlsjMoy31SSpWcf0IDuxkyFhOLVmglu523wCKbBG9Rs+VTSy
	 IiUCr2FrcqQCGvAZ2RRCSsXd1n30GQ5YJtOZRaiefmhHZ5yIaKVpBLdz5amfwXJ8WQWt8
	 F3Ba54ohdsmef+4NGYtFo8A5QJXTNRLqxSweI8CtJrXq1mKapDtLum5p6+VyKDVUxHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453787;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nKXN6fVOZVuXI0RhTVC2m6mMsfQ4oKJgxji0SfnenWw=;
	b=teRaem6CuJkcUSyVpEYVvuIRzKMwVO1PZ0Zsmk54dq22x1G6yVT2Y11RAX1eQ6naI10z
	 fmOUt46RssR+e4Bzv1UwVZdNOuvGkKsK3EEiShKIL1q4JHkQ4W//QV/j0rg38TeKAcpp0
	 yfC1fd3CxhqSxo9MQa15hkGBX3IkJy0N0ThFmuL/mfCAZMAaZBmXXRETqvub7CA5PvFOd
	 T26eTK54UQIonSv7jjr7PTLtdNFVKuplBjHb0TuRUAWXLryp5Z2aMByC24uyS96pTVACy
	 +nDW5BjL+CmXfk3bwqQX5lA3MDhpZDZRmQJp0aI39ssVHkjP2UbEyGUXTzJ0DlF1Yrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLCtQXtP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A790606A68F
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 20:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLCtQXtP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 810C81F00936;
	Wed, 16 Dec 2026 20:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453786;
	bh=nKXN6fVOZVuXI0RhTVC2m6mMsfQ4oKJgxji0SfnenWw=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=YLCtQXtPWvHsjJzueCZ883b+uTL3pvwLxxuEucHGlt+xc0ifF9TAvqYEUr2zcWqFu
	 dSkRDKniO6JAg+9B+kWeMQWblid7QDQPiEtY184BQAEiPKB9/BzQJr3GNYanyquBqf
	 bsnipX8EpwDlyO49OuGy5JS5kidzrIMAHmsra10cQKRW8CdRgZvtWhob9DCypsddfO
	 fhpNuMZy1quO7/HrmLUGP//9LMglXp4NhdSQxDy/dZdycP0+mZBH/FV/LaIzt/XVQU
	 AZCKY3bl6nBVes8TgDZV0jHxQE9DBE5hvz1pirVbK4FEdFQAlI4eiaFTCmqZs8FaAl
	 T5Kzpiao839tA==
Date: Wed, 16 Dec 2026 14:43:05 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Lukas Wunner <lukas@wunner.de>
Cc: Rosen Penev <rosenp@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Niklas Cassel <cassel@kernel.org>,
	Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 1/3] PCI: Save Root Port state before resetting it
 with reset_root_port()
Message-ID: <20261216204305.GA2702812@bhelgaas>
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
In-Reply-To: <ayLt3G3jYPnIUBsp@wunner.de>

On Wed, Dec 16, 2026 at 09:00:28PM +0100, Lukas Wunner wrote:
> On Wed, Dec 16, 2026 at 01:27:52PM -0600, Bjorn Helgaas wrote:
> > On Thu, Dec 10, 2026 at 03:41:20PM -0800, Rosen Penev wrote:
> > > pcibios_reset_secondary_bus() restores the Root Port's config space after
> > > host->reset_root_port(),
> > 
> > This was added by 3fc686d550f6 ("PCI/ERR: Add support for resetting
> > the Root Ports in a platform-specific way"), but looking at that
> > commit again, I don't quite understand it.
> > 
> > pcibios_reset_secondary_bus() takes a PCI bridge device "dev" and
> > resets all the devices *below* "dev", not "dev" itself.
> > 
> > But if we pass a Root Port to pcibios_reset_secondary_bus() we instead
> > reset the Root Port *itself*, not the devices below it, which doesn't
> > seem right.
> 
> My understanding of the commit message of 3fc686d550f6 is that
> without the platform-specific reset, the Root Port is not in a
> usable, pristine state and that a Secondary Bus Reset is therefore
> not sufficient.
> 
> Resetting the Root Port results in a Hot Reset being propagated
> down the hierarchy, so it implies a Secondary Bus Reset.

Yes.

> The AER driver performs an FLR if a Root Port itself reports an
> Uncorrectable Error.  That would probably be the equivalent of
> performing a platform-specific reset.  I'm not familiar enough
> with PCIe host controllers on arm platforms (which are the
> target audience of 3fc686d550f6) to say more about this.

I don't think either FLR or SBR works on Root Ports, so we need some
platform-specific method.  I just think pcibios_reset_secondary_bus()
is the wrong place for it.  Using host->reset_root_port() there makes
the "bus" method unnecessarily platform-specific: most platforms only
reset the target via SBR; others reset both the RP and the target.

> > I'm not convinced we should be using .reset_root_port() here, but if
> > we do, this feels like whack-a-mole where we might have to do this in
> > many places.  What if we updated the save state at the point where we
> > change the RP configuration, as 581cf67cb6f6 ("PCI: Update saved Max
> > Payload Size in pcie_set_mps()") does?
> 
> Long term I would like to update the saved state whenever config space
> is written.  For PCIe Extended Capabilities, that can't be done
> efficiently because we'd have to traverse the list of saved capabilities,
> check whether the written register needs to be saved and update it if so.
> 
> But David Matlack has a series pending which promises to solve the
> efficiency problem:
> 
> https://lore.kernel.org/r/20261215215406.985352-1-dmatlack@google.com/
> 
> I've reviewed v2 of that series and I'll also review v3 in the hope of
> expediting its acceptance.  David's motivation is to address issues in
> liveupdate, but the series is useful beyond that:  It changes the way
> Extended Capabilities are saved.  With that series accepted, determining
> whether a register write requires an update to the saved state becomes
> a cheap hweight operation.  Many arches have special, high-performance
> instructions for that.
> 
> So I envision that we get rid of all the manual updating of the saved
> state and we drop almost all pci_save_state() calls.  Instead, we update
> the saved state when a register is written, so we always have an exact
> copy of register state that is never stale.

That sounds great.

Bjorn

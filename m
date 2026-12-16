Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451231;
	b=pmSYhSEBpqLDTTS6lU1o53K+F8fifa7opjkXx5rIZvrIwGN4y5LbGL/kYxzl4lbrV6UN
	 jX4B14okBPsW20j94e0Xr/9xLRscola541xsCbI4bOIf7RVNrd5+KSyE6UuyFJSHalTUx
	 Jv5xXDZ/hTIR9KNKcxxZ2L8FhFfUh5uegsKQ+iRfATDJQ3b2Bsilbib0ui2j/6Yc+PY8k
	 TQ14KheW/6Ze2zFPAPyYG8ix4kVu3uqpy9sb0naTA/7fCfjku0YoyMx6W4vHYmAoMxxJ5
	 zMMPbCkiGIMAko4fHlpzj5bkvltac50vCDetgMGZL8g4eQb/+k5r0ntJUTmybtYNV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451231;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=223/qSh8qGYxA3EeZKimMJz6EUHRD0vxRLdJ57ybm5w=;
	b=eTTjafvZfyIkpgxqVpk1Ez8Vb3HG4zy2w3mfgAp7XLIduEDXiZz8m2wihwbO+nGIY2fH
	 FPte1OhWrtrnhlEBSuIa+6T0QwZlBLXAavKJ9EI0hVUgupa+zfSX8ZUJzkaXpHzgA5TBq
	 0+4ZL1O52OlgCGSbSdFkufAdFWREJXhsM/Brag8AbGdgktkvXR2Ddyul4zw/6aP/G0FLM
	 KDEl67YfjP/cegOIKPaSYhTx0uhMrdCyEUkMAu0Nf9hGR13xsujd5jgfAuzicEmG7dGaH
	 S+9wT4LFEsyJb29hdrX2/Tp7D+LF2NcKS/KqXOhMB1dNfDnpY9qrof0UKRqwyeM5vwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B67606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 20:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 7FE5B10F72;
	Wed, 16 Dec 2026 21:00:28 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 679BB603E03F; Wed, 16 Dec 2026 21:00:28 +0100 (CET)
Date: Wed, 16 Dec 2026 21:00:28 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Rosen Penev <rosenp@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>,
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
Message-ID: <ayLt3G3jYPnIUBsp@wunner.de>
References: <20261210234128.373447-2-rosenp@gmail.com>
 <20261216192752.GA2696141@bhelgaas>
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
In-Reply-To: <20261216192752.GA2696141@bhelgaas>

On Wed, Dec 16, 2026 at 01:27:52PM -0600, Bjorn Helgaas wrote:
> On Thu, Dec 10, 2026 at 03:41:20PM -0800, Rosen Penev wrote:
> > pcibios_reset_secondary_bus() restores the Root Port's config space after
> > host->reset_root_port(),
> 
> This was added by 3fc686d550f6 ("PCI/ERR: Add support for resetting
> the Root Ports in a platform-specific way"), but looking at that
> commit again, I don't quite understand it.
> 
> pcibios_reset_secondary_bus() takes a PCI bridge device "dev" and
> resets all the devices *below* "dev", not "dev" itself.
> 
> But if we pass a Root Port to pcibios_reset_secondary_bus() we instead
> reset the Root Port *itself*, not the devices below it, which doesn't
> seem right.

My understanding of the commit message of 3fc686d550f6 is that
without the platform-specific reset, the Root Port is not in a
usable, pristine state and that a Secondary Bus Reset is therefore
not sufficient.

Resetting the Root Port results in a Hot Reset being propagated
down the hierarchy, so it implies a Secondary Bus Reset.

The AER driver performs an FLR if a Root Port itself reports an
Uncorrectable Error.  That would probably be the equivalent of
performing a platform-specific reset.  I'm not familiar enough
with PCIe host controllers on arm platforms (which are the
target audience of 3fc686d550f6) to say more about this.

> I'm not convinced we should be using .reset_root_port() here, but if
> we do, this feels like whack-a-mole where we might have to do this in
> many places.  What if we updated the save state at the point where we
> change the RP configuration, as 581cf67cb6f6 ("PCI: Update saved Max
> Payload Size in pcie_set_mps()") does?

Long term I would like to update the saved state whenever config space
is written.  For PCIe Extended Capabilities, that can't be done
efficiently because we'd have to traverse the list of saved capabilities,
check whether the written register needs to be saved and update it if so.

But David Matlack has a series pending which promises to solve the
efficiency problem:

https://lore.kernel.org/r/20261215215406.985352-1-dmatlack@google.com/

I've reviewed v2 of that series and I'll also review v3 in the hope of
expediting its acceptance.  David's motivation is to address issues in
liveupdate, but the series is useful beyond that:  It changes the way
Extended Capabilities are saved.  With that series accepted, determining
whether a register write requires an update to the saved state becomes
a cheap hweight operation.  Many arches have special, high-performance
instructions for that.

So I envision that we get rid of all the manual updating of the saved
state and we drop almost all pci_save_state() calls.  Instead, we update
the saved state when a register is written, so we always have an exact
copy of register state that is never stale.

Thanks,

Lukas

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514153;
	b=FOfbSC4iDi5XIcDanfqNNjPUQMnUjJ+h3vK+VMlMQxuCU08iupkSLgOugdwZrHgFBIXc
	 eGD12w9JWSDz0Lh9RDHUSM/xzAoxF8E+XP+e6vcFonKv+7zWP335TIO6QR3ulQxrOGgur
	 17w7XqJEnDEpP6Eau/HI15gnsiv2JX6Lfhkcr3nfPj20GA3C3x9LWqjy6GOAArIiCqSFg
	 nJZDPyosAWQ9XL8VBD2hPR3TEg/CDZvsgZ7BInG5Yry3RGyDepG7U5ylbErH+37002MMk
	 BT5z1v/1SSgE1bWt+siYCALDwzWJ7xN1xrYf6Qsz2kDKm67VqwAViSAltHVms5DWqHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514153;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rLoG3OG891b9OxdHFAAzovAI41IVvGFkg8XUk9Sqn+Q=;
	b=T/LEWwA+EhfMCqp8SflWR+o/UY/gPbfQjeC/4WswQV+IDrXUylNlPnJGhOL0edBAyWOS
	 4TJoC5BuseKPujV9f4SlYu0ux0FnGpKfXHCdl5OLyJCx7I72qltemGy8nxAWQ6RbTBNjM
	 2C8rHS1m3QKtZqZGa+DEy7ZEiD6nFV7zwqucRA4peL0Gdt7jLHWZMwJFQn2mp6M+vbZc1
	 I5Z/NkSgirDJRTp72AYewyMQGQ2BSLeHomKs/Ox9U28w2NaoTlze2We4num2ubYUiW4+Y
	 f50s4envciWR7RAfA3CzuOSMC2LkjLtYzQ8W7QiWFQF7AL+89CUljV36ZThXrmRevhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F53606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 13:29:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7E31F0156E;
	Thu, 17 Dec 2026 13:29:07 +0000 (UTC)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/3] PCI: Save Root Port state before resetting it
 with reset_root_port()
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Lukas Wunner <lukas@wunner.de>, Rosen Penev <rosenp@gmail.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>, 
 Rob Herring <robh@kernel.org>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Niklas Cassel <cassel@kernel.org>, Alex Williamson <alex@shazbot.org>, 
 linux-pci@vger.kernel.org, Paul Cercueil <paul.cercueil@bootlin.com>, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261216204305.GA2702812@bhelgaas>
References: <20261216204305.GA2702812@bhelgaas>
Date: Thu, 17 Dec 2026 18:59:04 +0530
Message-Id: <179751414415.62896.7327595130903129577.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4835;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=Aowp0DeNvue7QrFnZhF2mLeHZP/16n0Bn6/yi2XO0Ys=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI+OjJDJklaZqfGoLGPw7MjZgFRP67oeNazxBi
 t7iEeLUtlCJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayPjowAKCRBVnxHm/pHO
 9XBJB/sFG/5GoJdX4cTlRDe55fljd/M9yKztnelhHO4R+6q3Qywvy6rjjdQOimTVTFJgjkw8ZGW
 fB2jRo7OoX14TDM05BFqKRjyK2dZpQfgTgq1vlsem8QvJPq9V7e3z1QWOsuJPFPjI1voP1mFscb
 Zvqzv2/E9PX0lE8haCtqyvPHtHe5TynjqwuVDR93MP8+mooeckmVMPfDRahfDatQvcberDUQ3y4
 ReqS2dJ1HNnZmcxHaokX24jM9wVt4Qj3FH11p4g0jjUIQ/p+Hz+wq3wmPKRSICmx+a/x08jlAV2
 sMcuW+VRtbiA2U+vadZftK0Qyb6mYNxtrYD4wDLboJ3XLc5v
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-16 14:43 -0600, Bjorn Helgaas wrote:
> On Wed, Dec 16, 2026 at 09:00:28PM +0100, Lukas Wunner wrote:
> > On Wed, Dec 16, 2026 at 01:27:52PM -0600, Bjorn Helgaas wrote:
> > > On Thu, Dec 10, 2026 at 03:41:20PM -0800, Rosen Penev wrote:
> > > > pcibios_reset_secondary_bus() restores the Root Port's config space after
> > > > host->reset_root_port(),
> > > 
> > > This was added by 3fc686d550f6 ("PCI/ERR: Add support for resetting
> > > the Root Ports in a platform-specific way"), but looking at that
> > > commit again, I don't quite understand it.
> > > 
> > > pcibios_reset_secondary_bus() takes a PCI bridge device "dev" and
> > > resets all the devices *below* "dev", not "dev" itself.
> > > 
> > > But if we pass a Root Port to pcibios_reset_secondary_bus() we instead
> > > reset the Root Port *itself*, not the devices below it, which doesn't
> > > seem right.
> > 
> > My understanding of the commit message of 3fc686d550f6 is that
> > without the platform-specific reset, the Root Port is not in a
> > usable, pristine state and that a Secondary Bus Reset is therefore
> > not sufficient.
> > 

reset_root_port() is in this function for two reasons:

1. When the link is down (LDn), then both the Root Port and Host Bridge (and
PHY) goes to a dormant state and needs to be reset to become operational again.

2. When the link is intact and a driver/user triggers SBR, then we've seen
issues in some platforms in getting the link back to operational state. The
link sometimes goes to LDn state and never recovers back without a reset of the
Root Port/Host Bridge. So to be on the conservative side, we are resettting the
whole Root Port/Host Bridge in the case of SBR.

> > Resetting the Root Port results in a Hot Reset being propagated
> > down the hierarchy, so it implies a Secondary Bus Reset.
> 
> Yes.
> 
> > The AER driver performs an FLR if a Root Port itself reports an
> > Uncorrectable Error.  That would probably be the equivalent of
> > performing a platform-specific reset.  I'm not familiar enough
> > with PCIe host controllers on arm platforms (which are the
> > target audience of 3fc686d550f6) to say more about this.
> 
> I don't think either FLR or SBR works on Root Ports, so we need some
> platform-specific method.

True.

>  I just think pcibios_reset_secondary_bus()
> is the wrong place for it.  Using host->reset_root_port() there makes
> the "bus" method unnecessarily platform-specific: most platforms only
> reset the target via SBR; others reset both the RP and the target.
> 

I have a different opinion. The 'pcibios' prefix indicates that this function
should invoke platform specific methods to trigger SBR. Since Qcom (maybe other
vendor SoCs defining 'reset_root_port()' callback) doesn't realiably support
triggering SBR through Bridge Control Register, this callback resets the whole
hierarchy through platform specific means.

Only gap here is that, this reset mechanism wouldn't propagate Hot Reset down
the hierarchy, but it does assert PERST# during the flow. So effectively both
results in Conventional Reset getting triggered.

> > > I'm not convinced we should be using .reset_root_port() here, but if
> > > we do, this feels like whack-a-mole where we might have to do this in
> > > many places.  What if we updated the save state at the point where we
> > > change the RP configuration, as 581cf67cb6f6 ("PCI: Update saved Max
> > > Payload Size in pcie_set_mps()") does?
> > 
> > Long term I would like to update the saved state whenever config space
> > is written.  For PCIe Extended Capabilities, that can't be done
> > efficiently because we'd have to traverse the list of saved capabilities,
> > check whether the written register needs to be saved and update it if so.
> > 
> > But David Matlack has a series pending which promises to solve the
> > efficiency problem:
> > 
> > https://lore.kernel.org/r/20261215215406.985352-1-dmatlack@google.com/
> > 
> > I've reviewed v2 of that series and I'll also review v3 in the hope of
> > expediting its acceptance.  David's motivation is to address issues in
> > liveupdate, but the series is useful beyond that:  It changes the way
> > Extended Capabilities are saved.  With that series accepted, determining
> > whether a register write requires an update to the saved state becomes
> > a cheap hweight operation.  Many arches have special, high-performance
> > instructions for that.
> > 
> > So I envision that we get rid of all the manual updating of the saved
> > state and we drop almost all pci_save_state() calls.  Instead, we update
> > the saved state when a register is written, so we always have an exact
> > copy of register state that is never stale.
> 
> That sounds great.
> 

Indeed.

- Mani



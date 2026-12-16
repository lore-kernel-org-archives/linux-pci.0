Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461886;
	b=v/Kth0aDaBnEjyzENnQ1RiBWouowu4fn6AGQZ1z8Fa8aT5MFRNpwH5hZ+IirlCnJnmm8
	 2mYEYDejcGr6W6B8JNOn34bK2+NzXwabZNtPYosS/rfmyyUDM7AxpGW3uzQGqYJgUoQjk
	 5hta3TNZctEKWYkeFCaqZY1GrdBghA6xyxMXHFtoVy6yWUU0MWic49IA4EvcHGvT6e17A
	 Lm3b/xUPVY6LvQtapmAT1iIKW1a6hyaBHoXNsey/y5YBEqgUo1FvybcafrPA6DCg5mz1y
	 wyDGvDVlsIfmF0E0XrUxir4aoioMvgCoF/Xw/9eaO2VvMD00KZEeC3BxUNiFpYDnwMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461886;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=JOIpGV+earFNFCw4Yj+tOJcLKqqpbDIkKPpdWmUb/B4=;
	b=35CFp6+zd9J90Qm7z7NMFcqL4rHWqEn4UEoFQGiziXVtLT5xdiF/eT3GP8u7jTHz8mHs
	 FxgAXHiEikqlJ+azslKv4oHbfKdj7mCsZbmZDiHtTsOyLRkuDI++AiG7JDkJRGa4GOUtW
	 i/xiYYZDvQ/YwstyMbwNh4rnMgSOwwwHytb3b1rWLoKMPWO8IXAtKGLJg61yLrvxd/A4B
	 irLbKXdEOoTdCL/cB+lhpKvg3TNoDYj0yGcvaBL3i41a2bVeXkROne9oMLnUiCcZOdTgQ
	 4RnnuButLOHcDScrrXcltnZcVquMfx2ECLAAlis1UH+pvBd4ioQqSzA/Sk1KC2JxQjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZdFa/48B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C547606A320;
	Wed, 16 Dec 2026 22:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdFa/48B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92F521F00936;
	Wed, 16 Dec 2026 22:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461885;
	bh=JOIpGV+earFNFCw4Yj+tOJcLKqqpbDIkKPpdWmUb/B4=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=ZdFa/48BctCu925AAXSXr1alRN9HbXu0YGvxHbIMli4mbuSnh7Ig4X2MqI8AEa54+
	 B1qO/Mxm1lHo+Fb8vl+a4AYCpJYW8iOBJIywzA8SYKGa/bjZQrcvDDY1c+7IzK+OzL
	 Te8mnc+U6U804ZqOBwb5lKgLP0xxbROWFLPHIjkGC6CPkimO3q09JrmjmHgwyLuYz1
	 nvPG83LtzZ+4th+6hT+Pdo/C8bYcbUzLSysu/3/J1RXMclPZchL4F6fzjob3vZFwcf
	 /7PtkXKlVE61SLVzeOvrXfwaHB+eNYTRztrMUz9r+BnV+GBoJlEn/y3EcPjzhHcHOq
	 1FPqlPdmXW1ow==
Date: Wed, 16 Dec 2026 16:58:04 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>
Cc: Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>, Imre Kaloz <kaloz@kernel.org>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-pci@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: [PATCH v1] ARM: orion5x: convert to
 pci_assign_unassigned_bus_resources()
Message-ID: <20261216225804.GA2721816@bhelgaas>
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
In-Reply-To: <cd0c1cf0-1852-95e1-68a7-9b4cb317cb55@linux.intel.com>

On Thu, Dec 17, 2026 at 12:46:45AM +0200, Ilpo Järvinen wrote:
> On Tue, 15 Dec 2026, Bjorn Helgaas wrote:
> > On Sat, Dec 12, 2026 at 11:21:21AM -0500, Sasha Levin wrote:
> > > On Fri, Dec 11, 2026 at 06:32:27PM -0600, Bjorn Helgaas wrote:
> > > > @@ -1013,7 +1013,7 @@ void pci_common_init(struct hw_pci *hw)
> > > >  			struct pci_bus *child;
> > > >
> > > >  			pci_bus_size_bridges(bus);
> > > > -			pci_bus_assign_resources(bus);
> > > > +			pci_assign_unassigned_bus_resources(bus);
> > > 
> > > This is pci_common_init_dev() from bios32.c. 316c5d0daac1 ("ARM: orion5x: fold
> > > plat-orion/pcie.c and hw_pci into pci.c") moved it to orion5x, and c72fca32f8d1
> > > ("PCI: Add pci_bus_size_and_assign_resources()") had already converted it in
> > > bios32.c:
> > > 
> > > -			pci_bus_size_bridges(bus);
> > > -			pci_bus_assign_resources(bus);
> > > +			pci_bus_size_and_assign_resources(bus);
> > > 
> > > The function is gone from bios32.c after the move, so the merge drops that hunk
> > > and orion5x needs the same change. With pci_bus_size_bridges() left in, the
> > > buses below get sized there and then once more in
> > > pci_assign_unassigned_bus_resources().
> > > 
> > > It's the fixup I sent Mark on Tuesday, and next-20261210 had it:
> > > 
> > > https://lore.kernel.org/all/20261208182013.3354589-1-sashal@kernel.org/
> > > 
> > > The xtalk-bridge one is here, it isn't in mips-next yet:
> > > 
> > > https://lore.kernel.org/all/20261208182024.3355014-1-sashal@kernel.org/
> > 
> > pci_assign_unassigned_bus_resources() is a drop-in replacement for
> > pci_bus_assign_resources() after the preceding patches queued on
> > pci/resource,
> 
> Yes and no. pci_bus_size_and_assign_resources() is 1:1 replacement for 
> the combination of those two calls.
> 
> > but I'm not 100% sure that's true *without* those patches.
> 
> These are not the same:
> 
> void pci_assign_unassigned_slot_resources(struct pci_bus *bus, u16 slot)
> 	...
>         __pci_bus_assign_resources(bus, &add_list, NULL);
> 
> void pci_bus_size_and_assign_resources(struct pci_bus *bus)
> 	...
>         __pci_bus_assign_resources(bus, NULL, NULL);
> 
> (Also, pci_bus_size_and_assign_resources() sizes the bus itself.)
> 
> 
> That add_list difference is half-dead already though.
> 
> Once all its deps have been accepted first (a few more series to send 
> still besides the already inflight ones ;-)), my pending work already has 
> a nice little 35 patch (currently) series that rewrites the fitting and 
> assignment passes (finally making it somewhat tractable for mere mortals).
> 
> In that process also the NULL add_list is eliminated entirely.

So is it OK if I drop this:

> >   2a132cd3f0ca ("PCI: Remove pci_bus_assign_resources()")

and let you sort it out in the next cycle?

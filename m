Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269549;
	b=oexdyq2BSDwu/6Tdz25moR2tnHIxp6rR6RfHqeq+U1I+C+KIM82J6cuhYM2ctiL9Cx1I
	 XtDZOLZZ10BeSa278BntAXCO9GMLp18djIFvKDpklNx5qnzAuZW3HlRBRAn7nx81NwH6H
	 hFOUdkz4MjP80HcoxIwZaXsJex/BscKZF/5q0xyedkb4bdRlYK0y2BxkpWCWgd8rfmcqq
	 ramQAXjbLT0wX003Kx8F7f9bloCYLDyCEsOENK3XtYknxPZlvWFNTXtR09JIX3EJoA5Fu
	 3ktOcaEVVXgOw4KngFL8tHKV6vwuChaZFvWAeTbZgiiP2H7nVp5LvII/EIzJFFQ3WpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269549;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=stng7B5ZJpyJ3IRVRulpn+FhSH6Q3cGugA5rkHbKAQk=;
	b=Z0s98PS+wZwkr2v/sI+uWAZnEqnTOLWW6w7A0GMcEltBDyBGEOzlDzEb8qsyNmbXAGwT
	 3KVMUSNWKQ0PGPcXgcwrYxwnztB6PALDU70lho5WZ7u+dMdqpUiIOiJpatKFwdwpykO8k
	 7UeQsc9UTTtbWpWY7tCPrthHZLdKMIdh3RfHuzjxB9pzgMakNuVX/w9cRu+JMqVt9uoMW
	 h00G3ctRHtGgfaBoWgSVM+gQdxRxlj9rrx16VVkqkqrN6ui61puRgFV6ZeOwTxdtcCzQ+
	 mfWsO8xeXwdbr4UlsxVrKAeOhHEx+CJUBvEbU0gccXEuuASSt525rWeJh3MT2TYQldQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeobqFv4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B01606A33B;
	Mon, 14 Dec 2026 17:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeobqFv4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21601F01569;
	Mon, 14 Dec 2026 17:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269549;
	bh=stng7B5ZJpyJ3IRVRulpn+FhSH6Q3cGugA5rkHbKAQk=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=EeobqFv4El6vjD5s3K2v5wjLnUOBnLM88kyP/LaUIzVWn1YMmMDnnjjM3/pcqIJQR
	 dphV4TUYsrjkkQF/e+L/uxHwpbqHrgrzy3HhlQZi1QVx7rXtGIxjjl2YA8zheZB7Qi
	 gfkZMPNF9Wfb+pfbI7+CthxvZShbfTZYasKhJl2hjmspZrAoHYCyGlqTIwLj9IDqCT
	 0xiVCucsdFe9ZD5bEk96/ZjSjLbhnyRKp/P43N/3AoTCmCe/fyTQmZBXUrVOKinh6E
	 UOIimlv3L9Rp9YAdo0NVmPX8I11YUCfDdfHh7Unwz4nORSt6vUlYfogoI/qvu6+7x6
	 7raqOWTJ/bVMQ==
Date: Mon, 14 Dec 2026 11:32:27 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Koichiro Den <den@valinux.co.jp>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce
 IRQ with AER IRQ on R-Car Gen5
Message-ID: <20261214173227.GA2467319@bhelgaas>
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
In-Reply-To: <ff13bf73-f775-4084-9aaa-e8d2a35b6d2e@mailbox.org>

On Mon, Dec 14, 2026 at 06:21:56PM +0100, Marek Vasut wrote:
> On 12/14/26 5:45 PM, Bjorn Helgaas wrote:
> > On Sat, Dec 12, 2026 at 07:02:59PM +0100, Marek Vasut wrote:
> > > On 11/5/26 5:38 PM, Marek Vasut wrote:
> > > 
> > > Hello one more time,
> > > 
> > > > > On Mon, 26 Oct 2026 23:44:18 +0100, Marek Vasut wrote:
> > > > > > dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with
> > > > > > AER IRQ on R-Car Gen5
> > > > > 
> > > > > Applied, thanks!
> > > > > 
> > > > > [1/1] dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with
> > > > > AER IRQ on R-Car Gen5
> > > > >         commit: d0373ae3a85d8bfe3f2e96f2d8acd2774b079660
> > > > 
> > > > Can you please make sure this lands in 7.4, so the bindings in 7.4 won't
> > > > be divergent ?
> > > 
> > > I am a bit worried this didn't make it into 7.4 . Is there still a chance to
> > > include it in 7.4 ?
> > 
> > Yes.  It looks like maybe your request to put it in v7.4 didn't make
> > it to the mailing list?
> 
> Hmmmmm, odd, I also don't see it in lore.
> 
> I also cannot find the aforementioned commit
> d0373ae3a85d8bfe3f2e96f2d8acd2774b079660 in pci.git , but maybe that was
> some intermediate commit . I do see it in next as commit 2fcb7513361b
> ("dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with AER IRQ on
> R-Car Gen5") .
> 
> > I'd like to tweak the commit log to connect it more directly with
> > 5b555a496160 ("dt-bindings: PCI: rcar-gen4-pci-host: Add R-Car X5H
> > PCIe4 compatible") to help explain to non-R-Car experts why it's
> > important for v7.4.  For example, something like this?
> > 
> >    dt-bindings: PCI: rcar-gen4-pci-host: Fix R-Car X5H PCIe4 interrupt-names
> > 
> >    5b555a496160 ("dt-bindings: PCI: rcar-gen4-pci-host: Add R-Car X5H
> >    PCIe4 compatible") added a new renesas,rcar-gen5-pcie4 'compatible'
> >    that inherited the (msi, dma, sft_ce, app) interrupt-names used by
> >    existing PCIe hosts.
> > 
> >    But renesas,rcar-gen5-pcie4 does not have a dedicated sft_ce IRQ and
> >    does have a dedicated AER interrupt.
> > 
> >    Correct this so the (msi, dma, sft_ce, app) interrupt-names apply
> >    only to renesas,rcar-gen4-pcie, and add (msi, dma, app, aer)
> >    interrupt-names to renesas,rcar-gen5-pcie4 (e.g., X5H).
> 
> Please do, thank you.

Dropped from pci/controller/dwc-rcar-gen4 and moved to pci/for-linus
for v7.4, thank you!

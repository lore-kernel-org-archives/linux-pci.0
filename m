Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266712;
	b=01ZXigpjY/geQdhY5jD5PGpWMx9LjGS6FQZyx7YsKTfe2yNJOOR0nNIW7B33a59UGvqs
	 SxUwqTcDJk0cAlpOHcEHalSl/fgN8XHfsHiN9dKOZJSsayD7lOoiGlXthzcakMGLfCSTZ
	 QcdN5CR9BT4VsGG1ULphuJpQL8LPh3iIV8vb9SCkV5DUdRG0/6qVs94ModDKATqGJOzUp
	 3XCavExr3YRpzQHdOvSvtGzxh+KVPEsI9nc8ybCM8gP/ioCFyF3BEqbg76IVCVpz0P9FP
	 6iwNg18LN+bg968ev4o7rvNwHncUz8hB/GQ98Ov5TdyG/7JK98C53/YvBSiiplPHXIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=RnLNxZeWo/JgkmFAr2qI2gu1iK1BjnTX1x19l8+g3D4=;
	b=cQnxbHse3dxrpbu6K/EdyI4uyOnKRcc1cFkdfDiwZDfd1NUJsuTfN6k8+hFhX0tgLpOe
	 YO1cRoDtAbPLqJ14rTL+Ko/nvEy/fcCKz6tKjTfshlLA6V7w5aQtdV68ThC+KImOjNKoy
	 N+eocI4QXok2zxrp3RKCB4DV+GWDdWL82AJ6zwAIAD/LqzDDGFztf2zizYcVPxlpohjti
	 NEmpHAV2T3r+vfTbZVrveg63QkKxQpSFotvO/UjHkKOkohZHV8Y0YHgGX1xozAMIEajWe
	 8rpVCx/iufS8kypiNp8LkpskpGHecpi3GjfMcMjZRX9MBIAhIKZMemSOoP6+F3FDbBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Kgl/4EMI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF95606A33A;
	Mon, 14 Dec 2026 16:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kgl/4EMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8431F00936;
	Mon, 14 Dec 2026 16:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266712;
	bh=RnLNxZeWo/JgkmFAr2qI2gu1iK1BjnTX1x19l8+g3D4=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Kgl/4EMI491x8z5OExlinn7Ch55iDRoBnbDPTqfMmUyPYqludwDNyWOzEY3UTykWa
	 omDIrXWvAAwDepgmvib/TZLSKUS4FcHVFqMQnKrgVwkiMcQrddT/8Ky6q1jsUkokeV
	 Vjc40PehpuPf5rZzSXHTsHYk8dBZaCmCjrUtcCCemq5gScbPWNYXR1i305OivUj5b1
	 eK5a2AE3g+GnEOrdRu++PCdRXEKIAjhW3a7KMEAL02FQmjn/0yEdtbvjcThqc4YR2B
	 rIxAIv+ejnd4LkPJtATPripO0gaYE3JRijIIPA0kyFRJTGeIwWRV3mvIL6jAJ2fJPZ
	 1FizBR9GUQwdg==
Date: Mon, 14 Dec 2026 10:45:11 -0600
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
Message-ID: <20261214164511.GA2436152@bhelgaas>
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
In-Reply-To: <dab257f7-8fb4-4803-b071-3f9749a51ab9@mailbox.org>

On Sat, Dec 12, 2026 at 07:02:59PM +0100, Marek Vasut wrote:
> On 11/5/26 5:38 PM, Marek Vasut wrote:
> 
> Hello one more time,
> 
> > > On Mon, 26 Oct 2026 23:44:18 +0100, Marek Vasut wrote:
> > > > dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with
> > > > AER IRQ on R-Car Gen5
> > > 
> > > Applied, thanks!
> > > 
> > > [1/1] dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with
> > > AER IRQ on R-Car Gen5
> > >        commit: d0373ae3a85d8bfe3f2e96f2d8acd2774b079660
> > 
> > Can you please make sure this lands in 7.4, so the bindings in 7.4 won't
> > be divergent ?
> 
> I am a bit worried this didn't make it into 7.4 . Is there still a chance to
> include it in 7.4 ?

Yes.  It looks like maybe your request to put it in v7.4 didn't make
it to the mailing list?

I'd like to tweak the commit log to connect it more directly with
5b555a496160 ("dt-bindings: PCI: rcar-gen4-pci-host: Add R-Car X5H
PCIe4 compatible") to help explain to non-R-Car experts why it's
important for v7.4.  For example, something like this?

  dt-bindings: PCI: rcar-gen4-pci-host: Fix R-Car X5H PCIe4 interrupt-names

  5b555a496160 ("dt-bindings: PCI: rcar-gen4-pci-host: Add R-Car X5H
  PCIe4 compatible") added a new renesas,rcar-gen5-pcie4 'compatible'
  that inherited the (msi, dma, sft_ce, app) interrupt-names used by
  existing PCIe hosts.

  But renesas,rcar-gen5-pcie4 does not have a dedicated sft_ce IRQ and
  does have a dedicated AER interrupt.

  Correct this so the (msi, dma, sft_ce, app) interrupt-names apply
  only to renesas,rcar-gen4-pcie, and add (msi, dma, app, aer)
  interrupt-names to renesas,rcar-gen5-pcie4 (e.g., X5H).

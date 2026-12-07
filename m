Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681612;
	b=Cm4t3OzM9x6Gx2lP7T8PYjxRwWKyQoCGzoXdJ5HYA6y0TxB+ciLTbrYA/swfG1E3tGrW
	 KrgW1ZO5S3R79kch2yvVYzAEL86ykLHVu6U4RxdAZWUP86nLjQhbTZqi8+tWOvLIjEk8j
	 1rBSTjF4MPbi9JFDpycUhCAPL9R3KvTc2koWGRt/Pmw2f3kdlIo37aoTfs6MU6XrZWBGw
	 pMxwIHrM5RN/gpCbzhHGWUqcyRbMJ4oP7U6i8JjopHvlAp9vHH8tBDRW7OVpNGCrjUE89
	 ALTAa1UZcKa5N8m8i3eGFDSKepPAH4nf+lSuDljOwIgYfmftecNmIj1gGNx3XTMpf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681612;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7nuB+PSvRyWfQjWWmEKaKj8RUcx072Tnp4PeTsMookM=;
	b=pZ4piHStmIVUnV2xGwfw9emFKMdRtwcZEkqRTc9AGJaxoWb22dU4ejewzMIrGdc7jt81
	 Cd4tBdDT30XLbkn8n8mi12P+FiEUvGOEAarR7ChYQD4J1Lo3I0DHo846V5KtFJmgLlQVw
	 zGOKNDPDkQ3p6lT/P+23WSbczvNUt/pBxcaJnlyxhyga7D9UOz1uP4XQ42+oV41VJdlIT
	 E6x0p48oUeWgNu1wXNpwuLxud/VP3VSGT1SQKM2AebExHORE3zBVusyOJLol7+T8V5wGT
	 k0oKOxwoJueP4YymZRTleS0UbW49xqx3Xez8i7Rfp2MQuVG7zdshsJDjkqPlcFfZcEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckyr0iHF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6A6606A334;
	Mon,  7 Dec 2026 22:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckyr0iHF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D305B1F00A06;
	Mon,  7 Dec 2026 22:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681612;
	bh=7nuB+PSvRyWfQjWWmEKaKj8RUcx072Tnp4PeTsMookM=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=ckyr0iHFPQKfKSo8rlqDeay1tqrzyqXTMv6SctVWIUNCswEWM3CbQEE78RCV5wQ7z
	 0DT30Pp+LrZp14SPuM8NXTTgPQrwTjURAO0HkLXNJIiyspbnROrOTLrhqnqjFW0OCt
	 bU/Qo8WtVgrp+QjPVmszaxH4lM/knTDmoteRF1/XweTpnNyc0DGmlmZpwIbaVGH9f1
	 BITbQQViYZq3U8o+IhATkIly64P+9WAQMe8x6i3nhqIby/xFc6VQbxHbD2h2EHoUez
	 GSEDew2ifL1ru3wQPg2Uozbx7OWlBjLwiBjDBo7uSIngZomUIONxl+I7f43VQzclEl
	 t6HvCO+f961tw==
Date: Mon, 7 Dec 2026 16:13:30 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/9] dt-bindings: PCI: allwinner,sun60i-a733-pcie: Add
 binding
Message-ID: <20261207221330.GA1461221@bhelgaas>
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
In-Reply-To: <20261207212820.GA3369152-robh@kernel.org>

On Mon, Dec 07, 2026 at 03:28:20PM -0600, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 02:18:16PM -0600, Bjorn Helgaas wrote:
> > On Mon, Nov 30, 2026 at 04:24:44PM +1100, Alastair D'Silva wrote:
> > > Add Devicetree binding for the Allwinner A733 (sun60i) DesignWare PCIe
> > > Root Complex controller.
> > 
> > Please structure in a way that allows multiple Root Ports per
> > controller.  Even if no current devices will have multiple RPs, future
> > ones might, and it's helpful to use a similar structure across
> > drivers.  See
> > https://lore.kernel.org/linux-pci/20250625221653.GA1590146@bhelgaas/
> > for examples.
> 
> I agree, but the only thing I see in this that should be moved is 
> 'vpcie3v3-supply' being a somewhat standard PCI slot signal. 'phys' 
> might be, but really we don't know for controller specific things 
> what could be per RP until we have more than one RP. If there is more 
> than 1 in the future, then that's going to be a new compatible and 
> binding anyways.

Thanks Rob, I'm not DT-literate enough to really opine here so I meant
more of a heads-up than anything.  I do see things like
max-link-speed and num-lanes that seem RP-specific.  A new compatible
solves the issue, but doesn't it still lead to have two separate paths
in the driver, i.e., one that looks in the RC stanza and another
that looks in the RP stanza?

Bjorn

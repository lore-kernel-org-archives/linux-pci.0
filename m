Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069898;
	b=vlNcmloCw8f8G2gfdLjlpxIbsA5DfwQO5VEAgRIw0OGMb83flv/mEWap+CbN9107yUgb
	 FdwkpY53g3hLn1DTKzozG4lh2GBUJuyaZqrvPXAZjT5Nrf3o9LwCpYmRNFF/qIZWNLpue
	 AZVc844BbY8TS+BEUW9v31fh75nFTbfZlJ4ATOcn9t2aSNLdfxocMD7yBsi6DNJk1HDf2
	 OrFF0ucRxwz/9kOuDKka8jkF3rdBsSo2pBFBguzfCjENKW+HFZ5jsqx5XbpmgvmpvcLRH
	 QmPN5q25TSeMaqyYcqv2NEY4JBxmULdwWsfBe6jGFQYcGMiKK0HCGyUv0rqI+5W+XEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069898;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QsZsg8IQ1S6oJ14hMiIFTifRGjrjYSeKIMeb+v0jAgw=;
	b=i8brJC1r8cNojHnOT1Qnhpdf5xyHHuwiKYMaRhM/2nQAeZUxWhYeKsbrrfDwLnJkAH1s
	 QJdhK4JbcdRPaCdAwhf8rGpMrx3LKe9Ld28E0SEH9/OchXVDv4281tzaHt1MmMF49AFED
	 OuW3X7E5J6v7AJ4TCt1KWrnoXiG2iJ3FEvhfG0HAbU3hcr8y7c9f8AnqF44tkUmLMKPuz
	 7q8dlIZsY31pwsMuT2ppEbISKSBzITb7ZeZpfYp5iM265fchrkmLMEc1V8L+InQqr8A6T
	 L48LjeNNR9Uy9t+jPM/fgOyuud1JLlOqPB95MXzn/SA8847+GFC11ecOfsj9Bjg+39Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8Gfk2OR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7232606A327;
	Mon, 30 Nov 2026 20:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8Gfk2OR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DB51F0089A;
	Mon, 30 Nov 2026 20:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069897;
	bh=QsZsg8IQ1S6oJ14hMiIFTifRGjrjYSeKIMeb+v0jAgw=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=K8Gfk2ORpgxBO7vjzoMkhKU92I9DDd0NG7FZ1U9QjqQYKzg80pUg0UAxl633MzOZx
	 J2NcydLPidqVxW7U2MTusQ1XDWdsUWVIsiPuf68/21/2xjWJVsH2zEC23tA80PFJSh
	 qiKDazkjKv2C+1FGSBmJf1F00qnJ0VqhMMx9S6Q5ILI30HCil2hr7c9pkrO0z1Gcq9
	 6pBE0f7z5JgxgjS3D+iXk/rn9Omksv4I2Boaef1zKTs3cdjehMNi3BPwOTuxsTWcf5
	 HJiIYn7zIkuk3eDDv40QzxQ7u5WuJmFBTC45bKUMxMsPq/PftqhWbYU8m7Vjvnz+Te
	 98EeW1qdJpBJg==
Date: Mon, 30 Nov 2026 14:18:16 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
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
Message-ID: <20261130201816.GA347006@bhelgaas>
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
In-Reply-To: <20261130052450.177136-4-alastair@d-silva.org>

On Mon, Nov 30, 2026 at 04:24:44PM +1100, Alastair D'Silva wrote:
> Add Devicetree binding for the Allwinner A733 (sun60i) DesignWare PCIe
> Root Complex controller.

Please structure in a way that allows multiple Root Ports per
controller.  Even if no current devices will have multiple RPs, future
ones might, and it's helpful to use a similar structure across
drivers.  See
https://lore.kernel.org/linux-pci/20250625221653.GA1590146@bhelgaas/
for examples.

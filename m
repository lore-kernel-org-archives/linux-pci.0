Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835305;
	b=KZ598tiJ9VzJNjCcb48YqTQfM2KWlDJNsk3FDdIBCkcHNnOd6XoO4QiSsI9UkZy6P4JQ
	 R7R1J1NuJ0Foph9Wbyk5ksYWrRT6PtAXDYcCEU8OpwLwvdjwqvMAFIEPMwJqeJiMZwqiZ
	 9vUlKGLJMyPBKoVcW1u59o8J51rCeb+eCcZfOzqOGXnjw1Qux6oWDEhTv2C2wQfG5nPCg
	 sdAiyAoFXQ5ji1AOnYA0bRG/SINuA7sysNNj66k13111qFJbBOG5LXDcM/LumOI3PvZmM
	 u4XpPBqG4nJCKzX7bXCA0VLl9yA96SYIABmkp7xHjsLue7HqkmLMn8R87xTMaZkW9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835305;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XfT6x3CVzwY1D4PO7UfEDjsvYzVFC4lu/QSAm6TZQoE=;
	b=p8bYeTEG83nxmXjOPSqo2wYh/Kz6xsLcnFr/6IlGiZSZ3ufehZuXdaSc11FFwC3IP8J2
	 hWQX3XQilgDDVc7vCC9HJrfMgFbuZCQqt9inIdMeI5BVGW/u2cDhjVDtIorK+UtywblBz
	 cyg3YOKCiPIID8NoCeH6/wY9pmi2bPb3yRjxSE75AWzLGlp7KPLpf+nmafiXMbrNZXUt8
	 OmmCVyRscUK4JG76eoapU7gUe8IZRPFgD/IXKajABFsXFxmqnQWyxdUCT6Zot+BqZroMr
	 2NGNudIX1b2Fs2CB5MpX/kvBREIOtkKWaRPcwrzMcAnTquFIWmdJw/imIHivGiCI3Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ysh/g7lR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA2E606A32D;
	Wed,  9 Dec 2026 16:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ysh/g7lR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 054361F00936;
	Wed,  9 Dec 2026 16:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835304;
	bh=XfT6x3CVzwY1D4PO7UfEDjsvYzVFC4lu/QSAm6TZQoE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ysh/g7lROfWMNnIq9PSDjbtXAhwbaDst+TO5Pa9BFoTULbnK185IoQOLVjzVmtYSU
	 XAcz0YO1w8VcrEY1FTn3YYP/EWbDrfVkO5Z3q3u61VbOCYIQHTJK8UWsPoiZYADRhy
	 syq/oeUiQ71Us3R0fmO3ivbwV6h+V7Wm5M4ZiMFLBTwJUT96/G3dsvuwUCr+3e9vyp
	 nEiKsdvZMM2C5ryi5Grn5tTy5rnaLKYSb4iVkh8/MpsOIAMGWQL1biYnpJXE0a7R+R
	 0rCld8RztAFTAef3I8rHjYHvbemSbDDwanXPYAf2kvl1tmm6LR3sIPL17YrDo8yRD0
	 y6GFJomCkLcwQ==
Date: Wed, 9 Dec 2026 17:54:59 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	James Le Cuirot <chewi@gentoo.org>, stable@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] PCI: dw-rockchip: Clear stale link down interrupt before
 unmasking it
Message-ID: <axmH4_PRhFT0Pdr1@ryzen>
References: <20261123121217.1107902-2-cassel@kernel.org>
 <179680191957.82809.8414332996685211269.b4-reply@b4>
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
In-Reply-To: <179680191957.82809.8414332996685211269.b4-reply@b4>

On Wed, Dec 09, 2026 at 01:08:39PM +0530, Manivannan Sadhasivam wrote:
> On 2026-11-23 13:12 +0100, Niklas Cassel wrote:
> > PCIE_LINK_REQ_RST_NOT_INT is set by smlh_req_rst_not, which according to
> > the RK3568 TRM "is asserted after power-on reset until first link up".
> > The bit is thus already pending when the driver unmasks the interrupt
> > after resetting the controller, both in probe and in .reset_root_port(),
> > so the interrupt fires as soon as it is unmasked, even though the link
> > is up. Since each recovery resets the controller again, this results in
> > an endless loop, as seen on a Quartz64 Model B (RK3566):
> > 
> >   pcieport 0000:00:00.0: Recovering Root Port due to Link Down
> >   pcieport 0000:00:00.0: Root Port has been reset
> >   pcieport 0000:00:00.0: AER: device recovery successful
> >   pcieport 0000:00:00.0: Recovering Root Port due to Link Down
> > 
> > Clear the bit before unmasking the interrupt, and in .reset_root_port()
> > only unmask it once the link is back up, like in probe. Also keep the
> > interrupt masked while .reset_root_port() resets the controller, so the
> > link down caused by the reset itself is not reported.
> > 
> > Fixes: b376b3ff9cb0 ("PCI: dw-rockchip: Implement .reset_root_port() and use for link down")
> > Reported-by: James Le Cuirot <chewi@gentoo.org>
> > Closes: https://lore.kernel.org/linux-pci/08cc96c5171fc969b074371692e6d95d46eba60b.camel@gentoo.org/
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Niklas Cassel <cassel@kernel.org>
> 
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Since this is a recent bug, it would be nice if this patch could be picked
up during this release (7.4).


Kind regards,
Niklas

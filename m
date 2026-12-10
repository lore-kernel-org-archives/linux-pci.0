Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913678;
	b=aP3uYTgsQCfLmnneVAPiTgug78gb+pb0/yoqwn6SSo+iCmaaFYJHwq9t68MRCmfSB5wV
	 iVxwEUPhdgZ601jGA7G/Uaelv2ezwTGovgSPri3t+D9GGqoNu3UYxigHUg3t5lCMTSdnQ
	 NEYu+wk5rZHg/OwvhiPGJicp0ZCstgH1B5shYh6m+OUZCMSv0Bt+Nwmzs5wYvpRJsz+zL
	 LpAGjlw+HM5zh7SCQRhU2pI8+NaYElnmrwdxd+DoixT+Nz5gg87u0cKNcPL48sQ0+YcJy
	 81RLYdEo+WwK/NbAAOR1pofdTEK6Lnh0GUxnivhEvLZ1A8qNXoWPqP0mAx1tUONyTIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913678;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=a843o/Db9IuEPboBp/q43YHWgnWIUoMzgp37NaFTmAM=;
	b=j0vyPRQMaBLi5xWHRRvDaiUdcaEiTat8pDKA3fauTfIz81/byg1QoW6T2VzMpS8bfPup
	 lDw58xw+N71psob0j9SRjpL2SHVDAfTO08ZEscYu0pieI3jmbcmTSNsgQ5V8D0eZDC14h
	 eHp4tdeoT/Er0kwOMkg2Mh4XT10P2NTvVxkPbb+6Ac9syfCof+/mz7RBJIkKe9cmN6X4J
	 ZuM8sh1UZVjdT46cXe787kaIsHSCoTX/6X2Ipv3taFs2LwWYlLHViCRKfhV6ubeFRgXzM
	 MEQCGv/k5okpMMOc9CbUXV0ky67V53XidCcMHLpWJ0W5XpU0v4Rr4MLTqxIs5NIhNmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7cBcED2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B3A606A330;
	Thu, 10 Dec 2026 14:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7cBcED2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8989E1F00A11;
	Thu, 10 Dec 2026 14:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913677;
	bh=a843o/Db9IuEPboBp/q43YHWgnWIUoMzgp37NaFTmAM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X7cBcED2tdlGQV9D+J4WQd1R7assVYEZ0E7YfFE1trhQbCi2yPYzzRaOGKZFVl7Lc
	 k9zg3PSs47f5Fkb7+aq7U0Bvr92nj4CZTHcqy4PP14/hSg6jb4cNyvna4vSQp6JTIV
	 H59nqM1Iel/Btt2PmH0SrHpOssDaYGXDrf1dmo0B9/2QZ2HNTidCEmsSs0oUA3CqmZ
	 alUmLStKZOJzu9E5czp1kpF8l8WJpCQFxscaemCOcCB2uEN4T/ns40XMiGSAuCdRa+
	 cl1/hOkE4nm5yF3ZnCMJ6lCarKE/PTeBXgJtYaCZogvWhTCmnhDFaWmFZVJaNDjGxZ
	 t75UU2rNrbptQ==
Date: Thu, 10 Dec 2026 15:41:09 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Yue Wang <yue.wang@amlogic.com>,
	Hans Zhang <18255117159@163.com>, Rob Herring <robh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jon Mason <jdmason@kudzu.us>, Myron Stowe <myron.stowe@redhat.com>,
	Keith Busch <kbusch@kernel.org>, mx2pg@pm.me,
	Lukas Wunner <lukas@wunner.de>, Frank Li <Frank.Li@nxp.com>,
	Mahesh Vaidya <mahesh.vaidya@altera.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 0/3] PCI: Fix and improve default MPS configuration
Message-ID: <axq6BWk814mtTPnc@ryzen>
References: <20261020122854.1500883-5-cassel@kernel.org>
 <20261208225931.GA1607305@bhelgaas>
 <axnH22GOkRUYQY2C@ryzen>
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
In-Reply-To: <axnH22GOkRUYQY2C@ryzen>

On Wed, Dec 09, 2026 at 10:27:55PM +0100, Niklas Cassel wrote:
> On Tue, Dec 08, 2026 at 04:59:31PM -0600, Bjorn Helgaas wrote:
> > On Tue, Oct 20, 2026 at 02:28:54PM +0200, Niklas Cassel wrote:
> 
> (snip)
> 
> > > Hans Zhang (2):
> > >   PCI: Match the hierarchy's MPS to a device's MPSS as necessary
> > >   PCI: meson: Remove redundant MPS configuration
> > > 
> > > Niklas Cassel (1):
> > >   PCI: Configure Root Port MPS after scanning its hierarchy
> > > 
> > >  drivers/pci/controller/dwc/pci-meson.c |  27 +---
> > >  drivers/pci/probe.c                    | 194 ++++++++++++++++++++++++-
> > >  drivers/pci/quirks.c                   |   3 +-
> > >  3 files changed, 195 insertions(+), 29 deletions(-)
> > 
> > I put these on pci/mps for now for v7.5, pending possible tweaks to
> > the meson commit log, thank you!
> 
> Thank you Bjorn.
> 
> Please also consider these patches for the pci/mps branch:
> https://lore.kernel.org/linux-pci/20261013195307.181647-2-cassel@kernel.org/

Thanks for applying this!


> https://lore.kernel.org/linux-pci/20261209212528.3968087-2-cassel@kernel.org/

Sashiko had comments on this, so I sent a V2 here:
https://lore.kernel.org/linux-pci/20261209221400.3997277-2-cassel@kernel.org/


Kind regards,
Niklas

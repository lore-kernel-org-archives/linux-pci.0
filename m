Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428569;
	b=srOEANtQd15PI1yqh3djJkOAosKGLJqeLTbIiIE9xv2xgCkiEeiPDLgJUs4Rb6OzCag3
	 5ypwCwMnjo42cjg458tzCxabyAU5In1NuMEm86OPmaElROj3YXud3exSgCnGcA3ZxamAg
	 GBNNfhs3zUsQVG3JvTK6StIZ3Ek/dYYu0XTtTittvGli2lnnwMhTYaoysgHgvURnpAkI/
	 /7dj6OBFWQ8GLvRGZionoUHlWAbvCR0gUA8tX95okxlDCMHrIWOkwQdiGomjp72+ytOrb
	 KzQJCFy4ND0IR2GpYBL184+dq82wUb6KqLROjM0VIvLCTy0ght3SGVZYAaT2Gf5ox1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428569;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mmiXCe11bwUmtc98cNaOKb2axK/4HVaZ0Vu/H/3LfU0=;
	b=t2eS2q5OW4mCOgy4Pg6liUXZvVoW1oTtCFzj/GQugTZnT2Klo94a64Jef1+g6xiVOVDv
	 cmXJRRfW3iZPV4Ho/edO/id+7ASRNjBL8qB+Ue3U7vYw7yxvJeKWGbfUypwD6yYrSv8jG
	 iTI8YTbqbFIiqM6+V/tJ0IsuH75YFExm3faDAJhl2HfoO0cvasPMLKePX2JiuiahsUUpe
	 v31JUdwdtOwzctJGPzjNQZhbpxoXGNeaSwTzoBYLv/6i+K3fS/ZcI7BFdPTdYNoXGTrLu
	 LKFougUIf6ANuxMHcWAlP5tbNqjoF92s+nmeoLgIacn18H8t7HXx5ms+Stg6WTtZ5og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=br5L74w0;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450C4606A320;
	Wed, 16 Dec 2026 13:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450C4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=br5L74w0
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id CA52E6000094;
	Wed, 16 Dec 2026 14:42:41 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y2cTK123jDAs; Wed, 16 Dec 2026 14:42:40 +0100 (CET)
Received: from inva024.eu-rdc02.nxp.com (inva024.eu-rdc02.nxp.com [134.27.226.22])
	by inva130.nxp.com (Postfix) with ESMTP id 7595D6000096;
	Wed, 16 Dec 2026 14:42:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 7595D6000096
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797428560;
	bh=mmiXCe11bwUmtc98cNaOKb2axK/4HVaZ0Vu/H/3LfU0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=br5L74w0+qrFNrK2zRGG+zeykMO66TI1Gc1r4P4gZN86qAnwcMVT5XosQPY1kJsX/
	 Ef+EOAb+YFwSksaJAyR1Dl26+3CtLKqa3hsIpSwIEXQ17mkzyoLIg8I+DpNrcWsWtV
	 ODDGVrr5x2yicweVX4IXW+o68dWFnoQvchQsutftncrt8UhimmGZmR0I0/yNUwUfmH
	 xL1Pc1Xi4unoVUjq54Psbz6TzXh2zAKkbw3LnxULMb1MtmJQANO0fOfHFoRvBYWy5B
	 2USp0cxu6fJxgTvyMuePA8FxEEVSe8qxX/EWfw20GA7qHU1s73E1EWx9FBEZkaI8c3
	 bF6I8NhxlzSZw==
Received: from lsv051416.swis.nl-cdc01.nxp.com (lsv051416.swis.nl-cdc01.nxp.com [10.168.48.122])
	by inva024.eu-rdc02.nxp.com (Postfix) with ESMTP id 2F40E20351;
	Wed, 16 Dec 2026 14:42:40 +0100 (CET)
Date: Wed, 16 Dec 2026 14:42:40 +0100
From: Jan Petrous <jan.petrous@oss.nxp.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>,
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
	Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>,
	NXP S32 Linux Team <s32@nxp.com>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bogdan Hamciuc <bogdan.hamciuc@nxp.com>,
	Ionut Vicovan <ionut.vicovan@nxp.com>, Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Chester Lin <chester62515@gmail.com>,
	Matthias Brugger <mbrugger@suse.com>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Richard Cochran <richardcochran@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH RFC v4 03/15] dt-bindings: PCI: nxp,s32g-pcie: One PHY
 per lane
Message-ID: <ayKVUNsYY9ER+U5+@lsv051416.swis.nl-cdc01.nxp.com>
References: <20261125-s32g_serdes-v4-0-3bfe0589be8d@oss.nxp.com>
 <20261125-s32g_serdes-v4-3-3bfe0589be8d@oss.nxp.com>
 <awcKsk6KvpnNTbaj@SMW015318>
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
In-Reply-To: <awcKsk6KvpnNTbaj@SMW015318>

Hi Frank,

On Wed, Nov 25, 2026 at 10:20:02AM -0600, Frank Li wrote:
> On Wed, Nov 25, 2026 at 10:33:45AM +0100, Jan Petrous via B4 Relay wrote:
> > From: "Jan Petrous (OSS)" <jan.petrous@oss.nxp.com>
> >
> > The SerDes binding describes a link with one phys entry per lane,
> > <lane PHY_TYPE_PCIE 0 0>. Allow up to two entries on the root port, and
> > make the example reference lane 0 that way.
> >
> > Signed-off-by: Jan Petrous (OSS) <jan.petrous@oss.nxp.com>
> > ---
> >  Documentation/devicetree/bindings/pci/nxp,s32g-pcie.yaml | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pci/nxp,s32g-pcie.yaml b/Documentation/devicetree/bindings/pci/nxp,s32g-pcie.yaml
> > index 66a050028278..b90d169f57ed 100644
> > --- a/Documentation/devicetree/bindings/pci/nxp,s32g-pcie.yaml
> > +++ b/Documentation/devicetree/bindings/pci/nxp,s32g-pcie.yaml
> > @@ -57,7 +57,9 @@ properties:
> >          maxItems: 1
> >
> >        phys:
> > -        maxItems: 1
> > +        minItems: 1
> > +        maxItems: 2
> > +        description: One entry per SerDes lane of the link.
> 
> Needn't such description, that's native means for phys.
> 
Ok, I will drop the description in v5 and keep minItems/maxItems.

Thanks,
Jan


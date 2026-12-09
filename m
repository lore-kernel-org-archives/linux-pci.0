Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851684;
	b=CBRtN0HX/ZS4oTyL22YHBCWoQSj8UjuT8dUvFvb0b2qQFLOQOtjTEjUPxU4HI6/hRudl
	 mqrmBuQZviohUqLoztWQWUYOK2s3IRJRD2CiFFqi18aWPYxYNYB5U9zs4n4c8NRqUH3KY
	 dI1Ln7B8mJFO2cSipzNiWAV/vl3jBDAcZs7DS/WeM+vmFZZ4ZRfgUxuUT+bC6TVvfJnrR
	 4opCkY4Z4BgSNzVDalG/9y9mpARe/3XCA98jPMspEBmGpcviDP0J+N8EkDs3mgs8FvMSf
	 d4XTNz/Vya+TTwmmrQTAjHPta1+rxzzNi47ArP2YdCMP1kGqSIJxE/Ebb/zX4jeC4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851684;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p+zZpdlbDiaAkL1veXWJP/G9qX1sYs50mxrbirufSnE=;
	b=vOgPTDZNxBlj7nKEtEgBlzMVqvMiyOfzylz/PsNl5L76T7U023ewJYNahew9W3Ahpk8I
	 jvdqO1gmRDCCfKmes9IQrqWi8Sm4i01tqoj74eaKkBvN378cDuUU07SjMqy3uORzCms1y
	 O9h8bIIj7Om9lpw3mSzP/rtQGNOFpS1XYrF5vnsGDgEraLCF8F5GykPBMxGGWAkjKlI5v
	 mq8AOlnVzJlaNhwMcKfhaBzdfGjlqMZSVgOG0CsKOihkwRtRy6b+AvltFFhHayk1J1CwO
	 6WP1UR2ndihqe+2v5aoFEcC435ckrT4pn3xLfCSMawUrwejmLoQ/cA7M97yUucyTWng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIqZIQN1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94E6606A325;
	Wed,  9 Dec 2026 21:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIqZIQN1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 331AC1F0092B;
	Wed,  9 Dec 2026 21:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851683;
	bh=p+zZpdlbDiaAkL1veXWJP/G9qX1sYs50mxrbirufSnE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VIqZIQN1uWiNLl5dtZ55Au5lT6kQ7w9EiluWwskjpJZ/w5jRvAerCes0Ja9iLbwbf
	 qCW+Gy+1oFlJtGuaNqdYt/ZXWR3Xo6q0XosSpqTK+7mpaWypJ5bykTHOvLmMQFMOHY
	 QkM1UUgQnQO6zCYVa3oSPFCcT/E0rGjMracXESr0tJEry33fNpKQpXu/P62YXBAoYz
	 LUhWBJISfgsTPkdHCgGStaF4u1Y38rnNYgd4NDwyEAD5kv7KZhakVnmwZVuCDA+KkY
	 1A5YIuk7AEqVt561eTBoHKhJ9183bKm4y7a+J8unRe7p0Qc6CKIJVNH6660UxOicRd
	 pzOnQlV5K9aqQ==
Date: Wed, 9 Dec 2026 22:27:55 +0100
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
Message-ID: <axnH22GOkRUYQY2C@ryzen>
References: <20261020122854.1500883-5-cassel@kernel.org>
 <20261208225931.GA1607305@bhelgaas>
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
In-Reply-To: <20261208225931.GA1607305@bhelgaas>

On Tue, Dec 08, 2026 at 04:59:31PM -0600, Bjorn Helgaas wrote:
> On Tue, Oct 20, 2026 at 02:28:54PM +0200, Niklas Cassel wrote:

(snip)

> > Hans Zhang (2):
> >   PCI: Match the hierarchy's MPS to a device's MPSS as necessary
> >   PCI: meson: Remove redundant MPS configuration
> > 
> > Niklas Cassel (1):
> >   PCI: Configure Root Port MPS after scanning its hierarchy
> > 
> >  drivers/pci/controller/dwc/pci-meson.c |  27 +---
> >  drivers/pci/probe.c                    | 194 ++++++++++++++++++++++++-
> >  drivers/pci/quirks.c                   |   3 +-
> >  3 files changed, 195 insertions(+), 29 deletions(-)
> 
> I put these on pci/mps for now for v7.5, pending possible tweaks to
> the meson commit log, thank you!

Thank you Bjorn.

Please also consider these patches for the pci/mps branch:
https://lore.kernel.org/linux-pci/20261013195307.181647-2-cassel@kernel.org/
https://lore.kernel.org/linux-pci/20261209212528.3968087-2-cassel@kernel.org/


Kind regards,
Niklas

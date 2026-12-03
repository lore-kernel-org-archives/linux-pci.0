Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310424;
	b=JTStmq5DCGmaC51t3BypPCaGyfnM7izXzkHAM3u7UJPR1DpVzR/FozRXqH8sg799s9xk
	 xpGU4e0BFuElMSvtAGaQx+lQvSTMWVK6qPp/S6lDp1iXIep2hOlf33OCN/b1JoohmFwhR
	 AIMvjJOcCbNWgSarclETMBys96sxWWmpY/uH5A/XdQCvvVFSJlPDpS19uECPkM4jbis9o
	 lFJOhz9+ZOWRj9MzZfZCYiAnZnXgRgYwl8GrFuvjkkF5Uf26hLXpGuH/NkJGlCIxfjhOu
	 Kz5+ct0lsfAG53SGITXjvfhtKIDMpmWXbwUzSljP3yY46tKSvof6pL/2sp5kqpIMw1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310424;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ns3CsV3My4OflnJo8Kh5YFSFuVxZg2U7qi+WYBKNN6o=;
	b=F4313Du9YttArxyNcfOv4NneKQn/RwArN5niRvZb5RqkaRNI8eKm4IKmiVkuYLBXgxi1
	 eMIPtyTX5t9/Hzm1XKzGOFJH4RgGZATmSbnXbgX/9w7fC4/IAj+MHHfpDc8BpIj95ceOj
	 121ZKX7Ilcycv2A/ur4IShv57cc6zbVfvLHRH5DFEY04NkwjBA7Tni75WgA8dqdr/YnVG
	 cXes5w/8vcA6Ow0VgXDKYnZSq0X9r3SLqHq2sXNv36VZ0HWk9w7sLFfM7QcsAdu7txIKu
	 OJ+HU3u2x0JlXxilq30YTabGGE2YtruzVAplatefWglNS+mzAcnCBRmS3Wf84IPOmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSZy8iPP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502C2606A322;
	Thu,  3 Dec 2026 15:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSZy8iPP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0751F000C1;
	Thu,  3 Dec 2026 15:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310424;
	bh=ns3CsV3My4OflnJo8Kh5YFSFuVxZg2U7qi+WYBKNN6o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hSZy8iPPqbhIfNXolQVgZEPFX/A/9RWZ14sO3xx5AYw8QrMljwZZOvJ32a4sNz8pl
	 CWGiAQnp38gPB3zB285IZPWRypU+mBGntvsI2V5HTzonwqktbebA6l0qmj4I4A9oyY
	 1TGppCK27Zjjxu+dMfHlw+ge/YVc87CQyNwgpbwwpjwlv9KkRESblen7RolqAQsT+H
	 4sbIG0vHMZi8Hq3BJal6F3ZWEtWR3aaUXmye3wd7d3YZx8O58/wLmhPCQ3q8M1ZE4E
	 aYw2nZHJFoKj3iwvXLnQkjal8lP2UU5DjT52QXqFBw4Uzr/nrcKPBHu6gAEiqfgCqf
	 pGCo3crQB21sg==
Date: Thu, 3 Dec 2026 16:06:58 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Rob Herring <robh@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-pci@vger.kernel.org,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Koichiro Den <den@valinux.co.jp>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] PCI: rcar-gen4: Set SRIS mode in
 rcar_gen4_pcie_common_init()
Message-ID: <axGFkpOWUik3ahLm@ryzen>
References: <20261129154135.277882-1-marek.vasut+renesas@mailbox.org>
 <aw3a7iOx369PG8Ge@ryzen>
 <e96af57d-1c17-4530-9f75-2ef69e441f49@mailbox.org>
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
In-Reply-To: <e96af57d-1c17-4530-9f75-2ef69e441f49@mailbox.org>

On Wed, Dec 02, 2026 at 09:15:34PM +0100, Marek Vasut wrote:
> On 11/30/26 9:22 PM, Niklas Cassel wrote:

(snip)

> > So rather than adding more per-SoC hardcoding, I would much prefer if
> > we could finally agree on a generic DT property for this. At least
> > Tegra, Qcom, Rockchip and S32G would benefit from such a property as
> > well.
> 
> I agree with this as well. I think "[RFC PATCH v2 0/3] PCI: Describe the
> reference clock architecture of a Link" is the proposal ?

Yes.

I can send a RFC v3 or a non-RFC version, but I would like some feedback
from DT maintainers first.


Kind regards,
Niklas

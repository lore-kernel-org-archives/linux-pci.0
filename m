Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451070;
	b=1Mt2Zw1fAhKC0GEG2/KhJIg5o78YlFJysrwGxK0l1audJ4pKYpCadkgEJVBwWo4yyYMQ
	 GP/DcF6aamkJCUZPyP7hD0pC8iN+MnK7mNrvxE6+pMebmx45nv17yWUrb3x0j/k7bbAy1
	 Q1RKbksQPtWSl3mXhFrP6RgTUcI3qzo3TgQo0tsIc9X2EXd07PLsJsY8dz4cVGs/uOtaI
	 VGIqoQVLIAyCCCQkJbAueVle1iulbkqj/2h8fblLP6q8EtjMBrDarS/VG9ZF+f5oOjMP4
	 nLQFMlZwxrRtrXepzLNXfxIgql7/m6yEKSwT6NjplhcjI4Uic+47T+EAhYbaWL+LhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451070;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Em27iQkFGOsF7kQ0VHKz0T7t7tfQe0TD13Y8uew6jxM=;
	b=YtFcrDZ6Ku8l/KbadcwxZUSP+RAsZY+FcPvKO6RUO15E2AoVsImGvW3EET/Aj6BwLAUE
	 nwi1aRBt1fMMgqcRha2rPhT2nSB1LBPpu3W4d2Q95FALQ+KDZf2kup3ndwHFMkcxXVxLF
	 eIjsl3xsO3yhI3zXZz4xVKFv72uk1G1C79tvSkU+Avwmy9gj9CHSa5UYlBOQ8IviMfmCF
	 4IeueUYayqF1EIFWY0Toc3Nyfy2SEvgCBtQ95ru9Sn2JfyM/4XEZFuWGGEELIwBWD6NoG
	 voTovANCv0MBB9sd25OYDB1+wLdIz587aJV0Llzp1MFku0NYoX36uD5fpa3KfJdfk8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTjOQG3F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A346606A31D;
	Wed, 16 Dec 2026 19:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTjOQG3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52AC71F00936;
	Wed, 16 Dec 2026 19:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451069;
	bh=Em27iQkFGOsF7kQ0VHKz0T7t7tfQe0TD13Y8uew6jxM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FTjOQG3FI8ROn4tqYwGaeMa4s69dKwfWltYW/FW/jND2NZLaNVSNvTGGMPxXDYG22
	 vbR/hzLRS23+8t0fe7nRWHcB6eqhBWt2hgAtBYR96l1Ul2RAntgEfXDRjHl0aefeNl
	 xqIdTTxkl2DrwzGOvIahQ7n6KHuZFS1Y4WPntaZ28/G2bq5FzG65v8GYA5WXN7ropo
	 gUvhJRKRW8oGvsCTfeaoD+DW7moFJe4+YopsFxLc8ov47X7ASRLqYhQmdcPfWtd3Ek
	 dCImke/3C3V6FITliE8pRW8HRcrjER9xXfvSp1MTUwmFckv/jJsrdNXqxNKuWT77yB
	 trg7rwhnikYyQ==
Date: Wed, 16 Dec 2026 13:57:47 -0600
From: Rob Herring <robh@kernel.org>
To: Niklas Cassel <cassel@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Koichiro Den <den@valinux.co.jp>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 3/5] dt-bindings: PCI: pci-ep: Add refclk-mode property
Message-ID: <20261216195747.GA3809237-robh@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
 <20261206222606.2922399-10-cassel@kernel.org>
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
In-Reply-To: <20261206222606.2922399-10-cassel@kernel.org>

On Sun, Dec 06, 2026 at 11:26:10PM +0100, Niklas Cassel wrote:
> The PCIe Base Specification defines a Common Refclk architecture, where
> both ends of a Link use the same reference clock (REFCLK), and separate
> REFCLK architectures with No SSC (SRNS) or with Independent SSC (SRIS).
> The architecture has to be known before Link training, e.g. to configure
> SRIS mode.
> 
> For an endpoint, the architecture depends on the board design: whether
> the board can use the REFCLK that the host supplies through the
> connector, or uses a REFCLK of its own, and whether spread spectrum
> clocking (SSC) is used. This is not discoverable, and cannot be derived
> reliably from the clocks of the endpoint:
> - In existing DTs, an absent local REFCLK only means that it is not
>   described, so it cannot be taken to mean that the endpoint uses the
>   REFCLK supplied by the host.
> - An endpoint with a separate REFCLK without SSC still has to operate in
>   SRIS mode if the REFCLK of the host uses SSC.
> 
> Add a 'refclk-mode' property, with the same name and values as the
> property for the Downstream Port side in the dt-schema pci-bus-common
> schema, so that both ends of a Link are described the same way. A REFCLK
> local to the endpoint, and its SSC configuration, are described using
> the clock binding.
> 
> Some endpoint controller bindings already have vendor specific
> properties for this, e.g. "nvidia,enable-ext-refclk" (Common Refclk) and
> "nvidia,enable-srns" (SRNS).
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>
> ---
>  .../devicetree/bindings/pci/pci-ep.yaml       | 33 +++++++++++++++++++
>  1 file changed, 33 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/pci/pci-ep.yaml b/Documentation/devicetree/bindings/pci/pci-ep.yaml
> index baeb583e0bcd..f51b39b5f053 100644
> --- a/Documentation/devicetree/bindings/pci/pci-ep.yaml
> +++ b/Documentation/devicetree/bindings/pci/pci-ep.yaml
> @@ -110,6 +110,39 @@ properties:
>      default: 1
>      maximum: 16
>  
> +  refclk-mode:
> +    description: |
> +      The reference clock (REFCLK) architecture of the Link, as defined by
> +      the PCIe Base Specification. It depends on how the REFCLK of each end
> +      of the Link is provided, which is not discoverable, but has to be known
> +      before Link training, e.g. to configure SRIS mode, or the receiver of
> +      the PHY.
> +
> +        common: Common Refclk. Both ends of the Link use the same REFCLK,
> +          typically the REFCLK that the host supplies through the connector.
> +        srns: Separate Refclk with No SSC. Each end of the Link uses its own
> +          REFCLK, and neither of them uses spread spectrum clocking (SSC).
> +        sris: Separate Refclk with Independent SSC. Each end of the Link uses
> +          its own REFCLK, and at least one of them uses SSC.
> +
> +      Both ends of the Link use the same value:
> +
> +        REFCLKs   SSC                          refclk-mode
> +        -------   ---------------------------  -----------
> +        common    with or without SSC          common
> +        separate  neither REFCLK uses SSC      srns
> +        separate  one or both REFCLKs use SSC  sris
> +
> +      A REFCLK local to the endpoint (e.g. a PLL internal to the SoC, or a
> +      clock generator on the board) is described using the clock binding, as
> +      defined by the device specific binding. SSC is optional. If that REFCLK
> +      uses SSC, and the SSC is configurable, the SSC configuration can be
> +      described by the assigned-clock-sscs property. Note that both ends of
> +      the Link have to operate in SRIS mode if either REFCLK uses SSC, so the
> +      architecture cannot be derived from the local SSC configuration alone.
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum: [ common, srns, sris ]

You have the same description (or close) in 2 places. Please structure 
things so there's only one definition. That probably means a new file in 
dtschema.

Rob

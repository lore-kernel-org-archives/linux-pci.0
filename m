Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678328;
	b=RQl0LpsTlnCnJJQMwgMgXqS90oyyMy1aZIasUUmWsIbLVVKX9W5PeBhiFJWZ8yJ8jeYg
	 LNC2bL4HyJ+3jVlaUEyv/8khDhNaObPw2yzyiV8Eq0EpRZNkCIJhkrtJIY5DJqEtnRHcG
	 m2URK0CVb0vwUtZpijG+k0vyjgXTm4S8IJNd3bQdjXKS5OydeayxttaAbvb+BKtgxUlWf
	 q3aGb1rNeCH9dp4PQhGG5o0A30t+SA0bb5t9Jsx8wJJHe1+DsCX4ZFtx3TWd4OtMEbN2c
	 GRkbI/VTkED7dyrDVKbDM1aLv5Cy69iDaigRbeRUODEl9nstMdgc2Lv4zLq8+9oS90w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678328;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MYNDa//+BFUeAzjMKVd66vAeCMQ7GJNZOhEhwfV+t+g=;
	b=ecUDJGbJ/oW8PVufHVgkrreMGmJvLnBFc7JhN10ghUPPHwEhxagxyI9gI/x7ONQPBIlZ
	 lEh+knJxPoz5pKux+b2+2xPjh0MwSWKIvrJRRzNVy1Nhytu7q51IuTyent1TYwplQcTCe
	 If+KkKZuEsuaKBzmSn/z8+kqzQap6a6DAPLwRW78HZ0VY6hBtvs5SAG1XelB8TBp5ZLeb
	 Dcb+zUVtkGz6Rv3WabDRer1pf16X+W4E9JzcexEMhmmbLVrOxfUALBxcN3BDY9FPOBby6
	 sjTcjgt4ygnXvRxkz4UDAlEUhSpEswOL3ljalYedHVRIweTjS88gXmegijFDhoN4qeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Afg5pz1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE84606A31D;
	Mon,  7 Dec 2026 21:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Afg5pz1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143741F0093B;
	Mon,  7 Dec 2026 21:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678328;
	bh=MYNDa//+BFUeAzjMKVd66vAeCMQ7GJNZOhEhwfV+t+g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Afg5pz1/2UOluO0Jta7piWvJfBtsa0MsYvbEf3/ANSRrpdvHiBfoyUMfVBJzGXsjf
	 HBhJYI+gcpcbW/4UMfcb5Hb19SHg1FW7HQfCnLGTrZJTAv2U0QKD6QdH9f6nomba0x
	 tnAGp6wHWsgdg4hY7KDgVRAxMO7bhIEtP+6tD9tLla5fkxjO7v58p//XDYaO9iAhQt
	 MMlBSC4RBuzywLRyMYjot3MHK86TxlC13sNTf+d/aUOLgfpCwUO4hxcV+jcADrYNA6
	 wqSAnU2Jeg2vJrnlAoEwJWYEeUPRbNBRD+7OxxM5UsX76wtUiY9Va8m7/dQIOhdazv
	 57ceQtoaDceaA==
Date: Mon, 7 Dec 2026 15:18:45 -0600
From: Rob Herring <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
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
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun60i-a733-combophy:
 Add binding
Message-ID: <20261207211845.GA3342070-robh@kernel.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
 <20261130052450.177136-2-alastair@d-silva.org>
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
In-Reply-To: <20261130052450.177136-2-alastair@d-silva.org>

On Mon, Nov 30, 2026 at 04:24:42PM +1100, Alastair D'Silva wrote:
> Add Devicetree binding for the Allwinner A733 (sun60i) Cadence Combo PHY
> and register the SerDes subsystem syscon compatible in syscon.yaml.
> 
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../devicetree/bindings/mfd/syscon.yaml       |  1 +
>  .../phy/allwinner,sun60i-a733-combophy.yaml   | 84 +++++++++++++++++++
>  2 files changed, 85 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
> 
> diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
> index 23141dd450bc..172bbba857a2 100644
> --- a/Documentation/devicetree/bindings/mfd/syscon.yaml
> +++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
> @@ -31,6 +31,7 @@ properties:
>                - allwinner,sun8i-h3-system-controller
>                - allwinner,sun8i-v3s-system-controller
>                - allwinner,sun50i-a64-system-controller
> +              - allwinner,sun60i-a733-serdes-syscon

If this is just serdes, then do you need a syscon node? Could the 
address range just be part of the phy node? Another option that's been 
used is make the serdes node a phy provider. Then the combophy is also a 
phy consumer. I don't really love that either, but a syscon phandle 
should really be the last resort.

>                - altr,l3regs
>                - altr,sdr-ctl
>                - ambarella,cv75-sec-scratchpad
> diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
> new file mode 100644
> index 000000000000..5e6727acb832
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
> @@ -0,0 +1,84 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/allwinner,sun60i-a733-combophy.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Allwinner A733 (sun60i) Cadence Combo PHY
> +
> +maintainers:
> +  - Alastair D'Silva <alastair@d-silva.org>
> +  - Chen-Yu Tsai <wens@kernel.org>
> +  - Jernej Skrabec <jernej.skrabec@gmail.com>
> +
> +description: |

Don't need '|' here.

> +  The Allwinner A733 (sun60i) SoC integrates a Cadence Combo PHY within its
> +  SerDes subsystem, supporting PCIe Gen3 (up to 8.0 GT/s).


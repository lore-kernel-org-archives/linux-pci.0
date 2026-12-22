Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934679;
	b=B5qfUKeQvGUtoozLeaojSc7yCiCklQ70rTvx1uR+A2dbwXH/OhI7aCjrKlwRNcqdcodE
	 6V4roTYlqGC5PiwXt2FCnWdFTCnGZd4Ox9/D34fvGARmydue0n8qAIJDroS4ctB5Ey/Qj
	 Ik5XH8m+qGaZoTHQGQRqbsQi5X/NjehzG9tKjJgBlUsbefBcKAE/eSUFrU9smxvbzomF6
	 Dm1nlcV/awYRu+9SllSd79cXSf1nGGfa1gnZabgS/W5m82u4/pdaO6MzyOrCqvQzV0SUj
	 1ZdYYSNqjZa8tNkGzTWUIfzGzA3YoAphVL7ulm6qgdsl4bpJv7WgiJHsTlgWqGAhwgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934679;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r0k1wFc6zZNC57X9sh0ak2l1Fq8yH5cxblic1z71fBs=;
	b=0pbmecPULn91My5MTe5K7ErceW1RYdr7zETF6TDtC9DUsr28xlHxrDhfNksa/1Jy9swG
	 /BTBv31wDefhctkgiaAN39kw4xuvhQr2nrobhk9BIbar6OnNs11X2DCVrcxoXRmrd+VxY
	 eUzeC5I9pENexd0ZE5MK2YtYblE50GEoqQA9VRugeUu9y6NUJxdRbFWEO3URR32Jta+DM
	 C96FMn0ZxmB0Sn+ysCMG2zSZ+aVosyC7EBpAhWnenWN5oF9hw620qL1bF/vxcdDv7Sabo
	 BBCj0/cANxYCh42XR273Hwnavh17C8xautKX/LTJcJOQjGhfCjf2QRCLvzcTJXGvnFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SJ4E2/vo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E683606A333;
	Tue, 22 Dec 2026 10:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJ4E2/vo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7254A1F000D9;
	Tue, 22 Dec 2026 10:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934679;
	bh=r0k1wFc6zZNC57X9sh0ak2l1Fq8yH5cxblic1z71fBs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SJ4E2/voVhHFGXLTHfKYjSBjNhaCdZH9cCnZcsUeoKXPToYXN/QaLwn2QR4gVpTb6
	 dt0pSPQe7kB1YuQpQ1wvL2hTqs81EYNEYuAiI00JFpB9XRlTUXZhD8oyVyWI9gV78q
	 rYtRQBNrYt/OiRDeqcpJXGoPyIREnAZy0ceZDe6AIq2btvv9W80uhskMRqeAk1wLwN
	 RUOzTGpeOwcrDnGHIoq70VC7Znt97FuPDS1xlu5fqJk8vjwaUDGKqedo7E2kh0VXsT
	 Z9HQtem2HnEiZd7U0uVkYNrcaFWl3tS0/naTYwPbp9fcd5SaqhXKC0eAf9KDIOcVPf
	 d9yv4Z9m/BW1w==
Date: Tue, 22 Dec 2026 11:17:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Yue Wang <yue.wang@amlogic.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jian Hu <jian.hu@amlogic.com>, Igor Velkov <iav@iav.lv>, linux-pci@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH 4/7] dt-bindings: PCI: amlogic,axg-pcie: add T7
Message-ID: <20261222-capable-elastic-coyote-0bfefe@quoll>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-5-tanure@linux.com>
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
In-Reply-To: <20261215230037.460215-5-tanure@linux.com>

On Tue, Dec 15, 2026 at 11:00:34PM +0000, Lucas Tanure wrote:
> On T7 the memory controller blocks DMA from the PCIe controller,
> except into one region that the secure firmware opens for it. All
> device DMA must be bounced through that region, so a T7 node needs a
> restricted DMA pool in memory-region.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
> index d67cb7a850a3..7565371cb83d 100644
> --- a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
> +++ b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
> @@ -15,6 +15,17 @@ description:
>  allOf:
>    - $ref: /schemas/pci/pci-host-bridge.yaml#
>    - $ref: /schemas/pci/snps,dw-pcie-common.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: amlogic,t7-pcie
> +    then:
> +      required:
> +        - memory-region
> +    else:
> +      properties:
> +        memory-region: false

Please move entire allOf to the bottom, before
additional/unevaluatedProps

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


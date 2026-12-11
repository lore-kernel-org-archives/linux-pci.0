Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953697;
	b=CwnzY5qwG8EPAx5WQB7DTCMcTHs7JbGzjrB+PjvVBWVt1cVQNi/zfYbBxkdVvBCB7HhJ
	 Nixv4HKGbkRqq9z/pCO7Y8TPt5U0jwjOC8AY3uetOB69xpisq5sXY662bfNxbp204AHMQ
	 CsnD8j9CI7Y11k9hHGCaDOzXK/ogdApFsUCLXkTLgiuIWDeXhdujNcMyriuu97CveOdm1
	 rQvFNtdyqOoeXV3jImVX2Hjn5UXu2uA6Ak9w2YRSvKFnrHF7eq5HchmOdTK5Tpzpfs2cD
	 wx4yXuqTwe0QQg7cm5F/51vj3gxmQe4IfgFTVkruvvsDb8wGW94FPoDKCKkHZF/lQHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953697;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aUVc0cnE6pjY/gGh6YrcBrgeVwBKTzAEfQG+H8KTPRY=;
	b=xQ8dhHUhIeY4OdB2PO9D5rT/fHzMbddB07SYmwfUj3B8dMUO7XMd52jY1gUEtWamMYZi
	 ITG/7ZFboowYf57ZXkdoX/RjjXz5z6KwJgBlxIHqG9rIq4SHzOoFLvlTS9JgLQtktfKWm
	 5ykr6dFlA+zmOU0Zht7UiGo2Y7Lj0wwJAjsPWXZmSiqjFuN9E8aYwCidxZESI+xaPwcGL
	 8rY469BkqPLnHiPq8bj3F7IrVcMRk7LxZCe84bYGe4Nk128X+bACs2mGAn8ROIBGLLsmK
	 N+CCE9XNIiP8VHG03+b7Azq4iy7TbtLLP7s/VlPEu4IRUCf2r1P8keGBGYLdC6826Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfJzX+rT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F480606A327;
	Fri, 11 Dec 2026 01:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfJzX+rT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA441F0092B;
	Fri, 11 Dec 2026 01:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953696;
	bh=aUVc0cnE6pjY/gGh6YrcBrgeVwBKTzAEfQG+H8KTPRY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jfJzX+rTCe2K1z8+Aw7jI91vO75aGlu4pfFNirbaSJ22xKTx5UdEk9g2RvbqfdYVm
	 Ydg913vKYRw/csQyhfGZGsGVhbFMtCxZjq/VzChEFPZEF81+q7bK7KWPClR5jGl2n5
	 CpHBrqzeFoY4hHts/zTLi651QpnBGCOh6Fr5y5CrZDURRtCNLbzos7rsNBAbVhJLTb
	 NaGJc1WpGpz179TqoILWx5OyWFVN4Tb3AhdtarPENDnI1kjxJt9aSCc6yJPe/l2/nN
	 WDOtEeuVALqTmDrUMtxeJ+1sGnxYd7zTyBG0qEHjNC1lFx1MV1aUIjf5wOzhk3lrib
	 xEhXoX37pSjHg==
Date: Thu, 10 Dec 2026 19:48:14 -0600
From: Rob Herring <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof Wilczynski <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/6] dt-bindings: PCI: Describe the CS7542 host
 controller
Message-ID: <20261211014814.GA116259-robh@kernel.org>
References: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
 <20261205-b4-cs7542-pcie-v4-4-6d0101b281b4@gmail.com>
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
In-Reply-To: <20261205-b4-cs7542-pcie-v4-4-6d0101b281b4@gmail.com>

On Sat, Dec 05, 2026 at 01:22:48AM +0300, Fil Dunsky wrote:
> Describe the DesignWare host wrapper, clock/reset/PHY consumers, combined
> interrupt and INTx domain. Document the root configuration access limit.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/pci/cortina,cs7542-pcie.yaml          | 157 +++++++++++++++++++++
>  1 file changed, 157 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml b/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
> new file mode 100644
> index 000000000..64cd7c744
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
> @@ -0,0 +1,157 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/pci/cortina,cs7542-pcie.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Cortina Systems CS7542 PCIe host controller
> +
> +maintainers:
> +  - Fil Dunsky <filipp.dunsky@gmail.com>
> +
> +description: |

Don't need '|' here.

> +  DesignWare host with a Cortina application wrapper. A single interrupt
> +  multiplexes four INTx lines, the internal MSI receiver and link errors.
> +  Root-port configuration is accessible only below offset 0x200; the
> +  DesignWare private register bank starts at offset 0x700.
> +
> +allOf:
> +  - $ref: /schemas/pci/snps,dw-pcie.yaml#
> +
> +properties:
> +  compatible:
> +    const: cortina,cs7542-pcie
> +
> +  reg:
> +    items:
> +      - description: DBI registers including the viewport iATU
> +      - description: Downstream configuration window
> +      - description: Application wrapper registers
> +
> +  reg-names:
> +    items:
> +      - const: dbi
> +      - const: config
> +      - const: app
> +
> +  clocks:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  interrupt-names:
> +    const: msi
> +
> +  resets:
> +    maxItems: 1
> +
> +  phys:
> +    maxItems: 1
> +
> +  phy-names:
> +    const: pcie
> +
> +  num-lanes:
> +    const: 1
> +
> +  reset-gpios: false
> +
> +  interrupt-controller:
> +    type: object
> +    additionalProperties: false

blank line

> +    properties:
> +      "#address-cells":
> +        const: 0

blank line and so on.

> +      "#interrupt-cells":
> +        const: 1
> +      interrupt-controller: true
> +    required:
> +      - "#address-cells"
> +      - "#interrupt-cells"
> +      - interrupt-controller
> +
> +patternProperties:
> +  "^pcie@[0-9a-f]+,[0-7]$":
> +    type: object
> +    $ref: /schemas/pci/pci-pci-bridge.yaml#
> +    additionalProperties: true

Cannot be true.

unevaluatedProperties: false

> +    description: |

Don't need '|'.

> +      The single Root Port of this controller. Endpoint PERST# belongs to
> +      this port, rather than the host bridge.
> +    properties:
> +      reset-gpios:
> +        maxItems: 1
> +        description: Optional active-low endpoint PERST#
> +    required:
> +      - compatible
> +      - reg
> +      - device_type
> +      - '#address-cells'
> +      - '#size-cells'
> +      - ranges
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - clocks
> +  - interrupts
> +  - interrupt-names
> +  - resets
> +  - phys
> +  - phy-names
> +  - num-lanes
> +  - pcie@0,0
> +  - interrupt-controller
> +  - interrupt-map
> +  - interrupt-map-mask
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/cortina,cs7542-clock.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>
> +
> +    pcie@80000000 {
> +        compatible = "cortina,cs7542-pcie";
> +        reg = <0x80000000 0x1000>, <0x80001000 0x1000>,
> +              <0xf00a0000 0x100>;
> +        reg-names = "dbi", "config", "app";
> +        #address-cells = <3>;
> +        #size-cells = <2>;
> +        device_type = "pci";
> +        bus-range = <0 0xff>;
> +        num-lanes = <1>;
> +        ranges = <0x82000000 0 0x80200000 0x80200000 0 0x1fe00000>;
> +        clocks = <&global CS7542_CLK_PCIE0>;
> +        interrupt-parent = <&gic>;
> +        interrupts = <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "msi";
> +        resets = <&global CS7542_RESET_PCIE0>;
> +        phys = <&serdes 0>;
> +        phy-names = "pcie";
> +        #interrupt-cells = <1>;
> +        interrupt-map-mask = <0 0 0 7>;
> +        interrupt-map = <0 0 0 1 &pcie_intc 1>,
> +                        <0 0 0 2 &pcie_intc 2>,
> +                        <0 0 0 3 &pcie_intc 3>,
> +                        <0 0 0 4 &pcie_intc 4>;
> +
> +        pcie@0,0 {
> +            compatible = "pciclass,0604";
> +            reg = <0 0 0 0 0>;
> +            device_type = "pci";
> +            #address-cells = <3>;
> +            #size-cells = <2>;
> +            ranges;
> +        };
> +
> +        pcie_intc: interrupt-controller {
> +            #address-cells = <0>;
> +            #interrupt-cells = <1>;
> +            interrupt-controller;
> +        };
> +    };
> 
> -- 
> 2.53.0
> 

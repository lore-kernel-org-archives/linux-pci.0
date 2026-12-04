Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796422969;
	b=t7aHzPzPgAxwHNxIonhgHPcnZwgRf5yPT55AdvPHm/07v60r4cezOp3i+Xb1VvePfdg6
	 D4WDCqGm5IoI0rAIjlkp8AFl2EG2V3z79rBT9B+qHwxkgF6wtsUc4/AzVxu1ECquaS8Ct
	 xNQG0EZG36m0ONRLlg1PBbkQ2ux4tfPXc3StlkS71TDVJZq0q913naoXrWaQsZiifyLpV
	 YDY50aBAdvyqCLeHthTbNK7VtHdDQLUglK5chr/jlmQvW3lVNj9GiC0APAXGCAc0c1BbJ
	 cojab6eBacpL/+Rj6fycvvZp7v7horVbVlhF8A96uRk7TT0/Jm9hq0EvGDhO92Eu+AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422969;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GZmOwO8LOTzIKxMFgWQage+7FPq72uEeGFtfgY4Kr5c=;
	b=LpGWoo0BlXWUrDHMAHTrTfHmmLBCEtjCkbF9tmXTRZMDaTKYyGASfFQQ3dRkX5xLc8aN
	 PMAflckZHm4GE8NapWcrXEx8QBV1LAQFuU5ZcWFZPdR8/BT47XmFYz7eHErnYo625F5ct
	 TAFTvwvuyR4UB2oYLl+efcwEQkAnMgFbdiuUHT5vWE30Qzvx+a34NJCtk/t3aWdmrnSA6
	 U2Ga9NPqFmwG0jrcCC9jlH3w+e88NeGuN8/ZhymXnzu2eXNrGBJacqzNOJyaXBLRdmeKl
	 E3jYiwmfeMN14T2EGdK0Xu9KcBFcnUCnsdZu5dfT3OqVNATLH9kijHSTaEuHQ12hZvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmVJJLp1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378CF606A33A;
	Fri,  4 Dec 2026 22:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmVJJLp1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796422968;
	b=y3NhHIxx6L4EEsmq/vTw+6zi5i0pKkdlFcTS312LurMDGQiiUmKs8BNOpWT4aX+nfkDe
	 YIR/4OYpEjhh/+0U6AwhFoR8uOYEfbir2YX1WJKwgIRIAoo2HVokHZ+JGDdrpT1hWnXHl
	 TD6zvPc/k/HDecfDN8WWqVk3ofpwYcJFLUWwLNZeBB/P5YKaioGK7udoGSfPt8knygmN/
	 dG3uj/VOMzlcRXasUtI2nBqBCiuMaFifMM3lYJmre2bjynp2uDKdDD1ZWORzqFSP2pGG+
	 8w9/hzqJC7/FmXjHA2/ImFS025jvNZcYRt7oBXx4JF4MHvDxg88aPrPrrqE3vwAvGRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GZmOwO8LOTzIKxMFgWQage+7FPq72uEeGFtfgY4Kr5c=;
	b=Nc3e1iTwBAeM59kvQKKmJAxe83KUPz9iParjVwTQTWI1syC9vv/PmD93AaXeTT3UgCzs
	 AR16ZzpJrhV8EVZoZ5MOBk6j6X+jjVQAffEc10yQFtyuB4Bwc9be/1PoRIhnO7A0B1ZJC
	 T87edz4havZ9Wr4D1UMlI8fRTHqcb2d4MEHIYLglSX9YshwO8rrarHzB6SE4fTpmftcIJ
	 MWiTDaF/TeTJrHgDN3WOcByJAKnPUejWiiAss2QLa3/N3KbRXEiBkG5YbV7+hBw7YqpOF
	 cN5kWee0Js95TVwjgXeCI9pP4o0G3GpNzKkDsUxP/6jgCmfB/sOxwfCg1v4LfctlT2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A10111F00A17;
	Fri,  4 Dec 2026 22:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422968;
	bh=GZmOwO8LOTzIKxMFgWQage+7FPq72uEeGFtfgY4Kr5c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WmVJJLp1nEnmrU/YO9cpkTSRgUX+mNCPgyLMf4chwefwng4zSc6vKdMPOtpib4e3g
	 9Eyb0WczdJUt9cVKmk8tTwMqwdzJvjWHxCJItaUMo9fa6vq6Rm3iWGy67wZLVqdK4N
	 uq3mAJf/ZxSGkjoLXwEbo0IJo7j1tp4ggUNqYF474994zxs/EQh+mZ0xfuRtdb+89T
	 rbaeeWVSfFGbesmR7VVwO55Y129hscfz4GwYAz98nyAEIVbtHVJCL6KfuSkIeBrpBS
	 0r9yd5pW7VRuhzHkF48S0cz3lG+wDt6OMUd0TCPwrubo+r4FaJvw46M1/DZO14aR8i
	 YzrZ4twyrNfJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 305AF5009F;
	Fri,  4 Dec 2026 22:22:47 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 01:22:48 +0300
Subject: [PATCH v4 4/6] dt-bindings: PCI: Describe the CS7542 host
 controller
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-b4-cs7542-pcie-v4-4-6d0101b281b4@gmail.com>
References: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
In-Reply-To: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796422965; l=4734;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=1M0SGA4AGWMmT+i2PMWVBYnEgxKZHs7qfaNcKYqu3Hk=;
 b=PE4tamflJNNTf3P9T1NDcvQ1gyjK8ZvqrBqHl2y75vLbV1bA3Lvul1JoQ1A/QSsRxk6JsZEID
 fp3PX3PwQ3lBjOF83xQ3myWfkSGpcqbwoNx5KuuZQ9zBvcJ2eH8YUoM
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the DesignWare host wrapper, clock/reset/PHY consumers, combined
interrupt and INTx domain. Document the root configuration access limit.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/pci/cortina,cs7542-pcie.yaml          | 157 +++++++++++++++++++++
 1 file changed, 157 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml b/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
new file mode 100644
index 000000000..64cd7c744
--- /dev/null
+++ b/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
@@ -0,0 +1,157 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pci/cortina,cs7542-pcie.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 PCIe host controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description: |
+  DesignWare host with a Cortina application wrapper. A single interrupt
+  multiplexes four INTx lines, the internal MSI receiver and link errors.
+  Root-port configuration is accessible only below offset 0x200; the
+  DesignWare private register bank starts at offset 0x700.
+
+allOf:
+  - $ref: /schemas/pci/snps,dw-pcie.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-pcie
+
+  reg:
+    items:
+      - description: DBI registers including the viewport iATU
+      - description: Downstream configuration window
+      - description: Application wrapper registers
+
+  reg-names:
+    items:
+      - const: dbi
+      - const: config
+      - const: app
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-names:
+    const: msi
+
+  resets:
+    maxItems: 1
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: pcie
+
+  num-lanes:
+    const: 1
+
+  reset-gpios: false
+
+  interrupt-controller:
+    type: object
+    additionalProperties: false
+    properties:
+      "#address-cells":
+        const: 0
+      "#interrupt-cells":
+        const: 1
+      interrupt-controller: true
+    required:
+      - "#address-cells"
+      - "#interrupt-cells"
+      - interrupt-controller
+
+patternProperties:
+  "^pcie@[0-9a-f]+,[0-7]$":
+    type: object
+    $ref: /schemas/pci/pci-pci-bridge.yaml#
+    additionalProperties: true
+    description: |
+      The single Root Port of this controller. Endpoint PERST# belongs to
+      this port, rather than the host bridge.
+    properties:
+      reset-gpios:
+        maxItems: 1
+        description: Optional active-low endpoint PERST#
+    required:
+      - compatible
+      - reg
+      - device_type
+      - '#address-cells'
+      - '#size-cells'
+      - ranges
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - interrupts
+  - interrupt-names
+  - resets
+  - phys
+  - phy-names
+  - num-lanes
+  - pcie@0,0
+  - interrupt-controller
+  - interrupt-map
+  - interrupt-map-mask
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/cortina,cs7542-clock.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/cortina,cs7542-reset.h>
+
+    pcie@80000000 {
+        compatible = "cortina,cs7542-pcie";
+        reg = <0x80000000 0x1000>, <0x80001000 0x1000>,
+              <0xf00a0000 0x100>;
+        reg-names = "dbi", "config", "app";
+        #address-cells = <3>;
+        #size-cells = <2>;
+        device_type = "pci";
+        bus-range = <0 0xff>;
+        num-lanes = <1>;
+        ranges = <0x82000000 0 0x80200000 0x80200000 0 0x1fe00000>;
+        clocks = <&global CS7542_CLK_PCIE0>;
+        interrupt-parent = <&gic>;
+        interrupts = <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "msi";
+        resets = <&global CS7542_RESET_PCIE0>;
+        phys = <&serdes 0>;
+        phy-names = "pcie";
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0 0 0 7>;
+        interrupt-map = <0 0 0 1 &pcie_intc 1>,
+                        <0 0 0 2 &pcie_intc 2>,
+                        <0 0 0 3 &pcie_intc 3>,
+                        <0 0 0 4 &pcie_intc 4>;
+
+        pcie@0,0 {
+            compatible = "pciclass,0604";
+            reg = <0 0 0 0 0>;
+            device_type = "pci";
+            #address-cells = <3>;
+            #size-cells = <2>;
+            ranges;
+        };
+
+        pcie_intc: interrupt-controller {
+            #address-cells = <0>;
+            #interrupt-cells = <1>;
+            interrupt-controller;
+        };
+    };

-- 
2.53.0



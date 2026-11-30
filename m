Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016322;
	b=rZ4ZjftjCE+En0ISKHn6HKNZNQWZRdwYFtoK6LSuN1SOSTEC5N/jfzfLQkFbK3+dukcC
	 7ErfQrIGU2eSLtcOCtpu+KdNF03JtciEBmFLNj1VjJWyiXVPXBc5kesci4XlktBY5e+2M
	 wBCZ8xOE8G4L8JI2ONL5zoCBY4vnAxEm4EosMUtblkdgSi1uHlcZEQj0tAUSQboxhCgoV
	 d84BTUl8bfDYM6/KDAqC4CDqkw13Y6GnbImPICxrx/nCfWOuNKUlL9QeDIXl9B/mNojYl
	 DHMmm/RJ9F2++Rq5h1L7mbHPtMnbMYKyAzefSWXKUBsWa1Dho+UoGDrsiUE95ng++gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016322;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dRotjc3J2CqN+Q+1SFab0rcLNkJObBPh6dSXSd0YB+Q=;
	b=Xw6xFhSXNO15ZrjNsnI4RuT+kKQ2juq+VnTg7UG3JYezr5Fo3Rh63EOvV3x//TUZv43a
	 eeIBMkr82IsYIcTpE/49SEnxjeLNlzzXqZe2c3mryUweLTwCS0JRFg8oNB5g1sUSarW6z
	 hVSM2a0P/Bv1Ng8YeiBC3CuJunOisf+c88ypHM99PPdIG0yYK0jcKosBMhUdiQAPk+FE3
	 FB02CdnhWW24lhUPh4XlTOrDPHmutPdmz/Z+vR225RfNSjKBJyjBgKVVOkUMZeiiPuZBU
	 zYCHPvKsfrsAR5Rh/2TeKCn55HPMTOiMs2t9wk+QR7fOYtzOdJXXzps9V3b6gm8i7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=GIdvrsjK;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FC3606A327;
	Mon, 30 Nov 2026 05:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42FC3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=GIdvrsjK
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 4D69D4B6B7;
	Mon, 30 Nov 2026 16:25:12 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016312;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dRotjc3J2CqN+Q+1SFab0rcLNkJObBPh6dSXSd0YB+Q=;
	b=GIdvrsjKrtS+mgmGDpKrTXmHVvmVAQgu0RiHJVh4ny5ep8DmA4PcRDVMlmvlhmMMNDzAXV
	7Ao5/pae85gYTBkAE78qBW/NwRD1R1m1/CjWEKpj8eTgXUis1zaR8WAtjgicIehbdgN41h
	YXRbtTEzTufmm8+5PhMff9UOSJ0JfaP4H+I7iS8mHzPO/V8lk0LejvPzCUGXOqix7TrlRS
	Pq5yD6/KR/aOGi6S3Q1PTEtR8sefmCSQhzYlmitlLTKgk7JFWS+iHWYI57E7QXj7D9LyUG
	owRrobEDKC0GvBgRF5JAFiUI0l9xgqWwHcqKgKhwpM4n7gehq84PZiHGUMlllg==
X-GPT-Reason: This email is classified as legitimate personal/technical
	communication. The sender (alastair@d-silva.org) matches the intended
	recipient mailbox (alastair@d-silva.org), the subject line describes
	a specific technical patch for a Linux kernel devicetree binding,
	and the content is a standard developer contribution with a "Signed-off-by" footer.
	There are no phishing indicators, urgency, or marketing elements
	present.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Lee Jones <lee@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 3/9] dt-bindings: PCI: allwinner,sun60i-a733-pcie: Add binding
Date: Mon, 30 Nov 2026 16:24:44 +1100
Message-ID: <20261130052450.177136-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130052450.177136-1-alastair@d-silva.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add Devicetree binding for the Allwinner A733 (sun60i) DesignWare PCIe
Root Complex controller.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../pci/allwinner,sun60i-a733-pcie.yaml       | 187 ++++++++++++++++++
 1 file changed, 187 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pci/allwinner,sun60i-a733-pcie.yaml

diff --git a/Documentation/devicetree/bindings/pci/allwinner,sun60i-a733-pcie.yaml b/Documentation/devicetree/bindings/pci/allwinner,sun60i-a733-pcie.yaml
new file mode 100644
index 000000000000..71ff657d15c5
--- /dev/null
+++ b/Documentation/devicetree/bindings/pci/allwinner,sun60i-a733-pcie.yaml
@@ -0,0 +1,187 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pci/allwinner,sun60i-a733-pcie.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 (sun60i) DesignWare PCIe Root Complex controller
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+  - Chen-Yu Tsai <wens@kernel.org>
+  - Jernej Skrabec <jernej.skrabec@gmail.com>
+
+description: |
+  The Allwinner A733 (sun60i) PCIe Root Complex controller is based on the
+  Synopsys DesignWare PCIe IP and inherits all common properties defined in
+  snps,dw-pcie.yaml.
+
+allOf:
+  - $ref: /schemas/pci/snps,dw-pcie.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-pcie
+
+  reg:
+    items:
+      - description: Data Bus Interface (DBI) registers
+      - description: iATU registers
+      - description: Allwinner application registers
+      - description: PCIe configuration space
+
+  reg-names:
+    items:
+      - const: dbi
+      - const: atu
+      - const: app
+      - const: config
+
+  clocks:
+    items:
+      - description: PCIe auxiliary clock
+      - description: PCIe AXI slave clock
+      - description: PCIe ITS/master AXI bridge clock
+
+  clock-names:
+    items:
+      - const: aux
+      - const: slv
+      - const: mstr
+
+  resets:
+    items:
+      - description: PCIe controller reset
+      - description: PCIe power-up reset
+      - description: PCIe ITS/master AXI bridge reset
+
+  reset-names:
+    items:
+      - const: core
+      - const: pwr
+      - const: mstr
+
+  interrupts:
+    minItems: 1
+    items:
+      - description: Application / SII legacy interrupt
+      - description: MSI interrupt (when msi-map is not used)
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - const: app
+      - const: msi
+
+  allwinner,serdes-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the Allwinner A733 SerDes subsystem syscon
+
+  phys:
+    maxItems: 1
+
+  phy-names:
+    const: pcie0
+
+  power-domains:
+    maxItems: 1
+
+  vpcie3v3-supply:
+    description: 3.3V PCIe slot or M.2 power supply
+
+  ranges:
+    minItems: 2
+    maxItems: 3
+
+  dma-ranges:
+    maxItems: 1
+
+  legacy-interrupt-controller:
+    description: Interrupt controller node for handling legacy PCI INTx interrupts.
+    type: object
+    additionalProperties: false
+    properties:
+      "#address-cells":
+        const: 0
+
+      "#interrupt-cells":
+        const: 1
+
+      interrupt-controller: true
+
+    required:
+      - "#address-cells"
+      - "#interrupt-cells"
+      - interrupt-controller
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - interrupts
+  - interrupt-names
+  - phys
+  - phy-names
+  - power-domains
+  - ranges
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/phy/phy.h>
+    #include <dt-bindings/power/allwinner,sun60i-a733-pck-600.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        pcie@6000000 {
+            compatible = "allwinner,sun60i-a733-pcie";
+            reg = <0x0 0x06000000 0x0 0x00010000>,
+                  <0x0 0x06300000 0x0 0x00100000>,
+                  <0x0 0x06400000 0x0 0x00080000>,
+                  <0x0 0x20000000 0x0 0x01000000>;
+            reg-names = "dbi", "atu", "app", "config";
+            #address-cells = <3>;
+            #size-cells = <2>;
+            bus-range = <0x00 0xff>;
+            device_type = "pci";
+            ranges = <0x81000000 0x0 0x21000000 0x0 0x21000000 0x0 0x00010000>,
+                     <0x82000000 0x0 0x22000000 0x0 0x22000000 0x0 0x06000000>;
+            dma-ranges = <0x03000000 0x0 0x40000000 0x0 0x40000000 0x3 0xc0000000>;
+            clocks = <&ccu 224>, <&ccu 225>, <&ccu 49>;
+            clock-names = "aux", "slv", "mstr";
+            resets = <&ccu 91>, <&ccu 90>, <&ccu 0>;
+            reset-names = "core", "pwr", "mstr";
+            interrupts = <GIC_SPI 152 IRQ_TYPE_LEVEL_HIGH 0>,
+                         <GIC_SPI 153 IRQ_TYPE_LEVEL_HIGH 0>;
+            interrupt-names = "app", "msi";
+            #interrupt-cells = <1>;
+            interrupt-map-mask = <0 0 0 7>;
+            interrupt-map = <0 0 0 1 &pcie_intc 0>,
+                            <0 0 0 2 &pcie_intc 1>,
+                            <0 0 0 3 &pcie_intc 2>,
+                            <0 0 0 4 &pcie_intc 3>;
+            max-link-speed = <3>;
+            num-lanes = <1>;
+            phys = <&combophy1 PHY_TYPE_PCIE>;
+            phy-names = "pcie0";
+            power-domains = <&pck600 PD_PCIE>;
+            allwinner,serdes-syscon = <&serdes>;
+            reset-gpios = <&pio 3 22 GPIO_ACTIVE_LOW>;
+            vpcie3v3-supply = <&reg_vcc_3v3>;
+
+            pcie_intc: legacy-interrupt-controller {
+                interrupt-controller;
+                #address-cells = <0>;
+                #interrupt-cells = <1>;
+            };
+        };
+    };
-- 
2.53.0


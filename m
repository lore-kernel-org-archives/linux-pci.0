Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796422969;
	b=Dm356KG7OnJdfJMUqhEM85QoSk1Q1xBoRWq8uHd7tC302ALM22FkwMc1piOCFU4Z5b5m
	 5FEsET/9C65x1Blc/kRFXqFqi6zs3bhOuY97RFKYRIlqrko8xas3M4dvDBIVCqQQQULnZ
	 VH92dIt4Gr0zsSiRaiQ0/BP5awTehO4xfIXnETrVbAqGz2K3zI8/kebH4KCiHHk6UclA6
	 8OFLS6dffHWgQlXmkvlWY2FXhoWkf4F4htfB0fTGWgkHrBM/q6u9jMXFy1Bj+CtKlK83Y
	 5ORf/GWlhlssIUNoHT9N2GluTmFLal6HTOITWADl60krL+hrZLxaFvtESBR6EZQq5ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422969;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lSA+wX9NNEY3sTm7hObzBOSDNhatk2iNQOlIwAan+js=;
	b=aJ7OHxsHAAPARKtbn6ZwXEXF6QNTg/dlkxGutjgAGrM/IvjQ2hAWRw+iMs1tHbYfsuc6
	 /L2/PA1ND5sW2QOa/zLHsOWmdC7SU86nup67xax9EhgVOBOnV6KKlrpsdWxXnkcoCv1DL
	 Cpl0Ez7elUyaU7wNAP656EYAwe/JFzDpHDXjSjyCwQEKoyeknHZfVjxvuxmh1ie0Zrj3a
	 3eWQP9/XXyoAHa2Ihgae1CYP+UQH99ISR2Hm7ND4V0ubHTg9A2XXVsNtHKYEfm8EHYZHs
	 7KxN8jDR0vNSBf/V89r5vfdmEQIruXZoPI8PbyIiWGIs+3xvoXcfb5EEeP5r8ZDAuUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVEGhSLX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84978606A689;
	Fri,  4 Dec 2026 22:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVEGhSLX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796422969;
	b=eUrkTERFACEtWSJ7mcvPAVJ/9ZAkxX4XYstw++wrvtfpX66sjyPApyu85u8gmi48rzew
	 V0PQRwK57sJsAlfI9vi1LypQ+irYOVzucb9g/KwEacRnckt3rK0j2TiusgkrYCR3cP6H/
	 a94W0WJRc0O1g3QDBXqNkBrFCp9KWqP1hHKsDAeeXTg8x4GnB4wAtLgfHH4Mkd9+S53ue
	 VUsCiZ3Ve46BqmVZbmhz3VU29tjnoyXou3hCSBUMAYLLWFqhsJsmNRtiS8DqdiV5UFmBH
	 cX6RjREQzsgYqbjKiu8QxdQYb0MwFuCXl1Opn7yd0+4Zt/eiISqrTQnAPE3JplW15zQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422969;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lSA+wX9NNEY3sTm7hObzBOSDNhatk2iNQOlIwAan+js=;
	b=bfbPcVS+J8aYf84aFnFXNP2KBtDmhOceL4oFaEcGGfLmifj3R3hli2QnmueJ/1yDnURf
	 95c3bgAm6ZsaAriMRhynis3ROrm5eSxrlPl7BkZ9wmwrrWRyaZhW/Do4u9Z1B0se5K09V
	 Zz/PpjjOe/P+CUpkz9YOIuTOM/LrG61ap8I4nxcqyNCPKHb/lHBJZ8w9aeHG3wEEsD9KZ
	 otOzmhzLSF8sz9bbli0s3hiPGs17KUOneRCgha7eeEZAzm3oiICqthqW3uMMEdqe/ge0+
	 8VhOsm0MkZr3RifiEkpcVxcRE4JN55nyY38mwuIURQ/uOE8HxaBGRzlQxQFPI4GdhsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E3751F00A11;
	Fri,  4 Dec 2026 22:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422969;
	bh=lSA+wX9NNEY3sTm7hObzBOSDNhatk2iNQOlIwAan+js=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kVEGhSLXSqQ4oCBoeBNCieR2Fh2F2cHsOm/EO8WgQoFnALsvQOAj/9rvW8Q7hVCcY
	 XKBNsnIoXOMEzLXfqgUSLbFffw/MPZFtjDQNXOaH4LdOR4K7aqaIDsXMUqDoKINO2G
	 mlpShr+QcLsD7xk+smTQYqlxcN+4rZvCZNe4WSMMee606b5J88BFqFbhqsYb/vWNut
	 vAgcAyebP3zKY4h/WsFf+h8p20vsDIcarR1jXYISzhbRmFTLJ77ntVdxtqeAkeUgSi
	 WR+YBDJDQbPdqCdxLCfP3W5mI9jrpvklaVDdmg6rIrsP9AmN8CTxdhJS67vgo68IU6
	 HUOSsMGRxRjJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D406F50097;
	Fri,  4 Dec 2026 22:22:46 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 01:22:46 +0300
Subject: [PATCH v4 2/6] dt-bindings: phy: Describe CS7542 PCIe SerDes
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
Message-Id: <20261205-b4-cs7542-pcie-v4-2-6d0101b281b4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796422965; l=2484;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=MyL1iV5O/zQ+yKb0w2UWGAKIr38mntIf4hXKW1lxhNg=;
 b=YfnHp0YIZuEcsLlvee7aUWuI4kGn6V55k4vLbHOyMVLTg9MS1d/IY+EsV1kXlUW08bpPc773y
 F+nOfeGWM2HCzUSprPgrN47YOYUiMlu4/rE5yyZcrwHxMCdMPt1goKt
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe three Snow Bush lanes, their shared status bank, global reset
controls and 24 MHz reference. PCIe is the only supported operating mode.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/phy/cortina,cs7542-pcie-phy.yaml      | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/cortina,cs7542-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/cortina,cs7542-pcie-phy.yaml
new file mode 100644
index 000000000..9ccde6e05
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/cortina,cs7542-pcie-phy.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/cortina,cs7542-pcie-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 PCIe SerDes
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description: |
+  Three Snow Bush SerDes lanes shared by PCIe and SATA. Only PCIe mode
+  with a 24 MHz reference is described. The PHY specifier is the lane
+  number, 0 through 2. The status resource contains the shared PHY
+  status registers, with a stride of 0x80 bytes per lane.
+
+properties:
+  compatible:
+    const: cortina,cs7542-pcie-phy
+
+  reg:
+    items:
+      - description: Lane 0 programming registers
+      - description: Lane 1 programming registers
+      - description: Lane 2 programming registers
+      - description: Shared PHY status registers
+
+  reg-names:
+    items:
+      - const: phy0
+      - const: phy1
+      - const: phy2
+      - const: status
+
+  clocks:
+    maxItems: 1
+    description: 24 MHz SerDes reference clock
+
+  cortina,global-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Global control syscon providing lane reset and mode selection
+
+  "#phy-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - cortina,global-syscon
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@f00a1000 {
+        compatible = "cortina,cs7542-pcie-phy";
+        reg = <0xf00a1000 0x400>, <0xf00a5000 0x400>,
+              <0xf00a9000 0x400>, <0xf00a0e00 0x180>;
+        reg-names = "phy0", "phy1", "phy2", "status";
+        clocks = <&ref24>;
+        cortina,global-syscon = <&global>;
+        #phy-cells = <1>;
+    };

-- 
2.53.0



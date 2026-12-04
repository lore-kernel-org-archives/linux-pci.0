Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392881;
	b=KGPQXL4NULF7X1LKVAB5UCPYX1GCu/b2dRWxs+38SAq02994Cp6nyr1BV+LlAOZiK3jJ
	 8ryCrneoXO+SAa3SGL8G/R+fR8GaPl3jeRUDr1nietnYbf+qj/GDt6e6wVwp4qW2A+InE
	 Xn9qB0JC1IGuADkv2thvciE3XNt7SCjrWp2CmN1DyuJB1/4r29zBd920CxG4IIR6avXEz
	 vPDzS0E88NBV+eqJFye3oS7ePWlOZtKN2ZiHIcucCtvd/6kGN6+sJwqJIDTiE4t4s4SPy
	 gTf8H8DsD+rP2lQnce0cdO0Ecbs2sMz3nz5QFvhqHAT4J1OhJJf260TmEn5X/vT2o6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392881;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f6ev6MYOwqlI95njZO30SBuCzfNaYPk7pjgB+fKh2I8=;
	b=bwgA/CIk0ifVS19/qzvW+EnGWUoTLahodOP6FH0MVWDL74Y1ELSA0uMdwYrV9wHRu529
	 eKORprkLZP+uXOG/xMJHSblNj0qiOQrbomu+Y1ynDV7RDZVrudNSwUtSc6dW+kdub8Kzp
	 B8ZKMCL+4fzhVbOyodCD9IUZHuqjIcrG8tciGVGW645Zb433zAzH1EraAA8RlnBZYxcgB
	 0ILTjda8x+mvb0J0OGZJA7wesahLGzGYBqPoPnTOqWp19k74RVmqtKJwUj12WmdpGTN0R
	 CQMhDBZLhD8N2mAedF0ysEtxFkfa4+XN1dvz/1yppKg0yUS/OxmugSjEyHh4jPIupZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dD7mhwzs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451D7606A322;
	Fri,  4 Dec 2026 14:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dD7mhwzs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796392881;
	b=XZjigz17W/INfjJvIhc0HKAnCsuOMB46IeZByZxDKY8sJyH3+WBcFg6Jy7ypP6pLh8Yb
	 fZwUj7ggTGv7dFSO4B6dho5wt26Eh1SY/n113Y0e6KxwKZBp/sqGkaOVtavg3jl1kMiFj
	 6rk3OPm6dZMNDXr6XxRMGwL+0vrl+1MJtGQ8X9S8/wmiSoCfdwLL5j6TuEyyvTaKF6KbU
	 jrFl0H326PRaPkDa4wwMYN8M8YxG3jZFQ5kP4Hd9/d064ISn1fzyFpyF+nYVIC3DYvpy1
	 H2Cvw6oQdli3mJjRnJoAYtEVlbjCrVVnONo4DhG6VReeWTEON8i4hd9OtU14r0AyHrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796392881;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f6ev6MYOwqlI95njZO30SBuCzfNaYPk7pjgB+fKh2I8=;
	b=EPtlQkf+mW9SRX71KxLLHSTVD5obwLWKq+Q0AfYuxVmcO2ou7pwH+J/YTnLXiUhlscpd
	 iLoU3j2Jb6nEYOxVSNTT/U0NIYhwiMWb0gxXncl3PFuQi2Z8mvIl8IepgYC2x3QTHlNA0
	 7JmT/zClA/sIrQLXLA577ENYsEdoumtU8x9Ji+RDfwPsTBtnEebJBkN21WPjIRVli5UIg
	 vjYg5XSewi5sPTL61mPcWayrByXMaXzTX1dZl6DWnGWbwgcRCrTRxeYBv/tUbiJjGYVm9
	 MIx3K0sBiHV5lqETAtSdJ12ZHgH2Ep93wzk7HTVKk2RBZNKUpoRBV/td6fAAyXJu9pg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D2F441F00897;
	Fri,  4 Dec 2026 14:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392881;
	bh=f6ev6MYOwqlI95njZO30SBuCzfNaYPk7pjgB+fKh2I8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dD7mhwzsMAzuNuLfe+XehIQY6mIQwxBXAkF5R/LXDTtT9EEDQTao4GiOTZiEyCXTA
	 g5Hq7uQUZPipOCPcsW6T6LwWJTWnOZEcesZi6Cpzy3qtAtSNp4FjI4tUVnKq1+FQ0u
	 31dARZuIFZR5vrXB6B+fSFp0innJcslbwj5e0UQ2BHhV0hHuschob2kqR/wH/l/PNL
	 BmSAGuSTCqZVuwhpglqvYCapISCoMTb8zbzYVfWy1F0sPATqy90RPrAWMrGPadWM/6
	 fodlUgNEqWqVVyx1K1VCngF1RSNMm+/ioNTmgfHPiRp9SDtiRmamrXinq6uCVC5SOi
	 r7ekz5cbPYFgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 623F14DAFA;
	Fri,  4 Dec 2026 14:01:19 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Fri, 04 Dec 2026 19:30:47 +0530
Subject: [PATCH 1/2] dt-bindings: PCI: Add generic PCI Endpoint Controller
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
Message-Id: <20261204-pci-ep-generic-v1-1-30c0e44e170f@oss.qualcomm.com>
References: <20261204-pci-ep-generic-v1-0-30c0e44e170f@oss.qualcomm.com>
In-Reply-To: <20261204-pci-ep-generic-v1-0-30c0e44e170f@oss.qualcomm.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2011;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=hAIVfYz70dq8WnjHVDWNlVtaYnif12zlL5UIY/617aQ=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrEsesdwLeKNLftsY+JBaQpKyp4EWWliVU+bqVR
 cH0/6TyVjyJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxLHrAAKCRBVnxHm/pHO
 9WLeB/0UoKePI4lyzthurfoguWVo8OZWZShjP05EM2dEhqsn1Nnp4jHOVkPMyb10KXEvdwdFj8+
 BLI9w29fHtVwrjY7DoHa7gKVbGM30JIuUoUsDfKPCMsscn9KPeXKvNmoyPX12P2KYb3du9oL/qX
 etTpq54kOKG5kEvr6tE3mji69rQoHp0tNaucLmuAVdaW7hHWFMF/n5T4IwlIa9AC8Uvfkbj2Vb6
 jJ4cB9Azyv1il7EMQ9sE6iyMf+3bvehUVH+NKYgIW6+BMMv2z1p9unGRQ5BDMRAFvddmR5sMr1e
 r6Lux9IWd2IHFLTYNv4RMbNKzGrm2ZQ/E0cnMjDzse5Jk00R
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Add a devicetree binding for PCI Endpoint Controllers that are initialised
by firmware or provided by an emulation such as QEMU. These controllers
need no clock, regulator or PHY as all resources are supposed to be
initialised by the firmware. So the binding only describes the
memory-mapped 'ctrl' region used to configure the Functions and the
'outbound' region used to communicate with the Root Complex.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 .../devicetree/bindings/pci/pci-ep-generic.yaml    | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/pci-ep-generic.yaml b/Documentation/devicetree/bindings/pci/pci-ep-generic.yaml
new file mode 100644
index 000000000000..aa0ba619fe25
--- /dev/null
+++ b/Documentation/devicetree/bindings/pci/pci-ep-generic.yaml
@@ -0,0 +1,48 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pci/pci-ep-generic.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Generic PCI Endpoint Controller
+
+maintainers:
+  - Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
+
+description:
+  A PCI Endpoint Controller that is initialised by firmware or provided by an
+  emulation, and is configured through a memory-mapped control region.
+
+properties:
+  compatible:
+    const: pci-ep-generic
+
+  reg:
+    items:
+      - description: control region
+      - description: outbound window
+
+  reg-names:
+    items:
+      - const: ctrl
+      - const: outbound
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+allOf:
+  - $ref: pci-ep.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    pcie-ep@10000000 {
+        compatible = "pci-ep-generic";
+        reg = <0x10000000 0x1000>,
+              <0x20000000 0x8000000>;
+        reg-names = "ctrl", "outbound";
+    };
+...

-- 
2.53.0



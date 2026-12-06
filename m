Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596051;
	b=B39llotuH/z3Ij/T5EOn1SJ7N5H6UD4C749Ctn2NOJEPLfPxr6jvo0N3Ko/RjoJPyieM
	 GK1/6sE/hUl0C1lTr2C9XMmgsiVmWMjG6X4sQWD9pO8lpI70VA6SPtRGWUMu5lRjvQRNS
	 F50H0EAF1nGVsoD0ABGksIfRmcUm8dHjMliUiYnifxA+bcKKCj4f2y4b3ncFCxM5npaCI
	 AiwUJVXYlNHCztUzmD9iCsumzfqfTrB6/Ou335Aoikq7jcevzjB7oZbNjdGe7jNrwywgv
	 EQcpn23NItj+vNEP67IT5nHEY6D/3h5rCek+NiiEPJ5PLQwMKIYk52/evJlHfs1b/Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Fn7PT+Q709wRux7N2etLR0WZmMyRRen4vM+dc2GIHIg=;
	b=AN/hqdwiCoQSae3YerEp48H049brAx/a0FprjfLCUoVrqxHwzPKWTxoJY4HOr8Il46Et
	 DmhNC+7i+baNjqIm+C4Dr5JqngNgBHst2B6ZFBwlOGQztOOs2i/1w9G7Bg6jZHs9cwYQv
	 ZuszP5D+NY6EDwNDViN6i+jKwnKVUvnI0ldl0/qwMl5p9acr/nGODjeiTzZhpvri/SlVd
	 E56dTLFepCt7J5e2LWrcbuKTIyp8O2SbZMsPqnxTi4bxEk+9j8IGDqDpVwkBEPojIRzTV
	 SPdUFG3dhJFSyfq+9Hnt2WoC/CoKD7BT73GM/N37otYuJfjFZLqlNE2PEXKl3nmRnzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADIoVHSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185F4606A324;
	Sun,  6 Dec 2026 22:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADIoVHSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 478231F00A07;
	Sun,  6 Dec 2026 22:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596050;
	bh=Fn7PT+Q709wRux7N2etLR0WZmMyRRen4vM+dc2GIHIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ADIoVHSkRrOi7xoXEaR5J79Uj22y6xTfRv7dmZx6H03SQlwjOb+RS9leh1GJVHhb2
	 UHnNAC2nFzVVyQNjmEeIFuacKWm+c8LzAYxMKozMBLBNoNjAOpghvA7hxEqMo6uq37
	 2Id04aNR/3IcffIDs0HfP7NqUinm2Reo0+ewkk720vapjCI7pI45D9fvZZnQVrBmGx
	 PDsfn35H2dq/G02+AzjL7agQZw5XOCso1WHJNQWQiAa3kFXsrUrXGPBJHubqhlG4wu
	 WP6Wy4/I3piRJI0CheQu/wK97K5CcU+cht0NCMQP8B10dfPe5phkc1KL3ZxwsKJ3RF
	 bvNeW5O4PSYLQ==
From: Niklas Cassel <cassel@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Koichiro Den <den@valinux.co.jp>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	Niklas Cassel <cassel@kernel.org>
Subject: [PATCH 3/5] dt-bindings: PCI: pci-ep: Add refclk-mode property
Date: Sun,  6 Dec 2026 23:26:10 +0100
Message-ID: <20261206222606.2922399-10-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206222606.2922399-7-cassel@kernel.org>
References: <20261206222606.2922399-7-cassel@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3849; i=cassel@kernel.org; h=from:subject; bh=khPi7D06vpw9VlhFgXU4mpAKuO6cWgUVB5vg/dwKLQI=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJFH/z39/7LaL7WyW+fGbvB1wnd8V/WXC5KnibrWbvOq 9No1TvxjlIWBjEuBlkxRRbfHy77i7vdpxxXvGMDM4eVCWQIAxenAEyEz4zhnza//M9y6bn2T/3l /D/P3m3JESuxY/m6lVvPRbu23Dt3dz8jw6Vo7d4VN3JVxFPTyg8vu7ZsukyY6waJ/H+aDebPxGc e4wAA
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
Content-Transfer-Encoding: 8bit

The PCIe Base Specification defines a Common Refclk architecture, where
both ends of a Link use the same reference clock (REFCLK), and separate
REFCLK architectures with No SSC (SRNS) or with Independent SSC (SRIS).
The architecture has to be known before Link training, e.g. to configure
SRIS mode.

For an endpoint, the architecture depends on the board design: whether
the board can use the REFCLK that the host supplies through the
connector, or uses a REFCLK of its own, and whether spread spectrum
clocking (SSC) is used. This is not discoverable, and cannot be derived
reliably from the clocks of the endpoint:
- In existing DTs, an absent local REFCLK only means that it is not
  described, so it cannot be taken to mean that the endpoint uses the
  REFCLK supplied by the host.
- An endpoint with a separate REFCLK without SSC still has to operate in
  SRIS mode if the REFCLK of the host uses SSC.

Add a 'refclk-mode' property, with the same name and values as the
property for the Downstream Port side in the dt-schema pci-bus-common
schema, so that both ends of a Link are described the same way. A REFCLK
local to the endpoint, and its SSC configuration, are described using
the clock binding.

Some endpoint controller bindings already have vendor specific
properties for this, e.g. "nvidia,enable-ext-refclk" (Common Refclk) and
"nvidia,enable-srns" (SRNS).

Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 .../devicetree/bindings/pci/pci-ep.yaml       | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/pci-ep.yaml b/Documentation/devicetree/bindings/pci/pci-ep.yaml
index baeb583e0bcd..f51b39b5f053 100644
--- a/Documentation/devicetree/bindings/pci/pci-ep.yaml
+++ b/Documentation/devicetree/bindings/pci/pci-ep.yaml
@@ -110,6 +110,39 @@ properties:
     default: 1
     maximum: 16
 
+  refclk-mode:
+    description: |
+      The reference clock (REFCLK) architecture of the Link, as defined by
+      the PCIe Base Specification. It depends on how the REFCLK of each end
+      of the Link is provided, which is not discoverable, but has to be known
+      before Link training, e.g. to configure SRIS mode, or the receiver of
+      the PHY.
+
+        common: Common Refclk. Both ends of the Link use the same REFCLK,
+          typically the REFCLK that the host supplies through the connector.
+        srns: Separate Refclk with No SSC. Each end of the Link uses its own
+          REFCLK, and neither of them uses spread spectrum clocking (SSC).
+        sris: Separate Refclk with Independent SSC. Each end of the Link uses
+          its own REFCLK, and at least one of them uses SSC.
+
+      Both ends of the Link use the same value:
+
+        REFCLKs   SSC                          refclk-mode
+        -------   ---------------------------  -----------
+        common    with or without SSC          common
+        separate  neither REFCLK uses SSC      srns
+        separate  one or both REFCLKs use SSC  sris
+
+      A REFCLK local to the endpoint (e.g. a PLL internal to the SoC, or a
+      clock generator on the board) is described using the clock binding, as
+      defined by the device specific binding. SSC is optional. If that REFCLK
+      uses SSC, and the SSC is configurable, the SSC configuration can be
+      described by the assigned-clock-sscs property. Note that both ends of
+      the Link have to operate in SRIS mode if either REFCLK uses SSC, so the
+      architecture cannot be derived from the local SSC configuration alone.
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [ common, srns, sris ]
+
   linux,pci-domain:
     description:
       If present this property assigns a fixed PCI domain number to a PCI
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596047;
	b=wUo+obOPA4niXEhA8g7pf3pRQVbqMPPHUrUGZ0WCudJDAySIommTh7d05lfMMVzjXKbl
	 chwO/Uo5f243V/KzQ86VQXowmBVaunFq8CHe4LFfycr6WjvxGC6jY50BO+q0h5kBX698O
	 V4mN7eL/ZdxWHNRu2VWs8SrlASbdXs2a2I6Plm+MqUJnaWrmKeyri8U2FLy5/Q0krv0Zu
	 whfFVA49QxGYZyiKpaxGbEO4RXn3KE0fSFAwOZ2YDKwk8GXgyM4wAFH9oL56fs/vx2zOP
	 H8vAsQ/HjIs08T4GpBHuK62DHLlJ7fezM/PUeSdlewb0saaSkpUXm9VBY3W03Ep4hFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=aDlutYcgSg5xqcmz3SkdRQPEEeH2hJfkDgU15+uO9To=;
	b=zAdaIZMT7cjj68I+8cWkR7Fe9r4I0hLX/lCRJTSOdMabFt2Shq7fZ9XBZAjVBT5R6p6z
	 8HnuepstSw5nak5r8Cj9wbRUvkEW3yuutPB8is8Na3c2GqoH6rWVqSxNskU63HWVcUuZQ
	 KizKT8w3NoCEs0blF/uWwOJbBv5XP31Y2D0XaMO6jJiwGXUeadO7dKbc8B8h5QSkRKy89
	 aC6H5xPjZvX5tEFmsJCFaQx2WF+nuGPa8/nAQgaMofIAra4KMo109m1fpszl5HNmeDitq
	 hmMkdaBNcG3VeCDUQ6WzT/fgnhyYmwmlxTKS9PxagJaeqol8gZuvMOJ5IUM9wOseYVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCTbOfC5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3949E606A321;
	Sun,  6 Dec 2026 22:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCTbOfC5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D17171F0093B;
	Sun,  6 Dec 2026 22:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596046;
	bh=aDlutYcgSg5xqcmz3SkdRQPEEeH2hJfkDgU15+uO9To=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CCTbOfC5kojPzoSSAFZgAPXM8qJgvJPuY2HB+PMm3JMtUH8qmsaGM97YxSvNjWhCe
	 +6KxmIWN9yEHvo4cNYjjYDe/1hyK0wedAWoXPcUCBJOjFrCV57x/pSBVqpTRtjArSF
	 BfrJ1ZPW6Ye4eFCa8l9rTE50QQP1z/sn/95vft+HvAj3jp0V+jaJVHRStfikQuA5ud
	 v5udcI+WRRfdaCmdnqaAe6+b945H2yZSPa64nlyWC30fSZn8sEsff+rvEiW6gVuUNE
	 eRyVkCqgcZB74hmBhyr+Zfq+nHC5y9mWvRU1Bj2RNk3+Nm+2M0jnhgqhQH1cePWB1i
	 D07Noe0qjbUvw==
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
Subject: [PATCH 2/5] schemas: pci-bus-common: Add 'refclk-mode' property
Date: Sun,  6 Dec 2026 23:26:09 +0100
Message-ID: <20261206222606.2922399-9-cassel@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4367; i=cassel@kernel.org; h=from:subject; bh=FOg311tjX9AOb4twYx49BMTvLKHOAezNYhb0iwU8ie8=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJFH/yfLT45VE/2eN3EF08/WpxTWPzuvJ9ohK7TxylsT qd/N6t97yhlYRDjYpAVU2Tx/eGyv7jbfcpxxTs2MHNYmUCGMHBxCsBEXNcxMvyM5Iw2mq9roTv5 8nWtLVJ/7utvb2RM0M/vlPS6Gqy/7iYjw5zqw+9M2/k0mA6+WBFbyKi6/rnNW++nMs7fhW+Eea7 7wAcA
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
Content-Transfer-Encoding: 8bit

The PCIe Base Specification defines a Common Refclk architecture, where
both ends of a Link use the same reference clock (REFCLK), and separate
REFCLK architectures with No SSC (SRNS) or with Independent SSC (SRIS).
The architecture has to be known before Link training, e.g. both ends of
the Link have to schedule SKP Ordered Sets much more frequently in SRIS
mode, and some PHYs need a different receiver configuration for separate
REFCLKs.

The architecture depends on how the REFCLK of each end of the Link is
provided, which is not discoverable, and which cannot be derived
reliably from the clocks described in DT:
- Deriving it would require an absent clock to have a meaning, e.g. "the
  Root Port does not supply a REFCLK" or "the endpoint uses the REFCLK
  supplied by the host". In almost all existing DTs, an absent REFCLK
  only means that it is not described, so such a rule would change how
  existing DTs are interpreted.
- A Root Port which supplies a REFCLK to a slot has the same clocks,
  regardless of whether the device in the slot uses that REFCLK, or a
  REFCLK of its own, e.g. an FPGA card set to use its local oscillator.
  Describing the latter would require describing the REFCLK of a plug-in
  card, or of another board, in the DT of the host.
- Both ends have to operate in SRIS mode if either REFCLK uses SSC, but
  the SSC configuration of the REFCLK of the other end is not known.
  Always using SRIS for separate REFCLKs is not an option either, since
  SRIS is not free, e.g. DWC based controllers do not support L0s in
  SRIS mode.

Add a 'refclk-mode' property, which describes the REFCLK architecture of
the Link. Who supplies the REFCLK, and its SSC configuration, are still
described using the clock binding, so the property only describes what
the clock binding cannot.

Today, this is either hardcoded in drivers, or configured using vendor
specific properties, e.g. "nvidia,enable-ext-refclk", "nvidia,enable-srns"
and "rockchip,rx-common-refclk-mode".

The same property is added to the PCI endpoint controller binding in
Linux, so that both ends of a Link are described the same way.

Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 dtschema/schemas/pci/pci-bus-common.yaml | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/dtschema/schemas/pci/pci-bus-common.yaml b/dtschema/schemas/pci/pci-bus-common.yaml
index bfac42a..5480c1d 100644
--- a/dtschema/schemas/pci/pci-bus-common.yaml
+++ b/dtschema/schemas/pci/pci-bus-common.yaml
@@ -160,6 +160,36 @@ properties:
       not to advertise ASPM L1 Sub-States support if there is no CLKREQ signal.
     type: boolean
 
+  refclk-mode:
+    description: |
+      The reference clock (REFCLK) architecture of the Link, as defined by
+      the PCIe Base Specification. It depends on how the REFCLK of each end
+      of the Link is provided, which is not discoverable, but has to be known
+      before Link training, e.g. to configure SRIS mode, or the receiver of
+      the PHY.
+
+        common: Common Refclk. Both ends of the Link use the same REFCLK.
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
+      SSC is optional. If a REFCLK provided by the platform uses SSC, and the
+      SSC is configurable, the SSC configuration can be described by the
+      assigned-clock-sscs property of that clock. Note that both ends of the
+      Link have to operate in SRIS mode if either REFCLK uses SSC, so the
+      architecture cannot be derived from the local SSC configuration alone.
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [ common, srns, sris ]
+
   aspm-no-l0s:
     description: Disables ASPM L0s capability
     type: boolean
-- 
2.56.1


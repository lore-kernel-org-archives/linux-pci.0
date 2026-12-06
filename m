Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596043;
	b=C4yD76IfkWhMf/wmYWyh0XBO4C0SVPfY7QojK5PL0I1F7NjrVIu4ObA+HPqG8EY6MzNo
	 9YunzwMgg38h22WXG5zJR2t/OylXTc9BEWoJUFLvxr5sC5HM9unvnbUJL23aWu72vJ9dA
	 Ls1eIvDL5rJ+8tua1cniI9TlTmfrDXNhp02EonB5oRirhH2pldXpPVo+etNNPpEcPwIJ1
	 577Ju/eibuIs8OyjkakoYYhTygZcfFNK9zUW7eQQ4CIBmPttj9UivtUQEP9GjsW017vzh
	 SOR+9UvgG7lzWKYf4BhMxOc3VJ7CsYiMpr78Na1FJJdN76cCY7KrMXmpCXKFfGv63fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=WDYwsYrj1qLk2g2rSA1i4QZv038+S6G6amU38e1xO/0=;
	b=5KqAu5p2gnLdOAmiVtoTJSBS6rUvxYyDikgTGMYYbdF1ZdzhFFq63IVGv5lxd5g54u8P
	 p0rvWL+Pmj9ehrvFLOnV2BNDBQA/MUvqqzyNt3jO+mOyu3nnVzQXvu8Pe53EOPJTvK5eR
	 6iHp17Tl2slUW+08Qe1f420bcG1sfLujVtyhVqTY9MaxREILeFrNrfdpjK/xkSyWIWQrI
	 hZ3X+sZaqZEPL5GTzVTgdOiEwC5DEUlMQqVrrEKXMXyMNGVr6509fzIhoBw9DG6ceFC61
	 JELnqP2ybYkJ/U35kcsFA0vPnTJTQT3zxjeEOntc3PX6qS86c7MCxhSizEipZEMIIng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acQGekhg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C95606A31F;
	Sun,  6 Dec 2026 22:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acQGekhg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66FC81F0092B;
	Sun,  6 Dec 2026 22:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596043;
	bh=WDYwsYrj1qLk2g2rSA1i4QZv038+S6G6amU38e1xO/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=acQGekhgmcGmQ7eK6qqXsSKRFDhUjgHO0DCc8lxNOFhLE/WSdNdPF4NxAo3Fy7jYE
	 4cnBS/MD9RNYQzKv1CwVW2LH2u/NOFCUS2qv3MVqCqA9kw0IPkdpzkjX9mJdyBaOPa
	 ikSG+rGm5njb956Qso9ZAt9Mx3GARoh+TbU63wOrtAk2OnMAhvjD/0Vwm8r/yP0FUZ
	 q5f8+UO9XGiKMUwVLwZ7KU2Gz6SWQhdxxxCfNUD/AE/9wMtSProaNCjqWa4GhEKfHm
	 QmYcZukm3MGtWhdeCo0Wrc6YlkRxYv0QkupopUbrKNyhWN5shaerrq9HP6ZfNOuPEJ
	 kIJl2sMVk3MNg==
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
Subject: [PATCH 1/5] schemas: pci: bridge: Document the REFCLK supplied to the Link
Date: Sun,  6 Dec 2026 23:26:08 +0100
Message-ID: <20261206222606.2922399-8-cassel@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1576; i=cassel@kernel.org; h=from:subject; bh=Es0Jd7d7FxF0J9o5DXpuqIoYvBcONVn70QCG0fe3Vqs=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLJFH/ybbLSPZW+G1FntvMUC2aeqjzz3zT3x/Sm7tvqvh cn282fnd5SyMIhxMciKKbL4/nDZX9ztPuW44h0bmDmsTCBDGLg4BWAiM0MY/uf94OJY62OsuqXU P/b18ie7b2+d/1A6iE284+bR7AT9U6sY/heF3iu/8Kjw6RYtFu0niem794hsu/ig9/X2H9p7uPo OC7EDAA==
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
Content-Transfer-Encoding: 8bit

Several boards describe the reference clock (REFCLK) that the platform
supplies to a slot, or to a device soldered down on the board, using a
clocks property in the Root Port node, e.g. the R-Car Sparrow Hawk,
Salvator-X(S), ULCB-KF and Geist boards. The Linux PCI slot power
control driver enables this clock when powering on the slot.

Document the property in the PCI-PCI bridge schema, since the REFCLK is
supplied to the Link of a Downstream Port, not to the host bridge. The
spread spectrum clocking (SSC) configuration of the REFCLK can then be
described using the standard assigned-clock-sscs property.

Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 dtschema/schemas/pci/pci-pci-bridge.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/dtschema/schemas/pci/pci-pci-bridge.yaml b/dtschema/schemas/pci/pci-pci-bridge.yaml
index 39a53eb..38552a6 100644
--- a/dtschema/schemas/pci/pci-pci-bridge.yaml
+++ b/dtschema/schemas/pci/pci-pci-bridge.yaml
@@ -28,6 +28,15 @@ properties:
     contains:
       const: pciclass,0604
 
+  clocks:
+    description:
+      The reference clock (REFCLK) that the platform supplies to the Link of
+      this Downstream Port, e.g. the REFCLK of a slot or of a connector, or the
+      REFCLK input of a device soldered down on the board. The spread spectrum
+      clocking (SSC) configuration of this clock is described by the
+      assigned-clocks and assigned-clock-sscs properties.
+    maxItems: 1
+
   port:
     $ref: /schemas/graph.yaml#/properties/port
 
-- 
2.56.1


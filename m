Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027915;
	b=nG3gthXcnSJZroWUzUGYcEquVS85oSgQk9ckgSatYud3Z8SjmjYYy8A85EomPGMG9PV1
	 N/uq0U/T/00h1jyqofZP/HyFSXdK3bd92L0k2d26VX1bMhRV+orBb7emyaPjlQI8lyx/3
	 7mRImLthzkea9POjMe7LCc/gDC+fhTghXSb5K/mqxJXDeQ78L5K5sHEJaNMQN1B7o3mqe
	 IXX6n9yAtxLAdVOzQDRnCg1194YpF8UUy6dUXk3pWUmo20lrVV7iOc7MyUGt9fXFbO1jl
	 uwAtqaE40EG17FCWRheBzemlo98ALgF8laVrrSOYkY7b4xKbhuYTElyEabtls5KXlTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PJd3Tz2ZFuxfQytR7PUgECLOlUmvsdWE7Z5KyGoAzDo=;
	b=Es0IkmGvlckVRevINrL62Ebl4D/o3nVSJFCAQUfyiUbOS1LUEPV8hUYzz/S4YqMgEDW+
	 OXrIuGa+q6j3dyh6JL9WmeWKSxMfgilqoRN7hhl5ta//uMkwXrsYhqVVWyRtBUPrS9n+9
	 192sQM8QX5si3Ig5SPLQ6O1Whzk2KdcHAlK0t7sVSUzQgoCPl3tafC4L80O2v66T62JoC
	 6g5diUEdnXtYxq4jeykWvK0IIm9xvCuJ/z3TymXqZZfJRMNzie4LgK+UXAWMapx5QZ3BM
	 mZbFpxRRc30J94z0FFMVJDtFpl6EYkSDMHI57MPSDhtf+QYPrvIRuGvA6ALyWpWLNKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyvQPA1o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094CC606A31A;
	Wed, 23 Dec 2026 12:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyvQPA1o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38E0D1F000DB;
	Wed, 23 Dec 2026 12:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027914;
	bh=PJd3Tz2ZFuxfQytR7PUgECLOlUmvsdWE7Z5KyGoAzDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KyvQPA1omqIeYHST/QY71d0/b3swcY4mJDzrdefvB6u4RIFf0guwdkEocPUbCr3PJ
	 HqupLVh/76k7E0gK5TbTBhw8arYJ1pKKbMigaXUVzpAB88naVyzYc+Bgw84tRDhkdZ
	 g8eRPhX5CTB3+6C6yushHtKPbnqXweuIMYgy2IfQU0WHLXiauFQlbmZgPhnNATksbl
	 wz5voL8jYM8TB9jM+ySpsa5L0qABMlEfG5CEWzcmns0Grke/fmUvYmIdKsu9NX2Ovb
	 2yP27TzXZRQPS0E2W3IPlp13oRknYG2uvTYgLPvWe4TTsRfLJayu0fGwz8LIu5qSn9
	 Dtb18KqILb0Vw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	Roy Zang <roy.zang@nxp.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/4] PCI: layerscape: Read populated phandle argument instead of uninitialised stack slot
Date: Wed, 23 Dec 2026 12:10:19 +0000
Message-ID: <20261223121058.1406652-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223121058.1406652-1-lee@kernel.org>
References: <20261223121058.1406652-1-lee@kernel.org>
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

ls_pcie_probe() passes arg_count == 1 to
syscon_regmap_lookup_by_phandle_args(), which populates only index[0],
and then assigns pcie->index from the uninitialised stack element
index[1].

Replace u32 index[2] with a single u32 index and assign pcie->index
from it.

Fixes: 4c8c0ffd41d1 ("PCI: layerscape: Fix arg_count to syscon_regmap_lookup_by_phandle_args()")
Closes: https://sashiko.dev/#/bug/linux-8ffdafa5-5a21-45d2-be37-1b51f2bf47a8
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Collect Reviewed-by tag from Frank Li
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/controller/dwc/pci-layerscape.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
index 9dffcceafe56..35243ba26674 100644
--- a/drivers/pci/controller/dwc/pci-layerscape.c
+++ b/drivers/pci/controller/dwc/pci-layerscape.c
@@ -323,7 +323,7 @@ static int ls_pcie_probe(struct platform_device *pdev)
 	struct dw_pcie *pci;
 	struct ls_pcie *pcie;
 	struct resource *dbi_base;
-	u32 index[2];
+	u32 index;
 
 	pcie = devm_kzalloc_obj(dev, *pcie);
 	if (!pcie)
@@ -352,13 +352,13 @@ static int ls_pcie_probe(struct platform_device *pdev)
 		pcie->scfg =
 			syscon_regmap_lookup_by_phandle_args(dev->of_node,
 							     "fsl,pcie-scfg", 1,
-							     index);
+							     &index);
 		if (IS_ERR(pcie->scfg)) {
 			dev_err(dev, "No syscfg phandle specified\n");
 			return PTR_ERR(pcie->scfg);
 		}
 
-		pcie->index = index[1];
+		pcie->index = index;
 	}
 
 	if (!ls_pcie_is_bridge(pcie))
-- 
2.98.0.rc2.307.g244b56dba8-goog


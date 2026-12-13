Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179266;
	b=mknNXB5zWw9M17m2oyu1t1TRw6neVdynxGJN1Zli6ObjMMHxyM2Ja5wU5S2ngrjfeTLe
	 SPau4Tifmgyyq1nIRw5URrgzQ4IsxBBB31xuA38/m4l5pEcoQN3o2uJ1vAuEiLXbPf+Dh
	 XaRUOWeceJJdXBIifPF8WnZgP8L8ANE1CB8cIy3uKH6QgAaSMBQa246lfsHnHUaGMeew7
	 tNgNcch6OdktiLXIQ6xKmoWrm028iYZ7+7UdCJB5crrCITszQ4B+ux0YqD3ULRRyxAc7P
	 aP/gh0g3nO2G1hqwIcQ8c4Vcji0f6buw/DaB9JYcKBSbDsvT/rBd336Yw4pKuI/d1yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179266;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g2YR+TThvlmiriKu3P3SQh/uEHzqOtVbJh2SoR0qUqM=;
	b=cmzKvB3yhK6Uz7s5bHR3KlbU+MgKr455D4Z6c7zZmhgvUzY1I9w/k/ZEerdOhLBPetfN
	 VY+dIadY1Mce5H9U+a+w0afwfuBd8wGMtci21L8sRr8+h46RPeT9jJvWVtfuSkwgwzxCP
	 gtqy+H53NBZuXLTzoWC5mVIdRV4c2xXutrYrCeG2KSIuOtd9LDAP9wOytRusjWJZa6vbw
	 rfIGEC8nnyXv9l54UkgYH7Cc7Jt4IZIdgdqWXzCVbP4wXMO6sQQ4lEmHgnjYy8d5RXG+n
	 9GbY0fE/owp1ITZoT4Gw8ByE07ztcymTpTEju75RE7Hd3ABb7DqM7Ytj9YYg6Q+ZHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBWe4bnF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5880D606A31D;
	Sun, 13 Dec 2026 16:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBWe4bnF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876D91F01565;
	Sun, 13 Dec 2026 16:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179266;
	bh=g2YR+TThvlmiriKu3P3SQh/uEHzqOtVbJh2SoR0qUqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iBWe4bnFYFKrfgBYPtu6UBpLx7zFnrcB8fYtyJAPoXkmhjivu9mYBCG1FUVjnlcHx
	 WodLNv/wkkNZFz+tXzlUswOn4zTRRQzmyRk6x89zR0j7aF9TV9r1sHW9VCymtnjqwp
	 +TDH2e/05OqvJIo3KXU12RL6K+hueqbLMtgNlUiO9q6BJpJyvSTCwAIfnxGnkPVDAa
	 KGVdHPWTnJePT+DW8OXWlfCq6NWDUCA/5nMxe5izJ79BKPj5dUBnxzbgHOSALuTo4p
	 QV1HUwdVaLfySlSbGRf8t/dF/+j7rT8luao/t3/7qmzaA852HKbIBAIVt+NpYKoYxg
	 k4qD3eLoluFng==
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
	Krzysztof Kozlowski <krzk@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 07/11] PCI: layerscape: Read populated phandle argument instead of uninitialised stack slot
Date: Sun, 13 Dec 2026 16:25:03 +0000
Message-ID: <20261213162627.3282537-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213162627.3282537-1-lee@kernel.org>
References: <20261213162627.3282537-1-lee@kernel.org>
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

Fixes: 149fc35734e5 ("PCI: layerscape: Use syscon_regmap_lookup_by_phandle_args")
Closes: https://sashiko.dev/#/bug/linux-8ffdafa5-5a21-45d2-be37-1b51f2bf47a8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/controller/dwc/pci-layerscape.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
index ddc1868b7f0e..8b2e9d819768 100644
--- a/drivers/pci/controller/dwc/pci-layerscape.c
+++ b/drivers/pci/controller/dwc/pci-layerscape.c
@@ -325,7 +325,7 @@ static int ls_pcie_probe(struct platform_device *pdev)
 	struct dw_pcie *pci;
 	struct ls_pcie *pcie;
 	struct resource *dbi_base;
-	u32 index[2];
+	u32 index;
 
 	pcie = devm_kzalloc_obj(dev, *pcie);
 	if (!pcie)
@@ -354,13 +354,13 @@ static int ls_pcie_probe(struct platform_device *pdev)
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
2.56.1.987.g2ec0ab4260-goog


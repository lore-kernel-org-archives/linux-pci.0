Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006530;
	b=Ad9eN9+pMu1F3y8RjAPMGKSwdMlD65wznaYgunoDcu4nmhZjXw0MqIu20oHH0ITtLqgL
	 UWH2bn08XxOhQ8z03P7/aWGtyaZJSOANmZq6BlBnCYy2QWqEp5UYx+tZls/y25v2XJyDw
	 bCBRShzRnbC0RNYV8blCCKLRbNv26EM3ut+6eeXVW5+WzGPrzkgxm/KsaT5Euwi8i3Grq
	 fvJvuU3/uF5nLKieKrb4B/R6B5w9KkXqCal3PnIn3yiz6olfUMAm1QY79Kc+yxTrMz9TY
	 0mtL24VgJDBhzYPR0BkGBqr7L27GxELBB5LmwooT/3BW5EgfwZUFI47pdWVjLlEaEgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W4yA3UFOf2ROIMbVRYFu4ZRsm9dboUXXViVuidm+1Ig=;
	b=ULGODAGtREaY6ectSUEJxDKJsXTl3VW+fCkkK74iaLgz++g+WJ+afYdYyxQRDo2h263g
	 bcbzgFTd6Ea2/gk6wQbIRSwZw2RB8BLjP0LMrR8DX8Ch49GmZ53w0IKm/GPDrLQquanXZ
	 2KW9Whm/4KqIGlTAoYLuvE9/rOFzJ+SWaTaAWAbWfBJIbgobXHXCG+Gt37YaITDEqTBxc
	 SOfG6k5nvwQN+4auacYdj5X+6Iv8PvQEBot2Mzj4+F4jWZewxQ5ZrXWFTWTXBBnY1retU
	 LXeGqGjUg5G0dXhBXoJkw4vJ6dFOCVLnw+JwiZIvEVwLFygfdZ/VbmGk5ERHqdLfqUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo7VrT2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337B0606A684;
	Fri, 11 Dec 2026 16:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo7VrT2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2504A1F01563;
	Fri, 11 Dec 2026 16:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006530;
	bh=W4yA3UFOf2ROIMbVRYFu4ZRsm9dboUXXViVuidm+1Ig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fo7VrT2JdpyssfDCkYu4SEnJZ3MZzH7XAJGklmwAFOYfhYVlRrJMrADsBE/KXafR+
	 pzbr8rCeZkDKMwlbfMeHXSyxxsXWe9fkXhnFN9eCn0WFWtooEf9na0PjH1NV6hg5cH
	 RfPGApm0hJGCp13g4/hmDUq/vb6wW3DBftCtKrK5bvA2hHlEuHmUYBgTSIgSg90mDL
	 lxgQfvUXj2p29M2Nf/Q7klBomgm+BipmYSQhEMVAHHEs6aUGZL58SRnm2hvA2gxOJM
	 mpOkfS7VTvOqv21GUeeuWLnHIkwhNYcY7DG7NijUtn5bFpB/O1/w4OBvRp7vHiF/S7
	 kMgkpj7UTCf6w==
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
	Sascha Hauer <s.hauer@pengutronix.de>,
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/12] PCI: layerscape: Read populated phandle argument instead of uninitialised stack slot
Date: Fri, 11 Dec 2026 16:26:16 +0000
Message-ID: <20261211162734.32596-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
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
 drivers/pci/controller/dwc/pci-layerscape.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
index b3ffd6a765d3..d1b905b10a00 100644
--- a/drivers/pci/controller/dwc/pci-layerscape.c
+++ b/drivers/pci/controller/dwc/pci-layerscape.c
@@ -317,7 +317,7 @@ static int ls_pcie_probe(struct platform_device *pdev)
 	struct dw_pcie *pci;
 	struct ls_pcie *pcie;
 	struct resource *dbi_base;
-	u32 index[2];
+	u32 index;
 
 	pcie = devm_kzalloc_obj(dev, *pcie);
 	if (!pcie)
@@ -346,13 +346,13 @@ static int ls_pcie_probe(struct platform_device *pdev)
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


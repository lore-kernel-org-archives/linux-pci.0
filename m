Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820158;
	b=q5pM+Ny8mNvR2Ckd8X0bAM4+pFdbYjMsUCmbcUbGc+iazpyyWsAbeKSBeMOhx0dxpPJE
	 nyJfz4k3m19CQs7eDmeDqo+/phlM94jGs0HwvPOArjPpw0JHxyAkP94SCM1F3FhQcB6uM
	 X8ZkrVS9AP7j3uSynvXeOwUgcVvwVOOylcMa37Fbg0Rpe1e8jfiBvDq9A9rvId3x0Aks9
	 zsFw4hk8BC+WsNEHTwZAEGIuTrsg3B0gnRjFG14iCfY5U4YFOOnd1v5O6+N+w+AV/moJa
	 lZeXrl62hwmVNF4f1ZL9alFbefFpPY2j01sbv26q6L7haInURK/4PboYrJD2+VjegSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820158;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=SudM1BIss8maAP8gmWJmbJAk/tGcHtpmA/8Mz9IOVtc=;
	b=QjjLuyTOYtqEnH7zuLl/zDEk3dQcZNDZgkGhekCwvj2+/XpAp68ufHV3t9lwWPcwFWvM
	 dZF0va13tTDwYIwKOBxUVnUAoD+3YNZ2rb0U7iYaQVr5oxvS1zDDvwEoMmks/uPmTf8cR
	 wv3hscQEpLHpbjOyt0li708xfvndDOAMyzQNoPAvPv4hx2l1oYxiDxPsMGLieoDbL052m
	 NmAr2wdn5L4R1o59OOMNDJkWd1OEvmiwAAsjaQWtxMEPLk0CFkKLCR8S0lYwUNB11mNhn
	 vYaogtG+fVeNrxgUkXt0785xRRcXi+h5KB9FMPkHq7bucpGaDKyNmQo99oeKdwOaAtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dO5nsucM;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD37606A31D;
	Wed,  9 Dec 2026 12:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dO5nsucM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Su
	dM1BIss8maAP8gmWJmbJAk/tGcHtpmA/8Mz9IOVtc=; b=dO5nsucMC+Epii32rx
	cXTtjAwCq4+AhAqigcLSIcMGBc+Taz91r6/4cb6MZyOpCri82/2ZlM+lWyHg6SpS
	RxZgRn/tw/AYTVkg2jXnDkLasZzHUym9wfl0b0Lv6fqL4Zxi9p1U44Ly2+Xh3dHU
	01TiwZ4wG09KtZniiGGTKI504=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnD_WdTBlrrJ3_Ng--.5771S4;
	Wed, 09 Dec 2026 20:42:08 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: bhelgaas@google.com,
	mani@kernel.org,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org
Cc: a-garg7@ti.com,
	robh@kernel.org,
	mpillai@cadence.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hans Zhang <18255117159@163.com>
Subject: [PATCH 2/2] PCI: sky1: Split root port and downstream config access
Date: Wed,  9 Dec 2026 20:41:40 +0800
Message-ID: <20261209124140.1766075-3-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209124140.1766075-1-18255117159@163.com>
References: <20261209124140.1766075-1-18255117159@163.com>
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
X-CM-TRANSID:_____wDnD_WdTBlrrJ3_Ng--.5771S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrWkuFWUur43Gr1rAF18Krg_yoW8KF1kpa
	1qqryakF48XFW3uanay3W5GF1av3Z3A3yDA397Cw1qvFya9a4UtF9a9FyYyFn3GrWxXry3
	XF4DtFyxGrs5AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pN1v-UUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7ABcAGsZTKCx+wAA3k

The sky1 root port's Bridge Control and PCIe Link Control registers are
controller-internal and are not exposed through the ECAM window.  Use a
dedicated set of pci_ops for the root bus that redirects those registers
to the controller's register space, and keep the generic ECAM ops for
downstream buses via child_ops.

Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/pci/controller/cadence/pci-sky1.c | 33 ++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/cadence/pci-sky1.c b/drivers/pci/controller/cadence/pci-sky1.c
index 82f4ae5c04a8..42e545827699 100644
--- a/drivers/pci/controller/cadence/pci-sky1.c
+++ b/drivers/pci/controller/cadence/pci-sky1.c
@@ -130,6 +130,36 @@ static const struct cdns_pcie_ops sky1_pcie_ops = {
 	.link_up = sky1_pcie_link_up,
 };
 
+static void __iomem *sky1_pcie_own_conf_map_bus(struct pci_bus *bus,
+						unsigned int devfn, int where)
+{
+	struct pci_host_bridge *bridge = pci_find_host_bridge(bus);
+	struct cdns_pcie_rc *rc = pci_host_bridge_priv(bridge);
+	struct sky1_pcie *pcie = dev_get_drvdata(rc->pcie.dev);
+	void __iomem *addr;
+
+	if (PCI_SLOT(devfn) > 0)
+		return NULL;
+
+	/*
+	 * The root port's Bridge Control and PCIe Link Control registers are
+	 * controller-internal and are not exposed through the ECAM window.
+	 */
+	if (where == PCI_BRIDGE_CONTROL ||
+	    where == CDNS_PCIE_HPA_RP_CAP_OFFSET + PCI_EXP_LNKCTL)
+		addr = pcie->reg_base + where;
+	else
+		addr = pci_generic_ecam_ops.pci_ops.map_bus(bus, devfn, where);
+
+	return addr;
+}
+
+static struct pci_ops sky1_pcie_own_ops = {
+	.map_bus = sky1_pcie_own_conf_map_bus,
+	.read = pci_generic_config_read,
+	.write = pci_generic_config_write,
+};
+
 static int sky1_pcie_probe(struct platform_device *pdev)
 {
 	struct cdns_plat_pcie_of_data *reg_off;
@@ -162,7 +192,8 @@ static int sky1_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(pcie->cfg))
 		return PTR_ERR(pcie->cfg);
 
-	bridge->ops = (struct pci_ops *)&pci_generic_ecam_ops.pci_ops;
+	bridge->ops = &sky1_pcie_own_ops;
+	bridge->child_ops = (struct pci_ops *)&pci_generic_ecam_ops.pci_ops;
 	rc = pci_host_bridge_priv(bridge);
 	rc->ecam_supported = 1;
 	rc->cfg_base = pcie->cfg->win;
-- 
2.43.0


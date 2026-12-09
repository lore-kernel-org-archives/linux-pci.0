Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851534;
	b=TDCf5uXg4IzACMRCQevQeTdl1wQE7qCyAhhWIU9ale1g94wKIxiZloNtTEjNHTxMdSEj
	 jNhaMU90Vbo6BjaCVnFB/RykNyQWhJQ9q7yWa9Wu48BbtuauMUCQW7LRQxYaUKkF3DOY0
	 shw4nvfbV6Qo7a4TCCPs5AzvLT6Qhg86ErOUVW9u/8XFArxiLbH2+vcZz4h/6bN3qjT7I
	 43kbPvuAP9cEMmwSMsvbffmFKpMx0fKmPsx7DoEL6mbxMC9QwR0HlCtCg9BOOimp4XC82
	 PLc4u7qAFAfi6rxVEb05VVp3rHswmY88ybpWmCYg66mHVOo2F25we4OGQQvFl9JEYCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=uKwJ4GDGKfbW6+Bjp5NaHUspKLmy0xy68+/uVND8PBM=;
	b=2tBhgj8jEQHF+EsyCqql9SikuYNjYiKlmOJojFTHaU5e3hIFaei5q4DMCulTODb8o8uJ
	 CyQfmLP0SpH58aXa/W0fXYg5MElRocBidrAtSPSQFSWZDDMcu5B8avL3yFf2jIBi+U4ut
	 0CrvZaUxul8koR3nq1zqhA75dnPoApjKLzti68pDLA92OsqW91zt34wC/76iFxgaotfBc
	 59FunHAYp3CkTcLrBHKSF+U85YqaFwJi5F8piXmCO7+lem1n/vQsmi1JTx3q6c+ehboTf
	 QIdqXU0BueEYF4NUR6HEXCY1GnmwgBF4FpH0RzBRXFh07wfC/91MV9lEE9xWKxAGfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwG48k58;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA8B606A31A
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 21:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwG48k58
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10EB61F00A06;
	Wed,  9 Dec 2026 21:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851533;
	bh=uKwJ4GDGKfbW6+Bjp5NaHUspKLmy0xy68+/uVND8PBM=;
	h=From:To:Cc:Subject:Date;
	b=JwG48k58CRnEaFIgX8Ijnmv1/GKWSJa/oI2u/Qlwe/ySitlT22etMzyI6u66SWaha
	 ZAmLAZNO9AkgTJX+Kmm139cqdCHWt+wWtjE/2UMGriSRy4HubVp3hrSAFI6NQtFiXH
	 RcylpjLzjDnnzzIcj+rhfm8//Q9UFy1sf7y8aPazqTecYPvFmZcW+b40Wxs/u878i2
	 xFF24Shs+dPhrr2zRN03cpZErWSN2G7ShomgAxjTuPLOCnCVwSi8zagyLaXFjRYDgy
	 nSJClDRXiRiqRSqItSuLEMIkmiKxi6cj6DjYPsfYhmJ7fIVeobNRCtJd1VM/Zn/gQa
	 pRAf5qhB+rXwA==
From: Niklas Cassel <cassel@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Bjorn Helgaas <helgaas@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Hans Zhang <18255117159@163.com>,
	Lukas Wunner <lukas@wunner.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-pci@vger.kernel.org
Subject: [PATCH] PCI: Limit MRRS of devices that can't match their upstream MPS
Date: Wed,  9 Dec 2026 22:25:28 +0100
Message-ID: <20261209212528.3968087-2-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5129; i=cassel@kernel.org; h=from:subject; bh=/+IYiCjFViQJntvpo35wJIZlimyVNC6gB9NO1X5j29U=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLIlj3s45yyJvyLn6nrgpcdqrzJv/8TUyRE6zIppuytXa P5parfrKGVhEONikBVTZPH94bK/uNt9ynHFOzYwc1iZQIYwcHEKwESO/mdkuK2r8bHpnfT8TAZb np2Z4o+cuC66PdIQs+9nk81bcCT6ISPD59dOpQEy88+EmAT827Ev7R5rawBfmhE31/xlfFKHD8R zAgA=
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
Content-Transfer-Encoding: 8bit

When pci_configure_mps() can't program a device to the Max_Payload_Size
(MPS) of its upstream bridge, the device is left with a smaller MPS than
the ports above it, and pci_configure_mps() only warns. This happens
when the Max_Payload_Size Supported (MPSS) of the device is smaller than
the MPS of the bridge, and the hierarchy can't be lowered because
endpoints below the same Root Port are already in use.

Such a device never sends a TLP larger than the ports above it accept,
but it may receive one: the Completer of a Memory Read it issues may
return Completions up to the Completer's own MPS, which the device
treats as Malformed. CPU writes to the device are typically no larger
than a cache line, so read Completions are the main source of such TLPs.

Limit the Max_Read_Request_Size (MRRS) of such a device to its MPS, so
no Completion for its reads can exceed its MPS, as PCIE_BUS_PERFORMANCE
already does for all devices. Make pcie_set_readrq() keep the limit with
the default strategy, so that a driver can't raise MRRS above the MPS
again.

MRRS only limits the device's own reads. Memory Writes that another
device sends to it directly (peer-to-peer DMA) can still be larger than
its MPS; only pci=pcie_bus_peer2peer, which sets every device to 128
bytes, avoids those.

Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
This applies on top of pci/mps, which has the series "PCI: Fix and
improve default MPS configuration" [1]. It mitigates the case that the
series still leaves mismatched (problem 7 in its cover letter): a device
that supports less than the MPS of its hierarchy and shows up next to
endpoints that are already in use.

[1] https://lore.kernel.org/linux-pci/20261020122854.1500883-5-cassel@kernel.org/

 drivers/pci/pci.c   | 25 +++++++++++++++++++++++--
 drivers/pci/pci.h   |  1 +
 drivers/pci/probe.c | 12 ++++++++++++
 3 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..a0c43e199647 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5926,6 +5926,22 @@ int pcie_get_readrq(struct pci_dev *dev)
 }
 EXPORT_SYMBOL(pcie_get_readrq);
 
+/*
+ * Return true if the MPS of @dev is smaller than that of its upstream bridge,
+ * which may then forward TLPs larger than @dev accepts. pci_configure_mps()
+ * leaves a device like this when it can't lower a hierarchy that is in use.
+ */
+bool pcie_mps_smaller_than_upstream(struct pci_dev *dev)
+{
+	struct pci_dev *bridge = pci_upstream_bridge(dev);
+
+	/* MPS and MRRS are of type 'RsvdP' for VFs */
+	if (!pci_is_pcie(dev) || dev->is_virtfn || !bridge || !pci_is_pcie(bridge))
+		return false;
+
+	return pcie_get_mps(dev) < pcie_get_mps(bridge);
+}
+
 /**
  * pcie_set_readrq - set PCI Express maximum memory read request
  * @dev: PCI device to query
@@ -5947,9 +5963,14 @@ int pcie_set_readrq(struct pci_dev *dev, int rq)
 	/*
 	 * If using the "performance" PCIe config, we clamp the read rq
 	 * size to the max packet size to keep the host bridge from
-	 * generating requests larger than we can cope with.
+	 * generating requests larger than we can cope with. Do the same
+	 * with the default config for a device whose MPS is smaller than
+	 * its upstream bridge's, so it never receives a Completion larger
+	 * than its MPS.
 	 */
-	if (pcie_bus_config == PCIE_BUS_PERFORMANCE) {
+	if (pcie_bus_config == PCIE_BUS_PERFORMANCE ||
+	    (pcie_bus_config == PCIE_BUS_DEFAULT &&
+	     pcie_mps_smaller_than_upstream(dev))) {
 		int mps = pcie_get_mps(dev);
 
 		if (mps < rq)
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c960..11f87f001788 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -128,6 +128,7 @@ extern struct mutex pci_rescan_remove_lock;
 bool pcie_cap_has_lnkctl(const struct pci_dev *dev);
 bool pcie_cap_has_lnkctl2(const struct pci_dev *dev);
 bool pcie_cap_has_rtctl(const struct pci_dev *dev);
+bool pcie_mps_smaller_than_upstream(struct pci_dev *dev);
 
 /* Standard Capability finder */
 /**
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index ce3cd235a6a6..79bfb61d1b51 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2340,6 +2340,18 @@ static void pci_configure_mps(struct pci_dev *dev)
 	if (rc) {
 		pci_warn(dev, "can't set Max Payload Size to %d; if necessary, use \"pci=pcie_bus_safe\" and report a bug\n",
 			 p_mps);
+
+		/*
+		 * Setting the MPS failed, so dev may be left with a smaller MPS
+		 * than its upstream bridge and receive Completions for its own
+		 * reads that are larger than its MPS. If so, limit its MRRS to
+		 * its MPS to prevent that. pcie_set_readrq() applies the same
+		 * limit to later calls, so a driver can't raise the MRRS again.
+		 */
+		mps = pcie_get_mps(dev);
+		if (pcie_mps_smaller_than_upstream(dev) &&
+		    pcie_get_readrq(dev) > mps && !pcie_set_readrq(dev, mps))
+			pci_info(dev, "Max Read Request Size limited to %d\n", mps);
 		return;
 	}
 

base-commit: 0037803ed5889eb5c99ae85f9fb466a8e3044434
-- 
2.56.1


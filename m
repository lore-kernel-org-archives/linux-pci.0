Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854473;
	b=iN8DOk/0tqBqGCuUS2NLz/t88nHrbf+/v+PKhUCVtMFbvT+ztsPUSzwsHd5ltgZOkheR
	 dFBQqHmrhe56Q6yGfgQ0W6aPEbfittcb1znabAOxiRwNZSbkIZZh4/tWyY5GD/d7iNQQ4
	 V5NIzsZHOWcG5IFYygujWs8p5jrldcrYxVOhpPLIN4gDJyYvKl1/1wTYmG8zMYcRkvQJw
	 K3qodt6So1J0jvYhRhAKb+ucsk92G/YGHhvPn5ofh8V1JHfRm0nqHUyd1g8ShpKqpMdxa
	 RMhPLfaSUFrB0gV5scziEAXOoXgwxQeFpxAD0tACWV4Cko5ARCZ5tqNTuEOgs5v+Xfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=egi/FYg4UQbnNVCPDo8s7z1XuSRQRMkbGsxoy9MJ/Nw=;
	b=yhFvdWx4V7sCLO+9zKSh/UH8mQDO1V+aT1NaaATg4/kp18fTyCGQG8Ff9tFhE+/VhcLi
	 UYXOQEp26fIkhkJDQGlyFIcdsOu2DYT7uSAnvLLsePszh58M7Q1+W/PgYDB14dtOVK5iv
	 6BxxivIM6wCmumo1jhrIZho/ZW46ZeKOi0ISvNTCbtTQrOfQM4qLi04iKn1rHFuHvL8vB
	 YiMxktUHf782u90IsXMDdc83oquZNCMK11wZwzeV6uOSzzyHKU5fIC6RcPqvc4jjNhtrE
	 FaQ5wkEdTGEhGkuMZ+mcnK1uKJFLadjQbzFm0Jccs8v/zOb9KJ1s0CM3MNdkNFqJOkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6tharYI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474E0606A31A
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 22:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6tharYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7DB1F00A12;
	Wed,  9 Dec 2026 22:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854472;
	bh=egi/FYg4UQbnNVCPDo8s7z1XuSRQRMkbGsxoy9MJ/Nw=;
	h=From:To:Cc:Subject:Date;
	b=W6tharYI39pgD/phvgvSSODvYJObkaQKAlM9T+3x1EK1yPU7V5ZpYbzVXL4xSMSI3
	 1XVr5s8xs6DM6VnjE2FcuBEqLpyc/iykciPf83GHo83U2OSV3wWth66WB/sZUrWj/5
	 Sn7wPNz75ad8JIflXwjnuY6aRt7rMmFyeXaoXQwFahHJ7sH5fDJk03MhtyErm7ulZL
	 m3c2B8tKboZ/VXGYWcR1dqh+KEimZ2bVOaG/H/7bGmTzKfXNYT4N2/MYw3GKrge9J/
	 plMF6CSV/zH+qW9O1bF+yx8+SxQAbxxxU5/XHce+ezxXspMYApJQe/Q3REpqVHpQ45
	 4JcPCEZ75pNSQ==
From: Niklas Cassel <cassel@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Bjorn Helgaas <helgaas@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Hans Zhang <18255117159@163.com>,
	Lukas Wunner <lukas@wunner.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-pci@vger.kernel.org
Subject: [PATCH v2] PCI: Limit MRRS of devices that can't match their upstream MPS
Date: Wed,  9 Dec 2026 23:14:00 +0100
Message-ID: <20261209221400.3997277-2-cassel@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6876; i=cassel@kernel.org; h=from:subject; bh=GDH4QbftzO4pxdBV7qxfT8uXImry4euT0WoPRM8AsJQ=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLIlL634m8wXeb7M8JHmmmhO187PNsYNCZwX1B8EXww56 tq61S29o5SFQYyLQVZMkcX3h8v+4m73KccV79jAzGFlAhnCwMUpABPR72L4p3OvR37PpuI0qW/T j7camBoqymRpfJs8IXCF0aYpNc3vsxn+aQfIaouqhdz7wNcZZOrgP9c7gHeXs91/tqiae1ejllh zAwA=
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
Content-Transfer-Encoding: 8bit

When pci_configure_mps() can't program a device to the Max_Payload_Size
(MPS) of its upstream bridge, the device is left with a smaller MPS than
the ports above it, and pci_configure_mps() only warns. This happens
when the Max_Payload_Size Supported (MPSS) of the device is smaller than
the MPS of the bridge, and the hierarchy can't be lowered because
endpoints below the same Root Port are already in use. If the device is
a Switch Upstream Port, the ports and devices below it are then set to
its smaller MPS as well.

Such a device never sends a TLP larger than the ports above it accept,
but it may receive one: the Completer of a Memory Read it issues may
return Completions up to the Completer's own MPS, which the device
treats as Malformed. If the device is a Switch Upstream Port, it
receives such Completions for the Memory Reads of every device below
it, since Switches don't split TLPs. CPU writes to a device are
typically no larger than a cache line, so read Completions are the main
source of such TLPs.

For every device whose MPS is smaller than that of a bridge above it,
limit its Max_Read_Request_Size (MRRS) to its MPS, as
PCIE_BUS_PERFORMANCE already does for all devices, so no Completion for
its reads can exceed its MPS. Do this in pci_configure_mrrs(), after
pci_configure_mps() and not only when setting the MPS fails, since the
devices below such a Switch match their upstream bridge. Make
pcie_set_readrq() keep the limit with the default strategy, so that a
driver can't raise MRRS above the MPS again.

MRRS only limits a device's own reads. Memory Writes that another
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

Tested in QEMU, with a test-only QEMU change that makes the MPSS of each
device configurable, and the MPS and MRRS writable with the 512-byte
default MRRS from the spec.

Changes in v2:
- Compare the MPS of a device with that of every bridge above it, not
  just its upstream bridge, and limit the MRRS in a new
  pci_configure_mrrs() rather than only when pcie_set_mps() fails, so
  that the devices below a Switch that can't match the MPS above it are
  limited as well (reported by sashiko-bot:
  https://lore.kernel.org/r/sashiko-outbox-259760@kernel.org/).

[1] https://lore.kernel.org/linux-pci/20261020122854.1500883-5-cassel@kernel.org/

 drivers/pci/pci.c   | 33 +++++++++++++++++++++++++++++++--
 drivers/pci/pci.h   |  1 +
 drivers/pci/probe.c | 22 ++++++++++++++++++++++
 3 files changed, 54 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..6fbc43fd3bec 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5926,6 +5926,30 @@ int pcie_get_readrq(struct pci_dev *dev)
 }
 EXPORT_SYMBOL(pcie_get_readrq);
 
+/*
+ * Return true if the MPS of @dev is smaller than that of any bridge above it.
+ * That bridge may then forward TLPs that are too large for @dev, or for a
+ * Switch between them. This happens when pci_configure_mps() can't lower a
+ * hierarchy that is in use.
+ */
+bool pcie_mps_smaller_than_upstream(struct pci_dev *dev)
+{
+	struct pci_dev *bridge;
+	int mps;
+
+	/* MPS and MRRS are of type 'RsvdP' for VFs */
+	if (!pci_is_pcie(dev) || dev->is_virtfn)
+		return false;
+
+	mps = pcie_get_mps(dev);
+	for (bridge = pci_upstream_bridge(dev); bridge && pci_is_pcie(bridge);
+	     bridge = pci_upstream_bridge(bridge))
+		if (pcie_get_mps(bridge) > mps)
+			return true;
+
+	return false;
+}
+
 /**
  * pcie_set_readrq - set PCI Express maximum memory read request
  * @dev: PCI device to query
@@ -5947,9 +5971,14 @@ int pcie_set_readrq(struct pci_dev *dev, int rq)
 	/*
 	 * If using the "performance" PCIe config, we clamp the read rq
 	 * size to the max packet size to keep the host bridge from
-	 * generating requests larger than we can cope with.
+	 * generating requests larger than we can cope with. Do the same
+	 * with the default config for a device whose MPS is smaller than
+	 * that of a bridge above it, so it never receives a Completion
+	 * larger than its MPS.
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
index ce3cd235a6a6..757dc4c11221 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2347,6 +2347,27 @@ static void pci_configure_mps(struct pci_dev *dev)
 		 p_mps, mps, mpss);
 }
 
+/*
+ * A device whose MPS is smaller than that of a bridge above it may receive
+ * Completions for its own reads that are larger than its MPS, or than the
+ * MPS of a Switch between them. pci_configure_mps() leaves devices like this
+ * when it can't lower a hierarchy that is in use. Limit the MRRS of such a
+ * device to its MPS to prevent that. pcie_set_readrq() applies the same
+ * limit to later calls, so a driver can't raise the MRRS again.
+ */
+static void pci_configure_mrrs(struct pci_dev *dev)
+{
+	int mps;
+
+	if (pcie_bus_config != PCIE_BUS_DEFAULT ||
+	    !pcie_mps_smaller_than_upstream(dev))
+		return;
+
+	mps = pcie_get_mps(dev);
+	if (pcie_get_readrq(dev) > mps && !pcie_set_readrq(dev, mps))
+		pci_info(dev, "Max Read Request Size limited to %d\n", mps);
+}
+
 int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
 {
 	struct pci_host_bridge *host;
@@ -2529,6 +2550,7 @@ static void pci_configure_rcb(struct pci_dev *dev)
 static void pci_configure_device(struct pci_dev *dev)
 {
 	pci_configure_mps(dev);
+	pci_configure_mrrs(dev);
 	pci_configure_extended_tags(dev, NULL);
 	pci_configure_relaxed_ordering(dev);
 	pci_configure_ltr(dev);

base-commit: 0037803ed5889eb5c99ae85f9fb466a8e3044434
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944993;
	b=Llob2bezWB0cgcpJ9kJr7OqTfB6+LAQwD70z96+CWYyxG9tV0AdFX1TP78SsL267kZNS
	 3y+b+L6mgSIErFVAg6NCl6WMS4GCsVi0iz5kDBvMwq9LTwWXYGDuR2kdaJMgbveiPhhFD
	 JoPFiPiKpopvKsA15tYwEzBGGyjR9s20tqAy7ptTN0ahtKZNgi76nLv6YeYmcJyRHlBPX
	 P3UO/gKmk3LI+Jao1ZtEHfqETR2ZLUhvn6vrmlKlNYMpBXahDfUnY8OkRDrB8ev/+bQ4G
	 K7o6uQFNHuwzyWscKhQxDf/89Dyv1/TxxeEKSHMrwVJFMUGRhU+AyUQevXbVUBvnKIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=poiqDWt0T0x6r287N0PcUMx7vh/JCC/sldL81V/s8FI=;
	b=j4P9NNAHQoNj7eC+xUrKvjdVofUSFOQE0BgBxvX5LbNAvG2c7w7YZadlEKtYQgOWYgzF
	 79tR8iUR2wDSCsS0WuiOl0EiAv1r6+3F4lG0jgbbXAPtv4lcMdFclenmSMvVg370QVOmu
	 zel3RJEJuLaphsdf/nzY3GFNybNnl0qdepkWxSXyctjT68Xgon+uODKSjJELll0V2Ohkz
	 Jc96FCr6SzMcCw/BT4ClhB5qQqXCndwmxabH7O2GMldvA2LFZF1SOczrt/vcc1MooGdSI
	 Akib8xMblJgzP4s2OMdTjgYq/ya/4BT4+iX9JjPQReIiijk3oBWhDATgds0Cz/xyuGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwUHNBgV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33033606A338;
	Thu, 10 Dec 2026 23:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwUHNBgV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BED81F00A14;
	Thu, 10 Dec 2026 23:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944992;
	bh=poiqDWt0T0x6r287N0PcUMx7vh/JCC/sldL81V/s8FI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZwUHNBgVF8f0LTZVli4/ugcgCdyuiUk3vtppd/x+g8plH0kVQ8ELbX75jT7fgwg1P
	 vHUtbPqSwKHwuOo48hfTzQSxpcsp9+xpB2foVDrQBzkxWLWfYRY4pJUdHjzaZMN5e/
	 6+/GaovBMlMhpwQHJyDIiKPv9NaqVIAJP0s9Ktn/jhPpawY/knBuzqCQL19kqikkCf
	 UxxXrchzMzYDZd+Ebz83zOMkPc3aR+N9Hg4EO0Vd+RYyF/ZGoFfH5JSQlglavvOl2D
	 vx5z8zDL1st3X4W9CRaVUWziz2tbBKggeDGG4tg5mYx6wAGPa1w9RocYA1A6h9O7nr
	 5Jv/0p3ji5U+A==
From: Bjorn Helgaas <helgaas@kernel.org>
To: linux-pci@vger.kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Leon Romanovsky <leonro@nvidia.com>,
	Hans Zhang <18255117159@163.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH v1 2/3] PCI: Rename whitelist -> allowlist, blacklist -> denylist
Date: Thu, 10 Dec 2026 17:22:55 -0600
Message-ID: <20261210232256.2020426-3-bhelgaas@google.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210232256.2020426-1-bhelgaas@google.com>
References: <20261210232256.2020426-1-bhelgaas@google.com>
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

Rename "whitelist" to "allowlist" and "blacklist" to "denylist".
No functional changes intended.

Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/controller/vmd.c |  2 +-
 drivers/pci/pci-pf-stub.c    | 10 +++++-----
 drivers/pci/pci.c            |  4 ++--
 drivers/pci/vpd.c            | 30 +++++++++++++++---------------
 4 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/drivers/pci/controller/vmd.c b/drivers/pci/controller/vmd.c
index 9d97a832785e..06fd592e5c31 100644
--- a/drivers/pci/controller/vmd.c
+++ b/drivers/pci/controller/vmd.c
@@ -283,7 +283,7 @@ static struct vmd_irq_list *vmd_next_irq(struct vmd_dev *vmd, struct msi_desc *d
 		return &vmd->irqs[vmd->first_vec];
 
 	/*
-	 * White list for fast-interrupt handlers. All others will share the
+	 * Allowlist for fast-interrupt handlers. All others will share the
 	 * "slow" interrupt vector.
 	 */
 	switch (msi_desc_to_pci_dev(desc)->class) {
diff --git a/drivers/pci/pci-pf-stub.c b/drivers/pci/pci-pf-stub.c
index da4db4928907..f95ca0a61ea0 100644
--- a/drivers/pci/pci-pf-stub.c
+++ b/drivers/pci/pci-pf-stub.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 /* pci-pf-stub - simple stub driver for PCI SR-IOV PF device
  *
- * This driver is meant to act as a "whitelist" for devices that provide
+ * This driver is meant to act as an "allowlist" for devices that provide
  * SR-IOV functionality while at the same time not actually needing a
  * driver of their own.
  */
@@ -10,19 +10,19 @@
 #include <linux/pci.h>
 
 /*
- * pci_pf_stub_whitelist - White list of devices to bind pci-pf-stub onto
+ * pci_pf_stub_allowlist - Allowlist of devices to bind pci-pf-stub onto
  *
  * This table provides the list of IDs this driver is supposed to bind
  * onto.  You could think of this as a list of "quirked" devices where we
  * are adding support for SR-IOV here since there are no other drivers
  * that they would be running under.
  */
-static const struct pci_device_id pci_pf_stub_whitelist[] = {
+static const struct pci_device_id pci_pf_stub_allowlist[] = {
 	{ PCI_VDEVICE(AMAZON, 0x0053) },
 	/* required last entry */
 	{ 0 }
 };
-MODULE_DEVICE_TABLE(pci, pci_pf_stub_whitelist);
+MODULE_DEVICE_TABLE(pci, pci_pf_stub_allowlist);
 
 static int pci_pf_stub_probe(struct pci_dev *dev,
 			     const struct pci_device_id *id)
@@ -33,7 +33,7 @@ static int pci_pf_stub_probe(struct pci_dev *dev,
 
 static struct pci_driver pf_stub_driver = {
 	.name			= "pci-pf-stub",
-	.id_table		= pci_pf_stub_whitelist,
+	.id_table		= pci_pf_stub_allowlist,
 	.probe			= pci_pf_stub_probe,
 	.sriov_configure	= pci_sriov_configure_simple,
 };
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 930c35fcca69..711b7a25d073 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2989,7 +2989,7 @@ bool pci_suspend_retains_context(struct pci_dev *pdev)
 }
 EXPORT_SYMBOL_GPL(pci_suspend_retains_context);
 
-static const struct dmi_system_id bridge_d3_blacklist[] = {
+static const struct dmi_system_id bridge_d3_denylist[] = {
 #ifdef CONFIG_X86
 	{
 		/*
@@ -3085,7 +3085,7 @@ bool pci_bridge_d3_possible(struct pci_dev *bridge)
 		if (IS_ENABLED(CONFIG_X86) && bridge->is_pciehp)
 			return false;
 
-		if (dmi_check_system(bridge_d3_blacklist))
+		if (dmi_check_system(bridge_d3_denylist))
 			return false;
 
 		/*
diff --git a/drivers/pci/vpd.c b/drivers/pci/vpd.c
index 153394a652d3..5bc0c23b0dec 100644
--- a/drivers/pci/vpd.c
+++ b/drivers/pci/vpd.c
@@ -570,32 +570,32 @@ DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_INTEL, PCI_ANY_ID,
  * If a device follows the VPD format spec, the PCI core will not read or
  * write past the VPD End Tag.  But some vendors do not follow the VPD
  * format spec, so we can't tell how much data is safe to access.  Devices
- * may behave unpredictably if we access too much.  Blacklist these devices
+ * may behave unpredictably if we access too much.  Denylist these devices
  * so we don't touch VPD at all.
  */
-static void quirk_blacklist_vpd(struct pci_dev *dev)
+static void quirk_denylist_vpd(struct pci_dev *dev)
 {
 	dev->vpd.len = PCI_VPD_SZ_INVALID;
 	pci_warn(dev, FW_BUG "disabling VPD access (can't determine size of non-standard VPD format)\n");
 }
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0060, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x007c, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0413, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0078, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0079, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0073, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0071, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x005b, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x002f, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x005d, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x005f, quirk_blacklist_vpd);
-DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATTANSIC, PCI_ANY_ID, quirk_blacklist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0060, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x007c, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0413, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0078, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0079, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0073, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x0071, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x005b, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x002f, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x005d, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_LSI_LOGIC, 0x005f, quirk_denylist_vpd);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATTANSIC, PCI_ANY_ID, quirk_denylist_vpd);
 /*
  * The Amazon Annapurna Labs 0x0031 device id is reused for other non Root Port
  * device types, so the quirk is registered for the PCI_CLASS_BRIDGE_PCI class.
  */
 DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_AMAZON_ANNAPURNA_LABS, 0x0031,
-			       PCI_CLASS_BRIDGE_PCI, 8, quirk_blacklist_vpd);
+			       PCI_CLASS_BRIDGE_PCI, 8, quirk_denylist_vpd);
 
 static void quirk_chelsio_extend_vpd(struct pci_dev *dev)
 {
-- 
2.53.0


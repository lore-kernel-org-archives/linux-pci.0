Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578941;
	b=qkjXBNY41vw8NtJW0jBPF/cil4cx2QRMIIFeVt+hoeVMT0uKfOOBKIGBy0cmmRme/fGP
	 eQ2qvlTq0QPXGtKnSw1b4TDZhklmdnQaEuSsiBR8SIrpJw6uDNrdAlgtU6X6MNnuv3tyY
	 WmwjdWl8icr1s1GlihdM7GATW0pjdZKPKonw+A5t80vCxmepcYekoofF/bXBb+FDxNMVR
	 EFWlJb/IAHtUCmoHyAjqMu1l3IP0sTwUDdKsVE3qxPRcMmNencDBM1R+NL9RJfk1/Hqvp
	 ITqHHOmdzIbDVA1BgGEhIJfGTG+7VqVoDvRQEqfx2hegEF3dgtK2Rh7QBRJ9AFh+ORw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wrUKegn5Lflz7kJpdiQBqehEoekGwmWi2+YRGGT3Dcw=;
	b=1jBPKJy5LdwL59LUl1LkzLk/L4Hr9WaAMdZhjCsvF+L9BioMbbNzcgW68xQQXISNcUdG
	 xSsYI9Zk66Sj61dR6/dYz6FF4GNR6qx6FqpjoRHGIkWaK+o403xPhDot9UJk4OVOXfQeQ
	 JgG2l8OBYsWphlocvppxg3UgMZge9uosddaHJpzlBCIkXxpNKuLoGDp5xV8AWgQk+wlKb
	 6Uw++XJO/21T+OOklL+PLhgNISKeihw9ynVoeiHmGjeBAcW3gIcm5W/rzt9dEILyZkV6o
	 8BveHy4tZ18bvmtNLQ8qwip5Iv1oL0v+XhF1QNjW3ZOmp22Uze4Cbb4+TyEZjOd+Pog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ccInbPSe;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8789F606A687
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8789F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ccInbPSe
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f074b87307so15196015ad.2
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 23:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578941; x=1798183741; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wrUKegn5Lflz7kJpdiQBqehEoekGwmWi2+YRGGT3Dcw=;
        b=ccInbPSeyTgKgjKhEw4c+Y+S7+KvES8FwgxEFbaWzXUMevYIu7zXxOGpWGn1ayqXhA
         YZUJs79p8qD09/3FThOkVGT2bQ/nf0HaFOYmF+rne3dV/O7Llcyu/kg5o05h2Sp3rHdC
         MBiuQVrz+OMGgbFLvHzFWw55w0tIBGjQqV7ry8pDemeV7dTk5r72QAgWiVxMmVy/M4Cy
         iGRlpBGR0waIKXd/VWWeXcrFYFKIPcNqANBBHHTQvw36F+zxk/V4hb56GfyWJ9sFVQk1
         pqQ42OPKs8+2dhWNZjVzNsBI0sm2+6QwNMAYk8ryjJpMJ5qiHlOZEXHPR42uSFZhKJeM
         Q1aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578941; x=1798183741;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wrUKegn5Lflz7kJpdiQBqehEoekGwmWi2+YRGGT3Dcw=;
        b=gY3OJYi8dpUaxgfdGNNe4XcKTH5N4KWsyG12rp3kxansfdPR2osV/iGzr2cwSKlrKB
         iGj51idOV6jaUqxJPQasVkiVXIyBT7abEAJ/2WxvyWXx6soeHWvNn9wl2hr8bwOWs9ca
         qrbC5pudqIojp8bvlyyHVfdnUIM1F421L5oFRKwaTWSZMN5hgwWXx/HNeSTtAGBn5aQp
         gx/3HL4UYssDGOWy6UV6uNvWiUZt7nnw7xlV4M/oULbhtMrjnwyqLcUe14MS/HoZofVT
         0LSacYYu4s/RiFa7lctIF5ZwM36YpIq5vJv0ZEn7V4Rp95Kusn47L9zz5np2oh6aZXr9
         cfAg==
X-Forwarded-Encrypted: i=1; AL+hErGz/q4fOe5zVohopUyxlSII3JgeX9tf+GCv5ndOC1HfjHGAtOZQzJhboNuZD0Xcz3LYgG6Zo20RkGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKwj0WY6b8FY9Fk/kTBor51UjZ+zR4PRPFEkOPrAk4z8VVxDdD
	Slf8FifUxiB3d0md50JZpLEz+ThanxSD/JTSALMR3SxKWV4CHplkI4teOzU1RTJLj2NSBQOvjlq
	5ic7xrXMBQGn7bSlgkBNFtA==
X-Received: from plgd5.prod.google.com ([2002:a17:902:cec5:b0:2e9:84f0:65ba])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:41c5:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f548feb48fmr40738175ad.25.1797578940662;
 Thu, 17 Dec 2026 23:29:00 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:31 +0000
In-Reply-To: <20261218072840.122022-1-cchihchien@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072840.122022-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218072840.122022-5-cchihchien@google.com>
Subject: [PATCH 4/9] PCI: Add helpers for PCIe Tag capabilities and enabled width
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>
Content-Type: text/plain; charset="UTF-8"

Capture each device's supported Completer Tag width (cmpl_tag_bits) and
enabled Requester Tag width (req_tag_bits) into struct pci_dev at
enumeration time while the device (and its PF for VFs) is accessible in
D0, and expose width-based PCIe Tag helpers for P2PDMA compatibility
checks, Endpoint Tag configuration, and SR-IOV VF Tag enablement:

- pcie_cmpl_tag_cap(): returns the cached maximum Tag width a device
  supports as a Completer (10 if PCI_EXP_DEVCAP2_10BIT_TAG_COMP is set on
  the device/PF, otherwise 8 per PCIe r7.0, sec 2.2.6.2).
- pcie_req_tag_enabled(): returns the cached Tag width a device uses as a
  Requester (10, 8, or 5, or -EIO if Tag configuration could not be read
  at enumeration time).  Handles VFs transparently by reading the PF's
  Extended Tag Field Enable (PCIe r7.0, sec 7.5.3.4) and live SR-IOV
  Control register at enumeration time, without performing config reads
  later when the device may be in D3hot/D3cold.

Returning integer bit widths avoids negative-logic booleans and keeps the
helpers extensible for 14-bit Tags (PCIe 6.0 Flit Mode).

Based-on-patch-by: Dongdong Liu <liudongdong3@huawei.com>
Based-on: https://lore.kernel.org/linux-pci/20211030135348.61364-1-liudongdong3@huawei.com/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 drivers/pci/pci.h   |   2 +
 drivers/pci/probe.c | 102 ++++++++++++++++++++++++++++++++++++++++++++
 include/linux/pci.h |   2 +
 3 files changed, 106 insertions(+)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 07725a127603..5e31549577bf 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -538,6 +538,8 @@ unsigned int pci_rescan_bus_bridge_resize(struct pci_dev *bridge);
 int __must_check pci_reassign_resource(struct pci_dev *dev, int i, resource_size_t add_size, resource_size_t align);
 
 int pci_configure_extended_tags(struct pci_dev *dev, void *ign);
+int pcie_cmpl_tag_cap(struct pci_dev *dev);
+int pcie_req_tag_enabled(struct pci_dev *dev);
 bool pci_bus_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *pl,
 				int rrs_timeout);
 bool pci_bus_generic_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *pl,
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 42d6a2bc7009..4b09de442289 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2381,6 +2381,106 @@ static void pci_configure_mrrs(struct pci_dev *dev)
 		pci_info(dev, "Max Read Request Size limited to %d\n", mps);
 }
 
+/**
+ * pcie_cmpl_tag_cap - Largest Tag size a device supports as Completer
+ * @dev: PCI device
+ *
+ * All Completers handle 8-bit Tags (PCIe r7.0, sec 2.2.6.2).  For VFs,
+ * 10-Bit Tag Completer Supported is inherited from the PF.  The width is
+ * captured at enumeration time so callers do not access config space or
+ * dereference the PF later.
+ */
+int pcie_cmpl_tag_cap(struct pci_dev *dev)
+{
+	return READ_ONCE(dev->cmpl_tag_bits) ? : 8;
+}
+
+/*
+ * Read the Tag width currently enabled for @dev as a Requester directly
+ * from hardware.  Must only be called while @dev (and its PF for a VF) is
+ * accessible in D0, e.g. during enumeration or Tag reconfiguration.
+ *
+ * Return: 10, 8, 5, or a negative errno on config read error.
+ */
+static int pcie_read_req_tag_bits(struct pci_dev *dev)
+{
+	struct pci_dev *pf = pci_physfn(dev);
+	u16 ctl, ctl2;
+	int ret;
+
+	if (!pci_is_pcie(pf))
+		return 5;
+
+	/* PF Extended Tag Field Enable applies to VFs (PCIe r7.0, sec 7.5.3.4) */
+	ret = pcie_capability_read_word(pf, PCI_EXP_DEVCTL, &ctl);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+	if (PCI_POSSIBLE_ERROR(ctl))
+		return -EIO;
+	if (!(ctl & PCI_EXP_DEVCTL_EXT_TAG))
+		return 5;
+
+	if (dev->is_virtfn) {
+#ifdef CONFIG_PCI_IOV
+		if (pf->is_physfn && pf->sriov) {
+			u16 sriov_ctrl;
+
+			ret = pci_read_config_word(pf,
+						   pf->sriov->pos + PCI_SRIOV_CTRL,
+						   &sriov_ctrl);
+			if (ret)
+				return pcibios_err_to_errno(ret);
+			if (PCI_POSSIBLE_ERROR(sriov_ctrl))
+				return -EIO;
+			if (sriov_ctrl & PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN)
+				return 10;
+		}
+#endif
+	} else if (dev->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ) {
+		ret = pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &ctl2);
+		if (ret)
+			return pcibios_err_to_errno(ret);
+		if (PCI_POSSIBLE_ERROR(ctl2))
+			return -EIO;
+		if (ctl2 & PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN)
+			return 10;
+	}
+
+	return 8;
+}
+
+/**
+ * pcie_req_tag_enabled - Cached Tag size a device uses as Requester
+ * @dev: PCI device
+ *
+ * Return: 10, 8, or 5 captured at enumeration/configuration time, or -EIO
+ * if Tag configuration could not be read.  Does not access config space, so
+ * it is safe regardless of @dev's current power state.
+ */
+int pcie_req_tag_enabled(struct pci_dev *dev)
+{
+	int bits = READ_ONCE(dev->req_tag_bits);
+
+	return bits ? bits : 5;
+}
+
+static void pci_cache_tag_bits(struct pci_dev *dev)
+{
+	struct pci_dev *pf = pci_physfn(dev);
+	int req;
+
+	if (!pci_is_pcie(pf)) {
+		WRITE_ONCE(dev->cmpl_tag_bits, 8);
+		WRITE_ONCE(dev->req_tag_bits, 5);
+		return;
+	}
+
+	WRITE_ONCE(dev->cmpl_tag_bits,
+		   (pf->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_COMP) ? 10 : 8);
+	req = pcie_read_req_tag_bits(dev);
+	WRITE_ONCE(dev->req_tag_bits, req > 0 ? req : -EIO);
+}
+
 int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
 {
 	struct pci_host_bridge *host;
@@ -2412,6 +2512,7 @@ int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
 			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL,
 						   PCI_EXP_DEVCTL_EXT_TAG);
 		}
+		pci_cache_tag_bits(dev);
 		return 0;
 	}
 
@@ -2558,6 +2659,7 @@ static void pci_configure_device(struct pci_dev *dev)
 	pci_configure_mps(dev);
 	pci_configure_mrrs(dev);
 	pci_configure_extended_tags(dev, NULL);
+	pci_cache_tag_bits(dev);
 	pci_configure_relaxed_ordering(dev);
 	pci_configure_ltr(dev);
 	pci_configure_aspm_l1ss(dev);
diff --git a/include/linux/pci.h b/include/linux/pci.h
index c6a5fa85b40a..8b0c6d0d7efc 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -391,6 +391,8 @@ struct pci_dev {
 	u8		rom_base_reg;	/* Config register controlling ROM */
 	u8		pin;		/* Interrupt pin this device uses */
 	u16		pcie_flags_reg;	/* Cached PCIe Capabilities Register */
+	u8		cmpl_tag_bits;	/* Cached Completer Tag width (8, 10) */
+	s8		req_tag_bits;	/* Cached Requester Tag width (5, 8, 10; <0=err) */
 	unsigned long	*dma_alias_mask;/* Mask of enabled devfn aliases */
 
 	struct pci_driver *driver;	/* Driver bound to this device */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


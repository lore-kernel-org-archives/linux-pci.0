Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578948;
	b=4m/CfktrruqidgIEYUH+4nHFMOilWdeqUOHwnAI1s3fXIWpjp6JhlJ6VcePQ3Xo/aZlH
	 ZtHCtpbqOKE1+tDFZl90Q6SDq5yfbLh6hHoPhb5Nab6XfP53x0JejFC1s1ScwSXyRe3SC
	 XWXOTtQtYbu0zCvbzmc5zWWb7BhVfedW5MoAoa/05e9GANW0pKh6c3nOBiMuKBWXN8+QT
	 6jpCihGpIebkd9DSOBN9QLPvtzA6zEze2FZPo4LL5G8Iwb8suc0GP7IObtr5rjzvjWmNw
	 cXMivj3/OrxWrnEEjKMz+UmEihPD1GznUsZJUzd6LP23GzB2u0jPW2IV/dXBFfUfYMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XHnGd2/bADi7aLQmgztFlJBjlQV4RVgVaGUguWJZW+8=;
	b=caMyYQCCJmqL9o6t3YZPEJhC5INn37V+j3cS2FmR8kgrkRGPuU5qTAP1L/l9A/Z4o9cI
	 9wxb3kCD1vXKWl5MxAu8WsXOODqyqmAmAKRRSfy8A/cDJbvFDHZURJ678zfjez90gTOqV
	 0bsfHpJN4zVNfsCZNdtocGE95s9pdd7iKWfi9b2v3ff6oVpsEMW3V59i2w8OZPOnh3G1c
	 z8PoLCYEKoG9rckridMAcJlY6WRfz1a/zigsKRklY4Wx2EQKHS+K+/pPZYIEM+R7Wqz9O
	 POpo/BlmRTnFiJaex5iQawbRxWHtZ8r0PlCR57BOcpcp8VqY2jinWd9Vpv41BQtTUfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jaNWdg5Z;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55EA606A337
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E55EA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jaNWdg5Z
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso1128413a12.2
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 23:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578947; x=1798183747; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XHnGd2/bADi7aLQmgztFlJBjlQV4RVgVaGUguWJZW+8=;
        b=jaNWdg5ZRQkejcdBxJdxYOiO8whi2fkYEjvvyjX3jR5y5LjR2oatsGhG0KIy0F53wK
         SAiI6jOEq+PhklSvMY1iNaL/qwVTl0Ipk7j3AUgw5S7HKcT0MT15W3VWl3Rrp9+8N4gS
         bUBsi43NE6Au7MiAeZX9Yz5wiPHhTNzJx8EtLU10EhMTK1f5cDjFlocXD9qwcjUJLvs2
         5lcxrYfMA+6mmFDuvd1SHTVrUaE4/SLSfEAX8TXmPTLAjGxqBB5z45TfymkwWT1v3j4Y
         5TgxDL6a4lftB5hmd7JQZqh6Ntd88xI9diuxrYIhZOnswnrG1gQazZmMqMQM3Sz5VgRV
         CloQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578947; x=1798183747;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XHnGd2/bADi7aLQmgztFlJBjlQV4RVgVaGUguWJZW+8=;
        b=bLbV3R3vuFBc2XtzpRbDJ0vQFMVxRZ1IpK57nQ2HBu9DEilKTr4j2NKFOzJfFTNQeK
         sw+eEgG7HMk9jSw2kWCkRIJwLb0r5kpmSm7/nsyQK3uq4bEhIy0TZp2UUj/Da1B6G8Rr
         rNKkotpK0tSm750dUGmNfIeRKORBQHPrbuWaWbln3mxBqNOWvqiXfvhsx0AN49o2U7Gd
         +gBc7iNguHunp0aNu9J6eDHZM4CqGtNZKjt1jvN3VLLyPNo4zIEje6661Y5jL9ZoUTa4
         lS4R5IoqdJ2qi1WKP9Pl6t4uro+KaRawHEIb+NUggNSNnVrXY1xVxXMktox0ethuxdbp
         kkHA==
X-Forwarded-Encrypted: i=1; AL+hErE2ataaDMg0/U9EueK1yYQbKTbM87QpY15pzvjwh2b3ttFDUFCFLpaXDfG9umCLmcIVLAJlrExtpR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdOqPFzQL9SGivhQBPy7dbrBWdlRf7joaNeLcMCQ1VMLWIDN4x
	QMT0+9eAvSRuNhgSPVo79r7E+JXSpAtxapDZc13rtQqjTtW0lHiChTH2AI69AmcrMmhEat9l3yo
	haR4uqAH/g9n0Jz7lP5h6ow==
X-Received: from pfbgq2.prod.google.com ([2002:a05:6a00:3bc2:b0:8b6:944b:1ec8])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:c4ce:b0:8f2:2b71:6da2 with SMTP id d2e1a72fcca58-8f22b719054mr952066b3a.10.1797578947117;
 Thu, 17 Dec 2026 23:29:07 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:33 +0000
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
Message-ID: <20261218072840.122022-7-cchihchien@google.com>
Subject: [PATCH 6/9] PCI: Enable 10-Bit Tag support for PCIe Endpoints
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add kernel-managed PCIe 10-Bit Tag configuration for PCIe Endpoints via
the "pci=pcie_tag_bits=N" boot parameter (8 or 10; default 8 without
override):

- Without "pci=pcie_tag_bits=", the kernel leaves firmware 10-Bit Tag
  settings untouched while continuing to enable 8-bit Extended Tags where
  supported. Leaving 10-Bit Tags opt-in by default avoids exposing
  firmware or hardware compatibility issues on existing platforms.
- With "pci=pcie_tag_bits=10", enable 10-Bit Tag Requester on capable
  Endpoints below a 10-Bit Tag Completer Root Port.
- With "pci=pcie_tag_bits=8", clear 10-Bit Tag Requester Enable on all
  non-VF PCIe devices so peer-to-peer DMA can operate with 8-bit Tags.
  Below host bridges quirked as no_ext_tags, clear both 10-Bit and
  Extended Tag enables.
- Rename pci_configure_extended_tags() to pci_configure_tags(), add
  pcie_req_tag_cap() and pcie_req_tag_enable(), re-read hardware state
  via pcie_read_req_tag_bits() after writing to refresh the cached tag
  width, and log one uniform "%d-bit tags" line per >5-bit-capable device
  (including VFs).

Based-on-patch-by: Dongdong Liu <liudongdong3@huawei.com>
Based-on: https://lore.kernel.org/linux-pci/20211030135348.61364-8-liudongdong3@huawei.com/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 .../admin-guide/kernel-parameters.txt         |   9 ++
 drivers/pci/pci.c                             |  14 ++
 drivers/pci/pci.h                             |  10 +-
 drivers/pci/probe.c                           | 133 +++++++++++++-----
 drivers/pci/quirks.c                          |   2 +-
 5 files changed, 133 insertions(+), 35 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index f7e116703ffc..7b8b01510ef5 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -5183,6 +5183,15 @@ Kernel parameters
 				any pair of devices, possibly at the cost of
 				reduced performance.  This also guarantees
 				that hot-added devices will work.
+		pcie_tag_bits=N	Tag size the kernel sets on PCIe
+				Requesters (8 or 10; default 8).  Explicitly
+				setting 8 clears 10-Bit Tag Requester Enable
+				on all devices, so peer-to-peer DMA works
+				between any pair of devices.  10 sets it on
+				Endpoints that support it, below a Root Port
+				that supports 10-Bit Tag Completer.  Without
+				this option, the kernel does not enable 10-Bit
+				Tags and leaves firmware settings as they are.
 		cbiosize=nn[KMG]	The fixed amount of bus space which is
 				reserved for the CardBus bridge's IO window.
 				The default value is 256 bytes.
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 14bd26a2827a..b70b90f75ef8 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -124,6 +124,9 @@ unsigned long pci_hotplug_bus_size = DEFAULT_HOTPLUG_BUS_SIZE;
 /* PCIe MPS/MRRS strategy; can be overridden by kernel command-line param */
 enum pcie_bus_config_types pcie_bus_config = PCIE_BUS_DEFAULT;
 
+int pcie_tag_bits = 8;
+bool pcie_tag_bits_override;
+
 /*
  * The default CLS is used if arch didn't set CLS explicitly and not
  * all pci devices agree on the same value.  Arch can override either
@@ -6990,6 +6993,17 @@ static int __init pci_setup(char *str)
 				disable_acs_redir_param = str + 18;
 			} else if (!strncmp(str, "config_acs=", 11)) {
 				config_acs_param = str + 11;
+			} else if (!strncmp(str, "pcie_tag_bits=", 14)) {
+				int bits;
+
+				if (!kstrtoint(str + 14, 0, &bits) &&
+				    (bits == 8 || bits == 10)) {
+					pcie_tag_bits = bits;
+					pcie_tag_bits_override = true;
+				} else {
+					pr_err("PCI: Unsupported pcie_tag_bits value `%s'\n",
+					       str + 14);
+				}
 			} else {
 				pr_err("PCI: Unknown option `%s'\n", str);
 			}
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 5e31549577bf..a4221f0981e0 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -271,6 +271,14 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
 struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 						   u16 cap);
 
+/*
+ * Tag size for PCIe Requesters from "pci=pcie_tag_bits=": 8 or 10.
+ * Defaults to 8; when pcie_tag_bits_override is false, the kernel leaves
+ * 10-Bit Tag Requester Enable as platform firmware set it.
+ */
+extern int pcie_tag_bits;
+extern bool pcie_tag_bits_override;
+
 #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
 #define PCI_PM_D3HOT_WAIT       10	/* msec */
 #define PCI_PM_D3COLD_WAIT      100	/* msec */
@@ -537,7 +545,7 @@ int pci_do_resource_release_and_resize(struct pci_dev *dev, int resno, int size,
 unsigned int pci_rescan_bus_bridge_resize(struct pci_dev *bridge);
 int __must_check pci_reassign_resource(struct pci_dev *dev, int i, resource_size_t add_size, resource_size_t align);
 
-int pci_configure_extended_tags(struct pci_dev *dev, void *ign);
+int pci_configure_tags(struct pci_dev *dev, void *ign);
 int pcie_cmpl_tag_cap(struct pci_dev *dev);
 int pcie_req_tag_enabled(struct pci_dev *dev);
 bool pci_bus_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *pl,
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 4b09de442289..251cef1bf74a 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2464,63 +2464,131 @@ int pcie_req_tag_enabled(struct pci_dev *dev)
 	return bits ? bits : 5;
 }
 
-static void pci_cache_tag_bits(struct pci_dev *dev)
+static int pcie_req_tag_cap(struct pci_dev *dev)
 {
+	if (dev->is_virtfn) {
+		dev = pci_physfn(dev);
+#ifdef CONFIG_PCI_IOV
+		if (dev->is_physfn &&
+		    (dev->sriov->cap & PCI_SRIOV_CAP_VF_10BIT_TAG_REQ))
+			return 10;
+#endif
+	} else if (dev->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ) {
+		return 10;
+	}
+
+	if (dev->devcap & PCI_EXP_DEVCAP_EXT_TAG)
+		return 8;
+
+	return 5;
+}
+
+static int pcie_req_tag_enable(struct pci_dev *dev, int bits)
+{
+	if (!pci_is_pcie(dev) || dev->is_virtfn)
+		return -EINVAL;
+
+	if (bits > pcie_req_tag_cap(dev))
+		return -EINVAL;
+
+	switch (bits) {
+	case 5:
+		if (dev->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ)
+			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL2,
+						   PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN);
+		pcie_capability_clear_word(dev, PCI_EXP_DEVCTL,
+					   PCI_EXP_DEVCTL_EXT_TAG);
+		return 0;
+	case 8:
+		if (dev->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ)
+			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL2,
+						   PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN);
+		pcie_capability_set_word(dev, PCI_EXP_DEVCTL,
+					 PCI_EXP_DEVCTL_EXT_TAG);
+		return 0;
+	case 10:
+		pcie_capability_set_word(dev, PCI_EXP_DEVCTL,
+					 PCI_EXP_DEVCTL_EXT_TAG);
+		pcie_capability_set_word(dev, PCI_EXP_DEVCTL2,
+					 PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN);
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+int pci_configure_tags(struct pci_dev *dev, void *ign)
+{
+	struct pci_host_bridge *host;
 	struct pci_dev *pf = pci_physfn(dev);
-	int req;
+	struct pci_dev *rp;
+	int cur, bits;
 
 	if (!pci_is_pcie(pf)) {
 		WRITE_ONCE(dev->cmpl_tag_bits, 8);
 		WRITE_ONCE(dev->req_tag_bits, 5);
-		return;
+		return 0;
 	}
 
 	WRITE_ONCE(dev->cmpl_tag_bits,
 		   (pf->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_COMP) ? 10 : 8);
-	req = pcie_read_req_tag_bits(dev);
-	WRITE_ONCE(dev->req_tag_bits, req > 0 ? req : -EIO);
-}
-
-int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
-{
-	struct pci_host_bridge *host;
-	u16 ctl;
-	int ret;
 
-	/* PCI_EXP_DEVCTL_EXT_TAG is RsvdP in VFs */
-	if (!pci_is_pcie(dev) || dev->is_virtfn)
+	if (pcie_req_tag_cap(dev) <= 5) {
+		WRITE_ONCE(dev->req_tag_bits, 5);
 		return 0;
+	}
 
-	if (!(dev->devcap & PCI_EXP_DEVCAP_EXT_TAG))
+	cur = pcie_read_req_tag_bits(dev);
+	if (cur < 0) {
+		WRITE_ONCE(dev->req_tag_bits, -EIO);
 		return 0;
+	}
+	WRITE_ONCE(dev->req_tag_bits, cur);
 
-	ret = pcie_capability_read_word(dev, PCI_EXP_DEVCTL, &ctl);
-	if (ret)
+	/*
+	 * VF Requester tag usage is completely determined by the PF:
+	 *   PF DevCtl Extended Tag Enable applies to all VFs
+	 *   PF SR-IOV Ctl VF 10-Bit Tag Requester Enable applies to all VFs
+	 */
+	if (dev->is_virtfn) {
+		pci_info(dev, "%d-bit tags\n", cur);
 		return 0;
+	}
 
 	host = pci_find_host_bridge(dev->bus);
 	if (!host)
 		return 0;
 
-	/*
-	 * If some device in the hierarchy doesn't handle Extended Tags
-	 * correctly, make sure they're disabled.
-	 */
 	if (host->no_ext_tags) {
-		if (ctl & PCI_EXP_DEVCTL_EXT_TAG) {
-			pci_info(dev, "disabling Extended Tags\n");
-			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL,
-						   PCI_EXP_DEVCTL_EXT_TAG);
+		bits = 5;
+	} else if (pcie_tag_bits_override && pcie_tag_bits == 8) {
+		bits = 8;
+	} else {
+		/*
+		 * PCIe r7.0, sec 2.2.6.2 says Receivers/Completers must
+		 * handle 8-bit Tag values correctly regardless of their
+		 * Extended Tag Field Enable bit (sec 7.5.3.4), so it is
+		 * safe to enable 8-bit Tags.  Preserve firmware 10-bit
+		 * settings unless overridden.
+		 */
+		bits = max(cur, 8);
+		if (pcie_tag_bits == 10 &&
+		    pci_pcie_type(dev) == PCI_EXP_TYPE_ENDPOINT &&
+		    pcie_req_tag_cap(dev) >= 10) {
+			rp = pcie_find_root_port(dev);
+			if (rp && pcie_cmpl_tag_cap(rp) >= 10)
+				bits = 10;
 		}
-		pci_cache_tag_bits(dev);
-		return 0;
 	}
 
-	if (!(ctl & PCI_EXP_DEVCTL_EXT_TAG)) {
-		pci_info(dev, "enabling Extended Tags\n");
-		pcie_capability_set_word(dev, PCI_EXP_DEVCTL,
-					 PCI_EXP_DEVCTL_EXT_TAG);
+	if (bits != cur) {
+		pcie_req_tag_enable(dev, bits);
+		bits = pcie_read_req_tag_bits(dev);
+		WRITE_ONCE(dev->req_tag_bits, bits > 0 ? bits : -EIO);
 	}
+	if (bits > 0)
+		pci_info(dev, "%d-bit tags\n", bits);
+
 	return 0;
 }
 
@@ -2658,8 +2726,7 @@ static void pci_configure_device(struct pci_dev *dev)
 {
 	pci_configure_mps(dev);
 	pci_configure_mrrs(dev);
-	pci_configure_extended_tags(dev, NULL);
-	pci_cache_tag_bits(dev);
+	pci_configure_tags(dev, NULL);
 	pci_configure_relaxed_ordering(dev);
 	pci_configure_ltr(dev);
 	pci_configure_aspm_l1ss(dev);
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 71e4215c8345..b0f4698fe162 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -5836,7 +5836,7 @@ static void quirk_no_ext_tags(struct pci_dev *pdev)
 	bridge->no_ext_tags = 1;
 	pci_info(pdev, "disabling Extended Tags (this device can't handle them)\n");
 
-	pci_walk_bus(bridge->bus, pci_configure_extended_tags, NULL);
+	pci_walk_bus(bridge->bus, pci_configure_tags, NULL);
 }
 DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_3WARE, 0x1004, quirk_no_ext_tags);
 DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_3WARE, 0x1005, quirk_no_ext_tags);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


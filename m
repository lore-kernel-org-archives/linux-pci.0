Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097484;
	b=0uYad+op4C9PNl2FM9Ck2tnxDx9w1Lh4RWsKgQXUMbNd/xW3ETFKIfqOhszhZmHn7e0d
	 kxe0DFhSPhRAgzvont6xzm2pOtE2RNFc5CBSX8JsDXsdBXa8rx06KDfWnn6/p0BIaqhnZ
	 be0YBEvxz/tvokNiH2lXe6TSd6LLl/3gOIFt/7OSgkmd/l0+sZr9qh+IYSpTAraiZ4maV
	 8w7rB+F8zqUPJso5HGJRozLmUg0y5/vpuDXTBw4J2/8sNU2RmeDFTNT4tmAagdyZjiEY9
	 o8W7/wkz2ZTT/+7k1zJECnrApIazQi1LdSJ57A1Dj3Ul8InYBG1SG+RGicBfIS0GSTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=65GI7S+iM5IGTqOYvZZt//6mgHpnede6/OR/BePiCSk=;
	b=QJLV6rRu6AybulY9Z48BO5m3dGpEPKI2TRKSyrD0DDZtQ3+43WOo3cF6V2vAfuyqRZzV
	 BSTtF0/Qd9k1VFzXtrWWOhakoEpi+doraYVdvJBe4ZjeHV/yPnDOCwrcp1p3i+pwgTPE1
	 dnF/3tXgsFfkHBQ20oeKuVAXp3oRHPKRWR2BFtBx2EE0cz9Ut/bbKraRDu+vRpXzvYdVo
	 NCeH3LDT1U1AX7Wg8A9EGgsXZ5J5CaYuJHB9UVzQNHJpwNqhE43bMkMaGlLuqxTq20/uv
	 Q/XPJqfFMdFK6pe8dITLkuoggLQEBHcJxztvZr3sKj/bnJJkHXZw9hLStIVO3dFN/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fE5YABBq;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5688606A324
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 07:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5688606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fE5YABBq
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so27965755ad.3
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 23:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097482; x=1798702282; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=65GI7S+iM5IGTqOYvZZt//6mgHpnede6/OR/BePiCSk=;
        b=fE5YABBqcrkgxE0QZrCKbFgDDUuMw0rzipvlDTI6hw6zMN0OmAVGTyILdh2Ya/znxL
         Lh/D+X6WTarYZlj4gnzYe92611Yje/94LQobaix3f1egqBW/anrvXZyY8HcZApfDNSKa
         QKGMr2j+WmzdpqMUhjGjBi+fE6MmzPylrbpUX+slIj1cE3x/ZIv+n+O/FKxQ5JIWnGyT
         SDFBWzcgZN6o/nH3ujyNvmBqmFjl2n4C/SHP0Y9T3/Av0tbFgY2OSXO2/DLkF2nQGWM+
         XTrIgQfkXKNSspOwNeKxsMtxjKcM4ixN16D71sJsblSoZF/sKmPAJFjklAO5xDOzPwW5
         262w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097482; x=1798702282;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=65GI7S+iM5IGTqOYvZZt//6mgHpnede6/OR/BePiCSk=;
        b=mh757TDt5Fv1PNX1itMibSiJefWeHEi3jZkpeDQeLhi9baSDRWp6rjSjfBcs+7QTrO
         TXYZ46mfyHnDDHkzfhuDTz1G4BGlAkYd4LH3JYLjzwsXqepOqQB5O5L36+m8wPu1Eilg
         gBuEVuJEaWNh40EY/K4CqQ3z5Agy640TcJ4Oqpm5xy1CPErtl43QWEFgDEhAfQVhObAI
         CAcZQX8ZnPk1osIiKS+0y3TSteZcgzRBMcMOlp010YIyPA5Gk7Dsgf84kmXrfkCWGn/h
         xaIKnTstmCQ/N8PGXjUxcZAtL77ERoD9ndTr1yjei5VIz2z5FftKtjVLgBi5xz39INaa
         FlPw==
X-Forwarded-Encrypted: i=1; AL+hErEsL5Z6+5pX1+4QM+xNAe9gzpiZuyZFYkxGaLhuTpwRAlhgeiETG3GO/hVYNxNUysRVXvHFUhe1YUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4zADRycQwDof6wjv98uuOzRpcYYFYfsHXRst3HIqFg2Kuxli3
	YxLOSZt46/twLItnUeDfFc+PS86DKB+lIThqB9Q8j45X1vK+T3M9oMAPVznl2DgxMgBSUWILP83
	zSWATwT8LIlEge4q81gmGaQ==
X-Received: from plbiy5.prod.google.com ([2002:a17:903:1305:b0:2f7:a270:fff8])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:fc85:b0:2ed:eb27:6c5f with SMTP id d9443c01a7336-2f7722ebb77mr73822305ad.45.1798097482050;
 Wed, 23 Dec 2026 23:31:22 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:53 +0000
In-Reply-To: <20261224073101.757570-1-cchihchien@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224073101.757570-7-cchihchien@google.com>
Subject: [PATCH v2 6/9] PCI: Enable 10-Bit Tag support for PCIe Endpoints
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
  Endpoints below a 10-Bit Tag Completer Root Port when every
  intermediate bridge is a PCIe Switch port (rejecting reverse or
  non-PCIe bridges via pcie_10bit_tag_path_supported()).
- With "pci=pcie_tag_bits=8", clear 10-Bit Tag Requester Enable on all
  non-VF PCIe devices so peer-to-peer DMA can operate with 8-bit Tags.
  Below host bridges quirked as no_ext_tags, clear both 10-Bit and
  Extended Tag enables.
- Rename pci_configure_extended_tags() to pci_configure_tags() (running
  after pci_acpi_program_hp_params() so ACPI _HPX Type 3 cannot override
  kernel policy or stale-cache req_tag_bits), add
  pcie_req_tag_cap() and pcie_req_tag_enable(), re-read hardware state
  via pcie_read_req_tag_bits() after writing to refresh the cached tag
  width, and log one uniform "%d-bit tags" line per >5-bit-capable device
  (including VFs).

Based-on-patch-by: Dongdong Liu <liudongdong3@huawei.com>
Based-on: https://lore.kernel.org/linux-pci/20211030135348.61364-8-liudongdong3@huawei.com/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 .../admin-guide/kernel-parameters.txt         |   9 +
 drivers/pci/bus.c                             |   2 +-
 drivers/pci/pci.c                             |  14 ++
 drivers/pci/pci.h                             |  12 +-
 drivers/pci/probe.c                           | 176 ++++++++++++++----
 drivers/pci/quirks.c                          |   2 +-
 6 files changed, 176 insertions(+), 39 deletions(-)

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
diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index 92572cc516b8..8e9b89a2c92c 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -354,7 +354,7 @@ void pci_bus_add_device(struct pci_dev *dev)
 	pcibios_bus_add_device(dev);
 	/* Refresh cached Tag widths if arch code linked a VF (e.g. s390) */
 	if (!was_virtfn && dev->is_virtfn)
-		pci_cache_tag_bits(dev);
+		pci_configure_tags(dev, NULL);
 	of_pci_verify_node(dev);
 	pci_fixup_device(pci_fixup_final, dev);
 	if (pci_is_bridge(dev))
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 14bd26a2827a..12144b927437 100644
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
+				if (!kstrtoint(str + 14, 10, &bits) &&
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
index 5aba42e971bf..61f772e64bd6 100644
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
@@ -537,8 +545,8 @@ int pci_do_resource_release_and_resize(struct pci_dev *dev, int resno, int size,
 unsigned int pci_rescan_bus_bridge_resize(struct pci_dev *bridge);
 int __must_check pci_reassign_resource(struct pci_dev *dev, int i, resource_size_t add_size, resource_size_t align);
 
-int pci_configure_extended_tags(struct pci_dev *dev, void *ign);
-void pci_cache_tag_bits(struct pci_dev *dev);
+int pci_configure_tags(struct pci_dev *dev, void *ign);
+bool pcie_10bit_tag_path_supported(struct pci_dev *dev);
 int pcie_cmpl_tag_cap(struct pci_dev *dev);
 int pcie_req_tag_enabled(struct pci_dev *dev);
 bool pci_bus_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *pl,
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 54bde596d58f..9fb811ba5459 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2472,63 +2472,170 @@ int pcie_req_tag_enabled(struct pci_dev *dev)
 	return bits ? bits : 5;
 }
 
-void pci_cache_tag_bits(struct pci_dev *dev)
+static int pcie_req_tag_cap(struct pci_dev *dev)
 {
+	if (dev->is_virtfn) {
+		dev = pci_physfn(dev);
+#ifdef CONFIG_PCI_IOV
+		if (dev->is_physfn && dev->sriov &&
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
+static void pcie_req_tag_enable(struct pci_dev *dev, int bits)
+{
+	if (!pci_is_pcie(dev) || dev->is_virtfn)
+		return;
+
+	if (bits > pcie_req_tag_cap(dev))
+		return;
+
+	switch (bits) {
+	case 5:
+		if (dev->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ)
+			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL2,
+						   PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN);
+		if (dev->devcap & PCI_EXP_DEVCAP_EXT_TAG)
+			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL,
+						   PCI_EXP_DEVCTL_EXT_TAG);
+		break;
+	case 8:
+		if (dev->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ)
+			pcie_capability_clear_word(dev, PCI_EXP_DEVCTL2,
+						   PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN);
+		if (dev->devcap & PCI_EXP_DEVCAP_EXT_TAG)
+			pcie_capability_set_word(dev, PCI_EXP_DEVCTL,
+						 PCI_EXP_DEVCTL_EXT_TAG);
+		break;
+	case 10:
+		if (dev->devcap & PCI_EXP_DEVCAP_EXT_TAG)
+			pcie_capability_set_word(dev, PCI_EXP_DEVCTL,
+						 PCI_EXP_DEVCTL_EXT_TAG);
+		pcie_capability_set_word(dev, PCI_EXP_DEVCTL2,
+					 PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN);
+		break;
+	}
+}
+
+bool pcie_10bit_tag_path_supported(struct pci_dev *dev)
+{
+	struct pci_dev *bridge;
+
+	for (bridge = pci_upstream_bridge(dev); bridge;
+	     bridge = pci_upstream_bridge(bridge)) {
+		if (!pci_is_pcie(bridge))
+			return false;
+
+		switch (pci_pcie_type(bridge)) {
+		case PCI_EXP_TYPE_ROOT_PORT:
+			return pcie_cmpl_tag_cap(bridge) >= 10;
+		case PCI_EXP_TYPE_UPSTREAM:
+		case PCI_EXP_TYPE_DOWNSTREAM:
+			/*
+			 * PCIe r7.0, sec 2.2.6.2.1: switches forward 10-bit
+			 * Tags regardless of their own Completer capability.
+			 */
+			break;
+		default:
+			return false;
+		}
+	}
+
+	return false;
+}
+
+int pci_configure_tags(struct pci_dev *dev, void *ign)
+{
+	struct pci_host_bridge *host;
 	struct pci_dev *pf = pci_physfn(dev);
-	int req;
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
 
-int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
-{
-	struct pci_host_bridge *host;
-	u16 ctl;
-	int ret;
-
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
-		}
-		pci_cache_tag_bits(dev);
-		return 0;
-	}
+		bits = 5;
+	} else if (pcie_tag_bits_override && pcie_tag_bits == 8) {
+		bits = (dev->devcap & PCI_EXP_DEVCAP_EXT_TAG) ? 8 : 5;
+	} else {
+		/*
+		 * PCIe r7.0, sec 2.2.6.2 says Receivers/Completers must
+		 * handle 8-bit Tag values correctly regardless of their
+		 * Extended Tag Field Enable bit (sec 7.5.3.4), so it is
+		 * safe to enable 8-bit Tags.  Preserve firmware 10-bit
+		 * settings unless overridden.
+		 */
+		bits = (dev->devcap & PCI_EXP_DEVCAP_EXT_TAG) ?
+		       max(cur, 8) : cur;
+		if (pcie_tag_bits == 10 &&
+		    pci_pcie_type(dev) == PCI_EXP_TYPE_ENDPOINT &&
+		    pcie_req_tag_cap(dev) >= 10 &&
+		    pcie_10bit_tag_path_supported(dev))
+			bits = 10;
+	}
+
+	if (bits != cur) {
+		pcie_req_tag_enable(dev, bits);
+		bits = pcie_read_req_tag_bits(dev);
+		WRITE_ONCE(dev->req_tag_bits, bits > 0 ? bits : -EIO);
+	} else if (bits == 10 && (dev->devcap & PCI_EXP_DEVCAP_EXT_TAG)) {
+		u16 ctl;
 
-	if (!(ctl & PCI_EXP_DEVCTL_EXT_TAG)) {
-		pci_info(dev, "enabling Extended Tags\n");
-		pcie_capability_set_word(dev, PCI_EXP_DEVCTL,
-					 PCI_EXP_DEVCTL_EXT_TAG);
+		/*
+		 * Firmware may have enabled 10-Bit Tag Requester without
+		 * Extended Tag Field Enable.  Set EXT_TAG as well so 8-bit
+		 * tags (32..255) and SR-IOV VFs are not restricted to 5-bit.
+		 */
+		if (!pcie_capability_read_word(dev, PCI_EXP_DEVCTL, &ctl) &&
+		    !PCI_POSSIBLE_ERROR(ctl) &&
+		    !(ctl & PCI_EXP_DEVCTL_EXT_TAG))
+			pcie_capability_set_word(dev, PCI_EXP_DEVCTL,
+						 PCI_EXP_DEVCTL_EXT_TAG);
 	}
+	if (bits > 0)
+		pci_info(dev, "%d-bit tags\n", bits);
+
 	return 0;
 }
 
@@ -2666,7 +2773,6 @@ static void pci_configure_device(struct pci_dev *dev)
 {
 	pci_configure_mps(dev);
 	pci_configure_mrrs(dev);
-	pci_configure_extended_tags(dev, NULL);
 	pci_configure_relaxed_ordering(dev);
 	pci_configure_ltr(dev);
 	pci_configure_aspm_l1ss(dev);
@@ -2675,7 +2781,7 @@ static void pci_configure_device(struct pci_dev *dev)
 	pci_configure_rcb(dev);
 
 	pci_acpi_program_hp_params(dev);
-	pci_cache_tag_bits(dev);
+	pci_configure_tags(dev, NULL);
 }
 
 static void pci_release_capabilities(struct pci_dev *dev)
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index bd9dcd89301e..9e1900207a5e 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -5840,7 +5840,7 @@ static void quirk_no_ext_tags(struct pci_dev *pdev)
 	bridge->no_ext_tags = 1;
 	pci_info(pdev, "disabling Extended Tags (this device can't handle them)\n");
 
-	pci_walk_bus(bridge->bus, pci_configure_extended_tags, NULL);
+	pci_walk_bus(bridge->bus, pci_configure_tags, NULL);
 }
 DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_3WARE, 0x1004, quirk_no_ext_tags);
 DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_3WARE, 0x1005, quirk_no_ext_tags);
-- 
2.98.0.rc2.307.g244b56dba8-goog


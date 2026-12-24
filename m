Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097480;
	b=TV1kICwVH5dz7v1CMQski6LwJ+T8US0WL3W/nVFDh/VdiNVhBDHdLbggP8jhTqgr3i2V
	 OlX8yhGv6s7JlYKI4XOH8E+nQMDa8yuePSMzZ3O9yjojzI8Mqo/5LLuuncUcuNIQ0t2HR
	 lc2Z+5yG8Syz915fGpMXn6NyX8//Litc3rdoQGPvA+XbtU4krIZnsh6iZkBW9Q9bM5K1Q
	 j3rS5aKdN+qG43g6vEoaDaQcJ1nPpCFaSL5Ab9ovU+WPq+17sRaS36ri4EkSkYj35/74w
	 MB+zrv0vNiTXobO6xHKgnMVLfkRdSD2snReLoFa3MvM2mADU5Ii2cuEhpPgdVDm+Jrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=W8ViZqZZkw9RwsuSdIsyJGOs0Fywuo7Q5Dt1aajOTmg=;
	b=t6Ay8+LTvqFfhQdM/uXwsEaHS6bFSUX2EJWZUVQJdX2daCBt9/sgSVSrSSS8RJELBlbL
	 ZvmHuzJfj9kkcnCMrpnE3HuiKlRX3cBpu0yQJjUAj5QMfi7YdRhABCfKtbiCk4Le86W16
	 AteZUu9shUa9HBnHetMpBeJoUCYWIIZW307lh6jHHVDOj2LCjlm7rO4ZiYvF9IqwNXJeF
	 AzyxiI9FSG181mFV6jcbYHGvtA8HNkdocqkAoH6GfLkkJy/Rxrh5b4EA+L0kbMKXteTaG
	 Ggwi5QxUFPJQQtWF2R3u0ruWcF+HkjKAHkp2mEd0kxDUthnw2WWRmUQp/mcQJ4M1kSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZW/d9pMb";
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A686D606A320
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 07:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A686D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZW/d9pMb
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1841337a12.2
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 23:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097479; x=1798702279; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8ViZqZZkw9RwsuSdIsyJGOs0Fywuo7Q5Dt1aajOTmg=;
        b=ZW/d9pMbOZjl9hMJBmhwcAnwWxde6HHv5xlncE9qPvpcDmODxadz0tGmt55/wygidR
         CWvHQGYiMiZrxfFhdFcpLPnA7DJ6A6pvy8BQG97XLYz7heNOv6qlNiyBY2RHsTQB/63S
         uGtYyRMqzgNCGmI0yRy9prZFWko0rgpT4dKWbpRp4NNnCmlk11miyrm9wArIz6NZ6ItN
         wusxOkJdybM6S+hXUOV96SlGCh/FvT4aiWSwlzvFXobVzAWNdRWwbT8dspElg7gb0FQc
         zQYOLvXUdyBsRup+p/OWn5xSdbzkcoJPYv7vmE3nsOGF/aRb95g84+MB82qsXGOGkPIg
         ipkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097479; x=1798702279;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8ViZqZZkw9RwsuSdIsyJGOs0Fywuo7Q5Dt1aajOTmg=;
        b=RwZyyKkGZAJdYEeD1Mx/8NkqJtCUT9mPMsHjhCv0HPKaeDnzoUatXL+8wpsLsjIv5a
         XXk7eGDHD+3EsgYMXW4yhMG2/GSGHPDRKd9Yhw6ymPd8L74AOUkDdOJ37qWWKKRKYR1y
         QvaL15Ej+0FQ9yylDr+pQ5weixTNrbqLNS5rGbDIsvvyeACV17QQKYuVZjgRVcPFByj4
         692b2rWMeOyjkyadGPnlLkhoriiQWhq+OC5+eoIG9Qj0dAQGCOMY3KUA036S9x8nuCJb
         /UOssymPqJSwA6Bjabi2Qdb7WmiuQ/MU01C8cT/eM6D3p7IErzFe+A+FnWYMo9WUbHOG
         /ilg==
X-Forwarded-Encrypted: i=1; AL+hErE/QL3zK/pGpPuEOuAeQH7sXATL0IOJajY9La+MUGVD4P036kDOdPre4whJa/dCz/d2mOOg3V3bCyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEczme5pcSg2sxkp9//fcHjwtsxdTWX8ZYohzN/LCAtwWo4Kz0
	7nJyyVLkecCq/K54Z+Tj9HJ3NbkjgHlTNSQ2gi481z40al144T+ir/YazG7WLxOXhde2IOP+Qy1
	qGomCulsYSqCW8Rnc/POO5Q==
X-Received: from pgfd4-n1.prod.google.com ([2002:a05:6a02:6544:10b0:ce1:4908:433c])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:3d19:b0:41e:20c0:9da0 with SMTP id adf61e73a8af0-430ddd08a33mr7862312637.63.1798097478731;
 Wed, 23 Dec 2026 23:31:18 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:52 +0000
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
Message-ID: <20261224073101.757570-6-cchihchien@google.com>
Subject: [PATCH v2 5/9] PCI/P2PDMA: Check PCIe Tag compatibility
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>
Content-Type: text/plain; charset="UTF-8"

Refuse P2PDMA mappings when the client (Requester) is configured for a
larger PCIe Tag width than the provider (Completer) supports, or than the
Root Complex preserves on PCI_P2PDMA_MAP_THRU_HOST_BRIDGE paths:

- Compare cached pcie_req_tag_enabled(client) against
  pcie_cmpl_tag_cap(provider) in calc_map_type_and_dist() across all TLP
  classes (no runtime PCI config reads, safe regardless of peer power
  state), failing closed with dev_warn_ratelimited() when Tag
  configuration is unknown.
- Augment struct pci_p2pdma_allowlist_entry with max_tag_bits (0 defaults
  to 8-bit) so cross-RP / ACS-redirected PCI_P2PDMA_MAP_THRU_HOST_BRIDGE
  mappings with >8-bit Tags require host bridge(s) explicitly validated to
  preserve the Tag width through the RC fabric. Keep existing unannotated
  host bridge entries fail-closed at 8-bit until verified; same-switch
  PCI_P2PDMA_MAP_BUS_ADDR classes remain unaffected when the completer
  supports the client's Tag width.
- Apply the same host-bridge Tag width guard when whole-device ATS
  withholds PCI_P2PDMA_MAP_BUS_ADDR and routes through the host bridge
  instead. Cache the whole-device ATS host-bridge fallback result in
  p2pdma->map_types alongside the TLP classes so per-I/O lookups in
  pci_p2pdma_map_type_tlp() avoid host-bridge walks and allowlist scans,
  and report the exact failure reason (unallowlisted host bridge, Tag
  width mismatch, or unknown Tag configuration) from
  pci_p2pdma_distance_many().

Based-on-patch-by: Dongdong Liu <liudongdong3@huawei.com>
Based-on: https://lore.kernel.org/linux-pci/20211030135348.61364-7-liudongdong3@huawei.com/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 drivers/pci/p2pdma.c | 255 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 221 insertions(+), 34 deletions(-)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index 00b9644626da..54ee8f554da3 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -1061,6 +1061,7 @@ static const struct pci_p2pdma_allowlist_entry {
 	enum {
 		REQ_SAME_HOST_BRIDGE	= 1 << 0,
 	} flags;
+	u8 max_tag_bits;	/* 0 defaults to 8-bit */
 } pci_p2pdma_allowlist[] = {
 	/* Intel Xeon E5/Core i7 */
 	{PCI_VENDOR_ID_INTEL,	0x3c00, REQ_SAME_HOST_BRIDGE},
@@ -1143,15 +1144,16 @@ static struct pci_dev *pci_host_bridge_dev(struct pci_host_bridge *host)
 	return NULL;
 }
 
-static bool __host_bridge_allowlist(struct pci_host_bridge *host,
-				    bool same_host_bridge, bool warn)
+static const struct pci_p2pdma_allowlist_entry *
+__host_bridge_allowlist_entry(struct pci_host_bridge *host,
+			      bool same_host_bridge, bool warn)
 {
 	struct pci_dev *root = pci_host_bridge_dev(host);
 	const struct pci_p2pdma_allowlist_entry *entry;
 	unsigned short vendor, device;
 
 	if (!root)
-		return false;
+		return NULL;
 
 	vendor = root->vendor;
 	device = root->device;
@@ -1164,16 +1166,16 @@ static bool __host_bridge_allowlist(struct pci_host_bridge *host,
 			continue;
 
 		if (entry->flags & REQ_SAME_HOST_BRIDGE && !same_host_bridge)
-			return false;
+			return NULL;
 
-		return true;
+		return entry;
 	}
 
 	if (warn)
 		pci_warn(root, "Host bridge not in P2PDMA allowlist: %04x:%04x\n",
 			 vendor, device);
 
-	return false;
+	return NULL;
 }
 
 /*
@@ -1187,15 +1189,132 @@ static bool host_bridge_allowlist(struct pci_dev *a, struct pci_dev *b,
 	struct pci_host_bridge *host_b = pci_find_host_bridge(b->bus);
 
 	if (host_a == host_b)
-		return __host_bridge_allowlist(host_a, true, warn);
+		return !!__host_bridge_allowlist_entry(host_a, true, warn);
 
-	if (__host_bridge_allowlist(host_a, false, warn) &&
-	    __host_bridge_allowlist(host_b, false, warn))
+	if (__host_bridge_allowlist_entry(host_a, false, warn) &&
+	    __host_bridge_allowlist_entry(host_b, false, warn))
 		return true;
 
 	return false;
 }
 
+static int host_bridge_p2p_tag_cap(struct pci_dev *a, struct pci_dev *b)
+{
+	struct pci_host_bridge *host_a = pci_find_host_bridge(a->bus);
+	struct pci_host_bridge *host_b = pci_find_host_bridge(b->bus);
+	const struct pci_p2pdma_allowlist_entry *entry_a, *entry_b;
+	int cap_a, cap_b;
+
+	if (host_a == host_b) {
+		entry_a = __host_bridge_allowlist_entry(host_a, true, false);
+		return (entry_a && entry_a->max_tag_bits) ?
+			entry_a->max_tag_bits : 8;
+	}
+
+	entry_a = __host_bridge_allowlist_entry(host_a, false, false);
+	entry_b = __host_bridge_allowlist_entry(host_b, false, false);
+	cap_a = (entry_a && entry_a->max_tag_bits) ? entry_a->max_tag_bits : 8;
+	cap_b = (entry_b && entry_b->max_tag_bits) ? entry_b->max_tag_bits : 8;
+
+	return min(cap_a, cap_b);
+}
+
+static void pcie_p2pdma_filter_tags(struct pci_dev *req_dev,
+				    struct pci_dev *cmpl_dev,
+				    enum pci_p2pdma_map_type *map_type,
+				    unsigned int tlp_flags, int req,
+				    bool verbose)
+{
+	int cmpl, rc_cap;
+	unsigned int flags;
+	bool has_host = false;
+
+	cmpl = pcie_cmpl_tag_cap(cmpl_dev);
+	if (cmpl < req) {
+		if (verbose &&
+		    map_type[tlp_flags] != PCI_P2PDMA_MAP_NOT_SUPPORTED)
+			pci_warn(req_dev, "%d-bit Tags enabled for requests but %s supports only %d-bit Tags as completer\n",
+				 req, pci_name(cmpl_dev), cmpl);
+		for (flags = 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++)
+			map_type[flags] = PCI_P2PDMA_MAP_NOT_SUPPORTED;
+		return;
+	}
+
+	if (req <= 8)
+		return;
+
+	for (flags = 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++) {
+		if (map_type[flags] == PCI_P2PDMA_MAP_THRU_HOST_BRIDGE) {
+			has_host = true;
+			break;
+		}
+	}
+	if (!has_host)
+		return;
+
+	/*
+	 * Cross-RP routing inside a Root Complex is not architected by PCIe,
+	 * so endpoint config space alone does not guarantee that the RC
+	 * preserves >8-bit Tags on PCI_P2PDMA_MAP_THRU_HOST_BRIDGE paths.
+	 */
+	rc_cap = host_bridge_p2p_tag_cap(cmpl_dev, req_dev);
+	if (rc_cap < req) {
+		if (verbose &&
+		    map_type[tlp_flags] == PCI_P2PDMA_MAP_THRU_HOST_BRIDGE)
+			pci_warn(req_dev, "%d-bit Tags enabled for requests but host bridge routing to %s supports only %d-bit Tags\n",
+				 req, pci_name(cmpl_dev), rc_cap);
+		for (flags = 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++)
+			if (map_type[flags] == PCI_P2PDMA_MAP_THRU_HOST_BRIDGE)
+				map_type[flags] = PCI_P2PDMA_MAP_NOT_SUPPORTED;
+	}
+}
+
+static enum pci_p2pdma_map_type
+pci_p2pdma_ats_host_map_type(struct pci_dev *provider, struct pci_dev *client,
+			     bool verbose)
+{
+	int req, cmpl;
+
+	if (!cpu_supports_p2pdma() &&
+	    !host_bridge_allowlist(provider, client, false)) {
+		if (verbose)
+			pci_warn(client,
+				 "cannot be used for peer-to-peer DMA with %s: ATS is enabled for the whole device and the host bridge is not allowlisted\n",
+				 pci_name(provider));
+		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
+	}
+
+	req = pcie_req_tag_enabled(client);
+	if (req < 0) {
+		if (verbose)
+			dev_warn_ratelimited(&client->dev,
+					     "unable to determine Tag configuration (%d)\n",
+					     req);
+		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
+	}
+
+	cmpl = pcie_cmpl_tag_cap(provider);
+	if (cmpl < req) {
+		if (verbose)
+			pci_warn(client, "%d-bit Tags enabled for requests but %s supports only %d-bit Tags as completer\n",
+				 req, pci_name(provider), cmpl);
+		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
+	}
+
+	if (req > 8) {
+		int rc_cap = host_bridge_p2p_tag_cap(provider, client);
+
+		if (rc_cap < req) {
+			if (verbose)
+				pci_warn(client, "%d-bit Tags enabled for requests but host bridge routing to %s supports only %d-bit Tags\n",
+					 req, pci_name(provider), rc_cap);
+			return PCI_P2PDMA_MAP_NOT_SUPPORTED;
+		}
+	}
+
+	return PCI_P2PDMA_MAP_THRU_HOST_BRIDGE;
+}
+
 static unsigned long map_types_idx(struct pci_dev *client)
 {
 	return (pci_domain_nr(client->bus) << 16) | pci_dev_id(client);
@@ -1205,8 +1324,15 @@ static unsigned long map_types_idx(struct pci_dev *client)
  * One cache entry holds the routing of every TLP class, four bits each,
  * indexed by the &enum pci_p2pdma_tlp_flags combination that selects it. An
  * absent entry reads back as PCI_P2PDMA_MAP_UNKNOWN in every class.
+ *
+ * Four additional bits above the TLP classes cache the host-bridge fallback
+ * result used when whole-device ATS withholds PCI_P2PDMA_MAP_BUS_ADDR, so
+ * the per-I/O lookup avoids host-bridge walks and allowlist scans.
  */
+#define PCI_P2PDMA_MAP_ATS_HOST_SHIFT	(PCI_P2PDMA_TLP_CLASSES * 4)
+
 static_assert(PCI_P2PDMA_MAP_THRU_HOST_BRIDGE < 16);
+static_assert(PCI_P2PDMA_MAP_ATS_HOST_SHIFT + 4 <= BITS_PER_LONG - 1);
 
 VISIBLE_IF_KUNIT unsigned long
 pci_p2pdma_map_types_pack(const enum pci_p2pdma_map_type *type)
@@ -1276,11 +1402,13 @@ EXPORT_SYMBOL_IF_KUNIT(pci_p2pdma_map_types_unpack);
  * ports per above. If the device is not in the allowlist, return
  * PCI_P2PDMA_MAP_NOT_SUPPORTED.
  */
-VISIBLE_IF_KUNIT enum pci_p2pdma_map_type
-calc_map_type_and_dist(struct pci_dev *provider, struct pci_dev *client,
-		int *dist, unsigned int tlp_flags, bool verbose)
+static enum pci_p2pdma_map_type
+__calc_map_type_and_dist(struct pci_dev *provider, struct pci_dev *client,
+			 int *dist, unsigned int tlp_flags, bool verbose,
+			 enum pci_p2pdma_map_type *ats_host_out)
 {
 	enum pci_p2pdma_map_type map_type[PCI_P2PDMA_TLP_CLASSES];
+	enum pci_p2pdma_map_type ats_host = PCI_P2PDMA_MAP_UNKNOWN;
 	struct pci_dev *a = provider, *b = client, *bb;
 	struct pci_dev *a_child = NULL, *b_child = NULL;
 	struct pci_host_bridge *provider_host, *client_host;
@@ -1289,6 +1417,7 @@ calc_map_type_and_dist(struct pci_dev *provider, struct pci_dev *client,
 	bool cpu_p2pdma, host_allowlisted = false;
 	bool cache_store = false;
 	bool host_fallback = false;
+	unsigned long packed;
 	unsigned int flags;
 	int dist_a = 0;
 	int dist_b = 0;
@@ -1461,15 +1590,51 @@ calc_map_type_and_dist(struct pci_dev *provider, struct pci_dev *client,
 				map_type[flags] = PCI_P2PDMA_MAP_NOT_SUPPORTED;
 	}
 done:
+	if (provider != client) {
+		bool any_supported = false;
+
+		for (flags = 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++) {
+			if (map_type[flags] != PCI_P2PDMA_MAP_NOT_SUPPORTED) {
+				any_supported = true;
+				break;
+			}
+		}
+
+		if (any_supported) {
+			int req = pcie_req_tag_enabled(client);
+
+			if (req < 0) {
+				if (verbose &&
+				    map_type[tlp_flags] != PCI_P2PDMA_MAP_NOT_SUPPORTED)
+					dev_warn_ratelimited(&client->dev,
+							     "unable to determine Tag configuration (%d)\n",
+							     req);
+				for (flags = 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++)
+					map_type[flags] = PCI_P2PDMA_MAP_NOT_SUPPORTED;
+			} else {
+				pcie_p2pdma_filter_tags(client, provider, map_type,
+							tlp_flags, req, verbose);
+			}
+		}
+	}
+
+	if (map_type[PCI_P2PDMA_TLP_TRANSLATED] == PCI_P2PDMA_MAP_BUS_ADDR ||
+	    map_type[PCI_P2PDMA_TLP_TRANSLATED | PCI_P2PDMA_TLP_RELAXED_CPL] ==
+	    PCI_P2PDMA_MAP_BUS_ADDR)
+		ats_host = pci_p2pdma_ats_host_map_type(provider, client, false);
+
+	packed = pci_p2pdma_map_types_pack(map_type) |
+		 ((unsigned long)ats_host << PCI_P2PDMA_MAP_ATS_HOST_SHIFT);
 	rcu_read_lock();
 	p2pdma = rcu_dereference(provider->p2pdma);
 	if (p2pdma) {
 		old = xa_store(&p2pdma->map_types, map_types_idx(client),
-			       xa_mk_value(pci_p2pdma_map_types_pack(map_type)),
-			       GFP_ATOMIC);
+			       xa_mk_value(packed), GFP_ATOMIC);
 		cache_store = !xa_is_err(old);
 	}
 	rcu_read_unlock();
+	if (ats_host_out)
+		*ats_host_out = ats_host;
 	if (verbose) {
 		pci_dbg(client,
 			"P2PDMA ACS: final provider=%s result=%s(%d) tlp-flags=%#x distance=%d unreadable=%s cache-store=%u index=%#lx\n",
@@ -1491,6 +1656,14 @@ calc_map_type_and_dist(struct pci_dev *provider, struct pci_dev *client,
 	}
 	return map_type[tlp_flags];
 }
+
+VISIBLE_IF_KUNIT enum pci_p2pdma_map_type
+calc_map_type_and_dist(struct pci_dev *provider, struct pci_dev *client,
+		       int *dist, unsigned int tlp_flags, bool verbose)
+{
+	return __calc_map_type_and_dist(provider, client, dist, tlp_flags,
+					verbose, NULL);
+}
 EXPORT_SYMBOL_IF_KUNIT(calc_map_type_and_dist);
 
 VISIBLE_IF_KUNIT unsigned int
@@ -1513,10 +1686,10 @@ EXPORT_SYMBOL_IF_KUNIT(pci_p2pdma_client_tlp_flags);
  * Take the Address Type from @tlp_flags rather than reading the ATS Enable
  * bit again, so the policy and the class it applies to always agree.
  */
-VISIBLE_IF_KUNIT enum pci_p2pdma_map_type
-pci_p2pdma_client_map_type(struct pci_dev *provider, struct pci_dev *client,
-			   bool per_mapping, unsigned int tlp_flags,
-			   enum pci_p2pdma_map_type type)
+static enum pci_p2pdma_map_type
+__pci_p2pdma_client_map_type(struct pci_dev *provider, struct pci_dev *client,
+			     bool per_mapping, unsigned int tlp_flags,
+			     enum pci_p2pdma_map_type type, bool verbose)
 {
 	if (per_mapping || !(tlp_flags & PCI_P2PDMA_TLP_TRANSLATED) ||
 	    type != PCI_P2PDMA_MAP_BUS_ADDR)
@@ -1526,11 +1699,16 @@ pci_p2pdma_client_map_type(struct pci_dev *provider, struct pci_dev *client,
 		"P2PDMA ACS: provider=%s bus address withheld; ATS is enabled for the whole client\n",
 		 pci_name(provider));
 
-	if (cpu_supports_p2pdma() ||
-	    host_bridge_allowlist(provider, client, false))
-		return PCI_P2PDMA_MAP_THRU_HOST_BRIDGE;
+	return pci_p2pdma_ats_host_map_type(provider, client, verbose);
+}
 
-	return PCI_P2PDMA_MAP_NOT_SUPPORTED;
+VISIBLE_IF_KUNIT enum pci_p2pdma_map_type
+pci_p2pdma_client_map_type(struct pci_dev *provider, struct pci_dev *client,
+			   bool per_mapping, unsigned int tlp_flags,
+			   enum pci_p2pdma_map_type type)
+{
+	return __pci_p2pdma_client_map_type(provider, client, per_mapping,
+					    tlp_flags, type, false);
 }
 EXPORT_SYMBOL_IF_KUNIT(pci_p2pdma_client_map_type);
 
@@ -1595,13 +1773,9 @@ int pci_p2pdma_distance_many(struct pci_dev *provider, struct device **clients,
 			    pci_p2pdma_client_tlp_flags(pci_client, 0);
 		type = calc_map_type_and_dist(provider, pci_client, &distance,
 					      tlp_flags, verbose);
-		map = pci_p2pdma_client_map_type(provider, pci_client,
-						 per_mapping, tlp_flags, type);
-		if (verbose && map != type &&
-		    map == PCI_P2PDMA_MAP_NOT_SUPPORTED)
-			pci_warn(pci_client,
-				 "cannot be used for peer-to-peer DMA with %s: ATS is enabled for the whole device and the host bridge is not allowlisted\n",
-				 pci_name(provider));
+		map = __pci_p2pdma_client_map_type(provider, pci_client,
+						   per_mapping, tlp_flags,
+						   type, verbose);
 
 		pci_dev_put(pci_client);
 
@@ -1920,7 +2094,7 @@ pci_p2pdma_map_type_tlp(struct p2pdma_provider *provider, struct device *dev,
 {
 	struct pci_dev *pdev = to_pci_dev(provider->owner);
 	unsigned long cache_index, cached = 0;
-	enum pci_p2pdma_map_type type;
+	enum pci_p2pdma_map_type type, ats_host = PCI_P2PDMA_MAP_UNKNOWN;
 	struct pci_p2pdma *p2pdma;
 	struct pci_dev *client;
 	bool provider_state;
@@ -1961,11 +2135,24 @@ pci_p2pdma_map_type_tlp(struct p2pdma_provider *provider, struct device *dev,
 		 pci_p2pdma_map_type_name(type), type, provider_state);
 
 	if (type == PCI_P2PDMA_MAP_UNKNOWN)
-		type = calc_map_type_and_dist(pdev, client, &dist, tlp_flags,
-					      true);
+		type = __calc_map_type_and_dist(pdev, client, &dist, tlp_flags,
+						true, &ats_host);
+	else
+		ats_host = (cached >> PCI_P2PDMA_MAP_ATS_HOST_SHIFT) & 0xf;
+
+	if (!per_mapping && (tlp_flags & PCI_P2PDMA_TLP_TRANSLATED) &&
+	    type == PCI_P2PDMA_MAP_BUS_ADDR) {
+		if (ats_host != PCI_P2PDMA_MAP_UNKNOWN) {
+			pci_dbg(client,
+				"P2PDMA ACS: provider=%s bus address withheld; ATS is enabled for the whole client\n",
+				 pci_name(pdev));
+			return ats_host;
+		}
+		return pci_p2pdma_client_map_type(pdev, client, per_mapping,
+						  tlp_flags, type);
+	}
 
-	return pci_p2pdma_client_map_type(pdev, client, per_mapping, tlp_flags,
-					  type);
+	return type;
 }
 
 /**
-- 
2.98.0.rc2.307.g244b56dba8-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944991;
	b=V/lt89QfxfSKxXKhhaYcTwI+Q9K0l/qLirOSET1CB2gBSQnbzsY8H32KGNrQL3hrINlX
	 6ptfFw3yZruB6QNvKnH7/MvlhODG/E4/A3GHdC3wEFYqiNlzFHzw4kSkVRwXNH3kFyOdV
	 osSxCJlfpWw+tf2lVM8QjslgvV/bK89Dw4Tp1Hg2318jTztecLTz3yhBFmKyfgOrOwwPS
	 EjwuD8ym80i3f5giTfoUGHS6w7Vvf3e/1UmFYTgkmx1kyLD9If2E/kmUGhwIzZC88Uuma
	 xNFgIhTPllhZQ3LYrEZtxiGAiX9rEcT6bbROh0s35CtzOYcmVlfzLxeNks1Uc79uOyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DNJewnvC8j9goBXZv2glPeyPTx3EeOO8xm1EAm1nrVI=;
	b=WArke1Np2KiHWBx3aIOePi2cv85CgV0j3OYdrr/L4vPyMI1hFuqH9ocew5D2o1007CQ8
	 SGsT/027OrcvT7Hw1GlCmZK3v7awkZ1qtb+rDPX4fzxBXLbEXkE2NWRYBPeoa2TqvmolL
	 PvbaqsjNvGI396Wx3nLLO5533bHhqrexbZqtaB6WcBPOKtSRs18zX3iIXmVzO1EXIZM9J
	 LASgmsuDVqulbJFC0JNqdBmdspCuWmc23P1LOTgCJOlByyf76PfMbgoOyJAN+ifZRb3Oy
	 RciaBifKuAyHiGKHxOxJS6ER/bapstbHD+UA+foymLp9PvstdeGKeV/jgAXZX6XdqGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q26pm/Xn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7C1606A339;
	Thu, 10 Dec 2026 23:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q26pm/Xn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29EED1F00A06;
	Thu, 10 Dec 2026 23:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944991;
	bh=DNJewnvC8j9goBXZv2glPeyPTx3EeOO8xm1EAm1nrVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q26pm/XnGUAH+vYaV+ko57qdlxdyZ5PDL0uqtcsdpy8z/Lgj5qQpnJ3yxiwzCRC60
	 /y9Ej1kylnYn0Smq7X459znQNmxHUkNXr9i+1Az2YalKuMI78XhjzSnEVRTiU3UJ/a
	 KIODAltynPf2oKJgfzI2LAu2CrwHGBCpOepoMyXcYgEcdcbTu/qK9kxNgOVpy7EzZf
	 WoShdn3gY2fmH9mvMpIi0Lbn+sCqkhgS7hamIX2NpK2A2+4Za3tnjEanum2/oxWVPr
	 BjMe8IxhGni6zDzcF57x3DYZDEjz/0w4V6y0Q2yoIB8QZldsB1n1rQy9E6VyXFBO0L
	 ZjOz4q/UtTMxg==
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
Subject: [PATCH v1 1/3] PCI/P2PDMA: Rename whitelist -> allowlist, blacklist -> denylist
Date: Thu, 10 Dec 2026 17:22:54 -0600
Message-ID: <20261210232256.2020426-2-bhelgaas@google.com>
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
 drivers/pci/p2pdma.c | 50 ++++++++++++++++++++++----------------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index 16626bbc0bf9..00b9644626da 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -1055,13 +1055,13 @@ static bool cpu_supports_p2pdma(void)
 }
 #endif /* CONFIG_X86 */
 
-static const struct pci_p2pdma_whitelist_entry {
+static const struct pci_p2pdma_allowlist_entry {
 	unsigned short vendor;
 	int device;
 	enum {
 		REQ_SAME_HOST_BRIDGE	= 1 << 0,
 	} flags;
-} pci_p2pdma_whitelist[] = {
+} pci_p2pdma_allowlist[] = {
 	/* Intel Xeon E5/Core i7 */
 	{PCI_VENDOR_ID_INTEL,	0x3c00, REQ_SAME_HOST_BRIDGE},
 	{PCI_VENDOR_ID_INTEL,	0x3c01, REQ_SAME_HOST_BRIDGE},
@@ -1111,13 +1111,13 @@ static const struct pci_p2pdma_whitelist_entry {
  * If the first device on host's root bus is either devfn 00.0 or a PCIe
  * Root Port, return it.  Otherwise return NULL.
  *
- * We often use a devfn 00.0 "host bridge" in the pci_p2pdma_whitelist[]
+ * We often use a devfn 00.0 "host bridge" in the pci_p2pdma_allowlist[]
  * (though there is no PCI/PCIe requirement for such a device).  On some
  * platforms, e.g., Intel Skylake, there is no such host bridge device, and
- * pci_p2pdma_whitelist[] may contain a Root Port at any devfn.
+ * pci_p2pdma_allowlist[] may contain a Root Port at any devfn.
  *
  * This function is similar to pci_get_slot(host->bus, 0), but it does
- * not take the pci_bus_sem lock since __host_bridge_whitelist() must not
+ * not take the pci_bus_sem lock since __host_bridge_allowlist() must not
  * sleep.
  *
  * For this to be safe, the caller should hold a reference to a device on the
@@ -1143,11 +1143,11 @@ static struct pci_dev *pci_host_bridge_dev(struct pci_host_bridge *host)
 	return NULL;
 }
 
-static bool __host_bridge_whitelist(struct pci_host_bridge *host,
+static bool __host_bridge_allowlist(struct pci_host_bridge *host,
 				    bool same_host_bridge, bool warn)
 {
 	struct pci_dev *root = pci_host_bridge_dev(host);
-	const struct pci_p2pdma_whitelist_entry *entry;
+	const struct pci_p2pdma_allowlist_entry *entry;
 	unsigned short vendor, device;
 
 	if (!root)
@@ -1156,7 +1156,7 @@ static bool __host_bridge_whitelist(struct pci_host_bridge *host,
 	vendor = root->vendor;
 	device = root->device;
 
-	for (entry = pci_p2pdma_whitelist; entry->vendor; entry++) {
+	for (entry = pci_p2pdma_allowlist; entry->vendor; entry++) {
 		if (vendor != entry->vendor)
 			continue;
 
@@ -1170,7 +1170,7 @@ static bool __host_bridge_whitelist(struct pci_host_bridge *host,
 	}
 
 	if (warn)
-		pci_warn(root, "Host bridge not in P2PDMA whitelist: %04x:%04x\n",
+		pci_warn(root, "Host bridge not in P2PDMA allowlist: %04x:%04x\n",
 			 vendor, device);
 
 	return false;
@@ -1178,19 +1178,19 @@ static bool __host_bridge_whitelist(struct pci_host_bridge *host,
 
 /*
  * If we can't find a common upstream bridge take a look at the root
- * complex and compare it to a whitelist of known good hardware.
+ * complex and compare it to an allowlist of known good hardware.
  */
-static bool host_bridge_whitelist(struct pci_dev *a, struct pci_dev *b,
+static bool host_bridge_allowlist(struct pci_dev *a, struct pci_dev *b,
 				  bool warn)
 {
 	struct pci_host_bridge *host_a = pci_find_host_bridge(a->bus);
 	struct pci_host_bridge *host_b = pci_find_host_bridge(b->bus);
 
 	if (host_a == host_b)
-		return __host_bridge_whitelist(host_a, true, warn);
+		return __host_bridge_allowlist(host_a, true, warn);
 
-	if (__host_bridge_whitelist(host_a, false, warn) &&
-	    __host_bridge_whitelist(host_b, false, warn))
+	if (__host_bridge_allowlist(host_a, false, warn) &&
+	    __host_bridge_allowlist(host_b, false, warn))
 		return true;
 
 	return false;
@@ -1271,9 +1271,9 @@ EXPORT_SYMBOL_IF_KUNIT(pci_p2pdma_map_types_unpack);
  * PCI_P2PDMA_MAP_NOT_SUPPORTED. Otherwise, return PCI_P2PDMA_MAP_BUS_ADDR.
  *
  * Any two devices that have a data path that goes through the host bridge
- * will consult a whitelist. If the host bridge is in the whitelist, return
+ * will consult an allowlist. If the host bridge is in the allowlist, return
  * PCI_P2PDMA_MAP_THRU_HOST_BRIDGE with the distance set to the number of
- * ports per above. If the device is not in the whitelist, return
+ * ports per above. If the device is not in the allowlist, return
  * PCI_P2PDMA_MAP_NOT_SUPPORTED.
  */
 VISIBLE_IF_KUNIT enum pci_p2pdma_map_type
@@ -1286,7 +1286,7 @@ calc_map_type_and_dist(struct pci_dev *provider, struct pci_dev *client,
 	struct pci_host_bridge *provider_host, *client_host;
 	struct pci_p2pdma_acs_path path = {};
 	struct pci_p2pdma *p2pdma;
-	bool cpu_p2pdma, host_whitelisted = false;
+	bool cpu_p2pdma, host_allowlisted = false;
 	bool cache_store = false;
 	bool host_fallback = false;
 	unsigned int flags;
@@ -1436,25 +1436,25 @@ calc_map_type_and_dist(struct pci_dev *provider, struct pci_dev *client,
 map_through_host_bridge:
 	cpu_p2pdma = cpu_supports_p2pdma();
 	if (!cpu_p2pdma)
-		host_whitelisted = host_bridge_whitelist(provider, client,
+		host_allowlisted = host_bridge_allowlist(provider, client,
 							  verbose);
 
 	if (verbose) {
 		provider_host = pci_find_host_bridge(provider->bus);
 		client_host = pci_find_host_bridge(client->bus);
 		pci_dbg(client,
-			"P2PDMA ACS: host fallback cpu-support=%u whitelist=%s provider-host=%s client-host=%s same-host=%u\n",
+			"P2PDMA ACS: host fallback cpu-support=%u allowlist=%s provider-host=%s client-host=%s same-host=%u\n",
 			 cpu_p2pdma,
 			 cpu_p2pdma ? "not-consulted" :
-					(host_whitelisted ? "yes" : "no"),
+					(host_allowlisted ? "yes" : "no"),
 			 provider_host ? dev_name(&provider_host->dev) : "<none>",
 			 client_host ? dev_name(&client_host->dev) : "<none>",
 			 provider_host && provider_host == client_host);
 	}
 
-	if (!cpu_p2pdma && !host_whitelisted) {
+	if (!cpu_p2pdma && !host_allowlisted) {
 		if (verbose)
-			pci_warn(client, "cannot be used for peer-to-peer DMA as the client and provider (%s) do not share an upstream bridge or whitelisted host bridge\n",
+			pci_warn(client, "cannot be used for peer-to-peer DMA as the client and provider (%s) do not share an upstream bridge or allowlisted host bridge\n",
 				 pci_name(provider));
 		for (flags = 0; flags < PCI_P2PDMA_TLP_CLASSES; flags++)
 			if (map_type[flags] == PCI_P2PDMA_MAP_THRU_HOST_BRIDGE)
@@ -1527,7 +1527,7 @@ pci_p2pdma_client_map_type(struct pci_dev *provider, struct pci_dev *client,
 		 pci_name(provider));
 
 	if (cpu_supports_p2pdma() ||
-	    host_bridge_whitelist(provider, client, false))
+	    host_bridge_allowlist(provider, client, false))
 		return PCI_P2PDMA_MAP_THRU_HOST_BRIDGE;
 
 	return PCI_P2PDMA_MAP_NOT_SUPPORTED;
@@ -1563,7 +1563,7 @@ static bool pci_p2pdma_client_per_mapping(struct pci_dev *client)
  *
  * "compatible" means the provider and the clients are either all behind
  * the same PCI root port or the host bridges connected to each of the devices
- * are listed in the 'pci_p2pdma_whitelist'. Each client is judged the way
+ * are listed in the 'pci_p2pdma_allowlist'. Each client is judged the way
  * pci_p2pdma_map_type() maps it, so one with ATS enabled for the whole device
  * also needs a host bridge that supports peer-to-peer DMA.
  */
@@ -1600,7 +1600,7 @@ int pci_p2pdma_distance_many(struct pci_dev *provider, struct device **clients,
 		if (verbose && map != type &&
 		    map == PCI_P2PDMA_MAP_NOT_SUPPORTED)
 			pci_warn(pci_client,
-				 "cannot be used for peer-to-peer DMA with %s: ATS is enabled for the whole device and the host bridge is not whitelisted\n",
+				 "cannot be used for peer-to-peer DMA with %s: ATS is enabled for the whole device and the host bridge is not allowlisted\n",
 				 pci_name(provider));
 
 		pci_dev_put(pci_client);
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701912;
	b=KGgpeMk2PrazyTH+bcda7sejbQkFf3i9VzotyxuG2BROtmhjpbSzd1ggZBsno/qi0Sl1
	 yM6dPcCBIhYJL9uwTsK0nE2wyGCJFbbbfPwHUYyPTPgQFEaeBNSZDRPV+ngdzWb2uYppj
	 tZ5kz9be3c4mW+6UxB7wKat0bhCzmiRlPWDP74kDKV4h6CGCWw0Ez5UTA5Fyp+6Hl62I5
	 dCrkjTKWq7FYV80pKymTK6j/7cFUYHQ72M6xf6EORIUuU7HVZxkud/NJAp0lcOnwbfph8
	 qqoEaq8zoUqu1+X7uVaWUYad1OBQfPQmG+FG1LZzzP04mCsvAytxqG1eRg2pVN45ubg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701912;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=3BT8zoxm9rOejlRJy+uTm8bEPOZTvvr62FGRP7f7+F0=;
	b=tluMtHs8sMjGp//lRDqjkevU+rCYDp2IrTI4tqoFGQCpPahraxiviLIFQgHYW9VupyXT
	 wYodo4ILMySjvIiBFAdkv4HSIWGrAJg8b71qVr7ucKA2ab/+gSifX0iyj9GHsjIruDlPR
	 A6oTapqD+NAT5BkrebFq0Qgy2qDjP2IQsgGwgU9XomGliAQTPZQkCeS4R4WfyvJ0h3kcQ
	 nzep4P9mmkpaR+2xM34LlhD3X60/ehceSfpAT13LGn68mCufahcu5rN0Eo3xgqXKHgeEt
	 06Euz5W+E6aQRegaybuDTsWyHlvfr7A4S1XbuVAxZm4AhmRbj5S7Cw/DFu514WpoI1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="jf/Yljbf";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAD8606A681;
	Tue,  8 Dec 2026 03:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAD8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jf/Yljbf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3B
	T8zoxm9rOejlRJy+uTm8bEPOZTvvr62FGRP7f7+F0=; b=jf/YljbfEFkFXZJjeE
	2iJr7K7llGvjvnR+JP1ulqEmXva9wrB1NB+ZiXU3kbs0B+5ku7r0AUALFn4+K1DZ
	TX/MYk/aOOLDCj/KzU6yEHxPEf8xpeN/v5dg+jpES0RNEW5nMB1NHHS6LHM8PAr0
	whUfriZrPWRJ+HIIeuqc+xA4k=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnB4WzfhdrgbdVKg--.34383S6;
	Tue, 08 Dec 2026 11:51:18 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 04/13] PCI: Add pcibios_request_resource() hook
Date: Tue,  8 Dec 2026 11:50:45 +0800
Message-ID: <20261208035054.2801415-5-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208035054.2801415-1-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgCnB4WzfhdrgbdVKg--.34383S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWUJr1kXryUur1rAF1fJFb_yoW7JF4xpF
	s7Ca9xCr48Xr1fJFs3Aw1kCFsavrsavrWaqr13Jw1fCay7ZFyxtF4UZFyUuwn8J3yDKr1Y
	qFs0yw1UWayDAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlPfdUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hZtoWsXfrbbWQAA3C

Some architectures reserve apertures that must not be claimed as device
MMIO even before the aperture is inserted into the resource tree.  Add a
weak hook that performs the request, so the architecture can serialize
the reservation check with the insertion, and use it in
pci_claim_resource() and pci_revert_fw_address().

Use the hook for BARs and bridge windows.  A downstream bridge window
that contains a reserved aperture can otherwise be restored between an
architecture's overlap scan and its resource insertion, nesting the
aperture under the window.  An architecture that needs to allow a
particular window to contain an aperture can implement the hook
accordingly.

The default implementation just calls request_resource_conflict(), so
behavior is unchanged for architectures that do not override it.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 drivers/pci/setup-res.c | 40 ++++++++++++++++++++++++++++++----------
 include/linux/pci.h     | 12 ++++++++++++
 2 files changed, 42 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 376f09630..51fe5eeaa 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -138,6 +138,7 @@ int pci_claim_resource(struct pci_dev *dev, int resource)
 	struct resource *res = &dev->resource[resource];
 	const char *res_name = pci_resource_name(dev, resource);
 	struct resource *root, *conflict;
+	int ret;
 
 	if (res->flags & IORESOURCE_UNSET) {
 		pci_info(dev, "%s %pR: can't claim; no address assigned\n",
@@ -161,12 +162,17 @@ int pci_claim_resource(struct pci_dev *dev, int resource)
 		return -EINVAL;
 	}
 
-	conflict = request_resource_conflict(root, res);
-	if (conflict) {
-		pci_info(dev, "%s %pR: can't claim; address conflict with %s %pR\n",
-			 res_name, res, conflict->name, conflict);
+	conflict = NULL;
+	ret = pcibios_request_resource(resource, root, res, &conflict);
+	if (ret) {
+		if (conflict)
+			pci_info(dev, "%s %pR: can't claim; address conflict with %s %pR\n",
+				 res_name, res, conflict->name, conflict);
+		else
+			pci_info(dev, "%s %pR: can't claim; overlaps a reserved aperture\n",
+				 res_name, res);
 		res->flags |= IORESOURCE_UNSET;
-		return -EBUSY;
+		return ret;
 	}
 
 	pci_dbg(dev, "%s %pR: claiming\n", res_name, res);
@@ -200,12 +206,21 @@ resource_size_t __weak pcibios_retrieve_fw_addr(struct pci_dev *dev, int idx)
 	return 0;
 }
 
+int __weak pcibios_request_resource(int resno, struct resource *root,
+				    struct resource *res,
+				    struct resource **conflict)
+{
+	*conflict = request_resource_conflict(root, res);
+	return *conflict ? -EBUSY : 0;
+}
+
 static int pci_revert_fw_address(struct resource *res, struct pci_dev *dev,
 		int resno, resource_size_t size)
 {
 	struct resource *root, *conflict;
 	resource_size_t fw_addr, start, end;
 	const char *res_name = pci_resource_name(dev, resno);
+	int ret;
 
 	fw_addr = pcibios_retrieve_fw_addr(dev, resno);
 	if (!fw_addr)
@@ -236,14 +251,19 @@ static int pci_revert_fw_address(struct resource *res, struct pci_dev *dev,
 	}
 
 	pci_info(dev, "%s: trying firmware assignment %pR\n", res_name, res);
-	conflict = request_resource_conflict(root, res);
-	if (conflict) {
-		pci_info(dev, "%s %pR: conflicts with %s %pR\n", res_name, res,
-			 conflict->name, conflict);
+	conflict = NULL;
+	ret = pcibios_request_resource(resno, root, res, &conflict);
+	if (ret) {
+		if (conflict)
+			pci_info(dev, "%s %pR: conflicts with %s %pR\n",
+				 res_name, res, conflict->name, conflict);
+		else
+			pci_info(dev, "%s: firmware assignment %pR overlaps a reserved aperture\n",
+				 res_name, res);
 		res->start = start;
 		res->end = end;
 		res->flags |= IORESOURCE_UNSET;
-		return -EBUSY;
+		return ret;
 	}
 	return 0;
 }
diff --git a/include/linux/pci.h b/include/linux/pci.h
index e726730c1..4ba2df86a 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1234,6 +1234,18 @@ int pcibios_alloc_resource(struct resource *root, struct resource *res,
 			   resource_size_t max, resource_size_t align,
 			   resource_alignf alignf, void *alignf_data);
 
+/*
+ * Architecture-specific versions may override this (weak).  Claim @res
+ * in @root.  Return 0 on success, or an error code with @conflict set to
+ * the conflicting resource (or NULL if the range is reserved by the
+ * architecture, e.g. ECAM on x86).  This lets arch code serialize the
+ * check and insertion against its reservations.  @resno identifies the
+ * resource, so the architecture can distinguish a device BAR from a
+ * bridge window.
+ */
+int pcibios_request_resource(int resno, struct resource *root,
+			     struct resource *res, struct resource **conflict);
+
 /* Used only when drivers/pci/setup.c is used */
 resource_size_t pcibios_align_resource(void *data, const struct resource *res,
 				       const struct resource *empty_res,
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744088;
	b=qtpnG2GyisMGHCRvbvChmPlTj+MbYCFXOs4P6HW7Powe6H7eRPkmGl8a6Tp5BLDfqlUl
	 goViAxdbJeLgLt+LPbFkEdqQflOdVbFAViZxsKm06cZYGmditpMyO80IQXQUqp7qI23P7
	 1irt92Nw6YXc9cD8x4D52DIPZ/Rx7EyD8mvA0NpZySFe8Ag/zKy+P/H8Ge3n5t3ddiZie
	 xyL5WITjpNSwnxph2wr4cI4LhONzfPprAh7qVl9Hd5y8Oj5fWVLYKLqK/eTlS8xeP2k0C
	 SdU9SAES4fjaAlWeIWQSEJQRVYnTSz+nx5wTW7FBM9kcRscCGN09ocnErVCwlp9iAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744088;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=hLJ3YTBnhMbBYcPGplvro2wO66ZVEdO86owcdYCp1Oo=;
	b=la0xfL/Z2WW/HD5VInOAG+cAXSfdzmS4acc03FK5HupMDJZP/O8hm6hLpw7QDJXBMjk5
	 7CkedSZpFPc48OtFe0B/uCOiPqtyu92HzbfOX1LX4ap3v85dzEyZsCw5oGoopv3IjKlLI
	 h2I3w40vQl6ym/wO39pTKb4E/hnqa2hm+rskA82ym6jnlMwwbaJH9v/7+7ullZurCr4uz
	 eQdyVCMIs2HuVEDmRmcVU3X6wiHc7+d6nFam7JBjB2erLkVOAWnuBz9xnn2a4Qypf1TZD
	 Dv8FBg5LwvQVp+EPLSZVYE7h5JMnMlLjqnbNqQ9AUV+VUcMnjMC4OIFO4+baHtseGeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QQ16pAgU;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B43606A695;
	Tue,  8 Dec 2026 15:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B43606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QQ16pAgU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=hL
	J3YTBnhMbBYcPGplvro2wO66ZVEdO86owcdYCp1Oo=; b=QQ16pAgUAI31VHtuOJ
	qpQBF/T7LOiCF56oOj9cCA4gYx3oYMlVzKsBl9bH9PFaSwijnwxE5HY4GAhn7ylC
	0dmd4qe57jx2qXI8Mv8RN5MXgKLmn4Pv64Y6636dlV1PJY/rguukI/wYav6TH2Yc
	harH2x/kshU9fYC3DI5DVU3pk=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC3D0NMIxhrWJcdKw--.55975S6;
	Tue, 08 Dec 2026 23:33:35 +0800 (CST)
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
Subject: [PATCH v4 04/13] PCI: Add pcibios_request_resource() hook
Date: Tue,  8 Dec 2026 23:33:01 +0800
Message-ID: <20261208153307.3326815-5-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208153307.3326815-1-hsyysy@163.com>
References: <20261208153307.3326815-1-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgC3D0NMIxhrWJcdKw--.55975S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxtryDCw17uFWDAFW7JF1UWrg_yoWxAw4xpF
	Z7Ga9xCr48Xr1fJws5Aw1kCFsa9ws2vrWaqrW3Jwn3Cay7AFyxtF4UAFyUuw15A3yDKr1Y
	qFZ0yw1UWFWDAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ul_M-UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7g+88GsYI08T-QAA3c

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
 drivers/pci/setup-bus.c | 19 ++++++++++++-------
 drivers/pci/setup-res.c | 40 ++++++++++++++++++++++++++++++----------
 include/linux/pci.h     | 12 ++++++++++++
 3 files changed, 54 insertions(+), 17 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index ed16ef7c2..4826b035f 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1461,9 +1461,10 @@ void pci_bus_size_bridges(struct pci_bus *bus)
 }
 EXPORT_SYMBOL(pci_bus_size_bridges);
 
-static void assign_fixed_resource_on_bus(struct pci_bus *b, struct resource *r)
+static void assign_fixed_resource_on_bus(struct pci_bus *b, struct resource *r,
+					 int resno)
 {
-	struct resource *parent_r;
+	struct resource *parent_r, *conflict;
 	unsigned long mask = IORESOURCE_IO | IORESOURCE_MEM |
 			     IORESOURCE_PREFETCH;
 
@@ -1471,9 +1472,12 @@ static void assign_fixed_resource_on_bus(struct pci_bus *b, struct resource *r)
 		if (!parent_r)
 			continue;
 
-		if ((r->flags & mask) == (parent_r->flags & mask) &&
-		    resource_contains(parent_r, r))
-			request_resource(parent_r, r);
+		if ((r->flags & mask) != (parent_r->flags & mask) ||
+		    !resource_contains(parent_r, r))
+			continue;
+
+		if (!pcibios_request_resource(resno, parent_r, r, &conflict))
+			return;
 	}
 }
 
@@ -1484,8 +1488,9 @@ static void assign_fixed_resource_on_bus(struct pci_bus *b, struct resource *r)
 static void pdev_assign_fixed_resources(struct pci_dev *dev)
 {
 	struct resource *r;
+	unsigned int i;
 
-	pci_dev_for_each_resource(dev, r) {
+	pci_dev_for_each_resource(dev, r, i) {
 		struct pci_bus *b;
 
 		if (resource_assigned(r) ||
@@ -1495,7 +1500,7 @@ static void pdev_assign_fixed_resources(struct pci_dev *dev)
 
 		b = dev->bus;
 		while (b && !resource_assigned(r)) {
-			assign_fixed_resource_on_bus(b, r);
+			assign_fixed_resource_on_bus(b, r, i);
 			b = b->parent;
 		}
 	}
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


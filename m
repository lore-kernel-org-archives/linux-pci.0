Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701912;
	b=pHy+36QK+TOswQ0mDNLvcKLRPhxSgKYtxhdgLZL4qwiZhBEKXVIOhcvmRwOZtBjqkWMO
	 znFs31lvtolNUeEEjZo87SQpNTxXFV1frCTnxG66FGePI9jDGirI8tyAvNbP+q+/4EW+O
	 80vMrJLV3D8Y48pi/fNE3ZAg48Zk5HNBTaMFlxL2TV/vF2vQMUnp4uu/7BX3Q81e/Y7V1
	 47t1LSOVf+iZPNxJ/sI2jAilAZAFfti45CwBqbkiPfDkC9RBzzk8P9gXI221oMQzMxv9V
	 AbKszAlVosMB3+Dy2RIeaTmRYtM6ilfa95Dfpb7ictcVVAm7X9W/mgeNmmEUDxgL6Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701912;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=8rNmQTRb9FaVhp1iCsFWJe4M8jhwnYek0lfp7VZGSXY=;
	b=htDy+L8sf7RF1Wzs43Rj8V8fMkxoJiC1C3ch9Iy62OIxjWIwMh35vAMAen6qdtlD0vaI
	 km/Dvn5zPdQXapAoDXhwqX+JJwr+30pZuh9jHGqn6lKK6SIUHCUI/aa1ZILDMCaly/7kJ
	 +06mftRTqm+T2YVJue7KRwObasMgkrJKu+Je2LVQJrDarulobqgdQWfo7PmhV4Q4Jorgy
	 XFq4o9mBUhpfz1Kw9fz0W/JCd16gkKDYdNRf7lnvr/vTso9FgF6xp2RGGoxDLT/5Y889R
	 aKYiNuwTJvEgqR4H0YyPVtKWc/ewKGNDTVO1OT6Ukt+rI082+5YDmGpHtJlqFocRTnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pujl7yYj;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B91606A338;
	Tue,  8 Dec 2026 03:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B91606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pujl7yYj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8r
	NmQTRb9FaVhp1iCsFWJe4M8jhwnYek0lfp7VZGSXY=; b=Pujl7yYjDQEPoKIm32
	Q7/3Yw+EOPwGFet9dDRX9gfyrylvWtnofUfR7I/s2mkxxLsLuUHxV2dv6n/KZqQX
	1hQCJLSFDgGEs5cXrYbM06S46eyZg7DCBqHF+RDw3t0/I/MMSxZEE+SvwcLsLRl0
	9YR1J2geclQihNriJqZE7Xf6Y=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnB4WzfhdrgbdVKg--.34383S4;
	Tue, 08 Dec 2026 11:51:17 +0800 (CST)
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
Subject: [PATCH v3 02/13] PCI: Add pcibios_alloc_resource() hook
Date: Tue,  8 Dec 2026 11:50:43 +0800
Message-ID: <20261208035054.2801415-3-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgCnB4WzfhdrgbdVKg--.34383S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFyfKF13Wr4UtF15WF45ZFb_yoW5Xry3pa
	yxCw45CFWrWF13WanIyw1DAFs3u3Wv9rW3KFW3t3s3Aay7Ja4DtFy5JFyUurWUGr4DKF17
	KFn0yr18CFWDJF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jUOz3UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hVtoWsXfrXa4wAA35

pci_bus_alloc_from_region() currently calls allocate_resource()
directly.  Add a weak pcibios_alloc_resource() so architectures can
adjust which ranges are tried, e.g., to skip an aperture that must not
be assigned to a device.

The default implementation simply calls allocate_resource(), so behavior
is unchanged for architectures that do not override it.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 drivers/pci/bus.c   | 13 +++++++++++--
 include/linux/pci.h | 11 +++++++++++
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index 0031a8de7..f7a6eef05 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -188,6 +188,15 @@ static bool pci_clip_resource_to_region(struct pci_bus *bus,
 	return true;
 }
 
+int __weak pcibios_alloc_resource(struct resource *root, struct resource *res,
+				  resource_size_t size, resource_size_t min,
+				  resource_size_t max, resource_size_t align,
+				  resource_alignf alignf, void *alignf_data)
+{
+	return allocate_resource(root, res, size, min, max, align, alignf,
+				 alignf_data);
+}
+
 static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
 		resource_size_t size, resource_size_t align,
 		resource_size_t min, unsigned long type_mask,
@@ -240,8 +249,8 @@ static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
 			continue;
 
 		/* Ok, try it out.. */
-		ret = allocate_resource(r, res, size, min_used, max,
-					align, alignf, alignf_data);
+		ret = pcibios_alloc_resource(r, res, size, min_used, max,
+					     align, alignf, alignf_data);
 		if (ret == 0)
 			return 0;
 	}
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557..e726730c1 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1223,6 +1223,17 @@ int __must_check pcibios_enable_device(struct pci_dev *, int mask);
 /* Architecture-specific versions may override this (weak) */
 char *pcibios_setup(char *str);
 
+/*
+ * Architecture-specific versions may override this (weak).  Allocate
+ * @size bytes for @res from @root within [@min, @max], using @align and
+ * @alignf.  An architecture may split the search to skip ranges that
+ * must not be assigned to devices.
+ */
+int pcibios_alloc_resource(struct resource *root, struct resource *res,
+			   resource_size_t size, resource_size_t min,
+			   resource_size_t max, resource_size_t align,
+			   resource_alignf alignf, void *alignf_data);
+
 /* Used only when drivers/pci/setup.c is used */
 resource_size_t pcibios_align_resource(void *data, const struct resource *res,
 				       const struct resource *empty_res,
-- 
2.56.1


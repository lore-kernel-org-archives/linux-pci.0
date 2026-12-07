Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637866;
	b=IEwqL2IWhXMtkjdNc9wsF6Hutfa5+ZQz7AApUtkNX6oofgKZpgfuJCo1xMUKkseO5HVM
	 V6z1nwYAT9HcolDjnanMxKd/IwHCMsmH7RNSdK6xy66s0O4uZdzGtgfXuAW90jzqCdlpO
	 YAw5qQlVLq8tE813+IwaLS3yZApbbBYmwA7OJDvW1/tXqhgow8CkBGaedAM+1J06JLW74
	 CVM4mfdWZuGnYAEVf0fHpiz6yKN7lXKAML9pehhsS9+uJhC5RppL+oDxmTrv4Gea6qLIk
	 gpzkXaHY730B9HW1YKLs7Tmu0PWqLfUEv0DbWwNUpzjxI5f0ftV74Wa+FGJxOGWzgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637866;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=IrH9batKEMc3WbQza3Wob9BaXpAvj+pCbsN1UvYFXSA=;
	b=0ARBXI2CHiF6pq/A+JajoSeh9M9hQa2c1rY22qFEl8YOemwEXI5ldB2bndFzxcyAtOYK
	 cM4d5gEd5tmakCrrY5SuYunMWiFiabkE+KxYpuJg3+tN/tqopUH5vOch7Ts9f7C6Fx0Ho
	 gRWw7xEIVIzLzg2WmHY3efCnMlpweudrrzJWZVioirlKiyHdeBN5qQhxAykiw19iDQ6Gm
	 WUs1aowBsnzPwgcAIS0M9L3hQn8+Yp40HuxicpOzKiS5Sa4kAUgr077CpYZsiZWaKImOQ
	 4CB76Ycd1hhYbv630nTLI5ZaJ3z6/l7/fUKCWBP5lrC93GuooI9ar64vOVyONLKwRGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lROK8839;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35C3606A321;
	Mon,  7 Dec 2026 10:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F35C3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lROK8839
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ir
	H9batKEMc3WbQza3Wob9BaXpAvj+pCbsN1UvYFXSA=; b=lROK8839VxD1CvzpbX
	lvZbt31NkYliqrxwyqTLFxlgV5WBazCeeNEfwyNuvKFLTLgt/+O0mXiLF6Jwvu4F
	s8F8IGZMVwodP0LgmCyU/HqXUNP9BU9KSVGTZMbXaDT1Py0Gr7nW5wrhDtZlQgoP
	jjFsoMGtiNl1IZe69FyoMTUpo=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDnN0OGhBZrs4YhKg--.23559S3;
	Mon, 07 Dec 2026 18:03:51 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] PCI: Add pcibios_alloc_resource() hook
Date: Mon,  7 Dec 2026 18:03:31 +0800
Message-ID: <20261207100335.1563974-2-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207100335.1563974-1-hsyysy@163.com>
References: <20261207100335.1563974-1-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgDnN0OGhBZrs4YhKg--.23559S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFyfKF13Wr4UtF15WF45ZFb_yoW5XF48p3
	yxCw45CFWrWF13Wan0yw4DAFs3u3Wv9rW3KFW3t3s3Aay3Ja4DtFy5JFyUWrWUGr4DKF17
	t3Z0yr18CFWDJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UiSdkUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Qei1msWhIcfvwAA3A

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
index 655ed5343..7e44f385d 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -187,6 +187,15 @@ static void pci_clip_resource_to_region(struct pci_bus *bus,
 		pcibios_bus_to_resource(bus, res, &r);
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
@@ -238,8 +247,8 @@ static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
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


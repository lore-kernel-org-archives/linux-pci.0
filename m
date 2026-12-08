Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744106;
	b=z5ODNyP66ZHcuNDgaKJgtXDoxmpt4/FRF6w4dRUH0fEFbFFJC6jcyhCCYSocDu/XMDsS
	 G3MhfeIMHC0tWYPj3NSbhDpDNSRuDvI9nHxIJCiCuVqTa8l7vQUN6if3yekDCmj3qI4XW
	 ofxcnwwspMal9ddzi4YuH1OY5OUHS+K1Svqp9TclhAipOR0fgyP+8b+53pf2AI/ICxcLQ
	 XlUk+qvW8haZblw0xJKSrUyHx9j4n+VNydL8KOldBjktuJ3n7pffNIEr2feSDiT1utCVy
	 dLQUWruFW5zwLAbn3Hog+UOi5Ay7LZH64YV1wgtjgYO7fByE0j7GhhBfsc7f89PGejQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744106;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=0HM7TBqb2Zt5MB0W1yg4IzY2G94PWazDFqJDMDb0tdQ=;
	b=fA9kyKgIjwfaDMk6Tj9uphyn6eD8PlClKSrsiZjTN7pdBt6+e4NMLYO1sNUYSnGGuAkv
	 6/h3ztF9Vz3EseuuKB/MneeGjXMDXhJRSbt4Dbt+TVkaA9+c5/qgiOnVh/kGR/7M2YbGx
	 4z/aet/3CsMJy22Lkq1Buws+VYtVy9ezw9d90susckhfxDzTCRZMA9ZhvprmDC44MN8bm
	 Dxxnn5iku+0uZ1tPE6EIqUiwI8lAxlgR92gw9SoY7sz+/IyhoflkKWtEELN049Pm2DCcG
	 uRdYvMn6kvl7X1bFhIOgEj2I8v5vKKUSO29/UXN5ENAtaR3BKv1MLHMwSR0hR9tkeqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="HlBqsw/m";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43483606A31D;
	Tue,  8 Dec 2026 15:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43483606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HlBqsw/m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0H
	M7TBqb2Zt5MB0W1yg4IzY2G94PWazDFqJDMDb0tdQ=; b=HlBqsw/mxC2aziSuEw
	fSRK0WtFnfdocRQTSluGU6LBF3jJpS/l5EpIOv/Szu8DJqMKhmFhd8OmuqpKwKwl
	ou5wVexOEBdRHIJZ/crtBmeFVlA4i27Zqx4BlG7S1J+HqpDvJD5+GDLVV/AoOqGW
	JSgKpsU8k7kFzmcaeexoAAEko=
Received: from SYPC (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCnH55wIxhrpnZ8Kg--.24172S2;
	Tue, 08 Dec 2026 23:34:08 +0800 (CST)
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
Subject: [PATCH v4 11/13] x86/PCI: Protect APEI ECAM walk with pci_mmcfg_lock
Date: Tue,  8 Dec 2026 23:33:41 +0800
Message-ID: <20261208153343.3327713-1-hsyysy@163.com>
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
X-CM-TRANSID:QCgvCgCnH55wIxhrpnZ8Kg--.24172S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrykXF1fur47Aw15Jw4kXrb_yoW8Ww4fp3
	4Y934Ykr4rXw13urs3Xr18ur1ruF4vgFyrAa17GwsrXrnxuF1FqFnxt34vqa4rZ3ykWrWY
	vFZ09FWxWF1DZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6E_iUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hDF+WsYI3AYdQAA3P

pci_mmcfg_for_each_region() walks pci_mmcfg_list through
arch_apei_filter_addr without holding pci_mmcfg_lock or an RCU read-side
critical section, so host bridge hot-remove could free a region during
the walk.

Take pci_mmcfg_lock for the whole walk.  The callback can allocate
memory, so an RCU read-side section is not an option.

Use pcibios_ecam_range() for the reported range as well.  cfg->res can
have been reset by a hotplug reallocation while the actual mapping still
uses address/start_bus/end_bus.

Fixes: d91525eb8ee6 ("ACPI, EINJ: Enhance error injection tolerance level")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 4b8ad26e4..986488864 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -689,13 +689,19 @@ static int pci_mmcfg_for_each_region(int (*func)(__u64 start, __u64 size,
 				     void *data), void *data)
 {
 	struct pci_mmcfg_region *cfg;
+	u64 start, end;
 	int rc;
 
-	if (list_empty(&pci_mmcfg_list))
-		return 0;
-
+	/*
+	 * The callback may allocate memory, so use the mutex rather than
+	 * an RCU read-side critical section.  Hot-remove takes the same
+	 * lock before it unlinks and frees a region.
+	 */
+	guard(mutex)(&pci_mmcfg_lock);
 	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
-		rc = func(cfg->res.start, resource_size(&cfg->res), data);
+		if (!pcibios_ecam_range(cfg, &start, &end))
+			continue;
+		rc = func(start, end - start + 1, data);
 		if (rc)
 			return rc;
 	}
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744073;
	b=A+iL6uIoucLogRtM39HQFsgy576jGQ3WBODUIzg1xTxpj+m5VDT+Ji3Y2iuWKi30WsDz
	 dDMZIBKGXpHQ36bS8ZikTQCJo774jyoIT+pC4H1SVAyHd2IZHQ+aGpbGW6patvY+wFpKA
	 EmAf3G+xdoXYquIVhkF657+5fC4BuwUdQrB9o22qcmDmH4YSZDM54IZIWKpcs7ToJShKH
	 Mg8wnxoDKG4JR8OVcCfkcwGR02hDE3FRjcbOb37LPT0pF5ZcpCb257uA9sTcTQf5ssmKX
	 5+OeB21ARcVZmVZJSlcjRQ2kLdYo+uNefbFeQqbGtgmLQYRcS+v+rpjfdUPxkUcmf9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744073;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=HzzRy/QFK0sfjOgvBpyjIzHVQahFqbWDHGJu8Me9jlg=;
	b=A+hUckmjESnKBj4z4BsLeSPnLyedWjwiif/F8yCo27fnZQs1nVmP+YuefKzcxLl5j25M
	 LSqs8neZJuZaiRhAGC85aRvW5kj/TtyVKy1fMjdOAyNGWs8jd6IF78v8IgMvMbnOyNMtV
	 aU7249mc/hZih1JS7bJxo58+DrwI0IrYf+jVUZzE8lQW+c9Uo0834sen6V+/y/i/NAgzq
	 ojFS5gFXGQNh+bzTh26+IIRPIT0H8J1/N2feoYu8kTEvlT9nHvSsF/bfu0rQG5LjmyHmb
	 ykLlhxypjXC07oOz70iLLetx7INfWWqhcMqYeimdmFxuSzDXAkDkD4vecFTPj97AfZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aNRh5TC8;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3956C606A6BF;
	Tue,  8 Dec 2026 15:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3956C606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aNRh5TC8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Hz
	zRy/QFK0sfjOgvBpyjIzHVQahFqbWDHGJu8Me9jlg=; b=aNRh5TC8/dH7unt54Q
	VhVcSKEJEtlhozXTaNqmTkBUbRpjez9RLDTX0vMZiLXurCC2u+1Jg8zb9tZAXMTD
	e7NTYEZdQd4ScuDyzn52agTbAZzikPXJPrVIqTXbCr/GFBmSI8bYtluZRM7cW6ct
	aXoaaqYq4MeOlRBGgNE7Lggvk=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC3D0NMIxhrWJcdKw--.55975S5;
	Tue, 08 Dec 2026 23:33:34 +0800 (CST)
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
Subject: [PATCH v4 03/13] x86/PCI: Sync ECAM resource after bus number fixup
Date: Tue,  8 Dec 2026 23:33:00 +0800
Message-ID: <20261208153307.3326815-4-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgC3D0NMIxhrWJcdKw--.55975S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF4Utr4fCw13Kr4xKFyUWrg_yoW5CF1rpF
	WSvr15Kr4UX343GFZ3tFyxZr1fuana9FW5tr43G3s3Aw4UCryIqr4UtryDtFyDXrWkXryY
	vFZ0v3yUGF4DJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jy4E_UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Q+88GsYI08FowAA3X

pci_mmcfg_check_end_bus_number() adjusts cfg->end_bus when
hostbridge-probed regions overlap, but leaves cfg->res.end and the
resource name describing the original range.  The stale resource can
cover MMIO beyond the aperture Linux actually maps, so
pci_mmcfg_late_insert_resources() and anything else looking at cfg->res
see a larger region than the hardware uses.

Recompute the resource size and name from the final bus range with
adjust_resource(), so an already-inserted cfg->res is updated under
resource_lock rather than written live, but do it after
pci_mmcfg_reject_broken().  is_mmconf_reserved() uses the
current resource size as the starting point when it halves the range to
find a firmware reservation; changing res.end before that check would
change the sizes it tries and can disable ECAM on older machines.

Fixes: 56ddf4d3cf04 ("x86/PCI: MMCONFIG: add resource to struct pci_mmcfg_region")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 44 ++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 9749820f6..cb781b520 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -680,6 +680,48 @@ static int pci_mmcfg_for_each_region(int (*func)(__u64 start, __u64 size,
 #define set_apei_filter()
 #endif
 
+/*
+ * Sync cfg->res with the bus range that will be mapped.  Do this only
+ * after pci_mmcfg_reject_broken(): is_mmconf_reserved() uses the current
+ * resource size as the starting point when it halves the range to find a
+ * firmware reservation, so changing it before that check would alter the
+ * sizes it tries.
+ */
+static void __init pci_mmcfg_sync_resources(void)
+{
+	struct pci_mmcfg_region *cfg;
+
+	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
+		resource_size_t size;
+
+		if (cfg->end_bus < cfg->start_bus)
+			continue;
+
+		size = PCI_MMCFG_BUS_OFFSET(cfg->end_bus - cfg->start_bus + 1);
+
+		/*
+		 * pci_mmcfg_reserved() may already have inserted cfg->res
+		 * (is_efi_mmio()).  Use adjust_resource() so an inserted
+		 * resource is updated under resource_lock rather than
+		 * written live.
+		 */
+		if (WARN_ON(adjust_resource(&cfg->res, cfg->res.start, size)))
+			continue;
+
+		/*
+		 * The EFI path may already have inserted cfg->res with
+		 * res.name pointing at cfg->name.  Don't rewrite a live
+		 * name buffer; that path never changes the bus range.
+		 */
+		if (cfg->res.parent)
+			continue;
+
+		snprintf(cfg->name, PCI_MMCFG_RESOURCE_NAME_LEN,
+			 "PCI ECAM %04x [bus %02x-%02x]",
+			 cfg->segment, cfg->start_bus, cfg->end_bus);
+	}
+}
+
 static void __init __pci_mmcfg_init(int early)
 {
 	pr_debug("%s(%s)\n", __func__, early ? "early" : "late");
@@ -688,6 +730,8 @@ static void __init __pci_mmcfg_init(int early)
 	if (list_empty(&pci_mmcfg_list))
 		return;
 
+	pci_mmcfg_sync_resources();
+
 	if (pcibios_last_bus < 0) {
 		const struct pci_mmcfg_region *cfg;
 
-- 
2.56.1


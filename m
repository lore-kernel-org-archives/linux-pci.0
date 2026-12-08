Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701911;
	b=d/M9Zol8V+Bn9ysItJl9E2kPW3fIDzp5SfU0bqTXVsV+liv1lGmy1FG3bhL7RlnWMN6i
	 34E1D3RhXlNu/ToOhN2Cbp+BpAOlovv41pRcwxWiZwPMnOYfrm5ceCNmfSOkbFnrhfsG9
	 ODUQgM18O+aUJyCAouP4w5C3Z9r8wyKFHIWfuLpOc4mvIb3KA12/Zmz3OY5+kCYMW34/4
	 GxcsLH3oc2YvwQDjV9MLJ82pje15ow1bP6FvDo85SPDOqoC4zO+aK6YOXouahJpRWXzSo
	 QOIekbX/A/WK76CBGJ+lFudLVvja7HoPQY3aP94GgvYCY+DDnSSfCW7oD6+Zp8XmByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701911;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=osUILeU9/dbMklPul5s5qpc3+8B0zUlXCw36gkU4hBs=;
	b=nTzd+10quS2YyonWVqMUA0TELLF9gA1zjNjA/FowVJaw/ykYUJH9Yj+rKGtm7YUWYGyD
	 X7FOZGfTewSkXimriDYNgN3FQJ+o1E/tU2ZDfQSRuJdMbZWpkpgzKTVc58f5wOTeNlkzR
	 PepwftWf3qqx3xKltLvcVBlZ7YdIxJsKQcHCbkltr9VbVjC2rTk7fKHXFkJqUpI6tCifx
	 uXHBvrniBj0fvgdKroUJMDJuk3RPXD9UoE0tMlYyjtwUyV0/o9N3eOI+89IvLdEVGh0UF
	 klUfzArlXMybVut4zPag01ASiy0fuxM6+POzrjVyY7+khY41BmMfDYtipiW6TgszOFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fcvecyaS;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E660606A33B;
	Tue,  8 Dec 2026 03:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E660606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fcvecyaS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=os
	UILeU9/dbMklPul5s5qpc3+8B0zUlXCw36gkU4hBs=; b=fcvecyaS6vLsVQp3g1
	qVcTteI6FFnbXTQKhceiinOFA346wzLMQjbwQZMXvm3YPFTq28RJHhT8bArLg9XH
	U1OwFl9yq94vsTofCg3WthCpvTSohfeJR2PLqM4O5vlFS3ydLmRd79gFtVyIwG4d
	5gTQINNsG5njlsgTrM+JU2Nj8=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnB4WzfhdrgbdVKg--.34383S5;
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
Subject: [PATCH v3 03/13] x86/PCI: Sync ECAM resource after bus number fixup
Date: Tue,  8 Dec 2026 11:50:44 +0800
Message-ID: <20261208035054.2801415-4-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgCnB4WzfhdrgbdVKg--.34383S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw47Ww4UZw18ZrWktr1UWrg_yoW5Jry3pF
	WSvr15Kr45Ww13WrsayFyxZr1fZanYgFWFyr43J3sxJw4UC34Igr4xt34DtFyUXrWkXryj
	vFZ0vrWUGFsrJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jyYLkUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7RZtoWsXfrbMlAAA3b

pci_mmcfg_check_end_bus_number() adjusts cfg->end_bus when
hostbridge-probed regions overlap, but leaves cfg->res.end and the
resource name describing the original range.  The stale resource can
cover MMIO beyond the aperture Linux actually maps, so
pci_mmcfg_late_insert_resources() and anything else looking at cfg->res
see a larger region than the hardware uses.

Recompute res.end and the resource name from the final bus range, but do
it after pci_mmcfg_reject_broken().  is_mmconf_reserved() uses the
current resource size as the starting point when it halves the range to
find a firmware reservation; changing res.end before that check would
change the sizes it tries and can disable ECAM on older machines.

Fixes: 56ddf4d3cf04 ("x86/PCI: MMCONFIG: add resource to struct pci_mmcfg_region")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 9749820f6..6c635c6b9 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -680,6 +680,29 @@ static int pci_mmcfg_for_each_region(int (*func)(__u64 start, __u64 size,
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
+		if (cfg->end_bus < cfg->start_bus)
+			continue;
+
+		resource_set_size(&cfg->res,
+				  PCI_MMCFG_BUS_OFFSET(cfg->end_bus - cfg->start_bus + 1));
+		snprintf(cfg->name, PCI_MMCFG_RESOURCE_NAME_LEN,
+			 "PCI ECAM %04x [bus %02x-%02x]",
+			 cfg->segment, cfg->start_bus, cfg->end_bus);
+	}
+}
+
 static void __init __pci_mmcfg_init(int early)
 {
 	pr_debug("%s(%s)\n", __func__, early ? "early" : "late");
@@ -688,6 +711,8 @@ static void __init __pci_mmcfg_init(int early)
 	if (list_empty(&pci_mmcfg_list))
 		return;
 
+	pci_mmcfg_sync_resources();
+
 	if (pcibios_last_bus < 0) {
 		const struct pci_mmcfg_region *cfg;
 
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637866;
	b=nwtjBEjR3MLwUDB4w7ZB/8UQGl7HmhddFBFvqHC3HElNGYmapfnPa8MuxIvpmXZGgVl/
	 Wg5/jqQe1+/b8D7ZbKYGScbUVOJdJAjpgZcfNK8Pt9vt19KmHB4+CIGDoLBksDJofzPFz
	 LXVPO63Fc9hvMwHWsNZJXrVeRsj3p6OKkqSwFbwu7bgrsM8kjUq44i6tIHT0BvJB40ymC
	 hRfHRSmdPb44sYX3vswG2a7RD41cqIAA5Nhvpku7AKDrrlWuXYbGc93CyVNVfD+JlGw+O
	 XGyMo+DRcaTrvMTr5kLdsV3s1iUDzmij74CJVYk81rFGtLtvI8ncerrM7k0OnQP35HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637866;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=laC+IdWAyyBKgREq1nQocJkk2DnCZwzZo9Y7lQcdE2U=;
	b=YkDQIMCyCSw+DtJ2ZC19uRyTPlRoUrSpxq+MQO3hdMCx6Jk0qNQbXF8wAvhhxJSJBcV4
	 /6cp7vjF81UOS0BbiwxNpMTuGPz9BBW0re/WlBRmJpKVqQIL9bauEZuGPOB36G0EtxJTj
	 SiiVQ5+NY+6ZMuMCFNqWjdQqS/lKvCRmHsybN5P9UvbogPyHoWpM5Tm4thte3DYWijauT
	 ggnIm39kmZOsiVN3+PDvwcHQ4RyGKOoPz1OkqrKxVUAI+OF2mBT7CO21h9VqK+4nlQMZB
	 KonR3tJMDh6VV7Qn/l/+NGE5WSYo9J0Hjbw6JgxBZZVlk4UHRc7pjxEQ4EpbIZpkuHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WD9u7Ut0;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4A3606A324;
	Mon,  7 Dec 2026 10:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4A3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WD9u7Ut0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=la
	C+IdWAyyBKgREq1nQocJkk2DnCZwzZo9Y7lQcdE2U=; b=WD9u7Ut0RTLgK/gq6B
	Dtg4wivgrj2GsGXDxbk84T7aYSXAVPHLcWzjwe0nzrFo2uEMXb2zSiKokHprWtVp
	9fXm703smHCKBbqkFcfC/weku0kL9qD69yNKHl1g+Cxsm9rIas6kQWQUAmaUWOsH
	MhVFfPAvkprBI4PHzahXliOdQ=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDnN0OGhBZrs4YhKg--.23559S4;
	Mon, 07 Dec 2026 18:03:52 +0800 (CST)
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
Subject: [PATCH 2/5] x86/PCI: Sync ECAM resource after bus number fixup
Date: Mon,  7 Dec 2026 18:03:32 +0800
Message-ID: <20261207100335.1563974-3-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgDnN0OGhBZrs4YhKg--.23559S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw47Ww4UZw18ZrWktr1UWrg_yoW8KF1UpF
	WSvr1rKr45W3W3WrsayFyxZr1fua9a9FWrAw17G3srJw4UC34Igr4xtFyDtFyDXrZ7XryY
	vFZ0vrWUGFsrJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jc73kUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Qij12sWhIgf3wAA3g

pci_mmcfg_check_end_bus_number() adjusts cfg->end_bus when MCFG entries
overlap, but leaves cfg->res.end and the resource name describing the
original range.  The stale resource can cover MMIO beyond the aperture
Linux actually maps, so pci_mmcfg_late_insert_resources() and anything
else looking at cfg->res see a larger region than the hardware uses.

Recompute res.end and the resource name from the final bus range, but do
it after pci_mmcfg_reject_broken().  is_mmconf_reserved() uses the
current resource size as the starting point when it halves the range to
find a firmware reservation; changing res.end before that check would
change the sizes it tries and can disable ECAM on older machines.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 9749820f6..41cf6ffbc 100644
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
+		cfg->res.end = cfg->res.start +
+			PCI_MMCFG_BUS_OFFSET(cfg->end_bus - cfg->start_bus + 1) - 1;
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


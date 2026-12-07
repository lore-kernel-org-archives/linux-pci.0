Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644563;
	b=gWQInIF0vksUBJYA8BZDOopkzoKMke7mXZgxchKP4FJCgadS+7wZpCUmr6dU6ZxtqJ0Z
	 HUMVe6dSgUXfRTBDOE6mqVSOTTKzze0gJoISrh/3to8z0Gkl0FUqpTaFPXMgEloWVRxF8
	 iDcO0aQxnaaUjdYX1ZYax1H4OnFXUyXVET+8YWXhe/crkZ/wbJlvB1X3grqeZFViyInrf
	 o2yrtev6rQh0DUPN7tb+TWjBuBpeunR3EuxbvM50EAxPvw9CuMTTShlh9WSI2Ow7y/qTp
	 hFDWBRqsu4bn4NxDVYWt9MuoBrpTxQUJM0p20ChbGIZYW6+VMrE5TddYyAGlhkdJR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644563;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=z6xFmKc+n35mSQSVLgkHTklIxut9mVXYYaX+ilZcfjo=;
	b=U31zvcbyNhKXGFN+dOiMDAnwfI1VEGwvWDAeual4Js5QZjgKaFhECV3jFT7gqyM6oN4A
	 DF+8KiPWYSS00ul5jgc7Oht51ULHJ2ZEhxOfzYSym7F3fmlGmtC4IctMo+S9efbx8N5jV
	 1HmKt9NYZz4PqCqC4UdqN0uNEYxF4nLWjTZAC2gQd5DNqvXUQAtk+CA73u1tB2qhEZ7MJ
	 NQ0TL9Nx4Q3E3hEPEvBw5sk9CjwmCkHYD9o2OiCsPAuONHyJFpzOwD8vwFWNdFGEAEMzJ
	 6/9scRNwBIqWuACkOgOEm458vGnOB28oUFHweqF+6FaJ/QF1eieRR08OoHu7chN2SKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g1Wn5yxc;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C016606A31D;
	Mon,  7 Dec 2026 11:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C016606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g1Wn5yxc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=z6
	xFmKc+n35mSQSVLgkHTklIxut9mVXYYaX+ilZcfjo=; b=g1Wn5yxcdMaBTg01JR
	ZKsskr/vRU2a0Aubfj3jLEVjcrp3JzlZNRi3MqlK70oBt8JtmWYR72qvcn4tMkT4
	E2u2takFXYtns60gsO6/icNbXKs0I4WUpPs8djYLEHjGGayud5scbJr/mDIHZKLX
	M1WIFRPfbfiCJUPfXOIOK4h4E=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD354aonhZrDhbdNA--.39806S5;
	Mon, 07 Dec 2026 19:55:24 +0800 (CST)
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
Subject: [PATCH v2 3/8] x86/PCI: Sync ECAM resource after bus number fixup
Date: Mon,  7 Dec 2026 19:54:59 +0800
Message-ID: <20261207115504.1682865-4-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207115504.1682865-1-hsyysy@163.com>
References: <20261207115504.1682865-1-hsyysy@163.com>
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
X-CM-TRANSID:_____wD354aonhZrDhbdNA--.39806S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw47Ww4UZw18ZrWktr1UWrg_yoW5JryfpF
	WSvr15Kr45W3W3WrsayFyxZr1fZana9FW5Aw47J3sxJw4UC34Sgr4xt34DtFyUXrZ7Xryj
	vFZ0vrWUGFsrJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jy5lUUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7g0zZ2sWnq3LNwAA3F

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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637866;
	b=SugpNerIYldCJHsA/MxhFQ4wnIML0YLRg1EpahN4PVvuzwvTzPbWeJH99oad6Qr2x6Yo
	 1K8wQnSZpd5jtgWdQfa+INungtKW83yMJq8fC+u6dM1hoyN0KyTpAo+jXFwKC6Z5XEW2G
	 BfSdu9GVKlfVoWyWIwD0KACVKNm1PVmQ2kcpsbhCgIapi0eVkKmuKSPHEA6o7f2h6/pjf
	 hwDRq30BHQtkc/r/IwSQmk0nlpQsb+xcR+6QFCc5VtgronOoQmt8Zgw1cvTUzrWFuBzKw
	 nVL18L909o/DdgO29JrQVnP3bC/8x8I9szdFUiOvJYaaG0vW/Yc2KERuTAsjtWH1sWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637866;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=JPzQVB/otzZXFF0JGjv+tYQOdqsnB9lgjltBHJKikdg=;
	b=o91NEwNvszj9J4te7VI74Tl584/Rkkga7Sjtuw4maR21vhIBPPbIGFQMrZGqty78o+lv
	 +r81543L2cOOX+YK6v9o1Mpy/PGNyPlNWp8bdCXYIiHgitmZSft3hZ6k1X+SWDmpcUDMD
	 S2frb6zQcCsJ8abAT5ywxcIVZgD4aW27qJnBd5CqDrWOYJD4Ya70dFY4sfHPFDeI8r8Gq
	 lsqvj9LNmFes1qtpXKHIFPJ1m3Ix6/+oeYFvvggLIXWgd19upzc/87++S1qYylNYwtEsW
	 quBDnMcl9GdNbfB5R49G5gsgTptRU33c7jb+9Y4MlKJiaow9iWC5UTj8eUBh0Z9H6TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k629dPhY;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB1D606A31D;
	Mon,  7 Dec 2026 10:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k629dPhY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=JP
	zQVB/otzZXFF0JGjv+tYQOdqsnB9lgjltBHJKikdg=; b=k629dPhYMvIvYfW4+5
	d7zKpxVfzf2bS7TgRZvvoPp4eJicoOLijtYsINU0gXPSB4TV9O0Wa9s8W9CA3B/J
	GjaO30rKkMZD4hjAu5QSaAorjMScDKITscPt9L6HVFxj811EaSTfxXz+EY5tVMgm
	Z/QVzxNNVpfuOIBV+ii7rMpxU=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDnN0OGhBZrs4YhKg--.23559S7;
	Mon, 07 Dec 2026 18:03:53 +0800 (CST)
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
Subject: [PATCH 5/5] x86/PCI: Fix ECAM hot-remove after range trimming
Date: Mon,  7 Dec 2026 18:03:35 +0800
Message-ID: <20261207100335.1563974-6-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgDnN0OGhBZrs4YhKg--.23559S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW5ZryfKrWrAw18Kr17ZFb_yoW5tr15pF
	yavw1Yyr4DXw13urs3Jryxur1ruFs2gFW5Jw4xG3Z7Zrn8CF17trsYkFyqqF95X3ykWrWq
	vFZ09rW5Grs8ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5KsUUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7gqj12sWhIou7wAA3i

pci_mmconfig_delete() matches the bus range recorded by ACPI.  If
is_mmconf_reserved() reduced cfg->end_bus when the ECAM was added,
the original range no longer matches and hot-remove returns -ENOENT.
Re-adding the same host bridge then returns -EEXIST and ACPI keeps the
old mapping.

Match a region with the same start whose (possibly reduced) range is
contained in the recorded range.

The deletion path also used release_resource(), which unlinks ECAM
without reparenting its children.  A bridge window that was nested under
ECAM during insertion is left with a parent pointer to the freed cfg.
Use remove_resource() so the children are moved back to ECAM's parent.

Finally, pci_mmcfg_for_each_region() walks the list through
arch_apei_filter_addr without holding pci_mmcfg_lock or an RCU read-side
critical section, so hot-remove could free a region during the walk.
The callback may allocate memory, so take pci_mmcfg_lock (the same lock
hot-remove uses) instead of an RCU read-side section.

Use pcibios_ecam_range() for the reported range as well.  cfg->res can
have been reset by a hotplug reallocation while the actual mapping still
uses address/start_bus/end_bus.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index f4136b046..94d5997b6 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -38,7 +38,7 @@ LIST_HEAD(pci_mmcfg_list);
 static void __init pci_mmconfig_remove(struct pci_mmcfg_region *cfg)
 {
 	if (cfg->res.parent)
-		release_resource(&cfg->res);
+		remove_resource(&cfg->res);
 	list_del(&cfg->list);
 	kfree(cfg);
 }
@@ -681,16 +681,28 @@ static int pci_mmcfg_for_each_region(int (*func)(__u64 start, __u64 size,
 				     void *data), void *data)
 {
 	struct pci_mmcfg_region *cfg;
+	u64 start, end;
 	int rc;
 
 	if (list_empty(&pci_mmcfg_list))
 		return 0;
 
+	/*
+	 * The callback may allocate memory, so use the mutex rather than
+	 * an RCU read-side critical section.  Hot-remove takes the same
+	 * lock before it unlinks and frees a region.
+	 */
+	mutex_lock(&pci_mmcfg_lock);
 	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
-		rc = func(cfg->res.start, resource_size(&cfg->res), data);
-		if (rc)
+		if (!pcibios_ecam_range(cfg, &start, &end))
+			continue;
+		rc = func(start, end - start + 1, data);
+		if (rc) {
+			mutex_unlock(&pci_mmcfg_lock);
 			return rc;
+		}
 	}
+	mutex_unlock(&pci_mmcfg_lock);
 
 	return 0;
 }
@@ -1263,12 +1275,19 @@ int pci_mmconfig_delete(u16 seg, u8 start, u8 end)
 	mutex_lock(&pci_mmcfg_lock);
 	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list)
 		if (cfg->segment == seg && cfg->start_bus == start &&
-		    cfg->end_bus == end) {
+		    cfg->end_bus <= end) {
+			/*
+			 * ACPI passes the bus range it recorded when the
+			 * ECAM was added.  is_mmconf_reserved() may have
+			 * reduced cfg->end_bus since then, so match a
+			 * region whose reduced range is contained in the
+			 * recorded range.
+			 */
 			list_del_rcu(&cfg->list);
 			synchronize_rcu();
 			pci_mmcfg_arch_unmap(cfg);
 			if (cfg->res.parent)
-				release_resource(&cfg->res);
+				remove_resource(&cfg->res);
 			mutex_unlock(&pci_mmcfg_lock);
 			kfree(cfg);
 			return 0;
-- 
2.56.1


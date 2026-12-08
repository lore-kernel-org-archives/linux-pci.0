Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744063;
	b=TgPjHKBAQrtNGTyQ+pN1bZeE0shpgT+/mwvWeTdhxbgyI3sFrdSn0oSLctpefwLlEHiW
	 Vm2/+lq0X6GRpJc42/1CLvtTzGtnnFpm4h/8Qcys+C4rO5NbpL/AZpvIa/kyb+LQz+bJM
	 HZbjmVJp1NCJTJZ3XXZayYunQwwo11QiefSWAMUZyhoM7Ysf3MP7KgZOnAaPUQPInKb2S
	 LtuKejO6YLQupqtC8AxVr+1VXhtTRMCQrbBrQU4q9PIEcVWdejbAgFvWR7/0nxcMaZc1b
	 FnvT7HCDWh5wT/evcpm0wTQJjApwK+RMSE8lNGOg2dC7U4MZzJobiLS7IGO997PTWpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744063;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=+4uD5ivjC6AB5uJ6fvwdCCSVwsDS5EkPvG7xWI12oJ0=;
	b=icA1h+DWkrD0xmdph1jzY/TEp21xyTHThIJsC6u4GNfjApDEjbVkEkEZkAV6KM66KeBW
	 TJS81pZvrk8DO2jILzpXsgrs/O2oCnskH69BA5MiXhSsVEF39lBK6Np8eeHItKQanEnTq
	 pPyOaUHlAMPsZkaPp++FeGM3/+trHU43WS/N53tXQXudJ91xi2q5DJDdBgPTIj3LSSQEo
	 81Pz6bqU3gX52ZXiZjD+j6WK1zseuTZNP34QC+x2z8OQF2TIvyeIrTZvjYCzXcoxEt/Ml
	 ZD9SZyoMC1/LDVaOMIictX8Zt1ex/U9ZQNEcAdD7i750DzYWNuCOrmdGKpiu/mDjV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IHNPKhUr;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FA260A380C;
	Tue,  8 Dec 2026 15:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FA260A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IHNPKhUr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=+4
	uD5ivjC6AB5uJ6fvwdCCSVwsDS5EkPvG7xWI12oJ0=; b=IHNPKhUrhcTZG1Rsi/
	0JmuN/gkABLkc38fjt3hFEKMClJt1wT6bgtOKq7eULoaC02PG85plWX+5A8X3ETE
	wUGH/PqFh1Ng/MisbzAfPmciI2oL/b3cZMMLOLG95jjOliIPMCaq4i7B7nll7eKE
	Ci4U4VyqJyb65f+THa7HPgVFI=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC3D0NMIxhrWJcdKw--.55975S8;
	Tue, 08 Dec 2026 23:33:36 +0800 (CST)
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
Subject: [PATCH v4 06/13] x86/PCI: Keep E820 clipping within resource_size_t
Date: Tue,  8 Dec 2026 23:33:03 +0800
Message-ID: <20261208153307.3326815-7-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgC3D0NMIxhrWJcdKw--.55975S8
X-Coremail-Antispam: 1Uf129KBjvJXoW3WFyUGry8Aw1rur45Xw43KFg_yoWfWry3pa
	1xC3yrGr4Fgr1UXrs3AF1DAF4fur409w45ta43K3s3Za1aqry2qF1UJayj9FyrG34qgF4j
	yFs0y347CFZ8JaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlNtsUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7RC98WsYI1AF4AAA3U

On 32-bit non-PAE, resource_size_t is 32 bits while E820 entries are
u64.  remove_e820_regions() passes a >4GB E820 start/end to
resource_clip(), truncating it and potentially clipping a low address.

Add e820__range_clip_resource_size_t() to skip entries entirely above
resource_size_t and clamp an entry that straddles 4GB.  Use it in both
remove_e820_regions() and pcibios_next_reserved() so the old allocator
clipping and the new splitter share the same range handling.  The new
splitter starts the E820 scan at the first entry that can overlap the
candidate and stops after the first overlapping entry, since the table
is sorted.

Also handle the case where the clamped entry covers the whole candidate
range.  resource_clip() would compute end + 1 and wrap the start back to
0.  Make resource_clip() and arch_remove_reservations() report whether
any space remains, and have __find_resource_space() skip an empty
candidate without moving full_avail.start.  This avoids both the wrap
and moving the search cursor backwards for reallocate_resource().

Fixes: 4dc2287c1805 ("x86: avoid E820 regions when allocating address space")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/include/asm/e820/api.h | 20 +++++++++++++++
 arch/x86/kernel/resource.c      | 43 ++++++++++++++++++++++++---------
 arch/x86/pci/mmconfig-shared.c  | 39 ++++++++++++++++++++++++++----
 include/linux/ioport.h          |  2 +-
 kernel/resource.c               |  6 +++--
 5 files changed, 91 insertions(+), 19 deletions(-)

diff --git a/arch/x86/include/asm/e820/api.h b/arch/x86/include/asm/e820/api.h
index bbe0c8de9..612d63a29 100644
--- a/arch/x86/include/asm/e820/api.h
+++ b/arch/x86/include/asm/e820/api.h
@@ -10,6 +10,26 @@ extern struct e820_table *e820_table_firmware;
 
 extern unsigned long pci_mem_start;
 
+/*
+ * Clamp an E820 entry to resource_size_t.  Return false if the entry is
+ * empty or entirely above the range resource_size_t can represent.
+ */
+static inline bool e820__range_clip_resource_size_t(const struct e820_entry *entry,
+						    u64 *start, u64 *end)
+{
+	u64 s = entry->addr;
+	u64 e = entry->addr + entry->size - 1;
+
+	if (!entry->size || s > (u64)(resource_size_t)-1)
+		return false;
+	if (e > (u64)(resource_size_t)-1)
+		e = (resource_size_t)-1;
+
+	*start = s;
+	*end = e;
+	return true;
+}
+
 extern bool e820__mapped_raw_any(u64 start, u64 end, enum e820_type type);
 extern bool e820__mapped_any(u64 start, u64 end, enum e820_type type);
 extern bool e820__mapped_all(u64 start, u64 end, enum e820_type type);
diff --git a/arch/x86/kernel/resource.c b/arch/x86/kernel/resource.c
index 44d4b2c53..fdedb5383 100644
--- a/arch/x86/kernel/resource.c
+++ b/arch/x86/kernel/resource.c
@@ -4,13 +4,22 @@
 #include <asm/e820/api.h>
 #include <asm/pci_x86.h>
 
-static void resource_clip(struct resource *res, resource_size_t start,
+static bool resource_clip(struct resource *res, resource_size_t start,
 			  resource_size_t end)
 {
 	resource_size_t low = 0, high = 0;
 
 	if (res->end < start || res->start > end)
-		return;		/* no conflict */
+		return true;	/* no conflict */
+
+	/*
+	 * If the whole candidate is reserved, leave it untouched and tell
+	 * the caller there is no space left.  Computing end + 1 below
+	 * would wrap to 0 when an E820 end was clamped to resource_size_t
+	 * max on 32-bit non-PAE.
+	 */
+	if (res->start >= start && res->end <= end)
+		return false;
 
 	if (res->start < start)
 		low = start - res->start;
@@ -23,9 +32,11 @@ static void resource_clip(struct resource *res, resource_size_t start,
 		res->end = start - 1;
 	else
 		res->start = end + 1;
+
+	return true;
 }
 
-static void remove_e820_regions(struct resource *avail)
+static bool remove_e820_regions(struct resource *avail)
 {
 	int i;
 	struct e820_entry *entry;
@@ -33,14 +44,19 @@ static void remove_e820_regions(struct resource *avail)
 	struct resource orig = *avail;
 
 	if (!pci_use_e820)
-		return;
+		return true;
 
 	for (i = 0; i < e820_table->nr_entries; i++) {
 		entry = &e820_table->entries[i];
-		e820_start = entry->addr;
-		e820_end = entry->addr + entry->size - 1;
+		if (!e820__range_clip_resource_size_t(entry, &e820_start,
+						      &e820_end))
+			continue;
 
-		resource_clip(avail, e820_start, e820_end);
+		if (!resource_clip(avail, e820_start, e820_end)) {
+			pr_info("resource: avoiding allocation from e820 entry [mem %#010Lx-%#010Lx]\n",
+				e820_start, e820_end);
+			return false;
+		}
 		if (orig.start != avail->start || orig.end != avail->end) {
 			pr_info("resource: avoiding allocation from e820 entry [mem %#010Lx-%#010Lx]\n",
 				e820_start, e820_end);
@@ -55,9 +71,11 @@ static void remove_e820_regions(struct resource *avail)
 			orig = *avail;
 		}
 	}
+
+	return true;
 }
 
-void arch_remove_reservations(struct resource *avail)
+bool arch_remove_reservations(struct resource *avail)
 {
 	/*
 	 * Trim out BIOS area (high 2MB) and E820 regions. We do not remove
@@ -65,8 +83,11 @@ void arch_remove_reservations(struct resource *avail)
 	 * cards requiring a memory range.
 	 */
 	if (avail->flags & IORESOURCE_MEM) {
-		resource_clip(avail, BIOS_ROM_BASE, BIOS_ROM_END);
-
-		remove_e820_regions(avail);
+		if (!resource_clip(avail, BIOS_ROM_BASE, BIOS_ROM_END))
+			return false;
+		if (!remove_e820_regions(avail))
+			return false;
 	}
+
+	return true;
 }
diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 96cbb38cf..acd2e4849 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -919,6 +919,29 @@ int pcibios_request_resource(int resno, struct resource *root,
 	return *conflict ? -EBUSY : 0;
 }
 
+/*
+ * Return the index of the first E820 entry that ends after @addr.  The
+ * table is sorted, so entries before it cannot overlap [addr, max].
+ */
+static int e820_first_entry_ending_after(u64 addr)
+{
+	int lo = 0, hi = e820_table->nr_entries;
+
+	while (lo < hi) {
+		int mid = lo + (hi - lo) / 2;
+		struct e820_entry *entry = &e820_table->entries[mid];
+
+		if (entry->addr >= addr)
+			hi = mid;
+		else if (entry->addr + entry->size <= addr)
+			lo = mid + 1;
+		else
+			hi = mid;
+	}
+
+	return lo;
+}
+
 /*
  * Find the lowest address >= start that must not be used for MMIO.
  * Besides ECAM, mirror what arch_remove_reservations() would clip from
@@ -950,20 +973,26 @@ static bool pcibios_next_reserved(u64 start, u64 max, u64 *res_start,
 	rcu_read_unlock();
 
 	if (pci_use_e820) {
-		for (i = 0; i < e820_table->nr_entries; i++) {
+		for (i = e820_first_entry_ending_after(start);
+		     i < e820_table->nr_entries; i++) {
 			struct e820_entry *entry = &e820_table->entries[i];
 
-			if (!entry->size)
+			if (!e820__range_clip_resource_size_t(entry, &s, &e))
 				continue;
-			s = entry->addr;
-			e = entry->addr + entry->size - 1;
-			if (e < start || s > max)
+			/* e820_table is sorted; later entries start higher. */
+			if (s > max)
+				break;
+			if (e > max)
+				e = max;
+			if (e < start)
 				continue;
 			if (!found || s < *res_start) {
 				*res_start = s;
 				*res_end = e;
 				found = true;
 			}
+			/* The first overlapping entry has the lowest start. */
+			break;
 		}
 	}
 
diff --git a/include/linux/ioport.h b/include/linux/ioport.h
index f7930b3df..337bfd050 100644
--- a/include/linux/ioport.h
+++ b/include/linux/ioport.h
@@ -252,7 +252,7 @@ extern struct resource *insert_resource_conflict(struct resource *parent, struct
 extern int insert_resource(struct resource *parent, struct resource *new);
 extern void insert_resource_expand_to_fit(struct resource *root, struct resource *new);
 extern int remove_resource(struct resource *old);
-extern void arch_remove_reservations(struct resource *avail);
+bool arch_remove_reservations(struct resource *avail);
 extern int allocate_resource(struct resource *root, struct resource *new,
 			     resource_size_t size, resource_size_t min,
 			     resource_size_t max, resource_size_t align,
diff --git a/kernel/resource.c b/kernel/resource.c
index 0c315c917..3c987791c 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -705,8 +705,9 @@ int region_intersects_soft_reserve(resource_size_t start, size_t size)
 }
 EXPORT_SYMBOL_GPL(region_intersects_soft_reserve);
 
-void __weak arch_remove_reservations(struct resource *avail)
+bool __weak arch_remove_reservations(struct resource *avail)
 {
+	return true;
 }
 
 static void resource_clip(struct resource *res, resource_size_t min,
@@ -749,7 +750,8 @@ static int __find_resource_space(struct resource *root, struct resource *old,
 			goto next;
 
 		resource_clip(&full_avail, constraint->min, constraint->max);
-		arch_remove_reservations(&full_avail);
+		if (!arch_remove_reservations(&full_avail))
+			goto next;
 
 		/* Check for overflow after ALIGN() */
 		avail.start = ALIGN(full_avail.start, constraint->align);
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744076;
	b=Rx210GI34xhLM7/UiVAByy8PuUdn5EWy1ZjY5CmSr+ftRaA8cxC4dlmMwYOK1V3L/Rr5
	 otBF6dFJ4LBhqLidUQmXDENwcotfoStJVhJU9EOnOaazcky9+eSyMr5nBW7Q1zNYrQUkt
	 32TmuZk9pMcTHuuTKG3JOFiTgqmgZfS6Ihefkse/p3GP8Wwxs17YG3bGvCZYmcpBduog4
	 nSKia6t9qhnllJ+qOCM/fGhqg70U0K7bcWKUmrUsBidf2kiHIyl4xOGdlb2ib+Jn0bEn1
	 3O1YXhWFEV1pjnccJwoyg0UgNTPcbUTnJKS/Mg2O12tueBKvOQNzaYVYFHue02roUkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744076;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=wAo6YZbRTP72e8VVg4779GSXu1rJtu9YVD0NQtnkxHY=;
	b=oR/hdTOclv227D09QXokEtkZ4Ysrdx8NzZmQ/el1fzDzILGEwfK6TvwXxVfIjIlWh23q
	 ZNLfo94sF7bbD283FqxnBUXGrR6Lk1F5ksc9K+abjbZ7kH/RIWr2CQ4kA3R4viRTBnAGq
	 lO6OswfqEtB/hlN3dBWeMUsg7MVp3rkd4UFWxQyecHJp70kE1gumEFBxYq/CzxCgy9v0U
	 Oiu9ytlBtTlqZc9vK7/ob3i5YaPUNii8iUf5QfWEOHRLsnaGJ+PXf4bWJTaBa1v6w9KjW
	 T7AnmLkun2UGKRpbwGXjLOwP1Ydu+pexNQtXQk8rIxHVBVDrgVK80rL3pRYJ3DR8bSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="NhJt/6Vi";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B9760A260C;
	Tue,  8 Dec 2026 15:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B9760A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NhJt/6Vi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wA
	o6YZbRTP72e8VVg4779GSXu1rJtu9YVD0NQtnkxHY=; b=NhJt/6VixHVYnyLT7I
	ccW+ndf1PH4LaVNva2tkfm28NnVZKOUSu3+SOraaPX2lrlxE63TAWSP4j4A4tgpu
	IjNBSpWcf6X5EyLDmMbOYpEnyiDec24orUKRgMSmnnQEGbwYiFfZvpj2ZooKdbTm
	s6EHXCUpenpHmFfk2bHT9dJtk=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC3D0NMIxhrWJcdKw--.55975S11;
	Tue, 08 Dec 2026 23:33:38 +0800 (CST)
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
Subject: [PATCH v4 09/13] x86/PCI: Match trimmed ECAM range on hot-remove
Date: Tue,  8 Dec 2026 23:33:06 +0800
Message-ID: <20261208153307.3326815-10-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgC3D0NMIxhrWJcdKw--.55975S11
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFWftr4kGrWrZF48KrWktFb_yoW8AFy5pF
	9xAr1Utr4qqw1rCrsFqryxuryruFs2grW8tw4xGwn3Zw15CF1jqr1Ik3W7Xr93XrZ3WrWv
	kr98C3yrZrs8AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlJPiUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hK98WsYI1IUTgAA3o

pci_mmconfig_delete() matches the bus range recorded by ACPI.  If
is_mmconf_reserved() reduced cfg->end_bus when the ECAM was added, the
original range no longer matches and hot-remove returns -ENOENT.
Re-adding the same host bridge then returns -EEXIST and ACPI keeps the
old mapping.

Match a region with the same start whose (possibly reduced) range is
contained in the recorded range.

Pass pci_mmcfg_lock_held() as the RCU list condition: the walk is
protected by pci_mmcfg_lock rather than an RCU read-side section, and
CONFIG_PROVE_RCU_LIST would otherwise warn.

Fixes: 9c95111b330d ("x86/PCI: add pci_mmconfig_insert()/delete() for PCI root bridge hotplug")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 6e1e7b5c2..4c785c47e 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -1375,9 +1375,17 @@ int pci_mmconfig_delete(u16 seg, u8 start, u8 end)
 	struct pci_mmcfg_region *cfg;
 
 	mutex_lock(&pci_mmcfg_lock);
-	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list)
+	list_for_each_entry_rcu(cfg, &pci_mmcfg_list, list,
+				pci_mmcfg_lock_held())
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
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701911;
	b=SQOAhUy/FowuPx0E9oLQLjdMjQqD1x8+nz/G3TIqTUokCQrrDRRzQwQVGPqa1bWE/uXi
	 igebGJQp0OO4c4kRngqQNpxycYddYQ9YfoBe2JDLFvKk+n/mzKoLgobCyUGLj7pBEZloA
	 Cjf+pbuf0GLQe27FD9b3dJOKV1aXe1qvudAgGP9QTXxggLMQZVp8ku/meu30ljXuyVol7
	 tY/qKefWsAPNCjTm1e1h7YhaOpzyAhFvKg2qJ2NaXnR370D5V/eaCkA5DUyecTIwJkXiH
	 eFxvJA3PGCp4/eZe6p128dAcxjEQCXXynPalipCmChaPPK3pzPd1KPllKpMFP4vQZ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701911;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=f7jOGvirucIu0UgJUDK4GS5KpFbJVQH9OFSJfoR5Jfg=;
	b=33RL0zS56yZuTigBBWDg79fHvaOp0IPgIFV/eR64AX5sAie4L0+RXnPumuF96wE+K/vS
	 Vn98LpY3c8j9DR7oxvSKoD9ClsiTHgGX2MjPOIxIjavcWdCL5RqszUtzf3DAKRe+/1lq6
	 xBAMOR3DmQCPrBd+zbtoolALfGebEUwPADW7eO/tXwwAj6oFaLXVn8CXnYRc5foLCEntv
	 /XB5rF6mgd6juwa5t7QO1XcT1TPElks6CtUPK/dG+YXOApRIKChyUgSFF3zXUWdTejxx4
	 Mfw0lAiL05KVxH2HYDEokxihiKKMjOQ0CD3V5AlTaA/E994g7PpuO5CEX8kMO07CX9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FPsLKVjt;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779F9606A31D;
	Tue,  8 Dec 2026 03:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FPsLKVjt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=f7
	jOGvirucIu0UgJUDK4GS5KpFbJVQH9OFSJfoR5Jfg=; b=FPsLKVjtKoTNW2wJbB
	+QuyQ/M6oTQBRPDD/6fon7peFWVlDPniFkt7Xfo0npF85+9tkIUpfhVIT3WurWxp
	cgDRkaF9C6sBHPtlm5872iJbnxF/kWmVM1ySdlbIQPaA1tPIYrj9HIBQ2p3LXCh+
	Jpm9QBg+O0VYUhZeNh6R/wETg=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnB4WzfhdrgbdVKg--.34383S12;
	Tue, 08 Dec 2026 11:51:22 +0800 (CST)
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
Subject: [PATCH v3 10/13] x86/PCI: Reparent ECAM children on remove
Date: Tue,  8 Dec 2026 11:50:51 +0800
Message-ID: <20261208035054.2801415-11-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgCnB4WzfhdrgbdVKg--.34383S12
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr15ZryrAr4UCryUGFy3Arb_yoW8tr4xpF
	ySva1UGr48Ww15Jw4DXFy8uFn5ZFs2gFW5Aw1fGas3u3W7AFy0vr90yFy0gr9xWrWvqFWj
	vrWYkr4UXFWDJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlAp5UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hpuomsXfrrcOQAA3l

pci_mmconfig_delete() and the init-time pci_mmconfig_remove() used
release_resource(), which unlinks ECAM without reparenting its children.
A bridge window that was nested under ECAM during insertion is left with
a parent pointer to the freed cfg.

pci_free_resources() has the same problem when a downstream bridge is
hot-removed while ECAM is nested under one of its windows: the bridge
window is unlinked without reparenting cfg->res.

Use remove_resource() in all three paths so nested resources are moved
back to the removed resource's parent instead of keeping a dangling
parent pointer.

Fixes: 9c95111b330d ("x86/PCI: add pci_mmconfig_insert()/delete() for PCI root bridge hotplug")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 9 +++++++--
 drivers/pci/remove.c           | 2 +-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 704b0cefc..0a72f1ed4 100644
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
@@ -1268,8 +1268,13 @@ int pci_mmconfig_delete(u16 seg, u8 start, u8 end)
 			list_del_rcu(&cfg->list);
 			synchronize_rcu();
 			pci_mmcfg_arch_unmap(cfg);
+			/*
+			 * Reparent any bridge window that was nested under
+			 * ECAM during insertion; release_resource() would
+			 * leave its parent pointing at freed cfg.
+			 */
 			if (cfg->res.parent)
-				release_resource(&cfg->res);
+				remove_resource(&cfg->res);
 			mutex_unlock(&pci_mmcfg_lock);
 			kfree(cfg);
 			return 0;
diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
index e711ac1d4..af980b879 100644
--- a/drivers/pci/remove.c
+++ b/drivers/pci/remove.c
@@ -13,7 +13,7 @@ static void pci_free_resources(struct pci_dev *dev)
 
 	pci_dev_for_each_resource(dev, res) {
 		if (res->parent)
-			release_resource(res);
+			remove_resource(res);
 	}
 }
 
-- 
2.56.1


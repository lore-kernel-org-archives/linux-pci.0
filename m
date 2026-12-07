Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644563;
	b=cGLHHN8R4x9Ul4Rwjd/V7llCbABWO7YR1z6LUtn0CTXxGJ/yrnbqNNcD+b7JkTLQIFKi
	 +CKW3gk2bm3uzq4FyByi5TBJy+sdUHnbOLH1P1sploTI9q08beOwW3zeJY52Kb22M5JzT
	 DT6Huc0DaaRKIvld+G1Y/er6zv8FukPEUOlxdHkq9iCPXFuu3I8ovNCckuBjfYGIXs/qZ
	 +V5PT202IUUZcHITqnPgeNM0plwE1ScFaSJtP+/QYsnDFR2gm0dDgzsRvUW17jqFhbkVF
	 dHUP0XBUJvAQ/pYUqVLCPJVkjZPR5I3LkmwqD3V1+oRbTucozXpK4FnS8Gvmu4zBA0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644563;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=q/wPb159sbR9eGzgLcZaHA450fuaKG/gTqGukR4X6So=;
	b=cu+1ZxLu4zwhPNG5uUFJMT4KMewoOSwjXbHJ3xzFm/eojRkO0GAfdo6n5gU+tMTVgNUw
	 uyAFeyxZ/YIolJOiyy3/Pg2ngAJdQ0phEqg8klXTAjLNhWBPhCZ8uyATIsBJ3IQlo+U/V
	 2Oju4o3PiV6DGpVbfGuyBA/74m7blnDUoAR/spEKgE/pjsfWdskaQAcNBHU5qBhTDIzhs
	 0Rqqxsbtb0fhh2GKW3+QSFbr72oqG8CCFS8MP6dCVFnM2qIOB4ipI0ehnGTe8XGksqDMP
	 HDuMNISYn2MAeXh3h5e5w++8haW2uU4PtTiRP2Hti4f+1f+QXqIjy4GZTsv/5SCIfDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=azJd4lJZ;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D84606A321;
	Mon,  7 Dec 2026 11:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D84606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=azJd4lJZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=q/
	wPb159sbR9eGzgLcZaHA450fuaKG/gTqGukR4X6So=; b=azJd4lJZ+TzeUm985o
	by+QczJ/YDpyZUldt4dDKkEBneLt1wpPN9pZRI73pHaR7XT1PBbPi6/NoIvcHtID
	jz9KAUBTwI+k7GQ+BKX+q0A4tif8nXTZeMZo4prL22CA2gKBHpb/Il0Lqbr4nLpb
	K4jrgnTgVgUSQsBOsTQlPq5oY=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD354aonhZrDhbdNA--.39806S9;
	Mon, 07 Dec 2026 19:55:27 +0800 (CST)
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
Subject: [PATCH v2 7/8] x86/PCI: Reparent ECAM children on remove
Date: Mon,  7 Dec 2026 19:55:03 +0800
Message-ID: <20261207115504.1682865-8-hsyysy@163.com>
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
X-CM-TRANSID:_____wD354aonhZrDhbdNA--.39806S9
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr15ZryrAFyDXF18KFyDZFb_yoW8XFy3pF
	9xZw4UGr4Uuw15Aw4DXFyxZr1rZFs2gFWrZw1fGF93Z3WUZFyIqr95KF92gr9xWFWvgFWj
	v3y5KF4UJFWDJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlLvNUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Q8zZ2sWnq+-9wAA3y

pci_mmconfig_delete() and the init-time pci_mmconfig_remove() used
release_resource(), which unlinks ECAM without reparenting its children.
A bridge window that was nested under ECAM during insertion is left with
a parent pointer to the freed cfg.

Use remove_resource() so the children are moved back to ECAM's parent.

Fixes: 9c95111b330d ("x86/PCI: add pci_mmconfig_insert()/delete() for PCI root bridge hotplug")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 1d39fc369..dd0dcd9ec 100644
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
@@ -1223,8 +1223,13 @@ int pci_mmconfig_delete(u16 seg, u8 start, u8 end)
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
-- 
2.56.1


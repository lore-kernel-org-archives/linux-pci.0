Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701916;
	b=xCClEs0YFYjhQ+PDw3VNdhetBRzr/x9BNaQ7lutBAWaq0lbI1U6NOBMxksQoF/ft8jUf
	 0NyrbPm2FDPtznqJEagW0Yv3sDzYTJ1quAPnUWd+Bl6+7zSCZLCJBMti+pULxryK2EfHc
	 vDjX+YUhyNVsUb80k1z+pStoR7tl0r5iJOGGnJRZ4yLu1zc/Bc3DWYUhew8756WVC/3V3
	 ewJOYZPpwP+/nMdKZ4AHnkxGTRJes4NKV5jAdQiuSdjx7PoU3RyNp2Qx+uXGpmkLg96V0
	 Y/F+vcIEBtdtiRlwCczxnhASEQlfJSvPbqd3hb6yKEwR2iDAX+eRdFGGx5C52BQk3xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701916;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=AqB7/Pc6qP/8+7txdag5JLa8jLaE5AhJvDUFfT2yw/o=;
	b=JJhQwwyU9lPuSoi+sxHlwLH5hnWTdTKIO1GM9HJrts9IZfUV7PChmkg/yLnyvbrXBgMN
	 5pfGnbgPAi/4NmriHj2gcY/vNXD6YGJgi+8BKoIkK0cNpQE5UNJSH+gfga0sr1aIOmkQX
	 UZrgTZEN3CFu870GP9ytUX393iHPsxSzKw/lSFYDZpjhetdn7mymUVmN52A9wj4BU7BLj
	 1jk2h7DAiR1vZWhAm4ldVqHAvjTas2shks5GpRr7ZeDk9Dof8pNEmFHtIcUnrMGiPt0AR
	 TK8oLejhAsIyUZs7MO7nDhkd165Tvktw0aDVPb/fTXZHdeKsCfh1AQJ7xI95904luyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="EBSQKL/F";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423A360A2605;
	Tue,  8 Dec 2026 03:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 423A360A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EBSQKL/F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Aq
	B7/Pc6qP/8+7txdag5JLa8jLaE5AhJvDUFfT2yw/o=; b=EBSQKL/FI6GwiZRAMX
	2uD1UiVqNRo4w+Tro4T9tYm99XYRZKp2fhwj4LVMdjABO3pn+s2q0nBDt90NAykx
	UTeuxBzzh/QW1F04mTlmz+RgRIDmZke7s1WcKPC6WxpCuoF0DOUX+I4xcGJGL7Hc
	BugZfxzh8zJnVBdeX2aPJ5YUQ=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnB4WzfhdrgbdVKg--.34383S11;
	Tue, 08 Dec 2026 11:51:21 +0800 (CST)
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
Subject: [PATCH v3 09/13] x86/PCI: Match trimmed ECAM range on hot-remove
Date: Tue,  8 Dec 2026 11:50:50 +0800
Message-ID: <20261208035054.2801415-10-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgCnB4WzfhdrgbdVKg--.34383S11
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFWftr4kGrWrZF48KrWktFb_yoW8AFy5pF
	9xAr1Utr4qqw1rCrs2qryxuryruFn2grW8tw4xGwn3Zw15CF1Yqr10k3WxXr93XrZ3WrWv
	9r98C3yrArs8AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlfO7UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hluomsXfrncCgAA3W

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
index 8a8b1509c..704b0cefc 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -1254,9 +1254,17 @@ int pci_mmconfig_delete(u16 seg, u8 start, u8 end)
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


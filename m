Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644563;
	b=sWP7PjcLNPZRE1xUYmvvEoJ7P+cMiiQKheDiD+tLBxcDSQclMQe7Q1e6h5lK6WEQmU5r
	 zI+Pn0xgNAEAw12oc0sxapU3Kem9ItYg3hlIkHJHf43brgqY6xFIiXzj66jQvpEwL4h5l
	 H/n36yAgxPzjwbT62yTw5XgOpHlKDa2loM/PNUlZ2CnTS8rRcqOF2ztbXwUUnzZ3PEHEn
	 OFCoHdxHN7AawR0rbciZr8XCWihR4DxFyJa0E6UxhVvd2lWh3e8oAibR449ThPVGfHjjA
	 WRo0ih2/oBHMxtz3ugf3oHBQLR+Ndm7Bdgjrk23qVeAYWbp8zPfZJrZm/+EtAonmOEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644563;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=+KbOu8UtVQsYx7FhmnG45DzXveIQhCbmecPH0roedm8=;
	b=fTeqCs6pjTzGo73Ce++T86jZblCmELrPinpIHKbTjXaSKhzjB7JsEvs0/4PMRzZvSb9i
	 4aaS2hIM5kopylMKakFmq9sPA84rpjkvmapVwBNnWrwQNrUzFWxfsfbe5ZWoY5US6w5Be
	 WyEb5bh2U8+B4Fg8alZHyXwUIy0DNMCBgwqiDcAMNG3S1FE0e0Oo7mzOV0tsHT/x5TkO+
	 /OHgI8ZWmGPo8yibv28A3CQ4KarmmipDCTi8SsVwk94jzBKCImYDAViasaHCAxTkzJfNU
	 UNo1X+T9d/QLCNOJsj3eUJwdD4uJ2qB0NwKuR94WCE/aQGnKaYReA1cbgp6sxM1QaBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QtHIZqIx;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD5F606A322;
	Mon,  7 Dec 2026 11:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QtHIZqIx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=+K
	bOu8UtVQsYx7FhmnG45DzXveIQhCbmecPH0roedm8=; b=QtHIZqIxIsxcyWCHcb
	49z4WSraXqdTDL9lpkcgLW+rL+bKAK6bXs9LliwmHVbjbp0xMPS0TcRlrhkNFLc7
	JQmFiUWsbDBlBRrDXnSFwO8UM6Y4ZcDyQ+il2mi8OVXwJiGBakSzRdu0Ihc9lHeP
	OLwiqgVrlgOpiI6auDJdyuq5Q=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD354aonhZrDhbdNA--.39806S8;
	Mon, 07 Dec 2026 19:55:26 +0800 (CST)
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
Subject: [PATCH v2 6/8] x86/PCI: Match trimmed ECAM range on hot-remove
Date: Mon,  7 Dec 2026 19:55:02 +0800
Message-ID: <20261207115504.1682865-7-hsyysy@163.com>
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
X-CM-TRANSID:_____wD354aonhZrDhbdNA--.39806S8
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFWftr4kGrWrZF48KrWktFb_yoW8Gw4kpF
	9rAr1Utw4qqw1rArZFqr1xuryruFs2grWrtw4xG3s7Zw15ZFyaqr18K3W7Xr9IqrZ3WrWv
	kF90k3y8Jrs8JaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UltCcUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Q4zZ2sWnq6-6AAA3t

pci_mmconfig_delete() matches the bus range recorded by ACPI.  If
is_mmconf_reserved() reduced cfg->end_bus when the ECAM was added, the
original range no longer matches and hot-remove returns -ENOENT.
Re-adding the same host bridge then returns -EEXIST and ACPI keeps the
old mapping.

Match a region with the same start whose (possibly reduced) range is
contained in the recorded range.

Fixes: 9c95111b330d ("x86/PCI: add pci_mmconfig_insert()/delete() for PCI root bridge hotplug")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index c693ccb9b..1d39fc369 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -1212,7 +1212,14 @@ int pci_mmconfig_delete(u16 seg, u8 start, u8 end)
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
-- 
2.56.1


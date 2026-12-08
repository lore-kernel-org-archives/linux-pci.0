Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701937;
	b=DjO4lijDV/quyd9hsjjgK3xRTGB81L25qVAElpEQOP2P/b1TEyJPUSjrU8+yZRp3u4nZ
	 rquibx/q3sjefrIuljiIRMIC73NSVElYCOMNxuyvYkBzm0t09Cm7ZLFsmn0qW0vHy+rCc
	 T6ord5mCRHYd+KevUzy05eVx5PNwiAuVSEcObx3VF5O9bcYqwIcIhojaFO8P7tml+Qs+U
	 HxdyWWTQkueM+p+5p6xq6LgtP1HTl6i9W/eeqlnnfxCEBR8qV+afrerrLEQ1Fkeie8FIL
	 FcaAa/mMvDXwh7ZENXDc8muLYSLBL18oRE6D8wwkgqSIU2THAGFsBkXC5XAdJlxqg9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701937;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=QlsLgyNbUQLAq7Q7ZPqfUm7p0o7mTVPNU95g3HIFuzs=;
	b=BYCsRJIiZoxmunDmuOzHYB3Z+LVpNO7y/lvdpbmLQLwylipvZioJj51HTGstp/qsu23v
	 p8JxnrsVmCeb4giSaL6qpPSMuWtmo5NxCZ3+WdyXInWyCiNDCemYyAcvQ9LfRR7qosRVa
	 V2VZDm8WDs+XFFhNKce3EqPXHePVaOuRLrEkmlyT9+kgKNvyQO9px74/UZiHYIGWs0xEo
	 8awhj7FrrprwFvIKIf82vyykWJA2ddajzdF3B2KVamLObDwntXdVbzbAVlvkpWreeKk4R
	 tjBdFN/1HWigRbJj/7+uvY9gUxNSWI7Jwc1cDLiG6+BfTWeJQlR7oLZsIsPZtL1gNYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PKUVQTAf;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67E1606A31D;
	Tue,  8 Dec 2026 03:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A67E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PKUVQTAf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ql
	sLgyNbUQLAq7Q7ZPqfUm7p0o7mTVPNU95g3HIFuzs=; b=PKUVQTAfT787FKsRjR
	bSZfgvCbCeX6hjBab2KnJ8Vuk0io0iDg425Dvc5J/iTFjaQNPuOdloAuHAgPO1Ga
	7WNolXWJVgX2SIZ3VonuAheeVp8By4HTAxr+B4gpd0fnZOdyH8rAAuW1A0Qi1Gr1
	6UxUq1pGLoRbyb/kAITr+nGeI=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgB3Q3XVfhdrw85VKg--.31753S2;
	Tue, 08 Dec 2026 11:51:50 +0800 (CST)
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
Subject: [PATCH v3 11/13] x86/PCI: Protect APEI ECAM walk with pci_mmcfg_lock
Date: Tue,  8 Dec 2026 11:51:26 +0800
Message-ID: <20261208035128.2801816-1-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgB3Q3XVfhdrw85VKg--.31753S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrykXF1fur47Aw15Jw4kXrb_yoW8Ww4fpr
	yY9ryYkr4rXw13urs3Xr18ur4ruFs2gFyrJa1xGwsrXrnxu3WFqFnrtryvqasav3ykurWY
	vFyq9FWxWF1DZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6E_iUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hZ1qWsXftbjWQAA3K

pci_mmcfg_for_each_region() walks pci_mmcfg_list through
arch_apei_filter_addr without holding pci_mmcfg_lock or an RCU read-side
critical section, so host bridge hot-remove could free a region during
the walk.

Take pci_mmcfg_lock for the whole walk.  The callback can allocate
memory, so an RCU read-side section is not an option.

Use pcibios_ecam_range() for the reported range as well.  cfg->res can
have been reset by a hotplug reallocation while the actual mapping still
uses address/start_bus/end_bus.

Fixes: d91525eb8ee6 ("ACPI, EINJ: Enhance error injection tolerance level")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 arch/x86/pci/mmconfig-shared.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index 0a72f1ed4..e1ed41fb0 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -681,13 +681,19 @@ static int pci_mmcfg_for_each_region(int (*func)(__u64 start, __u64 size,
 				     void *data), void *data)
 {
 	struct pci_mmcfg_region *cfg;
+	u64 start, end;
 	int rc;
 
-	if (list_empty(&pci_mmcfg_list))
-		return 0;
-
+	/*
+	 * The callback may allocate memory, so use the mutex rather than
+	 * an RCU read-side critical section.  Hot-remove takes the same
+	 * lock before it unlinks and frees a region.
+	 */
+	guard(mutex)(&pci_mmcfg_lock);
 	list_for_each_entry(cfg, &pci_mmcfg_list, list) {
-		rc = func(cfg->res.start, resource_size(&cfg->res), data);
+		if (!pcibios_ecam_range(cfg, &start, &end))
+			continue;
+		rc = func(start, end - start + 1, data);
 		if (rc)
 			return rc;
 	}
-- 
2.56.1


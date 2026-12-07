Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644566;
	b=sS508jm38VeanVTXTl65e+gA7FOpFL7dc910+Q/S3LvLGANpebYqCYNvD+3wYae1UXMk
	 ogMUm9/8qa2VZfKqHAyNyKKEdhMruAd0hSLZbjx3qQUqMGi6W58I7HB+iyZWUXwSSXJZg
	 QVvA2lFjkLxeAd4FqSj4ecLljYoPocnK7M5l/VettuFWfr39fQwMbdU2J1H3ulgcMqGF9
	 qRG82Q0KS/LXQK4U8S4JeBf+8Pit6N8vXJA9q3VIDqmshETgpTfn/V5fsL9xH7fdtOjMg
	 CqQRjj+VNYCqfuWb/UVpZRWOrWH/b+k0oIkuZ1Ri4/H9n+valeANj1wGofDMN3ZuEzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644566;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=RT/cMVAIZUJEaWmNYXAdiM9VlFPABno2hMwJpFC8jOU=;
	b=0KTW1sACHxj1xZctkdgCB8SJaA0COELOplY96PaUlg++7l09sKNcAWg3e9oUZON1+S/u
	 yU9FmZRiKhmMX4wVpa/vj1m65DS6ztQ8z3hIduiBk7vb2rPTm7EfbOS42AR7ffvGFc6LB
	 kNO9v0B1jQFfoPjTcxlmo/TVm8sg5FFOmnSQL4eMWkRH8y7s8uOLL3bHgFMMV6Rxv0OKs
	 H24olfjwp+Wl7N0/N+YoNazqRDfIH6WXzM7I7tg0QJRcjaWBo5EFefbaE+/o1jvgmx4rk
	 UiTl93f5FWNLhlfB7k7KnF3df+zxPzVCVNv8YWQ+k4Z3cu6EGvtDwi8cJ++HV56WKoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NL5grUpL;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D33606A333;
	Mon,  7 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D33606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NL5grUpL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=RT
	/cMVAIZUJEaWmNYXAdiM9VlFPABno2hMwJpFC8jOU=; b=NL5grUpLidYLdaDSIE
	ZzUu5A6l/eD6TsHm1SHhlBRXykc9GIa+WmW3RCJCCbsCBzyxT73mJQhMm8Fh0BxQ
	uu90Qdtz54thPt2gZkUURiC9+GxT2P4oUog5P3N2Ky2phMoWAOgCxfDi9LDoz9m9
	4tzkQFxs3OoegTI4fn15gfi+M=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD354aonhZrDhbdNA--.39806S10;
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
Subject: [PATCH v2 8/8] x86/PCI: Protect APEI ECAM walk with pci_mmcfg_lock
Date: Mon,  7 Dec 2026 19:55:04 +0800
Message-ID: <20261207115504.1682865-9-hsyysy@163.com>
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
X-CM-TRANSID:_____wD354aonhZrDhbdNA--.39806S10
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrykXF1fur47Ar4DWFy5twb_yoW8Aw15p3
	4Y9ryYyr4rXw13urs3Xr18ur4ruan2gFyrJa1xGws7Zrn8u3WxtFnrtryvqasYv3ykWrWY
	vFyq9FZ7WFn8ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlLvNUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Q8zZ2sWnq-ADAAA32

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
 arch/x86/pci/mmconfig-shared.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/arch/x86/pci/mmconfig-shared.c b/arch/x86/pci/mmconfig-shared.c
index dd0dcd9ec..f21c3dbdd 100644
--- a/arch/x86/pci/mmconfig-shared.c
+++ b/arch/x86/pci/mmconfig-shared.c
@@ -681,16 +681,25 @@ static int pci_mmcfg_for_each_region(int (*func)(__u64 start, __u64 size,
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
-- 
2.56.1


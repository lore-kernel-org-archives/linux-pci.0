Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744069;
	b=BKFY1q9QvNWVlnSh8RYplVoezELCoQcpygMDZZ2IdypysOKY7646Vi5CS4ly3jfA/k6m
	 a9ULiIKDJ1xEvEtdUUBC5RYuiEo2aDFMbgm9ECrZt2Ma1i3DfZdjhdc6wfDZWZDHe/8BX
	 o5u6A28QKyqY1yermNz85Mzn+5l/dVZmik4zXmpf2xo8yAuKKYbFEZz8vjQrFmsn1XzAs
	 cnPUBSvkyyjIyC7Hm3sF+ygB3/Ns4HfUDxbsVqKNyx1CxcX4ic0kmZkW6MBaeck5yxdMS
	 exhUp0IqyvbAIOHQa22pUh/Jl9Vg/XH71kyqTAbgogN7VTEB1Z5TuEhkOFp7YfC0Pcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744069;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=H+WE8Rl+DRX7f/C/oJov0ter4pfm98qVl5hUPGQ6C8o=;
	b=RnMNFIEnaQMhD3EJ9HO87RVaNUJLBOYslhjJOnuLhDTQdAeOpY/TJRl0AXlb8JG+bz5O
	 APnOPgy+32zZLyVbwcxJiytoZ7c+SCZq1Ggtncual9H/NbxqdzpjjTCIjECvOwJc9tBqT
	 Gd/MaRQgcqGWASzVCKBNmCOsK2pJpRLev3k+jUH/pvX3eaKk7GwpDOdBiXA3gnL2D3NvW
	 h3/6iZBDRZ1rNcaSeu0QBpD02A+EqA9KreUv6GUhaZr7asujDGIqS1yJEIqKKhykYyoxI
	 mAOkBCpCtPEAZmXlWkbtDnIFOoiIxtcMRhNKb721sDqNm9tfa+xWy5b6BTfowErZ02g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KivJPg9z;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81CB606A680;
	Tue,  8 Dec 2026 15:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81CB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KivJPg9z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=H+
	WE8Rl+DRX7f/C/oJov0ter4pfm98qVl5hUPGQ6C8o=; b=KivJPg9z4mrJGo5Cz7
	LR9C0ZIrsEH5UFU8AL7B6FNY+6j+fIb6aj7A7D/tT9/j4SVWx2Ga84HVEdk0uPCx
	P7kLTI00DLXUiv/ImcfSmfchZzfE6jPotBcz0Xw8F7YWFzQObmDVxPC5AtQJSZ5l
	tE5UVM5KtPXW8I1DIFzG3rb9s=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC3D0NMIxhrWJcdKw--.55975S3;
	Tue, 08 Dec 2026 23:33:33 +0800 (CST)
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
Subject: [PATCH v4 01/13] PCI: Avoid underflow when clipping a resource to a region
Date: Tue,  8 Dec 2026 23:32:58 +0800
Message-ID: <20261208153307.3326815-2-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgC3D0NMIxhrWJcdKw--.55975S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7CF1fZryDWr1fWFW5GFWxWFg_yoW8Zr48p3
	yfJay8Cr4fXr1xua1vqa4UZFZIva4vvrW3KrW7J3s3Za1UJryUtFy8J34UtF15G392gF12
	yr90yr17GasFyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2q2NUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Q288GsYI00FdwAA3D

pci_clip_resource_to_region() represented a resource that does not
intersect the requested region as [start, start - 1].  If start is zero,
start - 1 wraps to the maximum resource_size_t, so the resulting range is
[0, U64_MAX] rather than empty; the caller then uses that value as max.

Make the helper return false when there is no intersection and skip the
resource in the caller.  This matches resource_intersection() and avoids
constructing an invalid range.

Fixes: f75b99d5a77d ("PCI: Enforce bus address limits in resource allocation")
Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 drivers/pci/bus.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index 655ed5343..0031a8de7 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -169,7 +169,7 @@ static struct pci_bus_region pci_high = {(pci_bus_addr_t) 0x100000000ULL,
  * addresses of resources we allocate, e.g., we may need a resource that
  * can be mapped by a 32-bit BAR.
  */
-static void pci_clip_resource_to_region(struct pci_bus *bus,
+static bool pci_clip_resource_to_region(struct pci_bus *bus,
 					struct resource *res,
 					struct pci_bus_region *region)
 {
@@ -182,9 +182,10 @@ static void pci_clip_resource_to_region(struct pci_bus *bus,
 		r.end = region->end;
 
 	if (r.end < r.start)
-		res->end = res->start - 1;
-	else
-		pcibios_bus_to_resource(bus, res, &r);
+		return false;
+
+	pcibios_bus_to_resource(bus, res, &r);
+	return true;
 }
 
 static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
@@ -220,7 +221,8 @@ static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
 			continue;
 
 		avail = *r;
-		pci_clip_resource_to_region(bus, &avail, region);
+		if (!pci_clip_resource_to_region(bus, &avail, region))
+			continue;
 
 		/*
 		 * "min" is typically PCIBIOS_MIN_IO or PCIBIOS_MIN_MEM to
-- 
2.56.1


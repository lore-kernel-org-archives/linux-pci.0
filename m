Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701911;
	b=rGt2+ba9xGuydP4BuwoJZwIptZhTlYdMNGw3N2fusOBhBbqfvvOYly9QV+sIg6tvVvj1
	 hkJ4M3HSM3pPYFoPUGgWF2BfsmBYuxgBzMY/NgVAu+qrLhvlU6j3UZQ7Vu6en+OyxIsmz
	 AyZEeAj0qkIjzsED5aD7Sx5xBr9/xv2kv/JE2GvS+VXmLSs0WOmOf1VZFvQjVX7eWWNpV
	 SCXNs2+AbeQqgahAbSOqXFxzf3MuOaULNgHgKrtZa3CKzvgiE+6n4pOZtDTk2RECy4dAG
	 iQ49UO0ckPF3/W3DEfXILSjyOkGk1cBdrw5Fq2nMhtwHc3b2bXVaPOSeAwPDNmHPvvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701911;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=H+WE8Rl+DRX7f/C/oJov0ter4pfm98qVl5hUPGQ6C8o=;
	b=QgtNTSDDediHmS4qkS24vL/cHre3TS9f/xaoyf2O/wwq/kY/crimxPo/6TOjekScbc2X
	 XJj8TFLomtT3rS+9ng7IcVYE/HsagYnEqb59lTlpXsvKYBVup2xgCVkwY4H+PdvXZWnp4
	 NMPtuPc6DIMVPHZaMNSjoiJbdrP7/68Bsh6EnxVhz3NU4Pmz0IWtZoJ3yDYqPj4qccwrV
	 WVID2O+WvuZQKAN4R2kaDvuvlfkZXaw3hil594psLYLvtPXjbVnM6eXDQJPtefqRnD+Pb
	 S/EWgTt558GzF5x7sjrHbMGMh18FjQOFYNtiOPO3d3YlKUOxv7cSCYuB/mzONQVaBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O0iz48Bv;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E67F606A33C;
	Tue,  8 Dec 2026 03:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E67F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O0iz48Bv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=H+
	WE8Rl+DRX7f/C/oJov0ter4pfm98qVl5hUPGQ6C8o=; b=O0iz48BvApTelh23Fu
	WYremtFWiSDJ8Pi6Ms6Q72bMAfQ5po2nOtm4sLNaLnyrUFE/nWVdJeLvPOVF+0Iu
	rVbVvtGN1g7SLXumd3E50Rk3lgmft0rq5O3Oiz98MlX6NNYcQ9qcTFj+3w2VKy4l
	UTVl8UdmuYrMXL/wm4xY5dLiE=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnB4WzfhdrgbdVKg--.34383S3;
	Tue, 08 Dec 2026 11:51:16 +0800 (CST)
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
Subject: [PATCH v3 01/13] PCI: Avoid underflow when clipping a resource to a region
Date: Tue,  8 Dec 2026 11:50:42 +0800
Message-ID: <20261208035054.2801415-2-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgCnB4WzfhdrgbdVKg--.34383S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7CF1fZryDWr1fWFW5GFWxWFg_yoW8Zr48p3
	yfJay8Cr4fXr1xua1vqa4UZFZIva4vvrW3KrW7J3s3Za1UJryUtFy8J34UtF15G392gF12
	yr90yr17GasFyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2VbgUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7RRtoWsXfrTMMgAA39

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


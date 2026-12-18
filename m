Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608954;
	b=X141BguPqL9AbbauG0omfWWCWpT5QlRtwuGzqFfUzSZanE0QbtV9qy7aa3q70Lm/8beE
	 HoSb6PblqJQu6rrwRYBINxBrkRjkIcvFgHWDnv/F7DAuzgcKkKsjSDevbH/daXYwk3fp+
	 RXbDfLnirmzLQ3muWzAXhi9AgixLde+WdYLaB9R5LJcQZotmbLlO45w1a/x79pv29UFzP
	 wDk6u65DGrWY1BvfZpKm7Ld/dY1DM6T2mYy8QKIVWXL3Ixs0QllAVaEkhYHBWiTbGP14O
	 vs1K8x1+XV+4pVCS5hQue6Y9oCy+F4QACkfbZ3XqjfhBtREGG0UPsBP4MzbjzjZQw5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608954;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=n21dBLDFBTaZ65uUBbguGN8GKOKzl0Uqw5Dz++447js=;
	b=jOEu+2BBWVY4uptM5bMHU25cEEZUz2eSvPtA8KJKRXxcqQTtyuYqoSOXmm02RIvH4aXa
	 h/+8HhILNgKDXlA5HWpSktxdSJZ5+0Rms8PAVJlLscnG5KQfgchKjRGFPIm3T+MGyu3Cv
	 sCippT+Ok0LOslV3A4POj+EEtXHCQbLlRWM53KiDDeC+VQXqcyTPIqNzkeowF0t4JapbU
	 AfF1bvlxsrLVHkSXN7Zx02uU/flkPUG6/ihCJgScasqVDoudp0Omqhifks4zOW5PzDaAN
	 ckTyjVhZX8XviKxfZy1kxvumZ3pWuay6LqHI1kq05A3plQCROP8twQ+CfKL/+3DAkAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="g3bVc5/a";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC0A606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 15:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC0A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g3bVc5/a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=n2
	1dBLDFBTaZ65uUBbguGN8GKOKzl0Uqw5Dz++447js=; b=g3bVc5/a8i1w9EsF9C
	XE+24fxjynbpNfOtAt7K/Y8dO/FFRY66dd+nRtYNljKJMSpzZMFEKaWLODbkCxpq
	P1kuoBIAFpJNPbpjxr8beERf5uSQUfLJFe3qVeGe5DVn1iON4DLZTT9zEj0FVWI4
	8NgDK2obRGd/jBIOB6YWzPKCE=
Received: from zhb.. (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDn757kVSVrUfQJOw--.986S2;
	Fri, 18 Dec 2026 23:48:52 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	Hans Zhang <18255117159@163.com>
Subject: [PATCH] PCI: of_property: Remove dead IORESOURCE_MEM_64 check
Date: Fri, 18 Dec 2026 23:48:42 +0800
Message-Id: <20261218154842.29811-1-18255117159@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDn757kVSVrUfQJOw--.986S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF17Kr4rAryxtw1kCr4xCrg_yoWkKFb_ua
	4v9w17Jr4DWryYkr1fJr43ArZFq3Z3WFZ2gFZ7tasIya43Xr1DCasavF93t3yIkFnxXFyv
	vryUArn8AwnrujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUb5xhDUUUUU==
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6wSyVmslVeRMmQAA3h

resource_type() returns res->flags & IORESOURCE_TYPE_BITS (0x1f00),
which cannot contain IORESOURCE_MEM_64 (0x00100000).  The second
condition is therefore always false, making it dead code.

IORESOURCE_MEM_64 is a modifier flag set together with IORESOURCE_MEM,
so a 64-bit memory resource already matches the IORESOURCE_MEM check.
The first condition alone selects every memory range, so removing the
dead condition does not change behavior.

Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/pci/of_property.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
index 5dc36bdcdac3..3b6aae86d373 100644
--- a/drivers/pci/of_property.c
+++ b/drivers/pci/of_property.c
@@ -412,8 +412,7 @@ int of_pci_add_properties(struct pci_dev *pdev, struct of_changeset *ocs,
 
 static bool of_pci_is_range_resource(const struct resource *res, u32 *flags)
 {
-	if (!(resource_type(res) & IORESOURCE_MEM) &&
-	    !(resource_type(res) & IORESOURCE_MEM_64))
+	if (!(resource_type(res) & IORESOURCE_MEM))
 		return false;
 
 	if (of_pci_get_addr_flags(res, flags))
-- 
2.34.1


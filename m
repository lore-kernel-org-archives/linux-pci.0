Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610254;
	b=4NvPIRLsRGCkgigK7rorvVh7nz2brdReNMJy+KL2lGe1qQ2T/RERJPvqOHloo/jVugbw
	 77zQsE8r1mKMzIHZ0HlZuR9Ia1cuM5T8CAdVZFfYi7yL1dh+KHFDh57f7neojd5FDIkzU
	 etxte7vwnqIrWBuq/yqRXaKv8OtEe9VSQ3RTVv+2IA3hxcWZIOXiUBq1N3S9bA0rFQV4w
	 rfNLabZxqlwJEzlYjH9LBjZbLDs3b/u1q5qHdVfebrlvipcTffDGpoExPgKXzr4nB2dkw
	 vDQ52qFfdnEImpZZRH0bh/XIwcLxE2kRGIxPjwaSKq9QkJp2QPO0p2d1uQw6KR7iPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610254;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=G8fV8OU2z41QDeD6S4kh86E0QHarACtW9mmYkOcbsaA=;
	b=JAbk140mXM3O16mwQNcQyjFRU7FVzahTyUs/NaVa0M+Mn9DvSSbKHHIfuPM9BQW6XseJ
	 Kalcx+EoYhp/qraXWgvkT+E0xifdQQKoh0MqOl23Y/zaQWVHBNZqPSi/qvyfkqP+fBKMK
	 XGeMC6iWlHH4CRt6YMLu6/B/7DDU/T+/ZDI+F7gbwhRo+jBYpMkHaNji8ghFBgq8wcrdw
	 qV9nZJJgd4487K3foDugw2/p4hOP5j4JpcewmAhNmhjNoOkODw7LkPqebuVVu1k7vwTGU
	 B1tjSXRn9WSOkEHPaUTIRvIcF4tmHB/HU4sPdKrMOpQhdYHOSZrM/SWVOrZJ6ullJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k6QxX0Ud;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366B1606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 16:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 366B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k6QxX0Ud
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=G8
	fV8OU2z41QDeD6S4kh86E0QHarACtW9mmYkOcbsaA=; b=k6QxX0UdnWcyxKz3y4
	AcJkIxKbiEQ8Da2VICA/mFGtJsaAA0ggXQbVJr25wOZeEeChJHicuboMqoGjRoPs
	e15PXi5mMnt3CVsLndf2XnIlvYkY4/Ti7YtV9FU0AvvqDvKBtf0l7c1UwKvgnJfs
	0SkL3wYDLrc2bmYO10MLfbxcM=
Received: from zhb.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3f1UAWyVrUoa7Qg--.3375S2;
	Sat, 19 Dec 2026 00:10:41 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	Hans Zhang <18255117159@163.com>
Subject: [PATCH v2] PCI: of_property: Remove dead IORESOURCE_MEM_64 check
Date: Sat, 19 Dec 2026 00:10:31 +0800
Message-Id: <20261218161031.32648-1-18255117159@163.com>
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
X-CM-TRANSID:_____wD3f1UAWyVrUoa7Qg--.3375S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zry8ZrWruF18ArW7Gw13XFb_yoW8WrW7pF
	ZxKayDJr1ktrW5Xa1DCr18ZF10y3sFvrWFk3ySkwnIv3ZxZryUtFsI9a4Y9rn8Ca12vrWa
	ka45JF1jq3WqyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUqNt7UUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6wL6nmslWwIbswAA3y

resource_type() returns res->flags & IORESOURCE_TYPE_BITS (0x1f00),
which cannot contain IORESOURCE_MEM_64 (0x00100000), so
resource_type(res) & IORESOURCE_MEM_64 is always false.  Its negation,
the second operand of the &&, is therefore always true and never
filters out a resource, making it dead code.

IORESOURCE_MEM_64 is a modifier flag set together with IORESOURCE_MEM,
so a 64-bit memory resource already matches the IORESOURCE_MEM check.
The first condition alone selects every memory range, so removing the
dead condition does not change behavior.

Signed-off-by: Hans Zhang <18255117159@163.com>
---
Changes in v2:
  - Fix the commit message wording: the removed negated condition
    (!(resource_type(res) & IORESOURCE_MEM_64)) is always true, not
    false.  No code change.

v1: https://patchwork.kernel.org/project/linux-pci/patch/20261218154842.29811-1-18255117159@163.com/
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178315;
	b=ULcR9Ej61WwotPKW9pIkVthQ9jicFhtwcnIHDD+6Zv7K9EulZcVKPucuIQTL96gwvk2A
	 dE5ikHwKXqqebZEc66GB5gbji7rdeXHD0iP8cc3UxWyfxWAZZwW13lEKP07MnxbSSMHQd
	 +qo/ExP69tCnmPl/6zXVvBR+uFJyhhFqyjGPRTXvzB+byRKmhqpVPK/BHXYFJ1Y8/oJSe
	 +mb/ZOunAjIc2jfGWZQ8GSWYIFOkNi22pZz0d2wRjT+c6LMmImNUhlRFI7Q3tOg+cq+Lt
	 lvp2gHGPYyObSWCoAWhopZh6xMc3sdlhijusx5cdGJf8ZzpXcEigPVX9t6bL01pholg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178315;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=mROXBn4IV5m/7yHMgGAqZ3ZGYOorzLVj/KDt4LLEtgA=;
	b=aB3Ec7SEfwPzE1jAA9q1Ia9nV3XbCEDAC61BYEQ7FoNu4vs828BqMSSYlMnBnfWjQxLA
	 VMWRHtxOY+6wKj5XlWHmO514OBme/TFUm97wwYM9/QVL9sBT+p6Y8JcnprUHaVyUW/z9k
	 1iLxdcyegLul3vmrLNfR5Vw1mW4RQFKw285pmtJxVpqmpmYvKkE7lDL77R55nYgwsu5rc
	 PZ6x8aPMxRhBt1kexKM256+ib9Et2IQDo9J9g8qlge5tyFUMnHJbTIcuHQnUZchzrC9BV
	 rZ73rU8ZDFY9r4hby6kJncKLugrw0xOlq8nx9xkpFbzWKxgS1pfoBNxIs1vOCfsU8pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NedQB3zH;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E86606A322
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 02:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NedQB3zH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=mR
	OXBn4IV5m/7yHMgGAqZ3ZGYOorzLVj/KDt4LLEtgA=; b=NedQB3zHnG13QDsWge
	UeMP9uqgo5a/KuWhq+ILUgZBypEC2AseilcgN6euDNUgLjIoCAarg/RYwaE0+/ry
	dBNwr/rkEYa7ihSpKwEFnD4CdiSAbrt2h/6w/xeBtaTqR0dDgBpVHbcKdRh8pVsm
	O2UmZ/xinJW/CXg7f/8Y0DmpQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3vxV2gQ9rwSwRMg--.47385S4;
	Wed, 02 Dec 2026 10:24:56 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: bhelgaas@google.com,
	keithmo@exmsft.com
Cc: linux-pci@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH 2/3] PCI: cpqphp: Start the event thread after ROM and SMBIOS setup
Date: Wed,  2 Dec 2026 10:24:51 +0800
Message-Id: <20261202022452.3910006-3-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202022452.3910006-1-haoxiang_li2024@163.com>
References: <20261202022452.3910006-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3vxV2gQ9rwSwRMg--.47385S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur18AFWfCFWfGFyrKF17KFg_yoW8AFyrpr
	Wxuw1Fkr4rJw1rZw42ga48G34rGrZagr9FkryUCwsakwnIyw1DAr18tFWYqr15AaykWa45
	ZF4YvF1ku39IyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zKZXrbUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7Rgdi2sPgXiIzQAA37

one_time_init() starts the event thread before mapping the ROM.
If ioremap() or detect_SMBIOS_pointer() fails, the thread is not
stopped. A later probe can start a second thread.

Move cpqhp_event_start_thread() after both ioremap() calls succeed.
If cpqhp_event_start_thread() returns an error, unmap the SMBIOS
region, clear smbios_start, and fall through to the ROM cleanup.

Fixes: 4002307d2b56 ("[PATCH] cpqphp: fix oops during unload without probe")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/pci/hotplug/cpqphp_core.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/hotplug/cpqphp_core.c b/drivers/pci/hotplug/cpqphp_core.c
index e466263361b5..60cbbf8bcaf1 100644
--- a/drivers/pci/hotplug/cpqphp_core.c
+++ b/drivers/pci/hotplug/cpqphp_core.c
@@ -695,12 +695,6 @@ static int one_time_init(void)
 	if (cpqhp_debug)
 		pci_print_IRQ_route();
 
-	dbg("Initialize + Start the notification mechanism\n");
-
-	retval = cpqhp_event_start_thread();
-	if (retval)
-		goto error;
-
 	dbg("Initialize slot lists\n");
 	for (loop = 0; loop < 256; loop++)
 		cpqhp_slot_list[loop] = NULL;
@@ -736,15 +730,22 @@ static int one_time_init(void)
 	if (!smbios_start) {
 		err("Could not ioremap memory region taken from SMBIOS values\n");
 		retval = -EIO;
-		goto error_smbios_start;
+		goto error_rom_start;
 	}
 
+	dbg("Initialize + Start the notification mechanism\n");
+
+	retval = cpqhp_event_start_thread();
+	if (retval)
+		goto error_smbios_start;
+
 	initialized = 1;
 
 	return retval;
 
 error_smbios_start:
 	iounmap(smbios_start);
+	smbios_start = NULL;
 error_rom_start:
 	iounmap(cpqhp_rom_start);
 	cpqhp_rom_start = NULL;
-- 
2.25.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178315;
	b=ES+TY9BXWGZYp9pKeGUuPcuIbNbfJyfFkaHST1s3KWmqnx7xFb+lHS8mVsBJiO+uBm2/
	 ShV0w3tF51/RzUoSBvld2o3eWKMCwMYxknNRNAe0InWpIYVazWKJPOxGZE8Cz5tKilJhq
	 I7CkOmeQU1x+s7zKjg7IjXHGAjWGhi6PXSV2dBFVhZTOYX7RdEh1ZgcRviIdLEQ+SERfc
	 lHTyuq36bIHOFSLDnCdi1/V81UEzracHamWHi9xbYaU5XnyrJIYmnz7NJA+JRO+cBpYsZ
	 /DuFUnadJGlq6WJMvuFm2aqDFqoEtZu4mhm7pX7DbFTdvHPLPsjGrbVQDL/IAfNtRgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178315;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=JIBD5v4/mXkQWVzWPHGwUwxDQ8IwtU+UoPNjWBB3vfI=;
	b=FvcqiIPCctz/61ABIAx9vIPbLtraltCr0PiqTWrblC14kGL5Ec9qYcnXWYP8YzMY3BnI
	 pqd5LuiTEhV0Sy19ruj6rya5LAyqa7ZDescJ+RNEvM+/uNgQ1kScBlUV0sslZl8Zq02Qs
	 HurTo3Yz9JbuEPzEHVSAtDSMQ65Un6ZWcTJwhWKkMrg/SSZb53jp/8XlV6zAKMWHweUPB
	 32ucSTSH4xgijjHjC+tqkymbVtAROZvUPTpUf9JJ/qfmqetWmbwybDfMqo3MTK6OuyLoE
	 5BM0V6futrPj5qUsr91bWJMRBCbFUHp5P0RGmsvHsKwcEaGik0S4HyltOoSTGuyOh1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c1GYpq+H;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ED9606A323
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 02:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85ED9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c1GYpq+H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=JI
	BD5v4/mXkQWVzWPHGwUwxDQ8IwtU+UoPNjWBB3vfI=; b=c1GYpq+H97EzeuDhn4
	Jy0zK6mi69xfhHoJgt8I09IiWn0WW99PSjIOjAW2H4ih85OFLdNOSxO8Co3AU800
	Wa2IaEJNy4wF6pUmckH0jpRFvWjqjdgSEHwc5b1rk8K/7lYLvlV7HCb5euinl5Am
	lybE8p0vsgH7ubCzOGPdlLB9A=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3vxV2gQ9rwSwRMg--.47385S5;
	Wed, 02 Dec 2026 10:24:56 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: bhelgaas@google.com,
	keithmo@exmsft.com
Cc: linux-pci@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH 3/3] PCI: cpqphp: Free the IRQ routing table on failure and exit
Date: Wed,  2 Dec 2026 10:24:52 +0800
Message-Id: <20261202022452.3910006-4-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3vxV2gQ9rwSwRMg--.47385S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF45Kr1rZw15AF4xWw1rJFb_yoW5WrWfpF
	WFg3s8tr4rtrW7Jay3Wa4qvry5Wws2gFy7A34I9wsF93WFyr1Dta40yFyaqr18JFZ5JF15
	WF4Yqr1DCw45Ar7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRLFxbUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7Rgdi2sPgXiI3wAA3p

If one_time_init() fails after init_cpqhp_routing_table() succeeds,
the routing table stays allocated. A retry can overwrite the pointer
and leak the old table. cpqhpc_cleanup() also leaks the table on
module exit.

Free the table and clear its pointer on these error paths. Run
one_time_init() under a mutex so a failing probe cannot free a table
that another probe is using. Free the table in cpqhpc_cleanup()
after pci_unregister_driver().

Fixes: b019ee679afd ("PCI Hotplug: cpqphp: clean up accesses to pcibios_get_irq_routing_table()")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/pci/hotplug/cpqphp_core.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/hotplug/cpqphp_core.c b/drivers/pci/hotplug/cpqphp_core.c
index 60cbbf8bcaf1..5ae164322a38 100644
--- a/drivers/pci/hotplug/cpqphp_core.c
+++ b/drivers/pci/hotplug/cpqphp_core.c
@@ -18,6 +18,7 @@
 #include <linux/moduleparam.h>
 #include <linux/kernel.h>
 #include <linux/types.h>
+#include <linux/mutex.h>
 #include <linux/proc_fs.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
@@ -46,6 +47,7 @@ static void __iomem *cpqhp_rom_start;
 static bool power_mode;
 static bool debug;
 static int initialized;
+static DEFINE_MUTEX(cpqhp_init_lock);
 
 #define DRIVER_VERSION	"0.9.8"
 #define DRIVER_AUTHOR	"Dan Zink <dan.zink@compaq.com>, Greg Kroah-Hartman <greg@kroah.com>"
@@ -690,7 +692,7 @@ static int one_time_init(void)
 
 	retval = init_cpqhp_routing_table();
 	if (retval)
-		goto error;
+		return retval;
 
 	if (cpqhp_debug)
 		pci_print_IRQ_route();
@@ -708,7 +710,7 @@ static int one_time_init(void)
 	if (!cpqhp_rom_start) {
 		err("Could not ioremap memory region for ROM\n");
 		retval = -EIO;
-		goto error;
+		goto error_free_routing_table;
 	}
 
 	/* Now, map the int15 entry point if we are on compaq specific
@@ -749,7 +751,9 @@ static int one_time_init(void)
 error_rom_start:
 	iounmap(cpqhp_rom_start);
 	cpqhp_rom_start = NULL;
-error:
+error_free_routing_table:
+	kfree(cpqhp_routing_table);
+	cpqhp_routing_table = NULL;
 	return retval;
 }
 
@@ -1036,8 +1040,9 @@ static int cpqhpc_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	mutex_init(&ctrl->crit_sect);
 	init_waitqueue_head(&ctrl->queue);
 
-	/* initialize our threads if they haven't already been started up */
+	mutex_lock(&cpqhp_init_lock);
 	rc = one_time_init();
+	mutex_unlock(&cpqhp_init_lock);
 	if (rc)
 		goto err_free_bus;
 
@@ -1403,6 +1408,8 @@ static void __exit cpqhpc_cleanup(void)
 	dbg("pci_unregister_driver\n");
 	pci_unregister_driver(&cpqhpc_driver);
 	cpqhp_shutdown_debugfs();
+
+	kfree(cpqhp_routing_table);
 }
 
 module_init(cpqhpc_init);
-- 
2.25.1


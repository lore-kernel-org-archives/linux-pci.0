Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178315;
	b=M3X8Aqo4YMGkNPotyTZzSPGWJwd6UCSFPE6jP7Zij4ungGe5TQxl71dwUIa3fdlhN2Y0
	 5coar51wVh3kDB61ZMYrIxwzIVNfKlbs0XMtvjgotf7YNDMFVknxKbuQKjuIlgZMJQkxE
	 5lHyP1sMWvE+S70UYIidwn0zpWVvzeVtEVvtNsyzbc2e3/h0lAhGzCoqoMRUKKJhiEmYo
	 Vn8FHVsMC3ZcAwPRPN3mPhNz+ysF1E9sqOUVO0Zdzrcgk09rp6Wc3puahNAxbM12F5dvu
	 gJSW1bM7oABHDcjbzG4lMZGq4OehIoG1sdmWvtFV3VyGRPKctFr2KOncVdvz9W3BuJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178315;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=CVgxwtXfhdILOgWCD0AbFASSAfeFp1JMSiqvjrXl/CU=;
	b=TaVnCKMzDWRp4QUWTz6fjs+qZjbDlGtBlh7y17V2wnpZGE6K84TWRFOpwNf+SNO8PP7Z
	 YjM1gTCSAPlZoTSTAFHjLTIWMJN/q2d1/YEQl+r6hTUdtc7PfnsXfES0geyAWTPq7LQNk
	 +xJhgcCQGGy3F4YFj+/COCEXj3cavtlU8QrfVpF1by8dMYbla6YMfcx2tO+PliAdVMGPU
	 l2U8an5CUvcCJjPufAAlPX5jKujuA/sSU9njqnoNXU1qC/oavCgoCR7nHK8uc9PL6i8re
	 2XtCjmdGpaT8kFc7B8Q2R6XnAXqmZ5mnrIe/kTx3kJbcfVQK7GVrJHKgxBf//axOA5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kBRCDu70;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB9F606A325
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 02:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB9F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kBRCDu70
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=CV
	gxwtXfhdILOgWCD0AbFASSAfeFp1JMSiqvjrXl/CU=; b=kBRCDu70tWCYXTPjLU
	E7HEa5ByLh4pcJ48AYriO9AHz6CMyj9bHUoznien1J+FBfHbLzKDcgP1ESR4haMR
	oy8UeGIGSWl/uWa3lToM06gwCQgQa8ZNcRXIGhKGBuZxgswTfbk54xGyyhVwQTAd
	Hn1gpCCayDogxVtGh1OMDvF9I=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3vxV2gQ9rwSwRMg--.47385S3;
	Wed, 02 Dec 2026 10:24:56 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: bhelgaas@google.com,
	keithmo@exmsft.com
Cc: linux-pci@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH 1/3] PCI: cpqphp: Clear the ROM pointer after unmapping
Date: Wed,  2 Dec 2026 10:24:50 +0800
Message-Id: <20261202022452.3910006-2-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3vxV2gQ9rwSwRMg--.47385S3
X-Coremail-Antispam: 1Uf129KBjvdXoWrZw1fur1xAryrtF1DCw48WFg_yoWfWrg_Wa
	1UXr97WrWUtw10kF1fZr4fXrW8tas5u3W3Jrn7tanayayfKw1Iqr98Zr98JFWq93yfZry7
	AFZIyw1jkr9rujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRig4SUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hgdi2sPgXiIsgAA3H

If detect_SMBIOS_pointer() or the following ioremap() returns NULL,
one_time_init() unmaps the ROM and leaves cpqhp_rom_start set. On
module exit, unload_cpqphpd() tries to unmap that address again.

Clear cpqhp_rom_start after unmapping the ROM in one_time_init().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/pci/hotplug/cpqphp_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/hotplug/cpqphp_core.c b/drivers/pci/hotplug/cpqphp_core.c
index 76e26b9a9f0d..e466263361b5 100644
--- a/drivers/pci/hotplug/cpqphp_core.c
+++ b/drivers/pci/hotplug/cpqphp_core.c
@@ -747,6 +747,7 @@ static int one_time_init(void)
 	iounmap(smbios_start);
 error_rom_start:
 	iounmap(cpqhp_rom_start);
+	cpqhp_rom_start = NULL;
 error:
 	return retval;
 }
-- 
2.25.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644110;
	b=bBbeb94hxFDTlqzn4E81rx09qVlxk2/YDP535A115QAOqCrtAMZxRXAAftRGYowsTANn
	 1y4pTravODppAUKI5YP4YwEKkRvkYBTG9eEuxVE4TtAZFpcJo0/si2vsKbqvT6k0xVhvg
	 sBVPDl/SOPUtn0AiuH89uaPGSnJIXWNuWpEefo3PdrDg/4sc+8g49NZgZihH40bcitqNx
	 OnDWutu4Bp4UYQ/6AnMrizvSQhPpMKZqiGB49ZEr4MuK2Js9kBmAF+EW+a+5sJLhG449V
	 4b80rVQgpCFjDdAnThz50ZeZSoNsLP5W8pYAJIQUgJvyYxcEdlQho4hiOpPubTuiBXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644110;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=akwWTevsrZyHwadJKy3t5kqstgDX5+aGJHVYB4vBGIw=;
	b=v4PmRQ91A2FZOLjMHzu3gYQW8H6NYBId9xZBfItA2qJqkTBIMkwvQxau7fONaa5wpACV
	 Xcnvccso2t13lj3FX1TikzadXtsxg1jWZVPRG3JEykFah1jSUvf8qS8e7IfnzPs7BKKR3
	 j6uMnaZkng44w8v3COpJutBZO+Q+zZeGOi4e+mVMrorsoHY/28vlcF2RmbESwUtz45J8E
	 /P/uvunJTGRmt2RWN1Z8HhXzWfgmRveZEp10XS5ija79M8+MXsRs7yHoOUcM0w0OFPiED
	 w2IIw5Rz6lSgPLVTd3tswdUoQYmBLlu2AzjHDKvP1/er0+kpQGJhrTz13g3apydZ1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=w0ksrWQG;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1BB606A31D;
	Mon,  7 Dec 2026 11:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=w0ksrWQG
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=akwWTevsrZyHwadJKy3t5kqstgDX5+aGJHVYB4vBGIw=;
	b=w0ksrWQGgVpgm0KgN6QJ1emS68gvb04sBXv6WcWDZ2Cb4ve5x2EI1/3LYVTg2iA1ur47Ictfx
	eCsvb7bPlLTWLXxh3zZsh16q94cTvB7SmQ0y9AaKEBRC+wc++HiY3+Xcaz3zHgJaK/ZjVheEAwW
	8S/MdYXhQ8/HxfetYH7ASxg=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jjgLt1l2Mz1T4Lk;
	Mon,  7 Dec 2026 19:47:18 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
	by mail.maildlp.com (Postfix) with ESMTPS id 526F72017D;
	Mon,  7 Dec 2026 19:48:25 +0800 (CST)
Received: from localhost.localdomain (10.50.163.32) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:48:24 +0800
From: Chengwen Feng <fengchengwen@huawei.com>
To: <alex@shazbot.org>, <jgg@ziepe.ca>, <helgaas@kernel.org>
CC: <wathsala.vithanage@arm.com>, <wei.huang2@amd.com>, <zhipingz@meta.com>,
	<wangzhou1@hisilicon.com>, <wangyushan12@huawei.com>,
	<liuyonglong@huawei.com>, <kvm@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: [PATCH v23 02/14] PCI/TPH: Fix tph_enabled concurrent update race by bitfield packing
Date: Mon, 7 Dec 2026 19:48:06 +0800
Message-ID: <20261207114818.44003-3-fengchengwen@huawei.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261207114818.44003-1-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo500009.china.huawei.com (7.202.194.199)

Split tph_enabled from shared pci_dev bitfield into spare bit of tph_cap's
u16: tph_cap is immutable post-enumeration (15 bits for offset), remaining
1 bit stores tph_enabled. Removes cross-bitfield concurrent write hazards
highlighted by Sashiko after VFIO TPH exposure. No functional changes.

Fixes: f69767a1ada3 ("PCI: Add TLP Processing Hints (TPH) support")
Cc: stable@vger.kernel.org
Signed-off-by: Chengwen Feng <fengchengwen@huawei.com>
---
 include/linux/pci.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/pci.h b/include/linux/pci.h
index 8d983dcb1eba..2d113848c19e 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -480,7 +480,6 @@ struct pci_dev {
 	unsigned int	ats_enabled:1;		/* Address Translation Svc */
 	unsigned int	pasid_enabled:1;	/* Process Address Space ID */
 	unsigned int	pri_enabled:1;		/* Page Request Interface */
-	unsigned int	tph_enabled:1;		/* TLP Processing Hints */
 	unsigned int	fm_enabled:1;		/* Flit Mode (segment captured) */
 	unsigned int	is_managed:1;		/* Managed via devres */
 	unsigned int	is_msi_managed:1;	/* MSI release via devres installed */
@@ -605,7 +604,8 @@ struct pci_dev {
 	struct gpio_desc *wake;		/* WAKE# GPIO */
 
 #ifdef CONFIG_PCIE_TPH
-	u16		tph_cap;	/* TPH capability offset */
+	u16		tph_cap:15;	/* TPH capability offset */
+	u16		tph_enabled:1;	/* Whether TPH is enabled */
 	u8		tph_mode;	/* TPH mode */
 	u8		tph_req_type;	/* TPH requester type */
 #endif
-- 
2.17.1


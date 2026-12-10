Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880864;
	b=k/go+eLYSO1R4RCsAZeVMvCKJhYsoRb/t9W3ARpiYcf1oUiGSb27/vlJ9wDHqbJK8tWE
	 RVpbHAVVPTE3PXSdzeTGfeJEu8f/RY7oRUQocXwAnQvWC8tjhEHFhIk1393nKJuBdt/fq
	 L8IMWdnpuBKnAWJS0NOP5c0qN4kG6yMRAARn5xta7cloYw+bFpLyyhRNxDxLRFYuHFQQl
	 4UD/076eOjOG2sIGhcvAtWIjAuWq55ClsEKuCn8CcyiYMdZ0m8X3SvnCOnPxfxULLIYVI
	 8JLSo1XpcAkPQmyyoq8D4t2yWT4D91RvQQHaWKJ2d5zuqQS1P7S+wQM21GihhwyK5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880864;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2thhAFMahkARN0PEkgZb0Vmodc+TvOSe6JwgOTMSVY4=;
	b=CQqiY4kBhyHjYDoYcUUL6rlto7gWPxxe8wxzInpiRirhsZNn0JUxHeQcp9IYUi/VByEd
	 2LUBk/N83P35QQBCURH+EyM1VfIN2Vn2jbiUWaXdEhv9WdW255aODw9DhjdO8XBxg7K84
	 d2Jp2T4gZ04DS/txHJ71Ljqw/php4mNBunmIfI/7e/MSiJPokM6T2SmA9yySDl+kho0WG
	 kFRw7xb9Ewlfpql5y/28BPCxn3S3DfSNNHgzPqvamlhPzxOgvchWS6by+PLfnnR/KRuQl
	 rsJuW4jAoRI7RQC8nOH5rRTXJopfxurQ8iHB6lyYI8jCaXrD2VyrzuHCyrw++1keTYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="gWJE4N/p";
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBC9606A31A;
	Thu, 10 Dec 2026 05:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gWJE4N/p
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796880860; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=2thhAFMahkARN0PEkgZb0Vmodc+TvOSe6JwgOTMSVY4=;
	b=gWJE4N/pQXn++VJfnRnFf1TztQ8hmt4pFXk3Sqg5UtA+hAjoKZP6exsUa20H0mx6ywJ/d7V1TBw/FJ5Fg2W1ARhHRUQ8TRtNdYwU46SQP00IoEJ56GAC+LwITl+VcPhP4V2NP102SmYdefsYFdBtL0gZhby4GFC4Sqkoy0ChIRs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R661e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XGveQiQ_1796880859;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XGveQiQ_1796880859 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 13:34:20 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Niklas Cassel <cassel@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Feng Tang <feng.tang@linux.alibaba.com>
Subject: [PATCH] PCI: Skip MPS/MRRS bus walk for PCIE_BUS_TUNE_OFF mode
Date: Thu, 10 Dec 2026 13:34:19 +0800
Message-Id: <20261210053419.85778-1-feng.tang@linux.alibaba.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

When pcie_bus_config is PCIE_BUS_TUNE_OFF, pcie_bus_configure_settings()
still walks the bus and calls pcie_bus_configure_set() on every device,
but each callback immediately returns 0 without configuring anything.

As TUNE_OFF doesn't touch MPS at all, and pcie_bus_configure_set() is
only called by pcie_bus_configure_settings(),  make it bail out early
in pcie_bus_configure_settings(), skipping the unnecessary bus walk.

As commit 07558df913a0 ("PCI:  Configure Root Port MPS after scanning its
hierarchy") handles DEFAULT mode inside pcie_bus_configure_settings()
already, so remove  the check for it too.

No functional change.

Signed-off-by: Feng Tang <feng.tang@linux.alibaba.com>
---
The patch is against the newly created 'mps' branch of linux-pci tree. 

 drivers/pci/probe.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index ce3cd235a6a6..01a41d054465 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -3085,10 +3085,6 @@ static int pcie_bus_configure_set(struct pci_dev *dev, void *data)
 	if (!pci_is_pcie(dev))
 		return 0;
 
-	if (pcie_bus_config == PCIE_BUS_TUNE_OFF ||
-	    pcie_bus_config == PCIE_BUS_DEFAULT)
-		return 0;
-
 	mps = 128 << *(u8 *)data;
 	orig_mps = pcie_get_mps(dev);
 
@@ -3231,6 +3227,9 @@ void pcie_bus_configure_settings(struct pci_bus *bus)
 		return;
 	}
 
+	if (pcie_bus_config == PCIE_BUS_TUNE_OFF)
+		return;
+
 	/*
 	 * FIXME - Peer to peer DMA is possible, though the endpoint would need
 	 * to be aware of the MPS of the destination.  To work around this,
-- 
2.43.5


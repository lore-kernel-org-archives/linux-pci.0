Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686569;
	b=o/9DmlKXNDxlCthQ4cK/IDuTr5FUHre36HF2zqFBSZfnxTswaTVwo+YPbr7CARcw5/js
	 ECdZWpzPOfQKfuYzyH8lYX2PN2t2iOmcA399ixpAaiWZ7Hjm3SYNbsL7cpxBiMqaDNDiD
	 hp+Dj/Pq6Bilcwym6oAXP+08fYih6p++d0rgGniQFS6UeAsJLkrp/K3BE9/wKUgdbdQb1
	 tit61RIv3S8fjprLxdP+kM3qmObQhVCMXCfSWCLGtcAccUQcehop05/A/vSeMSWRZV8jb
	 XF1n5rnpxx36E3I5eisjMi+knTs+M2UQ591syHV0VynlcenWJeO9wTtrMp+2MlgmBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686569;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:X-Mailer:Content-Type:To:
	 Message-Id:X-Original-From:Subject:Mime-Version:
	 Content-Transfer-Encoding:X-Lms-Return-Path:From;
	bh=hfW02GncTAXiitH7PlqLtMNT2A3+uO0jbB/dcXa+KRc=;
	b=v21Bn1RH1nF/fM9oQZ916sqdRNWiGZi1aF50JYkZg9fA7PzfwHzhtx5mtqIFMmYQuX4F
	 Qm+Q4qfAt96HNyIwZdZLg69oLKu6NHNC33VnxkhBN/tEjcs683IbDXmm4qxaJ88UJl+Iu
	 2x77Mrxfl99P27bvYDKi8BlwXZK+BPhnZmFfxTTMhce/bcTK7R2jZa8knKmPnaFMmJl7n
	 8cayJaEN17OWWhZHL/yrk+A9HNjsGnKfTRZ4chqxA3fz0hTn+RFvzH/FcEznBl4ihdnGg
	 ddTaX6u+WbpTSqO8KYGLinstOZ6XfIjcwtLDPlbJiDIcl++BhVNoXUwcvawrMugL/HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Az1iJpwr;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B09606A333
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 13:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B09606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Az1iJpwr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797686563; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=hfW02GncTAXiitH7PlqLtMNT2A3+uO0jbB/dcXa+KRc=;
 b=Az1iJpwr27W/mgTnQdOMTi2XSaTjzF8HYnI5osiNgDXT333aS0qGnlrN7r9aLJJfCJopaC
 fM/QRTWAP9TRoNxqGY3FnC0zy4723scHdbxpu9cQE8UOipX8oep4mxs+aJQ9TfxVbaZh80
 KxO1dx0FzRcWvN/BEhmq7v5CSVhKrNjUjB+WM6TvP780eNg/moxH05jkahBWApLTjSxSnN
 kv3LIpk/kEoEJpzco0NYy/EoAWlKxaJ7XAWLr7KFwdfnwGJUuiJDcbCxCI787kOqnmftkY
 soxgSp+nvNvKl70i2T86fQsIFCLsh34ceNoIT7mDpgoF598JfMKsxuWgqq5AjQ==
Cc: "Logan Gunthorpe" <logang@deltatee.com>, 
	"Leon Romanovsky" <leon@kernel.org>, 
	"Alex Williamson" <alex@shazbot.org>, 
	"Ankit Agrawal" <ankita@nvidia.com>, <stable@vger.kernel.org>, 
	"Jiahao Luo" <luojiahao.fs@bytedance.com>
Date: Sat, 19 Dec 2026 21:22:30 +0800
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
To: "Bjorn Helgaas" <bhelgaas@google.com>, <linux-pci@vger.kernel.org>
Message-Id: <20261219132230.1787146-1-luojiahao.fs@bytedance.com>
X-Original-From: Jiahao Luo <luojiahao.fs@bytedance.com>
Subject: [PATCH] PCI/P2PDMA: Reject allocations from pool-less providers
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b268521+c4c44c+vger.kernel.org+luojiahao.fs@bytedance.com>
From: "Jiahao Luo" <luojiahao.fs@bytedance.com>

pcim_p2pdma_init() sets pdev->p2pdma without creating a gen_pool; only
pci_p2pdma_add_resource() creates the pool.  pci_alloc_p2pmem() and
pci_p2pmem_virt_to_bus() only test pdev->p2pdma for NULL before they
dereference p2pdma->pool, so a pool-less provider causes a NULL pointer
dereference.  For example, pci_alloc_p2pmem() calls
gen_pool_alloc_owner(p2pdma->pool, ...), which evaluates pool->algo and
pool->data on the NULL pool.

Drivers that only need P2P mapping call pcim_p2pdma_init() and leave
the provider without a pool: vfio-pci and mlx5_ib.  A caller can hold a
reference to a device that was a pool-backed provider earlier and is
later rebound to one of these drivers.

This is reachable through the NVMe target over the RDMA transport:
nvmet_rdma sets req->p2p_client, so nvmet_p2pmem_ns_add_p2p() stores
a struct pci_dev reference in ctrl->p2p_ns_map, and nothing drops it
when the provider device is unbound.  If that device is then rebound to
vfio-pci, the next I/O on the namespace runs
nvmet_req_alloc_p2pmem_sgls() -> pci_p2pmem_alloc_sgl() ->
pci_alloc_p2pmem() on the pool-less provider.

pci_has_p2pmem() already requires a pool for the same reason, so that
pci_p2pmem_find_many() never returns a pool-less provider.  Apply the
same test to the allocation path so both helpers fail gracefully.

Fixes: 372d6d1b8ae3 ("PCI/P2PDMA: Refactor to separate core P2P functionality from memory allocation")
Cc: stable@vger.kernel.org
Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
---
 drivers/pci/p2pdma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index 00b9644626da..0257c8f39583 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -1724,11 +1724,12 @@ void *pci_alloc_p2pmem(struct pci_dev *pdev, size_t size)
 	/*
 	 * Pairs with synchronize_rcu() in pci_p2pdma_release() to
 	 * ensure pdev->p2pdma is non-NULL for the duration of the
-	 * read-lock.
+	 * read-lock.  A provider registered with pcim_p2pdma_init()
+	 * has no pool to allocate from.
 	 */
 	rcu_read_lock();
 	p2pdma = rcu_dereference(pdev->p2pdma);
-	if (unlikely(!p2pdma))
+	if (unlikely(!p2pdma || !p2pdma->pool))
 		goto out;
 
 	ret = (void *)gen_pool_alloc_owner(p2pdma->pool, size, (void **) &ref);
@@ -1776,7 +1777,7 @@ pci_bus_addr_t pci_p2pmem_virt_to_bus(struct pci_dev *pdev, void *addr)
 		return 0;
 
 	p2pdma = rcu_dereference_protected(pdev->p2pdma, 1);
-	if (!p2pdma)
+	if (!p2pdma || !p2pdma->pool)
 		return 0;
 
 	/*
-- 
2.20.1

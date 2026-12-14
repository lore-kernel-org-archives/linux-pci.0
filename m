Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259015;
	b=UtOP4MWnn4nrEqy1ls8dYR68IouziR00sxvii3lshBkS0pF6r4APBdK7zrxeyTsAYATG
	 p0+C5/oCJmi9JOtipnW4MeL4LECkG6/UJsRNW2yLmz6jPBl6jboNem1ERJ1DH1Dn9YKZ1
	 KuPt4j8n6YjWsOr5B3xGsBiW8pbpvGDKC/zDCxr6UL8CNmpXXwC3WbxcS1uxMBC3ZiA2S
	 pL88nP6wfVkndLGJl+ye0fNewi+RKaV7mHtlIh8h56A7rGY9cOdaxlUDV5KHgnTfKyWfa
	 8iZ4eR3T0gOMpjeS6Rl/RHyYKhl6/OaAn/3qGSJQtLcbTua6ZsA8fM2zBexWJy1a9Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259015;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZCrkOkHuJqy7XNmlsY4BT1695WIYci70w0y5R5fEN3Q=;
	b=KmTkayIcH52lTkilh+6od0NpdcR5bBgpAh0cP5QpFRBFdBDeyDYPwQCGNKLIB+Z+/QsR
	 9wTiIJ6omR8fiqmpSVn6HeABGqU43oCKLw3BwOY9+1JvUyqANfVL1qoqewPqToEIXc04Z
	 7NxvYL3toMh1w/ZN01qV/9bC2tHzOLqYcBQWtWc6irwzUrFNAUwWopR1iQx9umEnhzT9v
	 VTQ5ZTBkqnNwM0GyFqssO3ABvE2c7TPe9SlfR/vwt+jT4PTQ/+1bwP0+Z76iBrMon7pnS
	 np3D9Q/+cKVerynzTD+F8G4VXoXcLbpaEzWmCH2iwdlvLKMLaOPlNNCj6f36mpJV1Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tQE2StIX;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270CD606A32C;
	Mon, 14 Dec 2026 14:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270CD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tQE2StIX
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797259009; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=ZCrkOkHuJqy7XNmlsY4BT1695WIYci70w0y5R5fEN3Q=;
	b=tQE2StIXxIkTekzjvBty6REWuKDpAUhqHBGhsTyJv3wjjd7xMVNhSyS1YDTnEvZ/Xq0pyO0tQ0OQYGetsUsuW//fys0LQj8zZDORDb4Hy+O5wOaV/i3uK+sIozH79ZK+64q0WRE+QWDUY1V+80qkHQY3kwuRMmm2Imwpxggvzpw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XHFKkvI_1797259008;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XHFKkvI_1797259008 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 22:36:49 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Priyank Rathod <rathodpriyank@google.com>
Cc: Niklas Cassel <cassel@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Feng Tang <feng.tang@linux.alibaba.com>
Subject: [PATCH v3] PCI: Skip MPS/MRRS bus walk for PCIE_BUS_TUNE_OFF mode
Date: Mon, 14 Dec 2026 22:36:48 +0800
Message-Id: <20261214143648.21741-1-feng.tang@linux.alibaba.com>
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
only called by pcie_bus_configure_settings(), make it bail out early
in pcie_bus_configure_settings(), skipping the unnecessary bus walk.

As commit 0fda29334ade ("PCI: Configure Root Port MPS after scanning its
hierarchy") handles DEFAULT mode inside pcie_bus_configure_settings()
already, remove the check for it too.

No functional change.

Signed-off-by: Feng Tang <feng.tang@linux.alibaba.com>
Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
---
Changelog:

  since v2:
  * fix the commit ID of 0fda29334ade, from pci/mps to
    pci/enumeration (Sashiko)  

  since v1:
  * fix format issue in commit log (Priyank Rothod)
  * add Reviewed-by tag from Priyank
  * rebase against pci/enumeration branch

  v2: https://lore.kernel.org/lkml/20261212040754.54389-1-feng.tang@linux.alibaba.com/
  v1: https://lore.kernel.org/lkml/20261210053419.85778-1-feng.tang@linux.alibaba.com/

 drivers/pci/probe.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 9c55a0ed904d..02e7880e2f20 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -3116,10 +3116,6 @@ static int pcie_bus_configure_set(struct pci_dev *dev, void *data)
 	if (!pci_is_pcie(dev))
 		return 0;
 
-	if (pcie_bus_config == PCIE_BUS_TUNE_OFF ||
-	    pcie_bus_config == PCIE_BUS_DEFAULT)
-		return 0;
-
 	mps = 128 << *(u8 *)data;
 	orig_mps = pcie_get_mps(dev);
 
@@ -3262,6 +3258,9 @@ void pcie_bus_configure_settings(struct pci_bus *bus)
 		return;
 	}
 
+	if (pcie_bus_config == PCIE_BUS_TUNE_OFF)
+		return;
+
 	/*
 	 * FIXME - Peer to peer DMA is possible, though the endpoint would need
 	 * to be aware of the MPS of the destination.  To work around this,

base-commit: e5574b95c6b28914064450e95aff7922ca7920d4
-- 
2.39.5 (Apple Git-154)


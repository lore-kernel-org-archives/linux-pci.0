Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128202;
	b=H6kOeW5QHU8M96zLc8t+uZ1Z7CRHchbBy71AqJDANvYLXgXFW9pVfW8BJ+zFOTu8gYz8
	 Kb1G5ky5ei3pFcfDnY7KbmFHzsYfQ/0qRTMjS6KJvT49LP1oSO4Lc/dV0ZRZUiOvw3FhM
	 o4g+1p22pcTiWRw+zAeskdjuXCPecG5NHJ69RA9S1Kpsc2QUWP0OwjtgUBlDaS/jIMrdQ
	 nOfEqBY/NsAnZBilR6rJL5i1T7M3YOalBzmAa9TgikcCV3im5f2/Dr6eGUNshWSFfaH0p
	 FdIZcjkyybuvnaL5sNMJK7fps1YSobLkNt8SRlBTrGHqfbVseBu1NdbdTGobmUtOT8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128202;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=a2U2IIgRZfpmpUJfW3jTMN9LQeqXKpMjUWENf10pQGA=;
	b=Q3FqetGO1t6rFZckzali7YxbIqZVZG6NYR3d8Yi4z/tTxcUn+6j6l/f3lGjzVRj94h0S
	 hamdAB2Jfgfk407S0qMjDqM2uQa7F31r+ry8cSf0zviBayksEdE02xuEv/f7mF8K6o5+C
	 dBqX3j8Ll5GpmtsK5juy6mM6SpEv6Q/eE3TZ71wS/8FuFfTK9UEehzfP6hDQO4tLvlE0J
	 i5dcsd47Rz86ruS31acdBb4YpZ23EGCxBLZlYk7e3PXtXUX7kXtE9Q8MlSH9PwKC8wPP1
	 sh/D3R32EB5KnDQDUN5EIPpSPhimF/NMHFrqdKKU5GA2Y/FGPTy+Vh5S4VWKbE4kynA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bR8UBId8;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BFF606A331
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 12:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BFF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bR8UBId8
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56af0d7a2;
	Tue, 1 Dec 2026 20:29:50 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	bhelgaas@google.com,
	heiko@sntech.de
Cc: robh@kernel.org,
	maz@kernel.org,
	pgwipeout@gmail.com,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] PCI: rockchip-dw: Fix potential stale INTx handler on probe failure
Date: Tue,  1 Dec 2026 20:29:50 +0800
Message-ID: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2319531d303a1kunm1181a097530510
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGRkeVh9JSkIaGBgeQxhCGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bR8UBId8CAex25aVBVkUPAPrFAxcKvExJFpXbLETd2gCIlJFLbrI88HibfK+drYwJKXbk0nsZR2yLjaKmNHG3EJwTMfYBVGZCSRahv3tupdmS7EpD03v0AwdF/HERJzZY0VdfFA037vNRaplLhkqevbFWL6AsHRUw6/wIkiwJkM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=a2U2IIgRZfpmpUJfW3jTMN9LQeqXKpMjUWENf10pQGA=;
	h=date:mime-version:subject:message-id:from;

If host initialization fails, probe cleanup releases the Rockchip
controller but leaves the chained INTx handler and its domain
registered. Both retain pointers to the freed controller.

Clear the chained handler and remove the unused domain before returning
the host initialization error.

This issue was found by our static analysis tool under development.

Fixes: e8aae154df61 ("PCI: rockchip-dwc: Add legacy interrupt support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pci/controller/dwc/pcie-dw-rockchip.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
index ab2e26699409..138f69d0a18c 100644
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@ -736,6 +736,8 @@ static int rockchip_pcie_configure_rc(struct platform_device *pdev,
 	ret = dw_pcie_host_init(pp);
 	if (ret) {
 		dev_err(dev, "failed to initialize host\n");
+		irq_set_chained_handler_and_data(irq, NULL, NULL);
+		irq_domain_remove(rockchip->irq_domain);
 		return ret;
 	}
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

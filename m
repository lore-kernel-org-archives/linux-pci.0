Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644112;
	b=i4t62ROVjhuiiFy3PUKHGWipNjV06GQxqT0hd5DyBH6DIao3xRU7Kcp7lXBH90fxpKDf
	 dVR1TjoL9yvdR8uOJu4wWw3u9UhZXUF3Dra2vLrhZtDDQkTcKQurj6kQpdg3RS0SEYJQw
	 ZJtsJ3q81l/1UjFyQY1yV7diyH5CaFEL4W27I5q4Cbvsi5UzQCcQBTvbsWP0hiz/EshqM
	 yfti/Rdpm8fU8k8U+UPCzIpf4UawwnIVn7hUqn9GJ5RkF7jLpNRGMiAsIb+arrSI3PPhK
	 3Rm0xt3WxxjKvEOtYzXV9/0cZewhnQJXnbMwyeTAPGUNJgJyZgOKP/2c6EOhMGwXvwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644112;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=2XSH471mCKZLcUzN3jl3lXJ95FLdcKUpXbbYGeJP7Jo=;
	b=lr+D4ThbgPv6nhJ6UlnL52FslI8aVW9k75rAxQlEkcIW5S3PUWyLHfIEcu1VIe9QzhlS
	 jf1N9J6kvMjgu7mQr/bBedXzJA5g1qoE9/bxsJZOjiUjftw8SdKdIEUtEHkKscIjzj4t8
	 Sg0bfZ60aXU1cxXeAfm+g3OmGXFM63E6NNWx4CxHSxmTjg0ne0o7FQjAkVodU/42fsYl/
	 WjJZb9nVa6bdv6eHy5cPoP2EudTkDfTIs9UYLfHVPK6EMmsp6v4IrbuIWS1q0CI4R7Sw4
	 sJI89FQwrTI4ikTtpu3/AqluYal8+l58pjkgbQU1Vq4EHkMKKlu/m/1XQjG675TKYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=zdcFuGot;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79699606A69F;
	Mon,  7 Dec 2026 11:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79699606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=zdcFuGot
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=2XSH471mCKZLcUzN3jl3lXJ95FLdcKUpXbbYGeJP7Jo=;
	b=zdcFuGotcbO5JXgBG0+vYyAweEfwTuqGCA9FA9T0CdZ60wuyQpXmihe7FntATAVg8JqDwBNFC
	m7+9LM825u1O2iy6T6jBGcvA24XRkfpDwwdPr+G0h7duRfq93n/RRJM8beE0t20qx9viYwPAcXI
	NeV8thA5BAMHMQRzR1rexp8=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jjgMR2zqTz12LdJ;
	Mon,  7 Dec 2026 19:47:47 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
	by mail.maildlp.com (Postfix) with ESMTPS id 8A1B12017D;
	Mon,  7 Dec 2026 19:48:28 +0800 (CST)
Received: from localhost.localdomain (10.50.163.32) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:48:27 +0800
From: Chengwen Feng <fengchengwen@huawei.com>
To: <alex@shazbot.org>, <jgg@ziepe.ca>, <helgaas@kernel.org>
CC: <wathsala.vithanage@arm.com>, <wei.huang2@amd.com>, <zhipingz@meta.com>,
	<wangzhou1@hisilicon.com>, <wangyushan12@huawei.com>,
	<liuyonglong@huawei.com>, <kvm@vger.kernel.org>, <linux-pci@vger.kernel.org>
Subject: [PATCH v23 10/14] vfio/pci: Reset PCIe TPH state on device open and close
Date: Mon, 7 Dec 2026 19:48:14 +0800
Message-ID: <20261207114818.44003-11-fengchengwen@huawei.com>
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

Hardware resets clear PCI TPH registers, but PCI core software TPH state
may remain stale across VFIO device open/close cycles.

Invoke pcie_disable_tph() at enable and disable boundaries:
- In vfio_pci_core_enable(): pcie_disable_tph() runs before device reset,
  to prevent stale TPH state from being saved/restored by PCI core reset
  logic
- In vfio_pci_core_disable(): pcie_disable_tph() is placed before
  vfio_pci_set_irqs_ioctl(), disabling TPH ahead of MSI-X state teardown.

Signed-off-by: Chengwen Feng <fengchengwen@huawei.com>
---
 drivers/vfio/pci/vfio_pci_core.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 4cecccfaa0ec..919d400350c2 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -22,6 +22,7 @@
 #include <linux/notifier.h>
 #include <linux/pagemap.h>
 #include <linux/pci.h>
+#include <linux/pci-tph.h>
 #include <linux/pm_runtime.h>
 #include <linux/slab.h>
 #include <linux/types.h>
@@ -595,6 +596,9 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
 	if (ret)
 		goto out_power;
 
+	/* Reset TPH state for new user session */
+	pcie_disable_tph(vdev->pdev);
+
 	/* If reset fails because of the device lock, fail this path entirely */
 	ret = pci_try_reset_function(pdev);
 	if (ret == -EAGAIN)
@@ -706,6 +710,9 @@ void vfio_pci_core_disable(struct vfio_pci_core_device *vdev)
 	/* Stop the device from further DMA */
 	pci_clear_master(pdev);
 
+	/* Reset TPH state on user session exit */
+	pcie_disable_tph(vdev->pdev);
+
 	vfio_pci_set_irqs_ioctl(vdev, VFIO_IRQ_SET_DATA_NONE |
 				VFIO_IRQ_SET_ACTION_TRIGGER,
 				vdev->irq_type, 0, 0, NULL);
-- 
2.17.1


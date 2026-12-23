Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016088;
	b=5WRBMZCUoVYFD9c+dw+mo4y90K/wJmhcUHa/f6k0gU6o73oIvd7WzYAYYhIO6qku3nWU
	 Fi5QuvfUgIEMqxUeYlePE78p9HKtW5FmNsAv6VaQuh3UlSE9+QEGThDkqlpRbY97Oax/P
	 dJYjcekD36221td3IV5X2/eJjGTlAxn6i38vRPLoQBWC9FQ08VUDV8zfHcx/0Y4+vf8Tg
	 1rM16MLuH1lu3x6UZ6BuIQ1YyuFOH/jR3sh2/aPWEJRrp801bYXUvrm/OYg0d9yzUsu3+
	 UyGJaoV8BRRcDW+yDt1v3v0fxnOAf2D1yxo1IygxUEQH969/C+vWusPHT2ar9Lb82pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016088;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8zZs9ulYTKXjR20P6MXWpxYTtBUZGSYGEWl2EKAgJQ4=;
	b=hbMzWZxbUNCUhYa32OlUp0EgPXJDxx2kswl63lj8MRRKJ3Pyamv/yrUTheGveE69YafS
	 zHp+8ohFvi15oxtKnwd+FyGB0HEH7xqqc4clf5jlpkCnbmt8oIHO75/GbpV55seO8ru2g
	 7KCuzcacgqk7xmoJLnGtEygubG+2rcdvoT1nLHVeP9fvyHRcelZxOL8MXFGH3rHshDSts
	 mgwRiUqXHaOZSfVswOdIPawMIIR/Cirdeff6Jsz+4TdFZ3JFw/xgcK4abC4zKgswATHIR
	 64XHq8JXFTGQD/79/EzBnGYgFX443czEVGf3ZP7xzJh94dYRnX+yp1SAMktb5Y7MnPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b22G2sUZ;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCD5606A336;
	Wed, 23 Dec 2026 08:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCD5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b22G2sUZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8z
	Zs9ulYTKXjR20P6MXWpxYTtBUZGSYGEWl2EKAgJQ4=; b=b22G2sUZtb1BRi8YVP
	SkIfhDdBsU91pigM02XEIIVD14gsCdlr92cpPDt8YWSVl98/NhoGFO9fU/c9Cao1
	VnmAmPJc210kWDi0N68bQZV3sgQ0EM3RljHKb9sRrU85Bw/Rjjx6BYns2GpuzmbY
	VL/eFoFhfTPAfN5cjDs1EXyqI=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H+U9jCtrvRGQRw--.51610S2;
	Wed, 23 Dec 2026 16:54:21 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Michal Simek <michal.simek@amd.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] PCI: xilinx-dma-pl: free MSI bitmap on IRQ domain teardown
Date: Wed, 23 Dec 2026 16:54:21 +0800
Message-ID: <20261223085421.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD3H+U9jCtrvRGQRw--.51610S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrZryfJF17Gw17GF15Kr13twb_yoW8JF13pF
	4DJw1xWrZ5JFW5ur47Ga109a45Wa9Iyr9Fy39I9wnxA3ZxA34DWa4UWFyF9r4UuF48JF1f
	CFnxtF1rGFy7JFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRFks3UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7h7XFmsrjD7P4gAA3u

xilinx_pl_dma_pcie_init_msi_irq_domain() allocates msi->bitmap, but
xilinx_pl_dma_pcie_free_irq_domains() never frees it.  The teardown
helper is called on the probe error path after IRQ domain initialization
has succeeded (for example when pci_host_probe() fails), leaking the
bitmap.

Free msi->bitmap in the shared IRQ-domain teardown helper and clear the
pointer so repeated teardown remains safe.

Fixes: 8d786149d78c ("PCI: xilinx-xdma: Add Xilinx XDMA Root Port driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/pci/controller/pcie-xilinx-dma-pl.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pci/controller/pcie-xilinx-dma-pl.c b/drivers/pci/controller/pcie-xilinx-dma-pl.c
index e18eeec..d33ddb6 100644
--- a/drivers/pci/controller/pcie-xilinx-dma-pl.c
+++ b/drivers/pci/controller/pcie-xilinx-dma-pl.c
@@ -458,6 +458,9 @@ static void xilinx_pl_dma_pcie_free_irq_domains(struct pl_dma_pcie *port)
 		irq_domain_remove(msi->dev_domain);
 		msi->dev_domain = NULL;
 	}
+
+	kfree(msi->bitmap);
+	msi->bitmap = NULL;
 }
 
 static int xilinx_pl_dma_pcie_init_msi_irq_domain(struct pl_dma_pcie *port)
-- 
2.53.0


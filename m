Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006546;
	b=HgXyh44yOnHx7xkbsw8Rv3+nJEGnSXdKUuKhGhcyUUOFYS7zHWx7ToFLgHwi1iBQTFM5
	 H18wMPtGT0CU7pWNOJk0B5z63PYjElsHnKPdzboDjGYNR/D9Y6PGl1NjY37RitSYboO+u
	 S+yVdgkcBCyGtmWJFCsl+C7yknmMKQwz6OHV7ERRDLgJwRWMrShpaes7bs6E6wRR3F0nO
	 T1brjlDQ2j2MDOFQsXXipvRnzAYH/7ZzXzgreFVvbwmQNAPVXTMsJ+0uZmNK/w5gGV1hI
	 TZhDZiYIqRjzeVRab+2/bc0zjTg4F5qQPfFFPNht7oeTNSBols3eg2MeInboZ3lr0tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y9hvxXExPdOUWn/b52AWzW+vEHgwuO24aDb17/ifDUY=;
	b=IdpMpmZXcNEOlixBwl7N488jVnkUDdHEYkT8FQp/qO6Jc58cGpBMoDVp7+g70+buaiBu
	 XD2e1FK+0fq4BNTieNMYg3yARHO9tQHSueXOx+dng3GFJ8jg9rt2aOB/mPLXnpt+aLshC
	 dzuWMyR3eh9y9oUcf9+exmOfv0lkbgLIeI/5NXW6HtF4pxxHDGVLSztup0qbZXgqEzLA2
	 i01yoPG2Ny/3FjntcpRy8lrMpEtWto60gJXdFbGjQAk2i9Prw7HaunLMWHPy9NoQ+Kq6V
	 eF3Mpw5z4mfAq0Z9v20l2TM98++GF/9g03o6JAveDa+Nyhs0NMG+nlQ+ocUaIBjs7SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbiKt4ff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0988F606A699;
	Fri, 11 Dec 2026 16:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbiKt4ff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DBA71F0156E;
	Fri, 11 Dec 2026 16:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006545;
	bh=Y9hvxXExPdOUWn/b52AWzW+vEHgwuO24aDb17/ifDUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gbiKt4ffsAjt1wqXYkrAPasWQmHFTHwe0rrn+qPUJtyS4hvwzYmYBcXPmEXNB8wmr
	 HE7VNcdGF8dBtJR2ofKlmKiSBwKrW7yDpWumuDyRSJjQvbkq2ICA24mWN+pLHPL757
	 0w6LzkLRylhXEsBFPsVh2TM8NzTI/YGdqJiVj/PjrYzbs2Ybqpm6c47iYda3TgW4pR
	 TS3BInEXAvBgs8lYUYvJ6R83AT1XMM7tgsSa3G+2YrBnATf1+KbzTI9ICLGSpEaBZc
	 5+fegNegYF24La0cfc94HvKV6eS2F0903Tola6QGQ5252jHjbcec9YPLmwmcy4ZpjU
	 CAbEJWFuusYTQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Simon Xue <xxm@rock-chips.com>,
	Peter Geis <pgwipeout@gmail.com>,
	Marc Zyngier <maz@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/12] PCI: rockchip-dwc: Tear down INTx handler and IRQ domain on host init failure
Date: Fri, 11 Dec 2026 16:26:18 +0000
Message-ID: <20261211162734.32596-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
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

If dw_pcie_host_init() fails in rockchip_pcie_configure_rc(), the
chained INTx handler and rockchip->irq_domain remain registered after
probe fails and devres frees rockchip, allowing a subsequent interrupt
to use freed memory.

Clear the chained handler, wait for any in-flight hardirq handler with
synchronize_rcu(), clear the handler data, and remove
rockchip->irq_domain on the dw_pcie_host_init() error path.

Fixes: e8aae154df61 ("PCI: rockchip-dwc: Add legacy interrupt support")
Closes: https://sashiko.dev/#/bug/linux-ad1fc26b-fb91-4418-9180-13dbf99b5cd9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pci/controller/dwc/pcie-dw-rockchip.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
index a1b0d8b9c34f..2ae9e24cea01 100644
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@ -821,6 +821,10 @@ static int rockchip_pcie_configure_rc(struct platform_device *pdev,
 	ret = dw_pcie_host_init(pp);
 	if (ret) {
 		dev_err(dev, "failed to initialize host\n");
+		irq_set_chained_handler(irq, NULL);
+		synchronize_rcu();
+		irq_set_handler_data(irq, NULL);
+		irq_domain_remove(rockchip->irq_domain);
 		return ret;
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog


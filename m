Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868824;
	b=iHrix0gA4suKd4vb9GurKvveqaW6hZTsWg5VHsr+L0Her+pqyu04ZxCVe5GKU7F+8qGC
	 7uiIyqgM68iij+W8RvMV5oRT9YH+SQG9soZyJpplVc/9a+MFl5CgrynmZA8jVpzyOE528
	 XFGB1sztqbXPskF8rw2Wk2Bn+37AxA9o9BCRUcrni4cmmr0OHzH335SmAerT4DQ5Ea5jp
	 Y4Gl90DMobaN6jaIj41a5jmd6XM+0n7OPLyh+8leev/kB7XUBZt2HAv9JZCUQwE3cnA4+
	 qiRca+6l/CGN9wgkPWtq4z5ULLUFc4gyxnSCJI7adUGyXQ6wr6El9F+aIqViQyxoK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868824;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=L4hT3aujNnZ+yYfDAUQ7niRzoIoj0f/L+HIBUnBQP2Q=;
	b=mxApQsJrDY2rFeqHBtAvLNS2Ksa9oSyqBWcL4LZK8HqGIuwnElR7v6NL1Wvx+GbH2KFi
	 zkhYcY1Bbk8bEuQcvororqgFsHjyG1bfs7Q2UYSpfBcdYTw3WPbnluHV/KqSkj3QXkg7E
	 o+E1y33r/V2s9abaYunoFqu9AkvypBsz7hV7Nl9zYppdUsomhl+uVXHmnkEf7WeYk7Z8/
	 thFJ6hG9b2yk8PudewE0IOdkbEtcXrXnes7FAa+ajfMty7lTIn71174qEtn0QDSwXSbAR
	 IPcPOdwISBXubdOPoaUvO1SlXTJc3ht/RaidFjx2cnD/DuwNwKChjUfimRbmDXucdBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Fetq+GuA;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD180606A31A;
	Thu, 10 Dec 2026 02:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD180606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Fetq+GuA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=L4
	hT3aujNnZ+yYfDAUQ7niRzoIoj0f/L+HIBUnBQP2Q=; b=Fetq+GuA4tZT5PcHGR
	DzaN0Rh3ksB41dLRqvccs3KGqmQDnJaNxAbMUM8C7MMOVq3sDblKo+SIWE95bxCJ
	AUl4a3D+xlcHF/R52cYIE4a1Y0PBX2BJivGeMTbR2ais0vrxiwQ68FwbURRNSI0r
	RAvPzDoMHAJUMG9H49k7MtCC0=
Received: from Precision-7960.. (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgC3p3uxChprEDsvJw--.41190S3;
	Thu, 10 Dec 2026 10:13:07 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	bhelgaas@google.com,
	mani@kernel.org,
	yue.wang@Amlogic.com
Cc: neil.armstrong@linaro.org,
	robh@kernel.org,
	jingoohan1@gmail.com,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hans Zhang <18255117159@163.com>
Subject: [PATCH 1/2] PCI: meson: Remove dangerous MPS configuration
Date: Thu, 10 Dec 2026 10:12:59 +0800
Message-ID: <20261210021300.1804221-2-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210021300.1804221-1-18255117159@163.com>
References: <20261210021300.1804221-1-18255117159@163.com>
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
X-CM-TRANSID:PCgvCgC3p3uxChprEDsvJw--.41190S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxur45Gr1UWw1rGFWxWF15Jwb_yoW5Xr47pF
	y3XFs5tF4fJF45Gr4qka1rua13Jas3Cw17JFZIg3yfuFnIk3yUXa42kFWrGryxXrW8Xa4F
	grn8Jw4UZ3WYqr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRBWl9UUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6xMQs2saCrNolAAA3v

meson_pcie_host_init() previously set the Root Port Max_Payload_Size
to 256, which was an optimization as long as downstream devices had
Max_Payload_Size Supported of at least 256.

But if a downstream device with MPSS=128 issued a MemRd larger than
128, it could receive a completion larger than it could handle,
resulting in a Malformed TLP error.

The PCI core now increases the Root Port MPS as long as it remains
less than or equal to the MPSS of all downstream devices, so the
dangerous meson optimization is no longer necessary.

Remove meson_set_max_payload() and related code.

Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")
Signed-off-by: Hans Zhang <18255117159@163.com>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
---
 drivers/pci/controller/dwc/pci-meson.c | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index fbc3485e070e..2cdbc56fb21e 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -21,7 +21,6 @@
 
 #define to_meson_pcie(x) dev_get_drvdata((x)->dev)
 
-#define PCIE_CAP_MAX_PAYLOAD_SIZE(x)	((x) << 5)
 #define PCIE_CAP_MAX_READ_REQ_SIZE(x)	((x) << 12)
 
 /* PCIe specific config registers */
@@ -37,7 +36,6 @@
 #define PM_CURRENT_STATE(x)		(((x) >> 7) & 0x1)
 
 #define PORT_CLK_RATE			100000000UL
-#define MAX_PAYLOAD_SIZE		256
 #define MAX_READ_REQ_SIZE		256
 #define PCIE_RESET_DELAY		500
 #define PCIE_SHARED_RESET		1
@@ -273,22 +271,6 @@ static int meson_size_to_payload(struct meson_pcie *mp, int size)
 	return fls(size) - 8;
 }
 
-static void meson_set_max_payload(struct meson_pcie *mp, int size)
-{
-	struct dw_pcie *pci = &mp->pci;
-	u32 val;
-	u16 offset = dw_pcie_find_capability(pci, PCI_CAP_ID_EXP);
-	int max_payload_size = meson_size_to_payload(mp, size);
-
-	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
-	val &= ~PCI_EXP_DEVCTL_PAYLOAD;
-	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
-
-	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
-	val |= PCIE_CAP_MAX_PAYLOAD_SIZE(max_payload_size);
-	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
-}
-
 static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
 {
 	struct dw_pcie *pci = &mp->pci;
@@ -363,7 +345,6 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
 
 	pp->bridge->ops = &meson_pci_ops;
 
-	meson_set_max_payload(mp, MAX_PAYLOAD_SIZE);
 	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
 
 	return 0;
-- 
2.43.0


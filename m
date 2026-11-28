Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=145.253.228.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903948;
	b=oxDYcwBT9/Wh/yYvtVYTMIpbv669K54GEyAXm+0R7WN6ejh/+nIxeIic8wI2NMs/pfLF
	 9pf1Ks4xq5zcpTrmjYPHXHzCZ9bU8TDX8htZPla3kAqpilmANuveDxwtPO+qubxE7FHTh
	 J5aj9U0x+ecg+Te7Sl4lPNZjowVd7SMS/MgGKq34BRj7fozSPJGMZJ9pNa7rJpTu6Dq10
	 xRfyhWvs6Mf1S9mf1rNaEjaf/J+kzCbN+3OdwVczneey2dpzxSuyghq+Cy+5H3pnXLB10
	 n+q0k8+PWJjLFOH0U9m4LWOZ0KWGNvaYFGWFkwsft28nW6AU79dP0ytKPwepZBzdzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903948;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-purgate-server:X-purgate-type:X-purgate:
	 X-purgate-size:X-purgate-ID;
	bh=m2Jb5BJaCkvEwr5202RcP7Jh93/i1Wbxlxvwn67XYD8=;
	b=oH6Ebop6+SEjrtHZp2aivQaJ2WVnlPNQpDMfFXo1G4CVXnVOWIHmNm6Jzs7xKcPeRKsH
	 uSsQrS3kgPvCwskjHbZm7jqdFfj0UmfLHgjvYWvPIy/leXbB39XoUL71sQnXPXxERXje7
	 BQaWOfkqgHrn/8qfkoJWwidS4/dbH0RTxRNMvA3GJ8CyJg8JF86ccIiD7VfAHBTEE9Yb0
	 CbdXeN1TloW5SewunoywbSnelb35KNGKqxymyf1bRhYZYJE9L3xGtmzIsJ1Mn0BWLl5j+
	 xPjei7OJeuUCFE8r2TBwi3a5XpbD8EyrP79MfkUiIme9y3g95ERoF90n7Q+CexYuWEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vodafonemail.de;
	spf=pass smtp.mailfrom=vodafonemail.de;
	dkim=pass header.d=vodafonemail.de header.i=@vodafonemail.de header.a=rsa-sha256 header.s=vfde-mb-mr2-23sep header.b=y2dCz98E;
	arc=none smtp.remote-ip=145.253.228.165
Received: from mr5.vodafonemail.de (mr5.vodafonemail.de [145.253.228.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F20606A31C;
	Sat, 28 Nov 2026 22:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F20606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vodafonemail.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vodafonemail.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=vodafonemail.de header.i=@vodafonemail.de header.a=rsa-sha256 header.s=vfde-mb-mr2-23sep header.b=y2dCz98E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vodafonemail.de;
	s=vfde-mb-mr2-23sep; t=1795903938;
	bh=m2Jb5BJaCkvEwr5202RcP7Jh93/i1Wbxlxvwn67XYD8=;
	h=From:To:Subject:Date:Message-ID:X-Mailer:From;
	b=y2dCz98EX8exAp2zin/lA50pV2nOhj2Uwa2WTrZE68JweU/EYFhimUKulm6eOcChg
	 jOAX2PDCAd/BddEbF7x4W81NlLY457v3kPw7RusQWG6TYTFUHVo67uNw45WiW67NDn
	 ZapBYVRLO7Z5AUVUU65sGEDUQW7m4Fqyax6b5Ygc=
Received: from smtp.vodafone.de (unknown [10.5.0.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by mr5.vodafonemail.de (Postfix) with ESMTPS id 4jcPfB6Tsyz3sTdv;
	Sat, 28 Nov 2026 22:12:18 +0000 (UTC)
Received: from tachyon.qsoe.net (ipservice-092-208-226-177.092.208.pools.vodafone-ip.de [92.208.226.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp.vodafone.de (Postfix) with ESMTPSA id 4jcPdn2j0Lz95XY;
	Sat, 28 Nov 2026 22:11:54 +0000 (UTC)
Received: by tachyon.qsoe.net (Postfix, from userid 516)
	id BD7FE2E0063; Sat, 28 Nov 2026 23:11:53 +0100 (CET)
From: Yuri Zaporozhets <yuriz@vodafonemail.de>
To: Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuri Zaporozhets <yuriz@vodafonemail.de>
Subject: [PATCH] PCI: dwc: Don't warn when the 32-bit MSI address allocation fails
Date: Sat, 28 Nov 2026 23:11:27 +0100
Message-ID: <20261128221127.147325-1-yuriz@vodafonemail.de>
X-Mailer: git-send-email 2.55.0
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
X-purgate-server: smtpa03
X-purgate-type: clean
X-purgate: clean
X-purgate-size: 2868
X-purgate-ID: 155817::1795903938-9CFCDDAF-561169EA/0/0

Since commit f3a296405b6e ("PCI: dwc: Strengthen the MSI address
allocation logic"), dw_pcie_msi_host_init() first tries to allocate the
iMSI-RX target address below 4 GiB, and falls back to a 64-bit address
if that fails. The fallback exists for platforms that have no 32-bit DMA
addresses, so on those platforms the first allocation is expected to
fail. The cfg0_base shortcut taken before it does not apply when the
"config" window itself is above 4 GiB, as it is on the K3.

The page allocator cannot know that, and reports the failure with a
full warn_alloc() splat on every boot. On a SpacemiT K3, whose RAM
starts at 4 GiB, with gigabytes free:

  page allocation failure: order:0, mode:0xcc4(GFP_KERNEL|GFP_DMA32), [...]
  Call Trace:
  [...]
   warn_alloc+0xea/0x100
   __alloc_pages_slowpath.constprop.0+0x8bc/0xf4a
  [...]
   dmam_alloc_attrs+0x50/0x98
   dw_pcie_msi_host_init+0xe0/0x26a
   dw_pcie_host_init+0x2fa/0x45e
  [...]
  Mem-Info:
  [...]
   free:1442450 free_pcp:0 free_cma:0
  [...]
  Failed to allocate 32-bit MSI address

Pass __GFP_NOWARN to the 32-bit attempt; dmam_alloc_coherent() turns it
into DMA_ATTR_NO_WARN for the DMA layer as well. The driver's own
dev_warn() still reports that the 32-bit allocation failed, which is
what matters: endpoints that only support 32-bit MSI addresses will not
get MSIs. A failure of the 64-bit attempt is still reported as before.

The K3's PCIe controller is not supported in mainline yet; this was
seen with an out-of-tree glue driver that calls dw_pcie_host_init(). The
path is generic, though: any DWC host whose "config" window is above
4 GiB and which has no memory below 4 GiB takes it.

The problem was diagnosed, and this change and changelog drafted, with
an AI coding assistant (Claude, Anthropic). Tested on a SpacemiT K3
Pico-ITX: the warn_alloc() splat is gone, the dev_warn() remains, and
the port's devices get their MSIs from the 64-bit target address.

Fixes: f3a296405b6e ("PCI: dwc: Strengthen the MSI address allocation logic")
Signed-off-by: Yuri Zaporozhets <yuriz@vodafonemail.de>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index ab343ed53ba5..0ac669c26afe 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -375,7 +375,7 @@ int dw_pcie_msi_host_init(struct dw_pcie_rp *pp)
 	ret = dma_set_coherent_mask(dev, DMA_BIT_MASK(32));
 	if (!ret)
 		msi_vaddr = dmam_alloc_coherent(dev, sizeof(u64), &pp->msi_data,
-						GFP_KERNEL);
+						GFP_KERNEL | __GFP_NOWARN);
 
 	if (!msi_vaddr) {
 		dev_warn(dev, "Failed to allocate 32-bit MSI address\n");
-- 
2.55.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=154.81.10.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216768;
	b=h57FXAGhNUjR/KRUnHzvOeXAw+Bzgwd9zJR9AcmSq6QQEMoW4CuZ7JjfmJm1N+2KYYO1
	 znhIYXn3zQsIPrnnBPUTAJL9e91zfmYTyLQzBYPCm5uDk7j+N/6LvZ+uenU3zKN6NTBoS
	 4hGv3VDXrSWuxSPsz3dTBrkNykNTQlBRIVJ7GXdYf5O64B9OVx/zEvpXTx1A6+pe9MSmn
	 toonSojG8uwU8fY52rolM3aH4Y4HywdMrBfqGKEWKIIvDes0bY75slIYCWL8R0CEck91q
	 wPgMZjncmbnhH4vg49BKOXEwqfrS2K0YqUdlNtvj1ONtbagzGsxuufPYJ5iKkIpR6OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216768;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Dro+dlVcSgyKyLTFZdVf0N7Y1PtiCr4wMOnLbYfTu+Y=;
	b=GW78VYM99tGXaP3H4/8Tmgw959FKwtn4tResx9nEW1vLGyMedmzWt925fBZXtUbi0R4i
	 38b2Mg54D5uVatyMlwCZhLKeJwr9d2G0O/S1id5wFL2o9YYPr7OQtCx76WawMnuLgTvoh
	 V2jH2rnmvYpgZkBn1QMjpf1/3tl3o2GUo5Y28RuQbOfx2Z2j1VXXPfw+VA5AzkIh7VE7Q
	 Amp8iuLOByBKMRyup40lombine0W3urTpxu7pnU9W8RcRW4WS/fRtxo0FnFvPPOllUOvS
	 7R1IkZpkQ1fG4AJvwpg1f5yUpA+5kuhx8+DWiEM3JxOWFISYDEAXSsIsiiy53WD1d0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=AMr5lwte;
	arc=none smtp.remote-ip=154.81.10.159
Received: from mail-m10159.netease.com (mail-m10159.netease.com [154.81.10.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFCE606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 02:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=AMr5lwte
Received: from host-dc.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70c6643a7;
	Mon, 14 Dec 2026 10:52:37 +0800 (GMT+08:00)
From: Ja Mozart <zhangtao.ma@rock-chips.com>
To: Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	linux-rockchip@lists.infradead.org,
	Ja Mozart <zhangtao.ma@rock-chips.com>
Subject: [PATCH] PCI: dwc: Fix uninitialized pre_pos in dw_pcie_remove_ext_capability()
Date: Mon, 14 Dec 2026 10:52:12 +0800
Message-Id: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa27277650f09d9kunmbf1f57471255027
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ0xCVhofTk1LHh8eGUMeSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZS1VLVUtVS1
	kG
DKIM-Signature: a=rsa-sha256;
	b=AMr5lwtezBMiRC4r+fBjBSsETtwRserX79fLu9FIQk9cfwivstZkE/AZsXcucakjuow+WBBgRLkawBJa1SmON2AJ52rDzK+09rqYGDKRn3FVwTVIoNbvDVtgexPKzGDKlITh6FlFtD3PJ0c8Iw2TSszNcF1w2/ndDU8EkWCNAyE=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=Dro+dlVcSgyKyLTFZdVf0N7Y1PtiCr4wMOnLbYfTu+Y=;
	h=date:mime-version:subject:message-id:from;

PCI_FIND_NEXT_EXT_CAP() stores the preceding capability position through a
u16 pointer:

	*(u16 *)prev_ptr = __prev_pos;

but dw_pcie_remove_ext_capability() declares pre_pos as int.  Only the low
16 bits get initialized, the upper 16 bits keep whatever was on the stack,
and that garbage is later used as a DBI register offset:

	pre_header = dw_pcie_readl_dbi(pci, pre_pos);

which can read from an unmapped address and crash:

  Unable to handle kernel paging request at virtual address ffff80009bd10148
  ...
  dw_pcie_read
  dw_pcie_remove_ext_capability
  rockchip_pcie_ep_init
  dw_pcie_ep_init_registers

Declare pre_pos (and cap_pos) as u16 so the whole variable is initialized
by the macro, as already done in dw_pcie_remove_capability() for the
standard capability path.

Fixes: 0183562f1e82 ("PCI: dwc: Add new APIs to remove standard and extended Capability")
Signed-off-by: Ja Mozart <zhangtao.ma@rock-chips.com>
---
 drivers/pci/controller/dwc/pcie-designware.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index 44f8125b9251..6099e29cadc0 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -265,7 +265,8 @@ EXPORT_SYMBOL_GPL(dw_pcie_remove_capability);
 
 void dw_pcie_remove_ext_capability(struct dw_pcie *pci, u8 cap)
 {
-	int cap_pos, next_pos, pre_pos;
+	u16 cap_pos, pre_pos;
+	int next_pos;
 	u32 pre_header, header;
 
 	cap_pos = PCI_FIND_NEXT_EXT_CAP(dw_pcie_read_cfg, 0, cap, &pre_pos, pci);
-- 
2.34.1


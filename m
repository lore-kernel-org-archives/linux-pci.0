Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966859;
	b=0NwkZ6l3Yc1I85Tc6xZFRNTpzxw8I+JZUOO0QOLz481ZtNBFu+rwaBnyLyIt2I+zmpCW
	 +sA06W6DMe/cTzCizH0LL6mMrWfuJRknqbwXS8dTkTS/XAqtmFVLfrHN+hz069A6rLxys
	 dwgk3TXVqbBGwAuWEUpr7f3rmlXwF3f6j4aj7JHWHrwjg374ktSOFn0HbtLem/iQ0hA8E
	 1CDX9br0KZeBAFwi7d0tPRtq+vL18wC5z1BlZRFOboynP1JTmf8CEBWxnUx37fv6Y9m7X
	 pxI2RS7Sz2RKNbr230to/Prv0tXZa+2LzMP4UAweOxlA9asMudhjHImhS68ZX5jP7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966859;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=l2ddjYyI+k2MVHfZa3anXo1YlZTA1bKwTdbZTIC35nI=;
	b=pjVqHiS2E9dehaLxGXpkF/5SjoMgRbOYQdQFqdB8Uu5U5tKaqTRXwkrPIFZCNMQzgEYu
	 TQd8rMuRuxl9tODpPWSXt6NRuukkDTYwAqvQwMHAfRZVckX7WXTeufuGgbkwLs4FKk78m
	 frRdIPaAcgnjplCC02+VWePvN4E1I8zrlS7ldO9IX5EK3EcmuVJIlCwVq8zD/4/0yBN11
	 EZeqBheg8yPtlUF2Ce8CVZmh/78cVBbUHHGGgMH0EbOsN5tNioKFn1cjwg2iZcHz79ONg
	 In1Kzz7SBaaI/P6f3FX+r6FYx18YIhXHQtc6XVqXuyvbN10fo3fOLKNjunsZiYSFrFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=QXQLfSD1;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168BD606A323;
	Sun, 29 Nov 2026 15:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168BD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=QXQLfSD1
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jcrw14LSzzKm8y;
	Sun, 29 Nov 2026 16:40:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795966849;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=l2ddjYyI+k2MVHfZa3anXo1YlZTA1bKwTdbZTIC35nI=;
	b=QXQLfSD1z7MOU4Lo/7+jc8N82jNcA7oJqQWkvOw/sOlTlOk853pl/Bb1SJ1TPbLNTqy10C
	5kwKDDe7UiMzpoOFi0Jhxw1tBCAsaSB85VQJ5P4nTm+utnV5kiX2XBN9zxtHV/6Ka0KzwX
	N7VLnyVllVX8AhTcbEGl/ohxqk+xJK0ewaZcyZUWTqrTlFxe7ub5hv68++U7PGaiiJ0V3F
	aXuDQDS/V3OydpsgSmZ11/lL1omGAdhvYxdbzOed1TbHngnwAA2oSC+0n16qt/KCg6P1rB
	mNRYH44qQtES2K3QUGqJ8+CkhUnRt/+n0YcJVVV7/o+JaiMrPVpQ0aO3egD5Wg==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-pci@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Koichiro Den <den@valinux.co.jp>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH] PCI: rcar-gen4: Clear common clock bit on R-Car Gen5 SoC controller
Date: Sun, 29 Nov 2026 16:40:17 +0100
Message-ID: <20261129154046.277849-1-marek.vasut+renesas@mailbox.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 9d0e8e81776a26f8bb3
X-MBO-RS-META: punatuhtqryky547xqmootitnxfz1ayx

The R-Car Gen5 SoC uses the controller in SRIS mode, without common
clock. Clear the common clock bit from link control register.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Koichiro Den <den@valinux.co.jp>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
---
 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index 6fd745099103c..758f60b68a61a 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -350,6 +350,10 @@ static int rcar_gen5_pcie_init(struct rcar_gen4_pcie *rcar)
 	FIELD_MODIFY(MSICAP0_MMESCAP_MASK, &val, 4);
 	dw_pcie_writel_dbi(dw, MSICAP0, val);
 
+	val = dw_pcie_readl_dbi(dw, EXPCAP(PCI_EXP_LNKCTL));
+	val &= ~PCI_EXP_LNKCTL_CCC;
+	dw_pcie_writel_dbi(dw, EXPCAP(PCI_EXP_LNKCTL), val);
+
 	dw_pcie_dbi_ro_wr_dis(dw);
 
 	val = readl(rcar->base + PCIEPWRMNGCTRL);
-- 
2.53.0


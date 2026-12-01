Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152971;
	b=M9RKDqcLzCtmdmTJpELNrBA+TCDb0aVjtSeIsoXU/wxyoGEEwDi40VvbZHOoypugrd3M
	 5hvs72qZks0UQ+vb79a8TQjbEy134WL3MnGvbSO7b/Wi38dIW6483sWovLpCKBLQ6dRuM
	 896RVkGBKwjvJWtR0m4EkwRuvHzSHMGDcq2rHPFokW2IJxJZVfzu/BJa2Z0sJINCqWkyW
	 F52dde/D8/qN7P2dZF3KcRaWGnf/EysAzInC6IHK4ciK7e/Z0A4EOSzg5X7V+7uy684Iq
	 Pfg1/6Zp/Gd663LeOjohRcHiFwRPPqWqGQrOKuRxyG25J1loT/2EGYxv8uWuFSANg/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GIxiQ806+bABywRyVYMwchC4j/xOM3GlpyWdVcdsd9g=;
	b=Yi1FOvXsDauWK1use+AVY9dr5gnAYi+05OsFvhILlxg+Q2nBEFZqonOa7ke5KGHWkGQ0
	 8XLumkoowgsiMAMvr0/QX2thqwYWPV1J93eGRADGKryE1sATyiFta5OBMFqvexApUxFwr
	 IXfN/rQohIIAbRbM8Alws3x+O5kWL+Rit8QdrEaNUSiLE2wvl5yDDli1NTIr+SgchdJzB
	 5eRbB3Imsxm20ZgEEW3qiPN0JY8Cwfzf9+5jwpWSMTbPT8fCWaIzPVaqgf2BbD3JC6zfG
	 bCucHulNOGnK1WoJJVxHRvIEoanSmOrRSTwGZrhswyueo/Vz/ZuzC3nVeEIgJD46FSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtCVDQmy;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140BC606A320
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 19:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140BC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtCVDQmy
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so3533293c88.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 11:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152970; x=1796757770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIxiQ806+bABywRyVYMwchC4j/xOM3GlpyWdVcdsd9g=;
        b=WtCVDQmyfN759Q2hByms0Lz+76itRW5xd59DF/PEeMnLqr0/nLUc1ZRm26WHxu8jVp
         SonG0y+DWIcVX+hagTvDi7DowD+vV7Ku6/PQYhfpP0AJ0LAsMgYrrj2INRQpt3wRwI+f
         rJ0Cc+/KBqSqb79o1IfRj4qPEeJGX94Ma2mBbndf+a3+DpMLkswxQt8w5gKdrz1Qof+B
         WS9DOD/Tl9ptRfK9sHi5UeJh0g4SOXomsKTUfkfxCa71nnAH+gvU1rTozWclZHv8i46o
         BK3akcdXA5VAb3FOLDUEr2Q+g34go36LmpjS7RT0uKszgPy954Co/ddyCLtr1npAIpHE
         WmIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152970; x=1796757770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIxiQ806+bABywRyVYMwchC4j/xOM3GlpyWdVcdsd9g=;
        b=SKlHIvi1PYoUlaUKjQjycsFHd32pa+fG0zRRdAOTKXLu99E7a5gV4JsTR+iVDuRUsm
         zxL0uPDI6ULmAymlHqqLTM8hAIvYVlaacOYtG4UNLJVSjuNZ9HFj4QdDCXv+ome08ghP
         7UYXGEaKIeK0+0HUjYNEo6xPzLLGwBgBqo7n6VdspYndULK05Vlln4/9VNWUoqIOeHBu
         9pb6rD2Y6kan93UiEfADRhJOVyaUD+Xhq7uS4x3pHzJ5P507c/+td49wCuYFeOqybm5U
         1V0Sw7kMjLj5YONe3q5TyMYr/b6dr5SucpT4cecFPmamJFcSxUDCuNQMFap47rMi8aS2
         I9cA==
X-Forwarded-Encrypted: i=1; AL+hErENmZ6NFKAzWOxfvTPGP6UmbrhUpbTkEruEmT5vx3Vpgo3JkO4Ez+8wgfqD4ZG1gRfIvzBp3wm1ZX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nzlkf0hDReMk+ab9/y+eB0vnyE86k/ybGVqIr/FdSsyP1ttiW
	6wnwiaKpnSOkU+gYQ55zFjmGeQpa8ZTl86S9wVHtijnCD5X1fiejJY80
X-Gm-Gg: AZFdTZejz8pf8K3SwAY/lpFrWSeRu9yAIcrxiQqm++0UPlUZxZD/PfLjRZi6LJd5Elu
	fjhhuIigDUqLK7gWlA5byxuNWyO2O+EM6YQwiEis3vsSgz3WzBEFuPfdzNo48HxzFZZWnc0d+ln
	2X+QsdxnC88L1eCUCIk/OEUOYBzsyRfu3P3N4FifGjbJIhaap7btPfU2a2i0OfAZzGl8JRN69Ln
	PMyPqBMNZSo0gtdMuBbTmpUaybZ32BPa/C/Aow4y4pL0MeqC4DEIibiOmFO2gDwjdqU2GrvaQFv
	PXlxQK7xns9lesPaa6Pv7z6F68qY9d4bNMdVfXNhd5wCEGKTXqyOjCr5vOOZeA/FJhoEutVBp4u
	Q7O79t1VbdU28SFjOZ57foqlqJdl+BvUiyKETm55ZImIvpccqwZ/Z8MU0YUAmZ4tqadmHsvHns3
	WxjHCgZ1HYxRikalaXvZum0b4ZiHUpZXdt4vikC5shgBLZsM7dc6MMHsE9hwIeUPH8qy73F935y
	RkCXh+ECzDU1JwNkI/PpH8mNM/ECeiPLL8XI4yq3IVyWLqCx62q3zdEdWWSwrBoqJCcVUHjdfIa
	NAlfUh7RmtYIwouX5X+bzFu9a60C1t4T1gE4UgZhbMTrUgBd8HIk7d+QGgYt5/01rEDqnQ==
X-Received: by 2002:a05:7022:4181:b0:1b0:4272:4282 with SMTP id a92af1059eb24-1b5568ba440mr55817481c88.17.1796152969786;
        Tue, 01 Dec 2026 11:22:49 -0800 (PST)
Received: from hp-OMEN-Laptop-15-en0xxx.tailcef561.ts.net ([122.172.81.44])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm102740836c88.6.2026.12.01.11.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:22:49 -0800 (PST)
From: Jayaraj Devaraj <jayarajdmit@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Paul Walmsley <pjw@kernel.org>,
	Greentime Hu <greentime.hu@sifive.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Rob Herring <robh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pci@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jayaraj Devaraj <jayarajdmit@gmail.com>
Subject: [PATCH v2] PCI: fu740: Check return value of clk_prepare_enable()
Date: Wed,  2 Dec 2026 00:52:18 +0530
Message-Id: <20261201192218.35189-1-jayarajdmit@gmail.com>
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

fu740_pcie_host_init() ignores the return value of the second
clk_prepare_enable() call on pcie_aux, so a failure to enable the
clock is silently ignored and the controller is programmed anyway.

Check the return value and propagate the error.

Fixes: e7e21b3a339b ("PCI: fu740: Add SiFive FU740 PCIe host controller driver")
Signed-off-by: Jayaraj Devaraj <jayarajdmit@gmail.com>
---
Changes in v2:
- Add Fixes: tag.
- Rebase on pci/next.

 drivers/pci/controller/dwc/pcie-fu740.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-fu740.c b/drivers/pci/controller/dwc/pcie-fu740.c
index 00ec69a09164..b2eded23b52c 100644
--- a/drivers/pci/controller/dwc/pcie-fu740.c
+++ b/drivers/pci/controller/dwc/pcie-fu740.c
@@ -270,7 +270,11 @@ static int fu740_pcie_host_init(struct dw_pcie_rp *pp)
 	/* Clear hold_phy_rst */
 	writel_relaxed(0x0, afp->mgmt_base + PCIEX8MGMT_APP_HOLD_PHY_RST);
 	/* Enable pcieauxclk */
-	clk_prepare_enable(afp->pcie_aux);
+	ret = clk_prepare_enable(afp->pcie_aux);
+	if (ret) {
+		dev_err(dev, "unable to re-enable pcie_aux clock\n");
+		return ret;
+	}
 	/* Set RC mode */
 	writel_relaxed(0x4, afp->mgmt_base + PCIEX8MGMT_DEVICE_TYPE);
 
-- 
2.34.1


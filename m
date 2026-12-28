Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455228;
	b=wn0At8M9GTS1TRQhs0lH6eGXPwRJJMmkd+q3oK7VI/L0U5QsCGGYTDRYQifoEJjv1v4p
	 UW/plaxUqBn6E2HbCho6n26aBcTaRZf4YBFROL2zaUotrWCmC7oB4x2xpHZUHG7jJ58aM
	 jjHcAtq+sdG7wCyk2DajLqjErB/aSWB/LCf3/dCjSw9wZcVjy5iCVKUJPV1AGH3un+Q9c
	 tUyc4e24J4ex3EeyYqyIanLt3W0tCyjIfvbFCz01Qxr0/IVIT0qYLUEfGMVj7nft+l3Io
	 d8G9qEbthVusAHBdXu4mocKolFZeInAoX9o7AomFq1HpAsSRLgnfSi+xJz0n6LdTfJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=;
	b=iy+pozIj+YXfO7kNPz8Xf0QMdSRRcG5wa2znstix0vriyF2Om7AyffGQ2GarMIkq36oO
	 JK8kLT4e4yKPx8luCeBsWdqBRlTR49Q6NhypH6zwBCkFNPEXXn5m+CIxnwMahQcR3tnZM
	 QgDdBN4NXhrgqb9AXFBKnJGGWDz2ghhI+B8oxflHn/bf4EaZ95nSmiWuhvFRTT4a/C3PZ
	 0e1IXIbehUsm0CmnUUsQmAY0WFUJI43Jy3AcXfrUWRHWMRdlfdkGLA6rcafDI+8RR3LaI
	 xUH0F8/VI7KJdq+2dMTNcM1h3fGlfJCgVOrKzENWh2HFJ7hPJPDaN4jSTBdGtZjnQOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Dhtp/Ppy";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45775606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 10:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45775606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Dhtp/Ppy
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d387cb0a3so1635863eec.1
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 02:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455227; x=1799060027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=;
        b=Dhtp/PpywI7SuufsX+Hr87n9UzDPlzPSOj5d4dhxBKVw1DJVXZkQFz/8hmGxvat8jQ
         AZa5927/JkdKHCAVOUZKmvvMRGRvqIHSywsPC6JuW6hvaRpiBKw1EnI9bBtLPcLK/9OL
         LoHZDdrN1p/Rh0V5ubq92p2xCHcV2fMOWcTdQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455227; x=1799060027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=;
        b=Gi2+eQnQB1v+MafwDeiWxwt8Stqw8gMVnLkn54XDVhNmYffE3K/ZaVQJ1dq4cqac/a
         QethapKQPn+bGqIN91dNCG+A06Zm7L57TQ4kAh2Wum3Hc42QWQAZeYWx2Q2myLClhoR6
         axJ7MP2rogrqm8mBi3jRTDtbpG4vP1dnY8lgi+YvPTt0uOJGuHKnJ9++btTaaDiqdyak
         TocNvH/atKjc8in4FXwYR+tLWRLg5vrzA6iM218tUSZpNxJIpDw4nFo0PoDvPz/GWtRr
         cZQtWKPt9B2ZLxSt/4wJ11LmOl8mTqEEMHFeeNcof01PvwWKvioCrfBu+4U2N85Qs6Lf
         +MHQ==
X-Forwarded-Encrypted: i=1; AL+hErHuOogP8MzeAiHqC65+psEHrIO2Oj4zp3N7dvPw8tJCRfIWFFBEuhJr2ERUXDDi2b2sX4lC0b4cP3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOhhwH4f/PRrY6tEjkLBKXy2uQqGiyClgLyE+RqJ21etELFgtC
	65SF+DV8Ic6oZyC2eAJysF1Ax18y4T75Gj+htoCkjnhLWh1RNEvOoGrpgXZgdvU1OA==
X-Gm-Gg: AZFdTZccglwSW8FY98BV7yGdrxXdsuyAntcq///qORRZZSdAgVdT4XvyDYXnZ/BzD1a
	AtTSn1hahAGUdsV9ggippFdM6TYb/1y3o0+vgrIrCDnGFHAIIRRaeM5AalGWkgUvICQ76Y5DjY6
	C0SKlnHjuQF0dDoMZMret7u1143160vPTDA68uTYQ20XBG/kptu3ZMRQULLhXcFCSWxqwsHBGmo
	fogX9aF3pfd3DGF22mncOo1cwP2Un9J6HCLnx3umxZLnZ1BeS/sE/pX1Z1uYhIjkSf2mYAQlXVU
	h9mKFI76i5OQ7NK4fxjdssmGPCcGRjB79N2iGwJ1ldmxIroxI9Srk6y03Jg0CLyVIZMib9zcxsp
	38md8YqVAQ1Q/aqNQ6uqjk/edH0ituuEOphvr9EnEwY8suGtE9nDaNR4AJEJPvCXsRkVHN7fPFk
	rmeNtMQM6ZfTWehxQqs5R+W/LM01a0ApUZzGft15nLEGHty/iS2z9WIYf0VfMnpyoCe4nFlVYH2
	5JDWP2bfk8PV2ZwMPccIegHHkcKxh8NgW6JOmRd8qn4etYcygyWdWaYyGdIC8A4VjERKQp1M7h3
	qb1HmDKnS5XNnhL4gJurSQRF52mySLmD7P/3rUV7s5L2GuTF69IVLQfupurz8FpKnXbd/blvCYt
	JpzNhr03Ok8ACsF1llxmiQLV7pZtwFxZVMjYckOF/
X-Received: by 2002:a05:7301:1484:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38b27ad3efamr33441214eec.14.1798455227299;
        Mon, 28 Dec 2026 02:53:47 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:46 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 28 Dec 2026 18:53:18 +0800
Subject: [PATCH 1/2] PCI: mediatek-gen3: Use raw_spin_lock_irqsave() in IRQ
 save/restore
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-1-d3adc44b5934@chromium.org>
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
In-Reply-To: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Jianjun Wang <jianjun.wang@mediatek.com>, linux-pci@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

pcie->irq_lock is acquired in interrupt context by the MSI and INTx
irq_chip callbacks, so mtk_pcie_irq_save() and mtk_pcie_irq_restore()
can't use plain raw_spin_lock() with local IRQs enabled.

Use raw_spin_lock_irqsave() and raw_spin_unlock_irqrestore() instead.

Fixes: d537dc125f07 ("PCI: mediatek-gen3: Add system PM support")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 970efdcf1cb1..6c1e124e72a4 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -1303,9 +1303,10 @@ static void mtk_pcie_shutdown(struct platform_device *pdev)
 
 static void mtk_pcie_irq_save(struct mtk_gen3_pcie *pcie)
 {
+	unsigned long flags;
 	int i;
 
-	raw_spin_lock(&pcie->irq_lock);
+	raw_spin_lock_irqsave(&pcie->irq_lock, flags);
 
 	pcie->saved_irq_state = readl_relaxed(pcie->base + PCIE_INT_ENABLE_REG);
 
@@ -1316,14 +1317,15 @@ static void mtk_pcie_irq_save(struct mtk_gen3_pcie *pcie)
 					   PCIE_MSI_SET_ENABLE_OFFSET);
 	}
 
-	raw_spin_unlock(&pcie->irq_lock);
+	raw_spin_unlock_irqrestore(&pcie->irq_lock, flags);
 }
 
 static void mtk_pcie_irq_restore(struct mtk_gen3_pcie *pcie)
 {
+	unsigned long flags;
 	int i;
 
-	raw_spin_lock(&pcie->irq_lock);
+	raw_spin_lock_irqsave(&pcie->irq_lock, flags);
 
 	writel_relaxed(pcie->saved_irq_state, pcie->base + PCIE_INT_ENABLE_REG);
 
@@ -1334,7 +1336,7 @@ static void mtk_pcie_irq_restore(struct mtk_gen3_pcie *pcie)
 			       msi_set->base + PCIE_MSI_SET_ENABLE_OFFSET);
 	}
 
-	raw_spin_unlock(&pcie->irq_lock);
+	raw_spin_unlock_irqrestore(&pcie->irq_lock, flags);
 }
 
 static int mtk_pcie_turn_off_link(struct mtk_gen3_pcie *pcie)

-- 
2.98.0.rc2.307.g244b56dba8-goog


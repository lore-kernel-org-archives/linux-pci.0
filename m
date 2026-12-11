Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953753;
	b=XkmQIkpqWVTmdomjtcnbR/98frM1lhBwdkwM6bw7lwLgqYqeNRyrBqPREbOsgT7SF6W/
	 PxTjxcO2VUvuw77gBslVVboVkQKYonW/PMzmypgoQqOKu7tJiS+Vl65tO7xd4EyXx41rq
	 7edgz/WhQc2RnRlHdxpKeTA9cXQ1tH0vD7q7FN8jtXMBinO9bc6aOJvPL4DVuOm3RG0kb
	 npWM9jer8rIqClW751HNj/7aqHQojqcCHq5IzExdhpIiOlBNpqSs1FYMH9Jjc+bZMeENP
	 ZBdwQAYQmfs13SMCxPGKrweTCzvTU0/M9yPw1Av5sf9D7l+GgkTrNEekUFBvl5jpjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ii5aur3RzcHbZQo/53ADHhfkbnZ6JrOIsM97uO395jA=;
	b=jZuzZvcBn1VgGfbjzQIK/W0ggDGrrDw7fRPE1/bsQswqq7sW8R/vuipAcOrdrRWnVDbK
	 Q4uxI/fAmLr7ELu7WR25pLrvzDirVtTzmDRn/qmviCsMB6BjgDqORt83JDHM3Nmbc7GTo
	 ZEQBP0/gtoDkpMeDGZcuSFHtST9T4FtBYvAYLYbKNxKzvM46uO84I0+opjcpA+jF/GPf+
	 VCtL/mxcEpQpyN4zoKX1ldxCK7CVCUaHiUUEplXAoHqT28JLATxl1m7FOGo25Df1fcnfW
	 9xTVsKtg+yPf3wknbjcnBGWh4i6f1QkilPYzNGeEG1wUtxv9HykAfyaSwqUFFEpurYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjYtnWug;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CC8606A329
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 01:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05CC8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjYtnWug
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so514891eec.1
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 17:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953752; x=1797558552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ii5aur3RzcHbZQo/53ADHhfkbnZ6JrOIsM97uO395jA=;
        b=MjYtnWug7oLnB2xWQK4yNMLb4+oQXf1mY3wvLv/v/pcNdfRYAf+6zMiWPxOv59IVaF
         Bi+2lWpnn4h/Jq79bQWsPc1gX/9gtAFDaisMhZkiKBOzuHz9AkuHxQqeeUkIFEy4EZuY
         4eIhlaKVjYICl+1fIQoYQ10BUhWbG/t0IrxvUi4SzQos5LMJOS7TEKXfd/F4K9B8K23N
         7HcSBHzxdD4xQsOTcHnMROE9gJ3waHcrFSlCT8OA5StB+EDpxybtIciwYH58hGaocNUB
         jRwBAe3DD1sU9RvBkZbuRw2Q5nZ8XRIhOuwbOYu8H0ornCga2D7ZW/QvuquN/xQ7D6RB
         bDCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953752; x=1797558552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ii5aur3RzcHbZQo/53ADHhfkbnZ6JrOIsM97uO395jA=;
        b=IH+dXhojlSVKaQAj9rSUmH6RtPdhg6ryuE7JwqYvSfzxoYx2IjutOPnEp6vLL8+oUC
         v03v6aMlajqzgKZM/a13QWI94f8bg8xlj8sX8ZQQBr/D1ApPQwf4mwmFH82JfeYnE6/l
         7FKRvzwlxW36oHgb1OLot0j7Qz985bT0kh0rls0GNhSoetI73zdg0vzDeNBYNxV0v7BI
         ptVTouSThB7B11o1JeEtBdMgS+xlfAYsHCHZ8PaFfbtVTFkmAzA1QtwiWaU7bkd/M2ka
         Dt1m0Prk4sESnaqe8PJic9ODksL8bP+ZiKnBuzuNZlV9SdWL2IiMsFth//caFa4/xFdx
         aV4Q==
X-Forwarded-Encrypted: i=1; AL+hErFIFXP+u8x9FgCWH4Faw+OHJ5ncsf/Yb913n5TVlDDwoqU+udCzQeRkrXCs0EFppaHlVZJV7cYnrv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYqohpdtyrkkQ5Pi/WLH/g8X/b1YLy72fp8xwOtoGyRyw5WneE
	IMSM9RomZAwc4wZMT//bd8vajFseTgMN0rAUR32jJDavq2KBfWlXmYR5
X-Gm-Gg: AZFdTZcjsqMm1vMyOONnw49ZUult7XkCpuY9YWKLd8BLiORxdBfcEQDs2fhGQETfeqf
	3wPyrQ8dObEFFIDZ9gJ8MSSBbq9s7ZPL7tVol/5PwQuDrZJF1srdEwp7NL1myDfUm5OFzqA5ZX1
	eGMfHflOMlRGq5yLZKPCFXuQ/nMRby2+15pYhTGbOvkYOJl+S04O3LCP/3emcrcUC8gjfE3ldqg
	47801gWy5r1LL7KJWtpwUz6hR1/Qre3x4WBCjfrhesUr/mIVhl7bh/FSycNdsRVw89MuDEXXDin
	Lgg6zB/JTas3YTGHfSgeFMgP/LWJuauaUoS5t/f0QCeTc6PWns1I1LfpHLvq3wDA1EznOS4WSv2
	OeXZUOW6c3u/YnjgQ4mQwgOeTV52wcta7kUk4KEjTMQoCmIdOKZ1cdj5d2fyj+m28+zkuahX/n6
	7aqOonmxlQAXPZ6Lt8P283Xumm4Ay3vXKzeuKmLgsrRWpx/qnjPLKzY9MVmGj5gWSv0oRStAwPN
	2UUJSsLZizEqP3Gh+zy+sx0xE5izp9rc66GGzHR81KslXOQJR/pqIxhfgEfdaoPxuM1aN31VgE2
	fr2cyYImu3Xh7gF+GdjVQZvRQw8pYmgqN/n3Uw==
X-Received: by 2002:a05:7300:7fa6:b0:369:fbc1:89c2 with SMTP id 5a478bee46e88-389e35ec4d5mr1139383eec.8.1796953751990;
        Thu, 10 Dec 2026 17:49:11 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm473944eec.13.2026.12.10.17.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:11 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: mediatek-gen3: Fix inverted max-link-speed comparison
Date: Thu, 10 Dec 2026 17:49:06 -0800
Message-ID: <20261211014906.2957119-1-yyh94306@gmail.com>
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

In mtk_pcie_setup(), the controller capability check tests
`max_speed <= err` instead of `err <= max_speed`. As a result, a valid
max-link-speed limit lower than the controller maximum (such as Gen2 on
a Gen3 controller) is silently ignored, while a speed higher than the
controller maximum is accepted and programmed into pcie->max_link_speed.

Invert the comparison to `err <= max_speed` so pcie->max_link_speed is
only overridden when the requested link speed is within the controller's
supported capability.

Fixes: ade7da14954a ("PCI: mediatek-gen3: Add support for setting max-link-speed limit")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index e2fb6e372..970efdcf1 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -1205,7 +1205,7 @@ static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)
 		max_speed = mtk_pcie_get_controller_max_link_speed(pcie);
 
 		/* Set max_link_speed only if the controller supports it */
-		if (max_speed >= 0 && max_speed <= err) {
+		if (max_speed >= 0 && err <= max_speed) {
 			pcie->max_link_speed = err;
 			dev_info(pcie->dev,
 				 "maximum controller link speed Gen%d, overriding to Gen%u",
-- 
2.43.0


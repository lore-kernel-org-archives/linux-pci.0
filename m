Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563930;
	b=wiSp2el74RYESwbfQN7nW9HBlfm9p34zi3fhe7fHyEIfuQjFh8N1QoFqlQzXPwg0SVDD
	 kw5HykVzXzB3jKwg8jWlF326DOa9JPDh4pwhsDppSw+O6aPeLTI0mjXO241fSWfALxHNs
	 BKuZxIVAYwaHjiIi2B5M77LHlKvJCtafVHaQYqbJWuqZ/iZCoOQe8jR5Upvxsix7LDdM2
	 SeMj9mAxlBnwUl5w0Q+9bjXHoBPCSBtlVB8NMiijJ/Kuv+zIhrCLxiMoYk11kx9E2xU3W
	 7ASZtwdnCg1hSb5p+rf4G+C5TVr6k5vigGByptyvZ7VsZBoAsTLfjRSBR41lMb/gQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sFnjvOphHpoeK2u8s3VapMOpA0LR1Lz8H8jbTkUMU8E=;
	b=vd+zP7uyAeG/HdxWBe723/NFG4BTyu6jCiBa+jaV51wyMCybBfCrQiB2BW8nq7z+S2d4
	 FnHOxKcDEuxtKUEDjQz6pSLzP5JZWHuY4ssdgUAbJqFoVO0JGXKmaluYgtD/4Rtiz2TRa
	 pdr6oIgbc1bv98e4DUfaiK+6+E9OUzNpo6AvvniIAa1xh30R/G3OmidJXr3KTxeJlMuPw
	 YlXkRMn5ELq+Si8ZtdppaRvz3n+bwBmYdgnoS0HSSQYdfcKOtDbRnFR/yjrkba1TKu26C
	 m7yV/2VtihGZnOdARDKmo/Z+wLc56ZckSBwuSVSgz8dlkjwu6iBSjzsKy3e3o8/1RNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhjI1l8O;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BE5606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhjI1l8O
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a43c0b706so2231063eec.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563929; x=1798168729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFnjvOphHpoeK2u8s3VapMOpA0LR1Lz8H8jbTkUMU8E=;
        b=NhjI1l8OH/nqoQVwPeULiCoBUPfFgMteMqLYotBn/xNzZq//qkWZMII4MxW0/GeNJg
         ZtWZTZbh70+MPVgZtApb8lpJF87WPiuuBkE7AoEHZiadQZvDW6PDnGaD62IXkU6tv5rJ
         6hx4O21ac1oSe1WJLiOW9wPORddEoeGDSZFNoioHvLYY4WQy2LQsejKDLoNTw/akItWa
         ArYz2tYoDv9BUzTtWEinlUGWZX/mpvYVnFABeXKGFpApcMkP6jQ7bxbDF6UFI53lXVZd
         MJgkwbq/uwQ5mtJ+IH/DdbiRx+hDz+X/VxfEWRP/T7iHKxMtsadX71rqgH8o/ctpUepL
         hJeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563929; x=1798168729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sFnjvOphHpoeK2u8s3VapMOpA0LR1Lz8H8jbTkUMU8E=;
        b=uTb+1H7oE3wQTa16AmcM0Lw50gBJb74syD43tQUhIRSRyi0iR1MrjcsS/pI5Gy3ndc
         1Rq2VofGhidr/sVPyeH2Xj6SaOhMV2IWy9JZICjrX+JjnHFYYiU8lIsB4OYvOFBb0MJe
         Kh96aKh933CcKG/1+VT2uJjUqDOnrbVzZP2xDuPIzFqhvnM//kksO1KLPm2lDFbmk4+3
         P93dVtelTwSTliiP/hWzbGNh+nea3XTHxZRkoBG54H2/SenUugcXejQngfwIH3DnIE0o
         NNaesIMFeZSp+vtjpWt5O2/eI+766L3GkeCrhpLUrzDneqXyh7RGs06/mau4VLRORRIN
         TcJw==
X-Forwarded-Encrypted: i=1; AL+hErHJy1gbVl5rPjSSLrPO5gijU5pOIH4CK0uLfxBSeBijXRtrkraPUPZzGibDIhzvnFK/4WXWUb4rdXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXNJYq3wb94+UdsoQsH7BVYBNEKGXTwo4oMwAclPnmGwzVbeic
	ny8SHwDGXBslV0X1cHVXn7MTJYOu/mcNWRNv281lPGCwIa7P/CBFndOptHnvug==
X-Gm-Gg: AZFdTZcbUytmuLf+CeSiaSE+M3NOmAw/VHGLkoDklRWfoyAfNP8xhbNwIjxC5NHXFGt
	TnSN1MfqFzBTepr20AMJbCjQ5lgsmCTiPuVKj5RvSgQU4OufEUuHZhLcSWQxcbMSOeaJ0De/hZw
	QQu5vD/DCqlYfefAncARsBbdldrFI/GGTqXrGcdXgxtkeg2IRMmk0sa3fEScYi5MGchvV/caSDm
	IhGR9d41ttcsjzes0C8XXTyjR81HpYuTrEpQQmYVv3PSPZItWaXrpTh5FXXaDqyMv02W6bMaQ1b
	9CHYQnv6H2FHP7AEtkMiZhBg4tUEjishNirfh4+65Mof4qlPtf00GB7kAIyWfLYFAWInDwksBZH
	x9SVA0q5e5y4Dk88Zmr9SdE6gmNrdPj74xcXwq2ZOvxiPlNucKknITX7whylPZU+w6i974Qbus+
	H2GuFnEYc1nSOz0ykgWa6Poz22efysvvCb13fp3tA3WuAbjBT4KH6ierL1dmtwl1eELmBl6MLx3
	DvNXcvTm7umuPfWO/0nXCh3as5wvfIUSxezPfZDi7uFPJtw+LlktmBKBqnLf+LqurO9eGWhTHBc
	ptnQ01LpHSh0g+ghU7OdrzFElgTaAOigzcXX2lkPByI3I4Oe0lFrwio=
X-Received: by 2002:a05:7300:cb85:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38a7263ac51mr5260997eec.27.1797563929192;
        Thu, 17 Dec 2026 19:18:49 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm18099640eec.18.2026.12.17.19.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:18:48 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH 2/2] PCI: mediatek-gen3: Clarify DT max-link-speed handling
Date: Thu, 17 Dec 2026 19:18:34 -0800
Message-ID: <20261218031834.2719139-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218031834.2719139-1-yyh94306@gmail.com>
References: <20261218031834.2719139-1-yyh94306@gmail.com>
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

In mtk_pcie_setup(), the return value of of_pci_get_max_link_speed()
was stored in `err` and passed directly to pcie_get_link_speed(), which
relied implicitly on negative error codes wrapping to large unsigned
values >= ARRAY_SIZE(pcie_link_speed).

Use a descriptive `dt_speed` variable, check `dt_speed > 0` explicitly
before calling pcie_get_link_speed(), tighten `max_speed >= 0` to
`max_speed > 0`, add the missing trailing newline to the dev_info()
message (reworded so equal DT and controller speeds do not log
"overriding"), and document that pcie->max_link_speed holds the DT
speed limit (or 0 for hardware defaults).

Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 82199be284..2ac2a45a23 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -197,7 +197,7 @@ struct mtk_msi_set {
  * @phy: PHY controller block
  * @clks: PCIe clocks
  * @num_clks: PCIe clocks count for this port
- * @max_link_speed: Maximum link speed (PCIe Gen) for this port
+ * @max_link_speed: DT link speed limit (PCIe Gen), or 0 for hardware defaults
  * @num_lanes: Number of PCIe lanes for this port
  * @irq: PCIe controller interrupt number
  * @saved_irq_state: IRQ enable state saved at suspend time
@@ -1185,7 +1185,7 @@ static void mtk_pcie_power_down(struct mtk_gen3_pcie *pcie)
 
 static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)
 {
-	int err, max_speed;
+	int dt_speed, max_speed, err;
 
 	err = mtk_pcie_parse_port(pcie);
 	if (err)
@@ -1203,16 +1203,17 @@ static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)
 	if (err)
 		return err;
 
-	err = of_pci_get_max_link_speed(pcie->dev->of_node);
-	if (pcie_get_link_speed(err) != PCI_SPEED_UNKNOWN) {
+	dt_speed = of_pci_get_max_link_speed(pcie->dev->of_node);
+	if (dt_speed > 0 &&
+	    pcie_get_link_speed(dt_speed) != PCI_SPEED_UNKNOWN) {
 		/* Get the maximum speed supported by the controller */
 		max_speed = mtk_pcie_get_controller_max_link_speed(pcie);
 
 		/* Set max_link_speed only if the controller supports it */
-		if (max_speed >= 0 && err <= max_speed) {
-			pcie->max_link_speed = err;
+		if (max_speed > 0 && dt_speed <= max_speed) {
+			pcie->max_link_speed = dt_speed;
 			dev_info(pcie->dev,
-				 "maximum controller link speed Gen%d, overriding to Gen%u",
+				 "controller supports Gen%d, setting link speed limit to Gen%u\n",
 				 max_speed, pcie->max_link_speed);
 		}
 	}
-- 
2.43.0


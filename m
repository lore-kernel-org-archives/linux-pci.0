Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563927;
	b=CN++n9UgoT5yKhZcL1FBVPjTrp2eVTmXidmmXlfHgDaN/4faATvdwekeUVj+GrT99PDA
	 IRLeFQJf1ThVgtSOjKIHVERMXuQE7ZCU5xO6f+o8vOV+O9bA0vfP3ZCKd4qSO2FHahZjP
	 Jtt4dCXLvitI0pOByZJUcngLnEjl0NtC7mH7+zlvP+F6uz4JT1sWDyr+i9pjrxqyWneoC
	 cAXET23trxdo1/bz2wSn3NzYiTbvBHgdYQ/oP52jVuyEXwTGh/yiRcD8YCkYgoUKRxCbP
	 5Ow0W2wtL4crc+HSoB+myEwFNmr3HZ1OHx4xub1mALbGiw5TFynZm6a4//OWLnZswIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D4h7npKqYR/oiP+0HdNhqGdkNWbLMaAG7qWD9AFPVBk=;
	b=k0rW2B5XEw6bgpOml70Wd+kA6YU2wTG6JQXuinHfpGVaBGepZ2iPTOGpSfA4vsPDHTgc
	 QvTdFrufEuvzYmpW2yqeixMR3W3vr2Nd2UkplDRrqnJ7+Nzl8RXr59aZfvbuw6/aZJ/UL
	 EdWIihr/uPtnesDnIHOTOjnxfcrkNrR4irp6WlGAWY9BknqEpcPtyzYcMEX/mNLg4cHxv
	 ZvYQab3jyjBaAH5kJqXbpiFwWNGKKzriw8Ug6M1oKvYvMVy6uwuXJdWwvLh3yxoOMc17l
	 Z3d9R49oKARVV9Cwxgrn//BKiHT9173VYkZKUissQo38AGz9AV5Bi7JRYkL674fCtHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oj0McTLQ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B66606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oj0McTLQ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so1401278eec.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563926; x=1798168726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D4h7npKqYR/oiP+0HdNhqGdkNWbLMaAG7qWD9AFPVBk=;
        b=Oj0McTLQ7+m1hlijWRRXobngCwD1UXZQXfq4w0/yTgZOA4xf14HQ1tMraVAnkGMfrQ
         E8NL73HN3brUUNFYnKFfXaS4j2aT+qaANw/+x+snXGx73XLybFz/cScyiXPySfQ2UWnx
         pmxP/iFWei0rj9TVKePRPGXK6GP+O+8lXnmEH2iQ+Y/6Z2wSqinfbuJJCKLkFNfA7mRF
         sE+BQ4dBTHHUuz2BnRAC02dcqNG2nGJbiUOILm6Wb/eaLjIgQ6yyyge7SzzetcWoQP/k
         1uqnU7Vsb0thJTi30VBm6hs4S2aDcGOqdeZOMDBW+TX0MuS5xNcf3UnZpne8i7v7ZQ3X
         Q5xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563926; x=1798168726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D4h7npKqYR/oiP+0HdNhqGdkNWbLMaAG7qWD9AFPVBk=;
        b=a0IVWLF5TdYG9KG3Jo48USTL1GIfCqM+iTIJ43O2Nvy6R3JxbzDRw8HIW7tv63cbCU
         05fuXNKRQqJ5bFr0wPTfBY73iQx1e8A+FlNgxUkQS0dqecEN2ViBuzqK6a17fpsrjvJp
         Zfuba615LWLryFz5WY8ZCbDV8lmEoZ4rVVpplb98JWHrK/6xhFBTdnNK9KfvagIYo1ee
         YtKMrvXQplKCABZgYkx3qqoo/gGcn8whFYwFypKdIU+pXUBYYKdo4QbjQNcD4/Q2XBHC
         NKRme3U2Fwt0ZFT349f6BEyosQwSBBTdsOxJi5sH6ZjB8l04DPHGD2m4BXeVlXoIZtDd
         HMxQ==
X-Forwarded-Encrypted: i=1; AL+hErFTH77LHEfquw4HLnolMpPh756VtPJmJj2KJMcEYuv8/1YYbciHmTSYccPIpuLPKisSgB4x1D9oY3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+6POOZGDAiLg7SdQsQs94uUEzBz2AmdydkeB87DarxLibCLM2
	PFvsvV4AKQ3WfrOdeQrYdvP09q8LDEpOx/tM7smizaAMNshKpYjfUDG5
X-Gm-Gg: AZFdTZdP4IN9OXV7ZrcP5UsX8tvdOz4RXj6hKszgOJYTnlCB2mpf66OqNPKpLlBP7FF
	3c0g6NU8US64qiFQf4H3G4NCiC/7A/iTX94ERZSiT2PdcMyX5Q+2KIWfSV4mMC9Qzvr7ABj9kQq
	iKwwYb/aComC47olz8fFoKYLauAhKxhT4rzWNI1Olm4KzG67xQu6JXAE5S5GCKy1Uqigyddxptb
	2il7jmOP/23GD68sph7z8ap8KIq8DPawEK9lAMzIblyql/QXbNh/+9qGwftQP6qZjipHb1fIh9T
	JpYDDh7s70JuiORZYP8eclioIHVA/aqLoM9/4ezPQBBvsaZd6VvsjL6IX4NPri32fLYhVb0Mu30
	3s/zWGS3Zs5A1yVvXybptmILqzlJQCsl6wlQG9nIzzAQwmYuO+UasZhA40i47Eite+DUUUVPuug
	M2nK2nlPe1MxONw8BdiMpQHghuCZ/Y0P2gczPXGSPsP99wvWLp58CC85oLPiPFDaM/yZsMNjynv
	RH7pcOUHndPuOoFDiAP0veWCwzztjXtikCsRQWAUAT9bxhEy8lMgeWsuSu5t7qw7d8jPKApsmRy
	vS3DyA2VtBrsgbNDk2jgRQ10kVj3DEw2/RO2m3eQnYuouuxwXlznOQ0=
X-Received: by 2002:a05:7300:8c15:b0:386:9a67:3be with SMTP id 5a478bee46e88-38a72613d7amr5492870eec.23.1797563925839;
        Thu, 17 Dec 2026 19:18:45 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm18099640eec.18.2026.12.17.19.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:18:45 -0800 (PST)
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
	Yanghan Ye <yyh94306@gmail.com>,
	Bjorn Helgaas <helgaas@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] PCI: mediatek-gen3: Use controller max link speed for link training delay
Date: Thu, 17 Dec 2026 19:18:33 -0800
Message-ID: <20261218031834.2719139-2-yyh94306@gmail.com>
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

In mtk_pcie_setup(), pcie->max_link_speed is only set when a valid
"max-link-speed" property within the controller's supported range is
present in the device tree. When no DT speed limit is configured (the
common case for MediaTek and Airoha boards), pcie->max_link_speed
remains 0.

As a result, mtk_pcie_startup_port() passes 0 to
pci_host_common_link_train_delay(), which checks `max_link_speed > 2`
and therefore skips the 100 ms post-link-training delay required by
PCIe r6.0 sec 6.6.1 for > 5.0 GT/s Downstream Ports during both probe
and resume.

Keep pcie->max_link_speed as the DT override (0 preserves hardware
defaults in PCIE_SETTING_REG and LNKCTL2), and fall back to
mtk_pcie_get_controller_max_link_speed() for
pci_host_common_link_train_delay() when pcie->max_link_speed is 0.

Reported-by: Bjorn Helgaas <helgaas@kernel.org>
Closes: https://lore.kernel.org/linux-pci/20261217224103.GA2783223@bhelgaas
Fixes: d24e3fab6ee2 ("PCI: mediatek-gen3: Add 100 ms delay after link up")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 32 ++++++++++++---------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 970efdcf1c..82199be284 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -488,14 +488,30 @@ static void mtk_pcie_devices_power_down(struct mtk_gen3_pcie *pcie)
 	pci_pwrctrl_power_off_devices(pcie->dev);
 }
 
+static int mtk_pcie_get_controller_max_link_speed(struct mtk_gen3_pcie *pcie)
+{
+	u32 val;
+	int ret;
+
+	val = readl_relaxed(pcie->base + PCIE_BASE_CFG_REG);
+	val = FIELD_GET(PCIE_BASE_CFG_SPEED, val);
+	ret = fls(val);
+
+	return ret > 0 ? ret : -EINVAL;
+}
+
 static int mtk_pcie_startup_port(struct mtk_gen3_pcie *pcie)
 {
 	struct resource_entry *entry;
 	struct pci_host_bridge *host = pci_host_bridge_from_priv(pcie);
 	unsigned int table_index = 0;
-	int err;
+	int max_link_speed, err;
 	u32 val;
 
+	max_link_speed = pcie->max_link_speed;
+	if (!max_link_speed)
+		max_link_speed = mtk_pcie_get_controller_max_link_speed(pcie);
+
 	/* Set as RC mode and set controller PCIe Gen speed restriction, if any */
 	val = readl_relaxed(pcie->base + PCIE_SETTING_REG);
 	val |= PCIE_RC_MODE;
@@ -595,7 +611,7 @@ static int mtk_pcie_startup_port(struct mtk_gen3_pcie *pcie)
 		goto err_power_down_device;
 	}
 
-	pci_host_common_link_train_delay(pcie->max_link_speed);
+	pci_host_common_link_train_delay(max_link_speed);
 
 	return 0;
 
@@ -1167,18 +1183,6 @@ static void mtk_pcie_power_down(struct mtk_gen3_pcie *pcie)
 				  pcie->phy_resets);
 }
 
-static int mtk_pcie_get_controller_max_link_speed(struct mtk_gen3_pcie *pcie)
-{
-	u32 val;
-	int ret;
-
-	val = readl_relaxed(pcie->base + PCIE_BASE_CFG_REG);
-	val = FIELD_GET(PCIE_BASE_CFG_SPEED, val);
-	ret = fls(val);
-
-	return ret > 0 ? ret : -EINVAL;
-}
-
 static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)
 {
 	int err, max_speed;
-- 
2.43.0


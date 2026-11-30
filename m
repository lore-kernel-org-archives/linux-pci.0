Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020600;
	b=1K0MdR/n7JfKJ+zjLQZwnLYJrsW9qvwrXwssA+Miupy9ehYaU9cyzDA/KdiXakouln6v
	 cNZupKNkMjKnvTpENAOGiFtcNPnVTuwA+uGwxGUr5U/UoCgMvc0kHmsozQ7BTI4Qf1VTI
	 FtvS/6QTCMZ9sUPL4/HBjCCkBbsuXUv4k3k4qDuXP1B5KA0nwkbd2AJLkCR5Y/THzH2li
	 OSLUGAo4ZtRPe2iYSwTUycvH7FvqSGUxmAq5jU8ajEIt7gk0Qi+q7aw9jC8uY/xew9Zud
	 fb8xccKsVcvj1TjSq99q7b4InYfirsHWmYz+O65hoHRNAdx2LqiOfe4JuMrvDkP6xnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
	b=IRNtZMSl72Z+3t8g4gpmQ2AplX7RunQ0LnfF/4WArojOV1xTN4iXUOKyK2OHPhWBmi2A
	 yJMWzQk47FY+0tJHEjyNqQK941UxASkOtxqvQvvdXcwu3CpJRe7z/95Rvm1q2yPoWY6y+
	 56EK6balAcu5l/zxcoIeB9uAbET+1JB2poN2JxK8rBU9Q41amct6PPSA9nE+xpadFwuiA
	 r1TqCO0w2GRH1FRhBa4ZAEyGOs0B4KJeh/l9MBTtng3YzSaw9bdQndJq99vhuurtBeXYV
	 jcbV3nhITsxMdft1+01OhgQNFFm1RhxL1wdMwqe2DFcAiMS6Yv3r73Dlv5ww8YSnrJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgYdMJa5;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDD5606A6A1
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 06:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDD5606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgYdMJa5
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so4626492a12.1
        for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 22:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020599; x=1796625399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=FgYdMJa5pyiQzWpEgX0lCj9/E7rz8gJlEqU9wwWZpRU9IF5fM+McdzbkVRm6asEeeD
         QUccAjl9kDxJptrEiFmxC6tcWRXWI/V2MvQoCGPPnVFRO/Gm0V/xlkc4ZA1uT36HIHqu
         RXZD/HSDAEfpClas2EYqK+i/ylcffOeSfRSursOo8GFJMMemOnk5XTgI7X/nUFVyYVCf
         0X4U+GuPu7rYJq2jB2FfawZBbhZbqbYTsFED3nfTAL5ZZDtYH6wu93ccV7MKAF5gAVN7
         JvxXgco865WVU4R8MiW2isTW7hy4172hUybaKeFsTGHuBo1mf5OE+UDhHw54f9A8ozCQ
         Zz2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020599; x=1796625399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=RiFQ65Y8XLMtti7afR3WPpIl5Hb/4E8Gpg05ksUOJyw0w8FdQmmU+q1NfuRcv7IRhX
         L8s2kQk6Pcbd8dwDl8jlufQUdaQlii/gMRyW2gwPl+LExqrd3A39F7bC9PqCNUuVInaJ
         7WYaHwHwDZNf1063mcLLa3HE80i8WC3gTsLEsCBmf17k6UP6OAMvkDhYsf3cFpHudgBu
         ITVE4A3Txq7aSsRaQajwHevrtxZU/iGmieIUZIYYQ7gHK/MMNcMoH3wXZP8jTwe6Na5z
         4AIIQKalTDriRLTSthvZaNhlZl52m1iVdGb4shlqR5EtSd1+53nMqXL+rfQXhiAQ9ilz
         V/jA==
X-Forwarded-Encrypted: i=1; AL+hErH7xD/GtAGeB/soX+RL0LofwhKJ5aa5mdibja4Wz/WTjd0EqITsowA5yiko/rfqyPCTJ6rS9zybwPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+V4Z58nWx8CfI6RTR6DGgm4W9ZNAUgGFKWvyV6ZE14HUKcVK7c
	Z4w2L1Ngu2gd7cr4/WJllFXTD9K7EQdxPJk++gcCNSlanqnKf/II4hCw
X-Gm-Gg: AZFdTZeUjkse4mahfowAGWos4CaHOOkIaJD72FAW8Zcg05zqeaotDPdbrIMCGDCcsM6
	WE2VExRfad46/x0NjbtuGr/Ze2fMQZXHTnIlwEQQmPtrBy1HtLQmLYaaArfmeDNOXWlKE90Wpyw
	IMiQnSUR4fsZATgS2/z2FjT5WHZovL5R8CAbSVFh0yVOD5izlTQNwo+TNfjn3p0tcLXLt4wHV6P
	4VXJYr+y3YVO+SC4hoJzF3Wicg8h6Q1DzGNF5h6/4rQri0Ht6DAvExAE6mJS3H0XQajAWLvu6lq
	6xx9DbChOwCzj7kFG3ZEPntCQp9DS6+8AAYoh43mjJbNHgI0HVYR0dONMWLuJUUeFkzrnNlXvVI
	xroWBzLC2hKP7FMTAEKUynYIQLq761pf1PTMUn5TgVf3DfLmDGWC+CUwRs4ZkxNOYBTnoXHWPv0
	doW8tjoQTWt0pUAHex1h2GowEOwx94jbQW8u1vU8jZt3LVBESl9YyhPFWd1RnY/cY21VgGwjmt9
	NO+mCTIa3JWmXHbhCBh69B/Ny5dAFgQjBjbi3045qmkbFhOtt6jNhLx9B+u1YZYTCaSkOVF7aVi
	Bd7yin5Lz3PGCSEg9hTCU1MGVLU=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr30984592a91.10.1796020599191;
        Sun, 29 Nov 2026 22:36:39 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm52540533a91.1.2026.11.29.22.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:38 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 3/8] phy: core: Make phy_put() ignore NULL and error pointers
Date: Mon, 30 Nov 2026 14:36:02 +0800
Message-ID: <20261130063607.294823-4-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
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

Add NULL and error pointer check to the phy_put(), so it can ignore
any bad and empty pointer, this will simplify the release handler
of the bulk data API.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 drivers/phy/phy-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index efbd7e139dce..5004d28b167a 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -780,6 +780,9 @@ EXPORT_SYMBOL_GPL(of_phy_put);
  */
 void phy_put(struct device *dev, struct phy *phy)
 {
+	if (IS_ERR_OR_NULL(phy))
+		return;
+
 	device_link_remove(dev, &phy->dev);
 	of_phy_put(phy);
 }
-- 
2.56.1


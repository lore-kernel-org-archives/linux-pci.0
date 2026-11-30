Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020615;
	b=jqjDXVpgHeGLmk2u9Lny44y2Wswk7ekIriXqnosLjueS+L7772hVZ11JT+m/noLddniC
	 RKNwQxiUC3sGf8oqzGawZUQaaHzmFnh2jtsFQU7RJ1uDBhDmtY1HHUPetFjIgl2n5WSb0
	 pIok/3/Uf7xoTThZHqnmi8h390k9vpxrly62zVf4/Rix1nLTvE/IZEYSfeqIhJWaPZGzU
	 mfd9/tvygvF+a2cdIIUBgICyxmj3qdxXO9Jldp9t4v2eBWp2ZvkDIlUPXNd2OgC+cNFKy
	 bAunqE4RCK9NMNAaPX8q5K9InMUZ+Raq5zCZWtdk/4W25RODq00shix2HcO+s4G71og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vomciqv5bxEANES7IwwNCT4Yn1g7YW0OfHq388RF0Lw=;
	b=UZqxv4cRa7SKz0AsmbR5io8sZtxlnPmMTYWPlx69Xzx/fSKZxjakum89fZNrYF1Q6lOa
	 aroWT9A1BtxWILTsUEomTZnKINCzaTueVt4DRb1dCFq3hLra3G28xw5/O753OzTgzNyB0
	 ULhamik1m/jopXIAygFzRFBI8pst93JfKvpQVX7bYzuJETk1y6GRVS2NOxMQiW56Nw9m8
	 OXtOvD4eCXAVUf46lhqkwLOIgaHS3L8u+k6Uu1hVT7/XaNa7A/MKtz2fj/IOapRiIs3YN
	 b71h3cyrfNAKm0o9yba3dybeSyO6A/Ls95fUl+V4Ti6344Og6iuzrgU2Rz+8R2xQD4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWnIx1GW;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7569606A338
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 06:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7569606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWnIx1GW
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3ac9f49b984so5560987a91.1
        for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 22:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020614; x=1796625414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vomciqv5bxEANES7IwwNCT4Yn1g7YW0OfHq388RF0Lw=;
        b=XWnIx1GWzuhXPShV2ZbUWizdvd2jTDJSjoAgWqxqDncaryIiJ/qhXa6LM5wS8m1O/L
         RJ949OZnzCEDv5c5DE75LjC2Pd6rCKt8kO46enNgY24HEiC+uq2USenTynn2EGlakGVA
         6cDWi9nRo3e66rc5zXTP7UDNxj8ubnRidPfM5xdLAfIr7DXRB9nMD/UjRLgpCz5OnxJY
         bA7AVLXwJ359ohsX6n0FJOJLkTb9VeKaS3XVYQRvvtheFzVr70xy845CVIhVHbKKbJU8
         ucENTq8vGRT3gCZMYV9eEF6UIMJso7u84b0ptPZ9nozlH0KcQwuJdLku4k4gxAHh22H6
         YMuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020614; x=1796625414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vomciqv5bxEANES7IwwNCT4Yn1g7YW0OfHq388RF0Lw=;
        b=FrWc8CtS5Og9san/dVFzNgBRl/0YOC/SL8gEiovfGITKNKmC8lQ7hD+aWdo75cy/gi
         myR8ikbjuA+LszG6oi6lhRsS/y5CHNXnfeTis8yhJ3rwlV979keXUFocqeNTzBqGVN80
         y4Z7xI+pa2n1mz1ET209q7O/NodFsJAWFj9s0zFCfoVEKO7YO0f2lEK9BvTmhuSpAC6a
         ydBdHsUmCRdqNuNGlzLmKRkKQGJ+D4YpZ5pKVlFLSgxBDj5Jm8UH8OppVlcGDwrqNJoP
         oMvkGYdtLLyu2LqNYIU1YueJrc4wRGath3uUTbEapzJwK8Q3wJfVUl2GaUS7hpEaSNHX
         a1zw==
X-Forwarded-Encrypted: i=1; AL+hErGFHTA0rDy9la3kLxxNb9JhBNenmLqhLqSiwZy7EkfNXbLuMDb5W+4nJByZKTXxRlojbr7pNJdzdkc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oUmspOOx6WZkIWR0xXMH0Nd2n/NXFGsGxbTrrLTPtN5ksH6Dy
	RiMHi2Q81JFaFJ74qSmZ54oVqW2KnBNGWorvPudx0G+Q7gEvLfNn/OMp
X-Gm-Gg: AZFdTZeH7V+VGxfxNBGSFfoctH8buM7FMhpNwVb3HstSRwp3oyoBPaZB0RoJ+yWHAGE
	s56NQECMuOZuCUtMb332pKGp34Y0AxeiLyrZt0uz/pT1yjWLUUJBGuzGKH93T2QsgOdlqYI1DM0
	FhTLmd48pRUMEx0+S5M0cjtFiBTRYRmRHSNoJU/IPZP5OCTOAKvSqntxlSYRjUiC0BxP3mtayyZ
	grtcdHIvSXZ3xKlyr54L4kD5/WElJSvl7tApAlMdrZkdjVWdF9cDqwP5q7yk86F0h83yJ6q0qpS
	KiQuwsf5us96stlyl4lPrOEt971W5bS0+yl9ipgI8k7+WFh4zZmAqJrQjrX38EN2kmtq2ko7dSe
	dgsLBv7EAu7VzvS47kdpWjsYLsd8iFuy5xElgeLwyg8UFNPrl0y1/YGoeJAnHdG85BDZRU9ZumH
	zEwFHMHH0vrhXEwin01oDqNHyF49wlJ5hsHApgrlZymTbxiDkL1DYEnxicYBY6RK+y3DX4gE7YE
	u7UqDv38XmGhLuKwquBtIyYi2aGhG2RzvgeznvkvFA7cQuNWQex3zoCqagR8P9UcP3LpKV5mJp9
	jCBffHhC0LEsYdsJQ2sS8nC07+U=
X-Received: by 2002:a17:90a:e710:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b41c96151cmr21685560a91.38.1796020614074;
        Sun, 29 Nov 2026 22:36:54 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm53822836a91.11.2026.11.29.22.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:53 -0800 (PST)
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
Subject: [PATCH v6 7/8] PCI: cadence: Use phy bulk data api to simplify the logic
Date: Mon, 30 Nov 2026 14:36:06 +0800
Message-ID: <20261130063607.294823-8-inochiama@gmail.com>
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

According the document of cadence PCI controller, it use multiple
phys for multi-lane setup, so replace the loop of phy operation
with phy bulk apis.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
 drivers/pci/controller/cadence/pcie-cadence.c | 62 +++++--------------
 drivers/pci/controller/cadence/pcie-cadence.h |  2 +-
 2 files changed, 16 insertions(+), 48 deletions(-)

diff --git a/drivers/pci/controller/cadence/pcie-cadence.c b/drivers/pci/controller/cadence/pcie-cadence.c
index 0ac980249941..8ed2a679625d 100644
--- a/drivers/pci/controller/cadence/pcie-cadence.c
+++ b/drivers/pci/controller/cadence/pcie-cadence.c
@@ -179,39 +179,22 @@ EXPORT_SYMBOL_GPL(cdns_pcie_reset_outbound_region);
 
 void cdns_pcie_disable_phy(struct cdns_pcie *pcie)
 {
-	int i = pcie->phy_count;
-
-	while (i--) {
-		phy_power_off(pcie->phy[i]);
-		phy_exit(pcie->phy[i]);
-	}
+	phy_bulk_power_off(pcie->phy_count, pcie->phy);
+	phy_bulk_exit(pcie->phy_count, pcie->phy);
 }
 EXPORT_SYMBOL_GPL(cdns_pcie_disable_phy);
 
 int cdns_pcie_enable_phy(struct cdns_pcie *pcie)
 {
 	int ret;
-	int i;
 
-	for (i = 0; i < pcie->phy_count; i++) {
-		ret = phy_init(pcie->phy[i]);
-		if (ret < 0)
-			goto err_phy;
+	ret = phy_bulk_init(pcie->phy_count, pcie->phy);
+	if (ret)
+		return ret;
 
-		ret = phy_power_on(pcie->phy[i]);
-		if (ret < 0) {
-			phy_exit(pcie->phy[i]);
-			goto err_phy;
-		}
-	}
-
-	return 0;
-
-err_phy:
-	while (--i >= 0) {
-		phy_power_off(pcie->phy[i]);
-		phy_exit(pcie->phy[i]);
-	}
+	ret = phy_bulk_power_on(pcie->phy_count, pcie->phy);
+	if (ret)
+		phy_bulk_exit(pcie->phy_count, pcie->phy);
 
 	return ret;
 }
@@ -221,10 +204,8 @@ int cdns_pcie_init_phy(struct device *dev, struct cdns_pcie *pcie)
 {
 	struct device_node *np = dev->of_node;
 	int phy_count;
-	struct phy **phy;
-	int i;
+	struct phy_bulk_data *phy;
 	int ret;
-	const char *name;
 
 	phy_count = of_property_count_strings(np, "phy-names");
 	if (phy_count < 1) {
@@ -233,31 +214,18 @@ int cdns_pcie_init_phy(struct device *dev, struct cdns_pcie *pcie)
 		return 0;
 	}
 
-	phy = devm_kcalloc(dev, phy_count, sizeof(*phy), GFP_KERNEL);
-	if (!phy)
-		return -ENOMEM;
-
-	for (i = 0; i < phy_count; i++) {
-		of_property_read_string_index(np, "phy-names", i, &name);
-		phy[i] = devm_phy_get(dev, name);
-		if (IS_ERR(phy[i])) {
-			ret = PTR_ERR(phy[i]);
-			goto err_phy;
-		}
-	}
+	phy_count = devm_phy_bulk_get_all(dev, &phy);
+	if (phy_count < 0)
+		return phy_count;
+	else if (phy_count == 0)
+		return -ENODEV;
 
 	pcie->phy_count = phy_count;
 	pcie->phy = phy;
 
 	ret =  cdns_pcie_enable_phy(pcie);
 	if (ret)
-		goto err_phy;
-
-	return 0;
-
-err_phy:
-	while (--i >= 0)
-		devm_phy_put(dev, phy[i]);
+		devm_phy_bulk_put_all(dev, phy);
 
 	return ret;
 }
diff --git a/drivers/pci/controller/cadence/pcie-cadence.h b/drivers/pci/controller/cadence/pcie-cadence.h
index 4a96e1869e53..3cde29592331 100644
--- a/drivers/pci/controller/cadence/pcie-cadence.h
+++ b/drivers/pci/controller/cadence/pcie-cadence.h
@@ -274,7 +274,7 @@ struct cdns_pcie {
 	bool			             is_rc;
 	bool				     is_hpa;
 	int			             phy_count;
-	struct phy		             **phy;
+	struct phy_bulk_data		     *phy;
 	const  struct cdns_pcie_ops          *ops;
 	const  struct cdns_plat_pcie_of_data *cdns_pcie_reg_offsets;
 	int				     max_link_speed;
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020604;
	b=IRISSLz0/oJKAY5dT4+W4X2IT7khLHNBjkbc8KbdqMSMDP0yLoibv7SajC8Xb3rT0W2k
	 MLSDhFEiEWGzRrWGemeuXPZ00OYJtEWbK05+twthiohFCR4c+rdN30xcF3YgEjP5z+Xwj
	 dnZZx6eQRW3Uy1i9dDcgyd1Yzrt+pru2lIFLNR6FBIM0WA08d1xmnUyk7nP4nnk+NcYa0
	 pLEUNmXeqtZnWB4cEq4a9Vozmps4Ew41DWyxZUdmjXBLMYk0rKZpE/fZtP36G/G93d7HA
	 +igv5+uJl3+4/J6PyU2gOqOvtWUfonMA/p5pHR/l3Zi/MAysR+wbsFn1oGw1alD30kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cj7SJS22ovWqVoAONdLtsgSUP7ccYKoEdjqfmFBZwl4=;
	b=ObDegz+PFzEJ+17M0BB5GGvrGoKXVKHm0EQF6YXIXmaTSkKhTUofe+EvAiV8A1ijk4sC
	 ZiZBSKd6H9RjUjRHyO50XyVSHobLpp7GiMxhruXMA2YknLVvWB5AgrLRmXnJR1b7CuIWy
	 jbYFYQ8/oLExRlZlGB+TLMcM/kKLNOpyEOoaP5EVAmgaMBJ2ErJ/v4JsYTb5wDtVKysDr
	 Zin8l+0dcG3D2q/ao76Ii2LdJFgqaDlJmGLrle9bJz81d4fzovJKz4ymNYQ/I5gzeHW+4
	 9bHZWijbP5PQ9FLeaDCd7h/DhboWbQItBcxUwEXP72BfSwGMH4FF6zi0fiy0Y2rgKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NOuv/A5R";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3C5606A33B
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 06:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3C5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NOuv/A5R
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so4626533a12.1
        for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 22:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020603; x=1796625403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cj7SJS22ovWqVoAONdLtsgSUP7ccYKoEdjqfmFBZwl4=;
        b=NOuv/A5RaXb8ql+XxgoZ1jewzOJNQM9tDQhm4GsvhTlW/ubMet54kxrP9Q94GHs4Rs
         g4VwbjceN8sc2yi510pVbuUF0tSymd0+PXkSktAHtz0QxU/FKtc7ETDSi0r7YKMn4/yI
         V3OEWQlz0AQdYygj8TaJag3Atpse6YGTG0jIvGAX46nIu0J7hK/+elphq3t85b0kHYFy
         c9hCxfQU7etCoAF+EtTGaEYDZF7Jy40BsMCNqBfzsTKqIwEhoM0dgS+427AfAOCKn3vI
         6bbnSDjRiaRmGKTV9vufGi2Wbod+Fc6rzY0tYF+3NQnJ69fm7IGr8IzQy+LsFMsGbVRs
         CwQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020603; x=1796625403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cj7SJS22ovWqVoAONdLtsgSUP7ccYKoEdjqfmFBZwl4=;
        b=0pfexs05jevAruveh+BH9w+oeZtBh7UPJfA6fF0Ir2qO1L00p3oznIoOWnj6KtvpIg
         F4V1gGvzyQtqKqUk49qafS2XWE3t/miBsP28tMoEZJJD64A2hY6P0XKP/mOr+dLl+1fU
         hf/hoyvUZM3rs+1WFerKbrAdIscqiPYBbuG8aTPMdz7pdMaokm1PoXn7ZoumTA8yBOdC
         UPvOigboETSsXSuSgjstGslQ8P7vYu5yw9XBW5xEwkXM20XFo3Aq6wWNP7wSM7eFRxkV
         2E+6Wpmkcs/cD2LjziEgeGn1Ac4BHAyt1wCoR3v/tGYijAxnE2OdbONSauvEm/x9F06T
         +7UA==
X-Forwarded-Encrypted: i=1; AL+hErEhtFtpRd9C2m0v6isnxsOZ9sKA6vrt20t9HXBkpEoIDj5s002EUjlSSX1XCJE+G8TXmnlplgBYitw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x5iPWv4jjB8pnO6c2rY6gXRuzrqZ2FsnNcFrZeJXe0NFyMNXR
	hgzAcd1xSMLMkUwkqM19bSU2oy1p6QHawbLw4BL8JZYkmdA3KUrQSz3f
X-Gm-Gg: AZFdTZeyCgu7R/Jk8JSHePOhxWmnjxMXZfC6I4YGMUKHqdV2ouaTvGwl3gD86Auu10m
	JkAk6XpIU5diuoCmCr33EJIDeYPwEnbdt4XoxH83vrSwyZUoxlKA/pbWyjvfi2B+1DVrEDPtIBa
	Xjo3pwstk6YNLggnrVn1YcWf08eUevZQQo9cjpCv+Pr76z1nZWsHaf9AxeZ3EPeB82RjNwqhXyT
	Mo+obRRnE/xtjUvz4ZzM/XKhhCNgvgbt8wyLp6x8Ecr+DNyQbrUgP4HqWAnhKH/g6gKcEPKB5BV
	lP4fVIB0DQBSGCd+/27eYqz/u2lMcwb5dShDj7hA0UkydrHXeFVqZTEsh1CiO25bUVfs93u4quf
	EfEuFr699pFwUi1P+RPeoSFRhO440PM0pGVph42kY4xgoQba3R/UqB302lgtGyULLm5XYu/joyP
	Rm5OzwNhbzrfP7OzdfNhkzqWjbuZN9TMMUOLUpZNq2D++9oAIOX4ZhV0OR9+XJ489WPKnoos0LZ
	PuJ1pamuj1Rcf5pO/BFny0ORMSwnb4ztNWHHO5HCmKRzXQEghJzE3dStfBja+E36zDtLt3woZzl
	WR37aDg3LnApCPdFlPDMhJLvkLk=
X-Received: by 2002:a17:90b:39a7:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b41c7b5dfamr31954328a91.2.1796020602889;
        Sun, 29 Nov 2026 22:36:42 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm50851254a91.4.2026.11.29.22.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:42 -0800 (PST)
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
Subject: [PATCH v6 4/8] phy: core: Add phy bulk data helper functions
Date: Mon, 30 Nov 2026 14:36:03 +0800
Message-ID: <20261130063607.294823-5-inochiama@gmail.com>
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

Add several helper functions that allow drivers to operate the many
PHYs in one operation. This can relieve the driver owners' life who
needs to handle many phys, as well as each phy error handling.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 drivers/phy/phy-core.c  | 120 ++++++++++++++++++++++++++++++++++++++++
 include/linux/phy/phy.h |  38 +++++++++++++
 2 files changed, 158 insertions(+)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 5004d28b167a..6991e5359afb 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -1100,6 +1100,126 @@ struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 }
 EXPORT_SYMBOL_GPL(devm_phy_get_by_of_node);
 
+/**
+ * phy_bulk_init() - initialize multiple PHYs
+ * @num_phys: number of entries in the phys array
+ * @phys: array of struct phy_bulk_data to initialize
+ *
+ * Initializes the PHYs in array order. If an initialization fails, all PHYs
+ * initialized by this call are exited in reverse order.
+ *
+ * Return: %0 if successful, a negative error code otherwise
+ */
+int phy_bulk_init(int num_phys, struct phy_bulk_data *phys)
+{
+	int ret, i;
+
+	for (i = 0; i < num_phys; i++) {
+		ret = phy_init(phys[i].phy);
+		if (ret)
+			goto err;
+	}
+
+	return 0;
+
+err:
+	while (i--)
+		phy_exit(phys[i].phy);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(phy_bulk_init);
+
+/**
+ * phy_bulk_exit() - exit multiple PHYs
+ * @num_phys: number of entries in the phys array
+ * @phys: array of struct phy_bulk_data to exit
+ *
+ * Exits the PHYs in reverse array order. If error occurs, all exited
+ * phys are inited again.
+ *
+ * Return: %0 if successful, or negative error code if one fails.
+ */
+int phy_bulk_exit(int num_phys, struct phy_bulk_data *phys)
+{
+	int ret, i;
+
+	for (i = num_phys - 1; i >= 0; i--) {
+		ret = phy_exit(phys[i].phy);
+		if (ret)
+			goto err;
+	}
+
+	return 0;
+
+err:
+	while (++i < num_phys)
+		phy_init(phys[i].phy);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(phy_bulk_exit);
+
+/**
+ * phy_bulk_power_on() - power on multiple PHYs
+ * @num_phys: number of entries in the phys array
+ * @phys: array of struct phy_bulk_data to power on
+ *
+ * Powers on the PHYs in array order. If a power-on operation fails, all PHYs
+ * powered on by this call are powered off in reverse order.
+ *
+ * Return: %0 if successful, or negative error code if one fails.
+ */
+int phy_bulk_power_on(int num_phys, struct phy_bulk_data *phys)
+{
+	int ret, i;
+
+	for (i = 0; i < num_phys; i++) {
+		ret = phy_power_on(phys[i].phy);
+		if (ret)
+			goto err;
+	}
+
+	return 0;
+
+err:
+	while (i--)
+		phy_power_off(phys[i].phy);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(phy_bulk_power_on);
+
+/**
+ * phy_bulk_power_off() - power off multiple PHYs
+ * @num_phys: number of entries in the phys array
+ * @phys: array of struct phy_bulk_data to power off
+ *
+ * Power off the PHYs in reverse order. If a powers off fails, already
+ * power-off phys are powered on again.
+ *
+ * Return: %0 if successful, the first negative error code otherwise
+ */
+int phy_bulk_power_off(int num_phys, struct phy_bulk_data *phys)
+{
+	int ret, i;
+
+	for (i = num_phys - 1; i >= 0; i--) {
+		ret = phy_power_off(phys[i].phy);
+		if (ret)
+			goto err;
+	}
+
+	return 0;
+
+err:
+	while (++i < num_phys)
+		phy_power_on(phys[i].phy);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(phy_bulk_power_off);
+
 /**
  * phy_create() - create a new phy
  * @dev: device that is creating the new phy
diff --git a/include/linux/phy/phy.h b/include/linux/phy/phy.h
index c480d6cb42c5..c170d9aeeeb4 100644
--- a/include/linux/phy/phy.h
+++ b/include/linux/phy/phy.h
@@ -83,6 +83,18 @@ union phy_configure_opts {
 	struct phy_configure_opts_hdmi		hdmi;
 };
 
+/**
+ * struct phy_bulk_data - Data used for bulk phy operations.
+ *
+ * @id: phy consumer ID
+ */
+struct phy_bulk_data {
+	const char	*id;
+
+	/* private: Internal use */
+	struct phy	*phy;
+};
+
 /**
  * struct phy_ops - set of function pointers for performing phy operations
  * @init: operation to be performed for initializing phy
@@ -313,6 +325,12 @@ void devm_of_phy_provider_unregister(struct device *dev,
 	struct phy_provider *phy_provider);
 int phy_create_lookup(struct phy *phy, const char *con_id, const char *dev_id);
 void phy_remove_lookup(struct phy *phy, const char *con_id, const char *dev_id);
+
+int phy_bulk_init(int num_phys, struct phy_bulk_data *phys);
+int phy_bulk_exit(int num_phys, struct phy_bulk_data *phys);
+int phy_bulk_power_on(int num_phys, struct phy_bulk_data *phys);
+int phy_bulk_power_off(int num_phys, struct phy_bulk_data *phys);
+
 #else
 static inline int phy_pm_runtime_get(struct phy *phy)
 {
@@ -584,6 +602,26 @@ phy_create_lookup(struct phy *phy, const char *con_id, const char *dev_id)
 }
 static inline void phy_remove_lookup(struct phy *phy, const char *con_id,
 				     const char *dev_id) { }
+
+static inline int phy_bulk_init(int num_phys, struct phy_bulk_data *phys)
+{
+	return 0;
+}
+
+static inline int phy_bulk_exit(int num_phys, struct phy_bulk_data *phys)
+{
+	return 0;
+}
+
+static inline int phy_bulk_power_on(int num_phys, struct phy_bulk_data *phys)
+{
+	return 0;
+}
+
+static inline int phy_bulk_power_off(int num_phys, struct phy_bulk_data *phys)
+{
+	return 0;
+}
 #endif
 
 #endif /* __DRIVERS_PHY_H */
-- 
2.56.1


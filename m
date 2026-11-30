Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020596;
	b=x/Oy1/Gtm1CjqBxtji5TaOTRG3XljAwWspxmjCEFwJ96fa/SiILfaHTsRQgCeyDgfoRd
	 GbGayAjCti2YAl5rJ2yvOnPZAwxkZ1EaTvukijZAcMdNsEI+l+YpRR/y45b35FlQ1O1+S
	 QufoBeJ81EWtDW9yO6+9K1fmPg6XlVMW/Ie/i2saaKfSoB63Giz2iOysZ140PznfJ+s98
	 8B1bBoPSdxFD5mRkucb8FGRuUOvIJ+nQszth4O4YJLum6TxW3E7yeeW/Z7VS5LgoPI09n
	 QMJVdm1JEYFamiad1Ni/iCbvYARLF1xFTci3erR39DSJ9xCpXrBjABHTa1W+U0s2/SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
	b=QTqcOzpWtE3oheUc5FxN9GDR80YVpehzkt3mBrdRZumqYDJxbRfpZ1qN1yH3HMhCduQl
	 hTYMfrq3V2knC2qPD96G34vXFSOzl90PLE340NwEjBZkSYgrRrc1L+02lmqekYOKC072w
	 QCe5iJbbxK1mefxyocXN4KXy6LKlzVYY1c3G/77+HW99ZBatMeSf2CAdwyJLWmesX35w8
	 twOjQjKESAUwPRFcVLmbBV9mOjyAJAaHALtpUudZ2lSKjrRDllj+5BNMu+bgNL01lr/Vi
	 oxUa3IgLV9N2fLcf29nSoTN4BWM6HFo31lndgzDWvRbOrAtuZwu2rFCTW3dvoDTecXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXpXLjPh;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF12606A686
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 06:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF12606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXpXLjPh
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc751eddf25so6162489a12.3
        for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 22:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020596; x=1796625396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=SXpXLjPhPwGNhYVF0ZbGcp9wro8+Fj4TCcEwo2FVHHpZbYaQNwYyh5MIjwqW8db0EP
         GHBoaNx/XjRVp2PkNySiZRJ56tpxHdWN6CAEMPW3zkxzFWA6UjJ5INiwSxAs7FVd3tEs
         SdRnibw0U6tArG1lvdkHVfKQSFwQZlOg1FoI6cb1z13A/m8pesrKXKiDalDQGyVOEk+s
         qMubh9NGmT8umgzzDKx5jd7yhzVIQfd5xL32GRbtCZZxMooYPGN8aHCZXKpRpAkiXfCA
         WD1gQfvdV9y8WfObjanbR5FBsl+mHaiD/s38p+wBsYUIU6Ps3LA0gVW9JlRwnc1G1mTz
         3ZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020596; x=1796625396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=k/L7PqQIuANx4Qh1M7qWIC8VexqJl/Q8SsIfBjtXL8h5m1OSIJXdpH4S1E2daUMBqA
         zHxul7E3IRjqAbbqWe43ckW3H45wbTUEhUQM5uJX817CCWDaz/TGOyVmn2xX+loSh/Ng
         gVbzygLrCUP3fJ4ai4xC1jrVtxmYj0FHmRNuV50UzyMu2vYR9MzVtupxNg4KhUpUVtrT
         FgLEktZhwvYui7JSYKXR4yJphEVW2+lH8qN1Txcpu+CF8B80YWL+JHhC4Tm6zahdWnoD
         4ppVpKNZbu3wWUYci9eVnlABnxUJpn7GegCKfcnbsiQnPDDTq41tkYwbxTueSwI7QN16
         F/wQ==
X-Forwarded-Encrypted: i=1; AL+hErHRHBXv5dBLT8zSug+NleoxEohrjXAyxh48/4D4gqreeb4AFthrF7CDYi3ji2ZNI+iZAzDl2gBqhyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/07130i+cdYCNRXp02Eq25Zh7d1Fau0n7pR2enUWr0D4rPH1XX
	/GWaeLRKRKLrnpIfatPj1K8xlXnFnTD+JwRchtWKUEDXKaljb4cjUxlV
X-Gm-Gg: AZFdTZdQcRLZ/vfR0VdxZPW/KlUXm91R+k2KhOSkYprVkWP2NqBec1CEKIGjOdFwk8S
	ulgUqhyXHuYT/phSLspDEqBfczRZiw5D8tYOOB0i5hWo7Mdyz4zSfIUQO57Zo8rrYWRjSSwx9nZ
	g21cFtWVW2jmvyoIFF2lfVVeJCp5F2HYw/Is4daoFmDzHIIJn1CSsxyxo91vzXzFR4n5+hU4BL/
	aPra45OmURAI0P2LF2tXrJJwUN8DjJ8EdIvgRSFhHyq8UWLMlOdbcvXts514NNGUjFSJxtV/l5o
	h8q4f9NnE+rYqrU3ZzZ1J+acmd4muE33vX37jwVcZ10ngL4ll5c80L6v3szWhMS4F9dIPVoLAzg
	BvcjUHXMdpwVWHBjvmqTcB153/5XS9xZ0FJxm0aqbl5/kN7PJmUSdDsGFIxZnsuZPTxd7T9LV9X
	bq/DK4TyJjBBtYZgYmcgKdEtEoxFrnGDYROj+VO2cN4jKoSHyUO9nPekz6YeFohfQiJoWr9BXuj
	hJ83DY9FzkhprAcN7AR98KB4U9s/FeO7rPH7dbs5dKt/rtWKqIMi7Va4En6LZ5TQRx/29W5evrq
	P44Ig2abvefBUT+9SEYo/jdnJUo=
X-Received: by 2002:a05:6a21:7d05:b0:3e2:13d6:812c with SMTP id adf61e73a8af0-4014c94a647mr34096636637.32.1796020595631;
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c14fsm17025929b3a.15.2026.11.29.22.36.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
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
Subject: [PATCH v6 2/8] phy: core: Add common helper for get phy phandle by index
Date: Mon, 30 Nov 2026 14:36:01 +0800
Message-ID: <20261130063607.294823-3-inochiama@gmail.com>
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

Two phy helpers use index to get phy phandle of a device node,
add a common function for the future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 57 ++++++++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 24 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index b7550ca37e66..efbd7e139dce 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -697,38 +697,55 @@ static struct phy *_of_phy_get(struct device_node *np, int index)
 	return phy;
 }
 
+/**
+ * _of_phy_get_by_index() - lookup and obtain a reference to a phy using a
+ * device_node by index.
+ * @np: device_node for which to get the phy
+ * @index: index of the phy from device's point of view
+ *
+ * Returns: the phy device, after getting a refcount to it; or
+ * -ENODEV if there is no such phy. The caller is responsible for
+ * calling of_phy_put() to release that count.
+ */
+static struct phy *_of_phy_get_by_index(struct device_node *np, int index)
+{
+	struct phy *phy;
+
+	phy = _of_phy_get(np, index);
+	if (IS_ERR(phy))
+		return phy;
+
+	if (!try_module_get(phy->ops->owner)) {
+		phy = ERR_PTR(-EPROBE_DEFER);
+		return phy;
+	}
+
+	get_device(&phy->dev);
+
+	return phy;
+}
+
 /**
  * of_phy_get() - lookup and obtain a reference to a phy using a device_node.
  * @np: device_node for which to get the phy
  * @con_id: name of the phy from device's point of view
  *
- * Returns: the phy driver, after getting a refcount to it; or
+ * Returns: the phy device, after getting a refcount to it; or
  * -ENODEV if there is no such phy. The caller is responsible for
  * calling of_phy_put() to release that count.
  */
 struct phy *of_phy_get(struct device_node *np, const char *con_id)
 {
-	struct phy *phy = NULL;
+	struct phy *phy;
 	int index = 0;
 
 	if (con_id)
 		index = of_property_match_string(np, "phy-names", con_id);
 
 	mutex_lock(&phy_provider_mutex);
-
-	phy = _of_phy_get(np, index);
-	if (IS_ERR(phy))
-		goto out_unlock;
-
-	if (!try_module_get(phy->ops->owner)) {
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
-out_unlock:
+	phy = _of_phy_get_by_index(np, index);
 	mutex_unlock(&phy_provider_mutex);
+
 	return phy;
 }
 EXPORT_SYMBOL_GPL(of_phy_get);
@@ -1001,20 +1018,12 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 		return ERR_PTR(-ENOMEM);
 
 	mutex_lock(&phy_provider_mutex);
-	phy = _of_phy_get(np, index);
+	phy = _of_phy_get_by_index(np, index);
 	if (IS_ERR(phy)) {
 		devres_free(ptr);
 		goto out_unlock;
 	}
 
-	if (!try_module_get(phy->ops->owner)) {
-		devres_free(ptr);
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-- 
2.56.1


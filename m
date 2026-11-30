Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020611;
	b=yhHwG5x0ta02zBorwGxkZrJdLZAdpUj+YSHP6edqj3BBKR/zP+2UJYHgIZjSTDCEYuys
	 Dbp0ue1N/NjXnvK+KnDOneZ6AN8Cbx1Xyb+GhGXY+RPt/Vdr5ZSldlxQiBzXTsPtZD9PW
	 O3VwWqcZPAd7OD51w1Lao7HX0xGeGWQ2A0epY7Z6hgaa/DrM/ZZdRtdeLa9rO4iFfvzFa
	 5wGlMjKBYMM/NayQFM8N+9GF/CGUZ71+JFWbfTYZOgXWs/7TGGBn2g9/S9paZdoeh208O
	 +Y99W9xGZlKfYleOrjAsVpTYQRbvqjeEaznwacrjV4VRCgyzfvAhEEhRSvk6SpVBM2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8nVYNqWkX9B8q1VXFmAqMBglKtn7e9sgPnXzNcnQxKk=;
	b=bLRp8Bt2RnvlpgrshI1ttgMlS7i9Hi5XoaMq9r2HWzI89PDoTsgB6bJXOOFLZcJheFLz
	 IGZ4O6oyiXLufdqOZxm4nFgicZ4yQUiQos8UcFYOabbWL7l+KceXCYBgiVnwfXpgDd+rj
	 n6VvB5E1ELHm9fPIHQmFB8RLmPjjbQOsL9vKI5iINo5NJDTyLqyJmECiBcHqxJ7pso6ko
	 +bRmtKhcPiPVyASmWuehMsWoy9Kkca+pihOrldq2/3KjreSW2UUXUwtFwmwTs82VSUG3T
	 Gl/k7o1rH4Or+wb3PPREEuzHycmgnBQmJhGKdZT9/qpHNdG44wKHj0hyiwQHD6DdKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpanDMz3;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D70F606A68D
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 06:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D70F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpanDMz3
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so4459884b3a.3
        for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 22:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020610; x=1796625410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nVYNqWkX9B8q1VXFmAqMBglKtn7e9sgPnXzNcnQxKk=;
        b=HpanDMz3gG6K+hRqeG1ret29+FaGDnyitCKWC2cyJDdTs0zxKcpwW/tCy/65j2d23w
         v0gZKwSuM049VOzabKwTcPSDIJMydmWt2szSnK8biTFVwgkqTgFADgQQ+nDipw/22TdB
         tDiHQA4V7gaT95/wX9U3m3dIMLf7pnNDM8TFO9Y2WzEu4DkKSahTedGcduv0o4BUXAVo
         r3NUGEmgORcHLPfDS3jXJuzNGL9Nn3Al2OMq/KTTNOQSFQDNviEWQCSHKnKgLh35+Hp3
         4MGKO8/AsUBdvNyQTl02wkkkLZk/hAfjc+JkXpKL9yT65OSdSQ4aem/pKbeOIapE/wkQ
         9BwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020610; x=1796625410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8nVYNqWkX9B8q1VXFmAqMBglKtn7e9sgPnXzNcnQxKk=;
        b=QD4frLOUhzAa/P1D2EeIiWg3v/5gB0PTeg6jEMlhCMrFIFEoczHCdn5MjM9U/SKv34
         PZlyOxxOUsRAfkllPHkzthban2+vmJi3CWSUnBHEaFF6i+udt9co9zHwY7WuNENd3bxD
         rtYLvG9pDb1BwyiSiacuvp1/qI5yspgWW+6gILzvbGOU21IxcYQLMnUETbZuOTmRFTXN
         RjWuP12druPcGCMpsKXXNz8XuxtriMYqymRhFX4+Q+13qd8S2DNpQGraKxX2UAF6d7mb
         08mo+Gi1FN0sC4N/7OrzSIAONgHOnKo0YIkTBu6IZZyjCJa6eanxzGf5NwvYMJt/wcti
         Eihw==
X-Forwarded-Encrypted: i=1; AL+hErEPtSYWgMmOTSmU1lXnrwOMHuGd1E0KTqAHBvMQXFxSmX53T78zeRz3beKeoZVPw5xkSnxpHxACqcA=@vger.kernel.org
X-Gm-Message-State: APuU4Z903aCw1w0eWe+GD5Bsgw5nfu8wbMpgAqAVWyvjJOyelodmTTrY
	o5Vzz0+YLfp0+uBbDPQkb7FX0ita5hPgU4XUlNXxwLMphvl/WAXCOyKZ
X-Gm-Gg: AZFdTZfnsQacCirAAwT7hzP3BNT5AESAwyrFdf77XuKnepg5pXsYakg371ehwuD80B3
	DMg0JMuWaCQO8P3wZCjAgHeHu/j/slkFLR8zPwAlranlkgeVlMBILODy/mr+3DfarXGNnRViR/G
	u2cA6obs9jp/eS/GJb6ft92ElRXo3fWEWoy4F/HEOFr5XldV3+YaqDj4egWsWjgDD1/Z5sgiugZ
	VA5zeO5a8bdu3KSsQf/DkMEU/LNlSdOvlvbN6Vlt7LF7FEI+1gvy5bZoBPvRVQXg0B5WPL+O3xs
	HhqWFNFFuWQeI6CYIZv8VcHUhiqz5P8Me/SVQxRGWPqmdneuvvlHMmYCAtTp6Zs4zyW3709QKne
	v3xFbHuLUz6zJxesDBxdogA7mPcTOwnbuaGSz7Hxv3ZVon1lQn2PzZKyXUxBYs52nT7pEMUPL2s
	4B4e9mMZ+mfqDBcnpojcytaMhXCVjnszT18HKKGmOg5eu/a5WvNEEHHioA3tAYFBt4lnDCRRnwF
	n2wiy3mVYZFD3xXvB/tJteQVI2b0ZUS9MPfiDzlS4uAmN5Kei9/dd6GJwuR4xveD+L2PoLQE1ev
	TA+8x43Ww8OWct9EIZTXDyHRGDw=
X-Received: by 2002:a05:6a00:f8a:b0:8a0:20e0:b11f with SMTP id d2e1a72fcca58-8c87bac549fmr26142333b3a.20.1796020610400;
        Sun, 29 Nov 2026 22:36:50 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d3ba36fb92sm4371208b3a.46.2026.11.29.22.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:50 -0800 (PST)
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
Subject: [PATCH v6 6/8] doc: phy: Document some bulk helper functions
Date: Mon, 30 Nov 2026 14:36:05 +0800
Message-ID: <20261130063607.294823-7-inochiama@gmail.com>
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

Document all newly added bulk helper function, it can be used to manage
a set of PHYs automatically. This is useful when the driver want to
simplify the management of multiple PHYs.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
 Documentation/driver-api/phy/phy.rst | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/driver-api/phy/phy.rst b/Documentation/driver-api/phy/phy.rst
index 0865c2e94eec..512bf8bc7471 100644
--- a/Documentation/driver-api/phy/phy.rst
+++ b/Documentation/driver-api/phy/phy.rst
@@ -114,6 +114,12 @@ it. This framework provides the following APIs to get a reference to the PHY.
 	struct phy *devm_of_phy_get_by_index(struct device *dev,
 					     struct device_node *np,
 					     int index);
+	int devm_phy_bulk_get(struct device *dev, int num_phys,
+			      struct phy_bulk_data *phys);
+	int devm_phy_bulk_get_all(struct device *dev,
+				  struct phy_bulk_data **phys);
+	int devm_of_phy_bulk_get_all(struct device *dev, struct device_node *np,
+				     struct phy_bulk_data **phys);
 
 phy_get, devm_phy_get and devm_phy_optional_get can be used to get the PHY.
 In the case of dt boot, the string arguments
@@ -129,6 +135,21 @@ Some generic drivers, such as ehci, may use multiple phys. In this case,
 devm_of_phy_get or devm_of_phy_get_by_index can be used to get a phy
 reference based on name or index.
 
+The bulk helpers are useful when a controller operates several PHYs together,
+for example the lanes of a single PCIe port. To get a set of PHYs by name,
+the driver supplies an array of ``struct phy_bulk_data`` with the ``id`` of
+each entry set to the corresponding PHY name. devm_phy_bulk_get() returns
+zero if it obtains all the requested PHYs or a negative error code on failure.
+The driver owns the array and keeps it valid until driver detach, when the
+PHY references are released.
+
+When a controller needs every PHY listed in a device node's ``phys`` property,
+devm_phy_bulk_get_all() obtains them from the controller's device node.
+devm_of_phy_bulk_get_all() does the same for an explicitly supplied device
+node. These functions return the number of PHYs listed in the node, which may
+be zero, or a negative error code on failure. They store the allocated array
+in ``*phys`` only when the return value is positive.
+
 It should be noted that NULL is a valid phy reference. All phy
 consumer calls on the NULL phy become NOPs. That is the release calls,
 the phy_init() and phy_exit() calls, and phy_power_on() and
@@ -149,6 +170,14 @@ The general order of calls should be::
     phy_exit()
     [[of_]phy_put()]
 
+After acquiring a set of PHYs with a bulk helper, the order is::
+
+    phy_bulk_init()
+    phy_bulk_power_on()
+    ...
+    phy_bulk_power_off()
+    phy_bulk_exit()
+
 Some PHY drivers may not implement :c:func:`phy_init` or :c:func:`phy_power_on`,
 but controllers should always call these functions to be compatible with other
 PHYs. Some PHYs may require :c:func:`phy_set_mode <phy_set_mode_ext>`, while
@@ -172,6 +201,12 @@ PHY framework provides 2 APIs to release a reference to the PHY.
 Both these APIs are used to release a reference to the PHY and devm_phy_put
 destroys the devres associated with this PHY.
 
+For devm_phy_bulk_get_all() and devm_of_phy_bulk_get_all(), driver detach
+releases both the PHY references and the allocated array. To release them
+earlier, use::
+
+	void devm_phy_bulk_put_all(struct device *dev, struct phy_bulk_data *phy);
+
 Destroying the PHY
 ==================
 
@@ -221,3 +256,8 @@ DeviceTree Binding
 
 The documentation for PHY dt binding can be found @
 Documentation/devicetree/bindings/phy/phy-bindings.txt
+
+Missing Bulk Helpers
+====================
+Currently, only a few bulk helper functions are added as they have users.
+Functions not upstreamed can be found at https://lore.kernel.org/linux-phy/20260904083709.425893-1-inochiama@gmail.com/
-- 
2.56.1


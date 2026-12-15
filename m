Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375645;
	b=QKXjR1Na0lCPBQFyeEbBLloBWd1fG430B9p991ywq32PJGUtJNHotP6gAwj78z1heypG
	 hZFNGJ/K5gpQ42RQV+QZqhEWx90tqbPUFYWuKOYt8VEYUpcuHLV3XKsO3ifnZc3jP2qSu
	 mjE0Uvl0iMufJ+iKda3G9XX+FNx5+zH3TxldRjj0D3Vs649sbmRfftQPWKptGYrNEK99e
	 4ufvIDrJdMifn4aCBdvz0bqygqIJzzODqQ0MRXKTHc2KmoDqBlECh42+XyVohp5NxYAQy
	 bv0r4XnBM1ZmJyBSL2t/POJsYmxoAEYmrQD8KLP6UZxfOoiP2St63c17C8ART4XJXUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375645;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S0H3bACtMkLRgFPlcOi/cMxnTD1/eHJ/sZ+tYZseQRE=;
	b=l7I//DHw/6M/BD99K9R7TCsVLO3mwa+gM/EKAjsQBSgOGqxjJtnXRL+/uga1ZCP/TW1N
	 jT7TYFuFWu3hpu5ophBFLcQ8XG9pgE4otRo/PBPNSpiOmZDXwLLu8XJ49+dAJAC1Audkb
	 3uyQkxKIT7xVV6zHAY0RGpeR7sqbYWnAj2EqiVUNRcNmAYqBXT9WjIPzcrUC7XX8VVSgK
	 vrQL5F/O/IrP9a+kTSqN6ZB8sJ8mDDBuZ3I6qDZ8+V4tLgCTlxbRHHzz0or3JNQoSNEAD
	 HfXhf/nU0c0MzA8+VXkARoKroE7wpRDJCiz6RCiIvt8aqc9wgMxNoOUIUiOcR1jE3kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0D7606A336
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0D7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so11260475e9.1
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:00:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375643; x=1797980443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0H3bACtMkLRgFPlcOi/cMxnTD1/eHJ/sZ+tYZseQRE=;
        b=BvghFZ3hXbqeIDWF/4hLG0ro0nKjSmTZqGwyZnyz3qKPJWZj4MuOphm7MwSzIhuO+W
         8RBZMY8wZ9njTb/VYLsmefdlRAjWWV4ut4SHfLj3QyzM+U7EX9QyKa06ZfJJsNXJRgay
         BZ+f27Z03n0EQzrg5KeHd8TZNmmCaapae7+0hYoT5wW03veIVEJrsgX4jKP/kQ8rcZJS
         j3/m5MaEeooRSQtzYbw2Ntr53/66z8+4lhVTF0gEyIwjzxLiaqMRU9y8bH9hRAhj6l8S
         f0mFSyYSocf8dug1jGuQrbc8Y2EZeygbDn9yinoaYsHBgvyX+g/xatfVH4421VXqwLTb
         BfMg==
X-Forwarded-Encrypted: i=1; AL+hErG06536i1+BOnfDtYUqBLxuuHVH1amo/zTZmmeXwB1EtXZ4uGyTLG8SuVIfWfJzCh+ep7e5MhA3Mqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKDsOaEl/KLyupZf5UFiMpoPorCL3XdGJUfBDct1GYytXI6jkP
	cT1qLcxR/zzFwgajKPbpfMRxOkiPFkex43wEKaYjJg77ATOeEjf0z84sziHg8His
X-Gm-Gg: AZFdTZeOVlcTQfLrHe2QAHegevUdM8QZF6LmCrSBuG7Y7xVFfphz1pcwYAP8OBYCtqr
	2VdzpmIUTJecfp/d5ccJHep5oHu87++jZp7ZAB1ChDuDX/753GhzuPMwJdfELocRUSwpogsVV0j
	kcP0LBUi4keph1djgblqmbgSQ/lz9M1gWfaEGztCYXX1Al51z3/+lv7QeQTXh0+L7wibXE3sP1a
	oEAeLFsH3HFJr3Z5GqMLmKAoE8d7rmQZMLuO4O/T3jA7vOUdHsXhZd2cwbVj+ZucKdYFBvm6/Ck
	Dc0Ew40ep35uuxPyYEwGMemarcMYKjZgl10nyRGIarnYqAnQliBvyprGET8ZfxxBnO0LbRqkxAu
	/nW+dgmPlCFzVy8hiyFxNi6XiP4pdieXDMkEw3r1vOTwW89KDVlfejTM1zq+URJXcfiJz3MFn6e
	XfCeJLv8pj49g1p4lof4FrtwUyE0p6CMBfnNT9VQqkjpchZruRG6qTFrniUT5g4/YaklcZGrROf
	efq0/LgFNtBvUuqxvGLYbV8a03hQpPNVnlDtXbayy9Tr0l4le/DMf/GDzBfiMakarvc8fZl6+Ks
	TPBV6+TyIylR9dWOLberO8owBwujrUKb/7Z33+Ai9l1RzyFBlQiSdTIfpOiLfy/IS5b2h6ac/eZ
	XsiYEyvKiFgkswITer99+zlTU
X-Received: by 2002:a05:600c:c4a7:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bd936d1796mr8378385e9.28.1797375643299;
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:42 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 1/7] clk: meson: t7: keep the memory controller APB clock running
Date: Tue, 15 Dec 2026 23:00:31 +0000
Message-ID: <20261215230037.460215-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

The secure firmware accesses the memory controller registers through
this clock, for example when it opens a DMA window for PCIe.

No Linux driver claims the clock, so it is switched off at the end of
boot. The next firmware call that touches the memory controller then
hangs the whole board.

Make the gate read-only, as the S7 driver already does.

Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller driver")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-peripherals.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..eccda4e188f8 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -934,6 +934,9 @@ static const struct clk_parent_data t7_sys_pclk_parents = { .fw_name = "sys" };
 #define T7_SYS_PCLK(_name, _reg, _bit, _flags) \
 	MESON_PCLK(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, _flags)
 
+#define T7_SYS_PCLK_RO(_name, _reg, _bit) \
+	MESON_PCLK_RO(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, 0)
+
 static T7_SYS_PCLK(sys_ddr,		SYS_CLK_EN0_REG0, 0,	0);
 static T7_SYS_PCLK(sys_dos,		SYS_CLK_EN0_REG0, 1,	0);
 static T7_SYS_PCLK(sys_mipi_dsi_a,	SYS_CLK_EN0_REG0, 2,	0);
@@ -995,7 +998,7 @@ static T7_SYS_PCLK(sys_i2c_m_f,		SYS_CLK_EN0_REG2, 3,	0);
 static T7_SYS_PCLK(sys_hdmitx_apb,	SYS_CLK_EN0_REG2, 4,	0);
 static T7_SYS_PCLK(sys_i2c_s_a,		SYS_CLK_EN0_REG2, 5,	0);
 static T7_SYS_PCLK(sys_hdmirx_pclk,	SYS_CLK_EN0_REG2, 8,	0);
-static T7_SYS_PCLK(sys_mmc_apb,		SYS_CLK_EN0_REG2, 11,	0);
+static T7_SYS_PCLK_RO(sys_mmc_apb,	SYS_CLK_EN0_REG2, 11);
 static T7_SYS_PCLK(sys_mipi_isp_pclk,	SYS_CLK_EN0_REG2, 17,	0);
 static T7_SYS_PCLK(sys_rsa,		SYS_CLK_EN0_REG2, 18,	0);
 static T7_SYS_PCLK(sys_pclk_sys_apb,	SYS_CLK_EN0_REG2, 19,	0);
-- 
2.56.1


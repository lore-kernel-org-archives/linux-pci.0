Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124162;
	b=KLvpy5BWzwLQUAL+cXeZrGGRGFGSzM4VyxX4DL1iADUQ3CGZLCbWdqpJ/87X/nKBw9gP
	 ZgdsCTsQk0PQqyaGyzH7JfC4wnSjmGblIy8NGVI64h7zlFrN2T2kO/zU1MsvMAH2F3bVH
	 vkcoGK0Lg+GBFiMqsieeKUy9wD9q/kOAOGioBQhjYjvS7TeoJJMWDjKs4Rkbqm8OkXX1z
	 enMMKX2rEFFYOVgc5PsuzDdsngAoNBR9tSGDGUNJw4vAZzBUwsxSQ6ALxVdphTKnlM1sn
	 COEEReSoU45I0sEcAHXoM/BcSalzYPCewtZCXTZn83IE4jAJjyUq9gu58sPDqN+WfJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
	b=VO4Tl4BWNQZc16YMyBmuu/1MWKToR91jbcyAzlnWKTVGhUPLLcYK1hbHCEDprrPaRgrk
	 AYfBiriWj+/InAEzEMCam+2+mqIDeRSDOJCCEGd4rCWMnKQIwUIF/G88zLkJBOvzHbys+
	 ifKuXP9Uvu8b1EKduiuYYanSVV2Kh1tQSy1IAwBbk3E5eDRjg6DXMHaNpsNSdRECaZ6jz
	 c+y5TBBV2EOdrYC/JJCJxrgjKBd4+uSm3S4/j3uQWhjuwMQ2Vw+ifFrN4iHCZdGMLrfLd
	 27hAdQ1oYb6KbZDvyiyA299qkwdCHXtC9u66I0OKtw2hVFMXESYTT5z8aVss+ZfN4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBbdO8sa;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DE8606A32C
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 11:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DE8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBbdO8sa
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso83256955e9.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 03:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124161; x=1796728961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
        b=CBbdO8saE5EzEFAAOtzdqXgjRE1aX4VzVPX+HOmSVUAuQCJSSo9ua4y7OKxhUz/fjF
         6M3OJsG+mJoeSJKbmHexOiMUtV6AirwCSVGeNm66pwbNdWowWxqlQTjWlvhNEWD1f5A3
         3Cx8003tHTIb3mz1Tgdh09iBuiOrTsFJGXGCMwxAU1c3EFpGo+Yl9gNvHNKRC8ewdT+1
         41HrQ07a2Ryy0CLvpbbWTaoaWnL/cGQjC9UGQYFydNiOnQnvatrHbP12EwFlBUYlmsdo
         nID+00/KWJeHpAE9fDwQ2DJ9zdMgKEKdiE6PJcq29x3Vy9R32R/9JoCCTT2lYQqLrB/1
         2CAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124161; x=1796728961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
        b=C02yflmidVlCEhviChU5PrP7L8HaCD51goSMEpEsXMgEKO7uNS53oCVq0XGw5FyuM5
         Vb8vjSiHHaRMe4SuHl8yJ0hbydBy75KSXstIa7h04XPn2o9tr3Xy/1uwYiKluYrGP0d9
         WEyU8DP1v95RgWUhd2jepuWFYZlQDUwXuxFGQJ3CbJxHwEvBfCjYhyspAgWUWAANnejf
         TQu7SNgivhDeIftA6VXc6+5qxIO2m1mNKta//pVOtmnuxGEeOsBGtqtDJOfb6gdBvAGt
         y3MZdzX4yhkcUrsKK1BrsuEv70pgP+iUXlAFjq9eaAByVZhf5XTIlN0y7j30xVIt8vmk
         DegQ==
X-Forwarded-Encrypted: i=1; AL+hErGX5h5LqbjEBlCB26jZMwuqyY5kv0gSuJAa1IxLxujirEev325EHIv+0hUYbaAWyQ1WSqasXxvgHB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KSZ+iPMy1rLumhuoYpyJziDGiF7DDDLt90F8S+HvP4Nn6Vcu9
	5yEe5BiVgeNMTwwUc9Es5CWPbSxgnBQbA88bvSzTN13cmOF67/2+5p3f
X-Gm-Gg: AZFdTZemR63sfL7AGLcYjIGB0CPaCKzxbHW6PV1znviRQYQ3zCzmFppuKEqoQHiecae
	dgbB5fCkOMKEnMPRAeJQ/fVl+WL3K2E3acyxOL9XBH4Q1lLGlFChRSZubdmeMaG70RQKKPwEAg4
	71u5t6Ts4RT6DnEK17e9d8SAppckC9W7t41GQXBi7kfmqBDct+L/rrZLlmp9r/W0B/WjwPZtIq8
	E7KwRn8x54latVrbn9ex4X62pbr1xpSTv/4+nMiuAUHwLEF/WAcz4zAqKbRaGeG+bqREWEgI0hS
	Qj+kjmAfSKjnLQeRgZhdQ0qooJ884L2MBCCh3tE7hvy389BLBL+bzfhFASlhsl2dF9x+JKgRVcJ
	Y69EHk+URVb3p+kzlxwVzXzbkWr2ajIKseQrgW3bZ3fHh56J89hwUAYF+MPfwJBmKdrixoq6cJu
	h8ram93H0W7eNR6IadXyJKxiRXKTl5zfcT+5+TZ+XXnZrmjoQsaDQWh0F/JXYn5YRyRWh7rEPOY
	S+XjIlzlVQKk4TciFjLX+eP/daQJU8es/rNtkpYEn3X9gVN/PQc1s40JHoeJ2r76kUbzdkE+ckH
	GzHZXSgvZfOqMtiq9fuZhuwMRJWjPAkv/3X+QN2ipFF0+4g=
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr755579455e9.6.1796124160587;
        Tue, 01 Dec 2026 03:22:40 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm110261205e9.7.2026.12.01.03.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:40 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Aksh Garg <a-garg7@ti.com>,
	linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 1/2] PCI: j721e: Check the error of the ACSPCIE syscon lookup
Date: Tue,  1 Dec 2026 11:34:23 +0000
Message-ID: <20261201113427.342670-1-a.s.protopopov@gmail.com>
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

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. The j721e_pcie_ctrl_init() function checks
only for NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
which uses it as a regmap. This leads to an oops.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Propagate the error, so that
the probe is retried.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Reviewed-by: Aksh Garg <a-garg7@ti.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
v1 -> v2:
- Drop "Properly" from the subject
- Say that the error pointer leads to an oops and that the lookup
  may return -EPROBE_DEFER

v1: https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index 822602836b12..fdae51e368e0 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 }

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240415;
	b=qzp7ZX/RpJRb7w1AvofMVndRv8kMuzllFXw7wBNkJj8f2tUiAK+ukvmrQNnM5jGv/lxV
	 DxXLJnsPvf9QTuaXeH+S7EyOJVCMc2ODlG3S7rf070/1d9DRdgYN1cwEnu8leWm14k7CT
	 eHTxpgznlcXRyIKk3dQZr0gGwsxBVlZWa9bhxEh+5RSwgXa2UHAqxEN1llUoIvvNR1j5w
	 oGlsxsuh9ftSYK8cj+FfJMQlML9QcG3/jb+OujK7aF6ZZOgs+IOdWK5Nw0QOQ3CzEyt1x
	 8hu6DTwLV5kXwImchxBNIMZEk+ECYQFaKNBDBgojGaPaNNO6BO56aSZbbHY4lzoVKJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
	b=qZMaGnY8ourn4zZO8arnkPourVIIT2mfwOxxn5RhHbcVMQoRzti/lL5yxQdZJsE16VQL
	 oaEizuFk8Utk1zSSIr6/i1H3P+KlvbJJ4ceHkTgkotSzTBK4k5WsHb8md/eDkj74YuwRy
	 e8DAf5HNg63nzLLRfSYRU3iwE8MQWMrOZXapQj2+pMbZWJVDWX08TX/LKk1bXTkaibxT1
	 xmEAF7sAtaIsYKvrYhrHhcbNlWpWj3la8P52nCwlRCtNg6AU2Y5JAF2wC8sqkRIeClvae
	 Sv3ECLZOD4vORPgCe67lo8a5fWR6W6a++eGKiVjqbleRDEggQCB1Jh83Q6f9KwO5pww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YGrYWwe/";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B826606A32F
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 09:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B826606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGrYWwe/
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2134550f8f.3
        for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 01:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797240414; x=1797845214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
        b=YGrYWwe/orESguR23hYYTtpbW0cxe9+wrKL24hVymzpGeZp6minAOza2yVuKGM5EVs
         YYlkdkXARrNF7rccr/I+c4NNKhHWZLyNavhp8naiU6irmlhPjbu4QImL4b3QwAuKe3Wy
         t4OnWqeCX2lkViH8x91PsvFP5mqbgTYfZBT59zP5I4+V61OMQO7c7/TP4aBzMJPEGuYG
         GEep8Unxry1IyaT4fyKIickGNplOeuubZ7fmp+D8Q7GAOouJvlbBtJg4eek1DXDM85Vm
         pAYgxpFNm9npR6KuP32Dl5bETrOh9+gYChUX1tXkzlE8Tcnn9wEHsmkyW1xNiJ8DOp8f
         Eg1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240414; x=1797845214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
        b=1XLxJRRsvTZjtPQ58ZNezDEmKhWRWWGguvXYo9a4CGEsMs5SA+4GDSw+cFfGw7zf8U
         4z5hAUo3J1/KG9+2+kiKtqS8eoJdb10vsFbVaqCiv+Zc6HlOQBP4FxZtUJbfjqyhFZa+
         ruXGAuLit2+qw+zYpDpevgzRh7Uze1zieshtkAnjyI8/1hFSncjll33DgM7bU5WpGrx0
         BjCpHc7gdDNYc633axOZv0/1A7KNezyPnJCqMpwlrrrTguLTU4BjU6p+zhCZl5MA7eCI
         qDRKbwyQYjr4QfcSSlzgdztCPtidUUqZBWaNnZc39OEHg+jFEfywz5JyTg8aPaQf5pMX
         B4HA==
X-Forwarded-Encrypted: i=1; AL+hErFCD6Gcqwls9J8xZY3DBgujnOGwq39N9k9MWU2raJvwaqz5i0mOLSvIbzFLUst6H9WEuZSX/MELWc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHerVKr0HlLqdvlElPJIj5OMWh1QCG9iXtcTYiZwoPLo+HXyGSN
	N3y6LETXv1+/BfwIALxhi7CqnzGQoiYooeBQ4IuCk15Jd/FF+FHHcfMs
X-Gm-Gg: AZFdTZdAnwuQboEcodIBHGWbA0CBba5+r/08jEVV2BtJjIdUY7xMOK9THPx5aiR5aK7
	nXHwmSDWJyvj/yeQZSp7Q79N6d181pTEuXbnpYPBa6Wvw8g6etlsGPGHzu5n8P1N7g6hsL85un1
	7XoFZb3uedjfdAOwBheQmQhMG5Idt9ptKCW+LCICNmCOe5a7+GZn3ZJNvLLpVRuO+1YF7wHsdop
	UcMhLKDxMYRHG6BdiC/KXKPJe8oF/UPAoNJjNjByFTy+D+cjkCpaAEYcmsz+KZ5PyAJAAybOwB6
	ChvPTxD5FroYzY+OmZG5oepL2e2YapmrKFkwgXq6Qdd42b1KSSVmP9IivREtZrc10sjM1zDQFZX
	kflKgSVCpA44/ciU36sMZnOauwAkVv56+l6so1TzpQP/Z2pWk8zh5jZePtNDrsnkBPEf7LrHPUO
	OKFULheKXBB6757VC+r2v3F7yVHBcfI6kRi5t1+UbCW2ptK02aKqkHrMNoJJHWd6ZTcGo9RemsC
	XxJxaBmhhdGQ8tpRip+AsWj/KBl95Gz7dBGkmCbdKUu4YCUAdkrbPqELpS1zbL7VvylsgsP+IZX
	xQ1KsOO34fjo+l63Bnv26gQunvn+amwosUn/CZRQTYMUIT6qbN01lmll6dlBxg+wL+P+nA==
X-Received: by 2002:a05:6000:2c0c:b0:48b:1296:52ec with SMTP id ffacd0b85a97d-4e559b5b18emr9038092f8f.18.1797240413540;
        Mon, 14 Dec 2026 01:26:53 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d91cdsm9770465f8f.23.2026.12.14.01.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:26:52 -0800 (PST)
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
Subject: [PATCH v3] PCI: j721e: Check the error of the ACSPCIE syscon lookup
Date: Mon, 14 Dec 2026 09:38:46 +0000
Message-ID: <20261214093849.3877-1-a.s.protopopov@gmail.com>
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
v2 -> v3:
- Rebase on pci/next
- Drop the second patch: pci/next has the same fix in commit
  52aea5b45089 ("PCI: j721e: Fix OF node reference leaks in syscon
  phandle parsing")

v1 -> v2:
- Drop "Properly" from the subject
- Say that the error pointer leads to an oops and that the lookup
  may return -EPROBE_DEFER

v1: https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/
v2: https://lore.kernel.org/linux-arm-kernel/20261201113427.342670-1-a.s.protopopov@gmail.com/

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index 25bab8c8bc12..ea17ca321d7b 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -337,6 +337,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 

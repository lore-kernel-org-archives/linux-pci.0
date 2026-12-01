Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124166;
	b=GZehG8UNwm3UTQOomRWz1fEvmOv3IVHwngEMc8TK6v3Hcw48Mxb0IA774kzcwHZo/JX7
	 1EuZE9E4yEsOjhLXMdoqYNOKoFPHgrrpWQf9tc7Oer7D0ufsZ5+d4QvRG/VBVuvLgQhtB
	 s1e1UwI0zb2oqOD8qrYdjQNfr8GhM+j2xqrGbDFqwmn+FgnRkpbXGXauqxxC3kq0zQC4C
	 1ogTu5tVlMSDw8AVmw6pm8oaCB6qkg7lsq2HDd3u1NWa1n0XI16NAX3S0GpDoLGbzQR43
	 EprcvCuxOwxRHvmWI847dVqydivNIePCLWrR28EJm4y/84MHhEW59UyaLzUsJS6Nmvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
	b=bt/ItqVyu2ic41iJ5e77q0ySAK6VEn4XIHHoGEzUJPoLX4Vg9LGkMuB85H7130lBHj6a
	 bqs/Afom/mkuI2QMXbo0y1fq10f7tzv0y+fuYJ0qgPeIOIXDLH7m2LHbZJ5xEIhlItM7l
	 5Oq0cBPZbikItSiJI/mwXReg9i1cIhjdob+SxG7F0NHRv/410/7EKFLhgO/l1ee0idg3l
	 pevoiGZqLUHoXf4YlEoWe9fKwVsdSdpXYC3xwe2VnWFZeMvY7+ujaZ5Dphw7oCB2g1Yjt
	 ZRgi6YaIFhxGtKIjrlvrUJGM5mP08QKU439lHGzR/iOYi3T8E4whTMZH7kd9K0sViJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlppJQBF;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54F7606A332
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 11:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54F7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlppJQBF
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so96231685e9.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 03:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124164; x=1796728964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
        b=hlppJQBFKVIwJ3mhTClT/Wt2Z7Wzy5/VDxha5Nc6+GF0R2donXuaCfuupjrtCN/znp
         QIIHKV91iFzHkp8D+YqW7djvr3xzPwNJPSUy4MQ3cgx357EwzdBqG3KmxWQyDvjdO8Nm
         cEykSARAjJwAJlWX7eawxJEae23dUJ1dfxFNauQzMj1zajxY2U4k8q4rSGQ+dm5Kkr/K
         lA7Cq+a8D9lhY7Xzimts0QK+f0KkeERSV7lSuBUK43sRgD1YR6V88AEw4rvEhTlyj2D0
         2d6twlTOGq27wsONRR9aTP1enduOpKV6OwCPSbjGeKFMY4AzKFr26RI1Ft6O6xaWUXQQ
         ZMUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124164; x=1796728964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
        b=tTJnoVtjd7yuUd+pirzOdnYIBLTCXHPchjJ37QKWJaxp063oMCgp/pdWOpH/aJLyZ+
         k0Gl4bawO5/ZHO/B5sIy8Mapoy8o/+Yiy+WzY/YEmkRDotmJ8AjRD8VnwZgXab4PlaZ2
         RSosXPYGV0vhDuZnljDNVgiUmcgAbs4LNpeeqwN74oKKyCppN7x2CtdUSoaBKmgqiRlC
         isO6/pAf4LK4l1IqQEcjtS6q0mZt4PmqyKBTcL8SfyNDPVvLQEKNbfpo1Tb3FHDg6Pzg
         dOnkkOb6RubO3ANiFKBJoCWioD+Jv9yqR0SdCYIuVtaNBC4k7sJk8MEC6DsUOi3rZgYw
         jalQ==
X-Forwarded-Encrypted: i=1; AL+hErHSj4U6yK7mR282voHoyXPpKDHfTkrZBveb8cenHOamY4awbhg36qfAGhXBpmAKwd6/sRifcQ3y5s0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sjj8i9nsJ7B4UM3Y/wvvv0vvnp5/0EaxcvlVTbkh9rQ2ho+Nk
	QGYTVcKDUB7UE03vYrckIzEhQSPbfjlVQep9FYggvvB39sn8rxom9vHO
X-Gm-Gg: AZFdTZegu22bDl/yNOWeyPQVWyIwIjUIMF0J7jqLPViuJs2drVhTCnsVfVOyOtvSClh
	d2kHoZrUaKagf6BvHUPWpchE3RLhjSO7y/KZSlzkoWDkr6QJjY7zGy4LM0U9mzoRdwVtU5fG/ON
	yKaZYZcEfegZRU6B/Gm8oX+B+mc9Nsb+zV9W6BUkKdFqWkMg2bStvM8VxeKxOpqzZ5e+pajXeH8
	6Q9eqlpjwfyFMwWzJUTpkmu9OMw6J2zb72woaEXyg+wsbVIfW3w0DgzzGig2BHJ7i6T+mKu9/wK
	8Hg57iww7vPgAUoZ9Y44h5qy01T5Qix8hzmJQzhHiQLr9AIX8ZPDVCBhJR5mvZV5WoNiIf2kQ6r
	GoRsTJJXk6ydj+KRxtdkPmrCQ24+Ngx6w6UH1az30Cf5POveWFlk0OElnqKL+81vhRwNmonB0nP
	cLUKU28yVXra9zeE8O7Xomf85uZzSkRTi2aiGhQJFzcgVz91VjpfPSyUmKM0pewkAn+I69YQ3WA
	R5MOkbW0H1r0z051z45C2SVDf5B5BuGcxa0LvtDyQs/pr+XOS4IuEf/SdqyHRuiVGGa5X8smobD
	CRVLp9lh3LQr3WcS4b/XxOLjNDp32XQ3OCUY3Q3WaSe19lqL
X-Received: by 2002:a05:600d:82d0:b0:4bb:818d:8d8f with SMTP id 5b1f17b1804b1-4bb88818955mr909723635e9.23.1796124164214;
        Tue, 01 Dec 2026 03:22:44 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm110261205e9.7.2026.12.01.03.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:42 -0800 (PST)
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
Subject: [PATCH v2 2/2] PCI: j721e: Put the syscon nodes after parsing their arguments
Date: Tue,  1 Dec 2026 11:34:24 +0000
Message-ID: <20261201113427.342670-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201113427.342670-1-a.s.protopopov@gmail.com>
References: <20261201113427.342670-1-a.s.protopopov@gmail.com>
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

The of_parse_phandle_with_fixed_args() function returns the node in
args.np with a reference. The j721e_pcie_ctrl_init() and
j721e_enable_acspcie_refclk() functions use only the argument and
never put the node. The j721e_pcie_ctrl_init() function runs on each
attempt to probe and on each resume, so every system resume leaks
one or two node references. Put the nodes after reading the
arguments.

Fixes: 7aa256234c4c ("PCI: j721e: Get offset within "syscon" from "ti,syscon-pcie-ctrl" phandle arg")
Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 drivers/pci/controller/cadence/pci-j721e.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index fdae51e368e0..a82e208cb6bc 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -256,6 +256,7 @@ static int j721e_enable_acspcie_refclk(struct j721e_pcie *pcie,
 
 	/* Clear PAD IO disable bits to enable refclk output */
 	val = ~(args.args[0]);
+	of_node_put(args.np);
 	ret = regmap_update_bits(syscon, 0, mask, val);
 	if (ret) {
 		dev_err(dev, "failed to enable ACSPCIE refclk: %d\n", ret);
@@ -283,8 +284,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	/* Do not error out to maintain old DT compatibility */
 	ret = of_parse_phandle_with_fixed_args(node, "ti,syscon-pcie-ctrl", 1,
 					       0, &args);
-	if (!ret)
+	if (!ret) {
 		offset = args.args[0];
+		of_node_put(args.np);
+	}
 
 	/*
 	 * The PCIe Controller's registers have different "reset-values"

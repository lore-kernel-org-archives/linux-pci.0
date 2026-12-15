Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375652;
	b=uFmEbrL9lwDYmT2dz7J5rEl7U+fct9YRzCYYOC64EFZWpIvJGcDuwUA+NTKUSDHRdbvD
	 Wct0ZbcYFEWtqITmknByxeQ6Pbrz50YHLuyF1G0Ra0J3GnQfGQRXNSRB92nIXf3xQzO4+
	 vDNCwxrmzdzhfbFtMLmHvwZ3aEl/i3nSqTmWrOLbHIgE34qjOF4p6n8XJJfblXxJd4zN3
	 FAPoA5PAijxA7oYlHCvkaF4lZo0jUZsKY771DGaLmHKuWSifSdmklyOx8tcwhFjLJRb7C
	 WDk4067/+tpm8Ijhbhsp19B6H6s3Wu7vKFjAlsWpUARHRegpgnJLjMVdiUvZFj9aX9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375652;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4SXNv4M4VQoX7mdg1ZOsSS8EKUw3jk1oqMolYQMcpxI=;
	b=ZyywierAaJraB1JGWcXBU6igRqTaZsXWOQrU4vsSRLetSMKITa6I4JMYd5u/+I/kgGVe
	 sGIFD8W+BALqs+XMBvsgsks9UwBeqxf8q7cKy5xWus7Czpo3j2ghTBUhDr3rPXlhc7wdH
	 y3j4J+EzIhPo6BOLfB9ytIfm3+ZArht/+l6+2fFoBDPGFlbwQtuuDZXeVZyEWS4RydBHk
	 BFWGlkXccfg+CaB+grUPVLX7JQ8LYfx9Qp+wi0PmVc8LeZq6/dRA0ScW3ywv+vGOoDfi2
	 LolKJb5FdJ+UOgBh4bk6uaSUQCT/uYmAdy3izlVdQcMwXvDbrTIvhcR8R20FBmp6beQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B41F606A322
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B41F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so8397955e9.1
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:00:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375650; x=1797980450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4SXNv4M4VQoX7mdg1ZOsSS8EKUw3jk1oqMolYQMcpxI=;
        b=L+E6h2UWX5PfEItId9qkb0hOSroaaCZcfklpQkHIve35olzUpmg8RSyVHmDxx7KuUT
         r5V3xWbKEBI4kzv4/qEFANfi9LS+pECtdcT7muXphoY1Y04toq6y+QGBcsgw0MvmMKPe
         b0oMrDFGq973cpmx3Om8Iq1KsggHScKY0XdoIWH5MPRbbEYtjBVQJ7DplAb5dcQ7KGoL
         7osNT9Mcw2jxn2Gkb/aMsc4WWOr/RTTXW4RRK6XpwsK/Kgqg1dEwDrKNfdD2JatdFWob
         fWBQ/rbMk24iBncyRgz5i/8wddmnOJTzH+byniEzzPV00k88+fFZxoqvz3Zeqo1V9f1V
         eI/A==
X-Forwarded-Encrypted: i=1; AL+hErHlkSjp/p4DPScqpS2xoDnlyO6HpLlPiyw4T693ZINSfGUdFP4yV6bccp/9cRBylNkt3TwWIMCmpQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq2feGzwUL+s1WMLPkkFxc+nRp7Yzxe4xgoVWRQg9nSHvANB3B
	5MJ1FHy1eyGE4jHHYQds34SQMn3njLzfwCC93xxa7JNYS0jmDf/rrA/M
X-Gm-Gg: AZFdTZca3Fl3IE/2ckKa9AKGVLZ85buG4GwgPtATev1Dx81om1ZqA9pV1/9YjhtIqlj
	AF26XU8GRimPOh6lYjiWcolncZ3r0aTvlchjC4RrTvC2LipO3P2nTHUZ8ffdsZjnlmpkJE8oZfj
	NDYWv1JKHIduifN0s/GdKJzU5g7Thnp7Hwney1JjNtYFFpkquk+Gg23BLbSg5uG+NTK+gnmNuql
	6l2bbZFP6QINLK1d0gjrtalHI9z+KMUQ5yuDvh1Q7da5WK55WFw5QC0/6VYpwTp6ra13slkErUX
	dqZOuQtWT4IgJ0S+bqggGMrF22kPgVhz5y/DMYgyUmV5cSJO/eKo804FN+1y1QR527F/yVM6JtD
	b7++7P0TQFP+6/Tp5D4BSD4iW2wgJTvGziIhblSjSZJ9HJi2ZsB1yEt2e+J05egQ6hWtoJNOOip
	kJsih9rl4zxNC6/Nn7D/M/Zhzz4aQoI1oiB4iNLq1y6GoVBWQwZ5VKH3fdhQ9EskLiOltgAv1GC
	pO5OxI/RfY4ZsCH+BgwV6+mX0H0nFptsgcKUtDmkxLZNxz0PvXjMXPWaclo0dxPU5r1Imdj/TnF
	0AmAPXuDOI6cCvD2OA3pJ7y80SLWPifNMbel1lFSCbAC81Y9rJ8ULQgP0yMo51qgfnFVE1g6Lbw
	idzxJFXRPnkNi6d26dPat8buC
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr12003985e9.19.1797375650037;
        Tue, 15 Dec 2026 15:00:50 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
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
Subject: [PATCH 7/7] arm64: dts: amlogic: t7: khadas-vim4: enable the M.2 slot
Date: Tue, 15 Dec 2026 23:00:37 +0000
Message-ID: <20261215230037.460215-8-tanure@linux.com>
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

The M.2 M-key slot of the VIM4 is wired to PCIe A, with PERST# on
GPIOH_3. Enable it with a 64 MiB DMA pool below 4 GiB, the range that
the firmware call can open.

Tested with a Samsung SM951 NVMe SSD on the Khadas M2X board.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..99f442599737 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,13 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		pcie_dma_pool: pcie-dma-pool {
+			compatible = "restricted-dma-pool";
+			size = <0x0 0x4000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -354,6 +361,16 @@ map {
 	};
 };
 
+&pcie_a {
+	memory-region = <&pcie_dma_pool>;
+	reset-gpios = <&gpio GPIOH_3 GPIO_ACTIVE_LOW>;
+	status = "okay";
+};
+
+&pcie_a_phy {
+	status = "okay";
+};
+
 &pwm_ab {
 	status = "okay";
 	pinctrl-0 = <&pwm_a_pins>;
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375652;
	b=FGufoLSnmdzhIsrE/1nAngBWTVIBodeUqKXeb6c7AP7hWknGw8GREzHrQQ6PsTFHzO7C
	 1PK1UHM2p1TnyLsy686CI9gWL8z3PaMkOWUKcDEMrnX6zEMx1HLTv/QN2Ma5EP2AHnXxS
	 +bIQsOJq7OYiUCp95TWi/Z7zwEZ2wD7Ye7XuQNAcigvwrLntrpJrMNFwJe4c5tMuks6BX
	 k7gMLeXs1CsNVej9NdiS1+ftJjl8DUqwPzPvqdmkf9uVg9cNf8q33jQZOqSU07F0BBuP6
	 iwbiUWPOB6S/BHvVPW2usF9JHKkkku9TNBGB5G5rSFmVKtDoSUSKK4VfxPtJxEpTBBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375652;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7CaMIe1+32O9X27r3lfjHcAbHiKSVCfzCa7mHfQvd2U=;
	b=CKXE4XJXjyUj9/FeMuBPj7+qkqPqHsaAzyI1IvBapL1+5wczlZIhxYffBNH8qAF5tXGP
	 Gfa09RCRKkx+ix5Zkcx273YlimnMTjn2gA87gfyp8FwDBIP5B9HbTGMGFeT9ofm1tYZB8
	 NCt9w446dvLwyP7DAaaIUE/GVrtgbw6tEv8eU5mvbKi3snTQclwKeeafMc1Uyct7aMkSn
	 3DjaeZRWhXhRNPaZa+TcfBGQ0FRDE+EmngSGGqb7Scy7zEoKMvybLplgdTfiBGrCYgH/K
	 HA8RvExZAnE9qAzEAE7NTPBr+HeZ0S9ARmMLb8GGCqGtkUFcpgr9He4JwsLZqEMqSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087C2606A68D
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087C2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so9964885e9.3
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:00:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375649; x=1797980449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7CaMIe1+32O9X27r3lfjHcAbHiKSVCfzCa7mHfQvd2U=;
        b=l1B3sHcDt4wdD+SU9MFvNxc6r3ej+5Mgl8tVYKb85b1ZbnNtlVz+sjrC4IWvhKuU0a
         VZe1aZeu77xeBQLzhmZi7CG4Zrpf3lomwwmJjqeynhxOXYYAJX1RZLzCVQbtKtazfAO5
         6ViJmGy4S8sO3qw7vue1QksprjBQQkyC3/Mva4y/Hej8Sz3K9vwJEFv1BFmRKwaFXs7j
         fdYFgbzAXcsqo7yFfX7YRvstVh1GLkvErpSsIuS/DUYGhlTce1i+YiOD5xsmeTbra1H1
         0jvKTCrHCZRqPMNpN3zPiPKWOXuSm7MMCtI4y7MGYOyL5g33TUYChKxMbd6eAb4EKzWa
         sBwQ==
X-Forwarded-Encrypted: i=1; AL+hErHoFMlb/7eMyDw27o0ezqgVn1XnI7Szz5CEaAMie9gtA6aJ/kzCJj2GKORS+D0oTtCqiZ8Wgr0AzZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmPQnGystuL5u16voX/F2ye7KnYM5YimtMr5Mp8gzRLmCMOqT0
	n0MQrzb0r8M9kNbTjys1i7vMX/JNqSPBSk1v58GBehLhB678azFTwyTq
X-Gm-Gg: AZFdTZdYfaywnepp4Z7BoLNkfqOjJZO6n2NXvtHMHLd9ZmxR/Q5x2ho7hFH4IrPjmsS
	qIMWDRfle+lgaH4jYvfuejM9e2uTNSQJUqnnlkoscfj6vX3RjlRRxolDwXRIXTAbBTwYLHouZuk
	WYtwg+5hgLpbCEKWxTSRj/8lCYGWU+oy4hSMCqXPkIPLhrJTfoW+q3CP3yJ2zflEl/Y83pQ3JTV
	wiV17aE/TTXwpjkAxe57CscvnryvjHzRmYRGPiGUWkfRAhTveHue+wHY+AZinm/Gsg5GgCJNIVl
	H9RcsJnx8Lb+0ZezV+E7TAnRaYhobY+g9qHh9E/xhk1Q7YWH94gzfM9PX43JICjAyMdg5EYVnXe
	NpsJ+NQzWi/amdYEZZRS3Um18pHwrjvH8bkF1AUUTcpBezRU1wjtxr1vBM9tAF5EHH1GkMUpsWr
	aCfRty6JIjYwW/W65jN4yi2HssyTxUmGxTB7/J4dFRRUHuh6npaiSKThi0WtWJlSSHOHYhHLI8O
	1fNstb1nmmX8afgBbpzrmxvcPugald91XAXncc1Vf/CrtC7muyqjKeF0wJfv3Eq6jW0+6pCC1eE
	1rGe4CC+PpJ/pWWhrS3O4jHc7ybHa3evpVN0KpPCFDgCICKrolKAmNPIJIedy7vfrks03DsuuXH
	/AM7JwX4TJSh5KyRc995ZKNmc
X-Received: by 2002:a05:600c:698d:b0:4bc:9068:fc57 with SMTP id 5b1f17b1804b1-4bd92d1f41amr11884855e9.14.1797375649005;
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:47 -0800 (PST)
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
Subject: [PATCH 6/7] arm64: dts: amlogic: t7: add the PCIe A controller
Date: Tue, 15 Dec 2026 23:00:36 +0000
Message-ID: <20261215230037.460215-7-tanure@linux.com>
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

Describe the PCIe 2.0 x1 controller of T7 and its PHY. Both stay
disabled; a board that enables them must also give a DMA pool.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bfae79fd4bf7 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,37 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		pcie_a: pcie@f5000000 {
+			compatible = "amlogic,t7-pcie", "snps,dw-pcie";
+			reg = <0x0 0xf5000000 0x0 0x400000>,
+			      <0x0 0xfe02c000 0x0 0x2000>,
+			      <0x0 0xf5400000 0x0 0x200000>;
+			reg-names = "dbi", "cfg", "config";
+			interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>;
+			#interrupt-cells = <1>;
+			interrupt-map-mask = <0 0 0 0>;
+			interrupt-map = <0 0 0 0 &gic GIC_SPI 143 IRQ_TYPE_EDGE_RISING>;
+			bus-range = <0x0 0xff>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			device_type = "pci";
+			ranges = <0x81000000 0x0 0x0 0x0 0xf5600000 0x0 0x100000>,
+				 <0x82000000 0x0 0xf5700000 0x0 0xf5700000 0x0 0x1900000>;
+			clocks = <&clkc_periphs CLKID_SYS_PCIE_PHY>,
+				 <&clkc_periphs CLKID_SYS_PCIE>,
+				 <&pcie CLKID_PCIE_PLL>;
+			clock-names = "general", "pclk", "port";
+			resets = <&reset RESET_PCIE_A>,
+				 <&reset RESET_PCIE_APB>;
+			reset-names = "port", "apb";
+			power-domains = <&pwrc PWRC_T7_PCIE_ID>;
+			num-lanes = <1>;
+			max-link-speed = <2>;
+			phys = <&pcie_a_phy>;
+			phy-names = "pcie";
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +655,14 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			pcie_a_phy: phy@2a000 {
+				compatible = "amlogic,t7-pcie-phy";
+				reg = <0x0 0x2a000 0x0 0x2000>;
+				resets = <&reset RESET_PCIE_PHY>;
+				#phy-cells = <0>;
+				status = "disabled";
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1


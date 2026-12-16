Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425358;
	b=pC5qKw0P3PPoQMOI2WmdLbbfh7CUGJVcS2zOrT8xVBBBX22shdrToL+d73nG3pBByk8N
	 GPEo640uz4FBSMH+0o2sQC01BW9rBtBWTizk0GsA2mhZ2sYAf0rpFY2k8f38Ax2OQW2Zq
	 kaiFlGmnjew2DoEBonSNXD43M9oVeQM8DkLlxGte2vMJpebI1ZpZsA+91ux+ImXprhf4S
	 GQyv5SLGMrRw17G8a+UdypCGCMv/aFDosT209OW6125nkS5gNrmpOTvoO6YBv68PeQhVT
	 bTcLR00Om44pvU76lyt7DaDs952geMjQMrLfCm3Xp2kncl9giiYqMnTbFh3N9Azo8XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425358;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h0oKMNZzGQQ6zYM/x6do74OLc21K0KDk1e7l0rW+pWs=;
	b=2P2CFpfsX00p7beL7B4Z/vkmvDSLxplbhfhAoMJUShm6d8845KLA1UZDW6PiulNmal/Q
	 4FbDUi3MTuG4mj64wX4Y6AOG5+wchKX234uvYVyXrn0uN7O1JdPaYFbFTeZuRdTstkUDN
	 1jJBpiIZc7umjEK8ihcULlqN0XYD6T6RCC7/KgooWgvX0pCEeKWQ/ybhHdq1ZpJ3mo4Nz
	 xBi9KwDIYAgKLfvD7fLwST3BsPh6Sh+EQ0TccmxzP07OvIHQxDis1JXvsnI9qLX2xHNkW
	 3PZ93y+kN/XvfWSXZS4iFl0kZK71kaXcpldW6TkKd81jQL8OiNipZYd7/pQJSt8yEkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B3y/BABM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9659606A33B;
	Wed, 16 Dec 2026 12:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3y/BABM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425358;
	b=lWb8vwQW44aZv0Ib5yOSpo2/Xi8b0nij3c1FHSFtLBxKEELq0mUUkFsjcqoFn4NuoI4B
	 tXXmV6uUTAWwI9wByUf4xPBwtE6sRN0iQqLlvDvhCDlKvS9qByQ9Hxx3QzELo016Nt+0w
	 ozNnc8mTDy27xUfuY/l7Zfl2cO66V2s68NsiTgVLuT7jLzPd+aQxOSR+tzwiSVNxgKEmF
	 vDsXOLMTPO1XeiZEUQY937RrmXZleEVx5Da6+X2TmthZGiwqnVfDIG8GDX6TYHFOIYE33
	 525QkgW++JJ+XzdqzDCUJUxkrVQRkfJ1jgzd47w+H/ubq4J3E5vMknCIHDcfRx6l+XA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425358;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h0oKMNZzGQQ6zYM/x6do74OLc21K0KDk1e7l0rW+pWs=;
	b=UicpQ/9ak2Iv7Ul0drk/TnmnCsav6ChSL9iQTtCdFqgLaO7/AGJ+vryE/Mh43M7XRWg+
	 zF6zA77IXjhxzebMh+Tp0yw29db8oj/jplnPIR8uOGPi3JU5anP4paSmMMpmnluBrgna5
	 j5iO3VVVazh/FvWJ3zquSb9ptCaCWLSCnTkrxuyvhjKbtZ1nYxQ8neUJ3t/2IhqTLG8xy
	 oN3+GO7QF+o1GcoAukbHA0ynYj8Tprn5iJ/rM2rLeZpPh+V4PyzFQkwts9z1G5+MVakZH
	 FpPnip4LQsj2vTeBXVyGdK4rhIoRzYJ/wB8rr6hfI4H4fHJjpf0MU+oOf5Sz1+EaGqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6E451F0156F;
	Wed, 16 Dec 2026 12:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425358;
	bh=h0oKMNZzGQQ6zYM/x6do74OLc21K0KDk1e7l0rW+pWs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B3y/BABMuxkZSkaK1S0bcE9djeBZGY10/XDHZBWoe8hHOjwV3TTeaOZK6FHrJDcNB
	 YqAcUjuog6W7P4j8ZYOCkd2BNtkqy4UhqNxhAKE32liAfenIAbgWsP4d0BkSohHf7W
	 ZV+Nbg4aHZn0I7teeiaOLT24G6fOB7ZX8nanosWAkPp6OfhPqueCorZ4itOOZXZvca
	 aWwY+z10n40USvpciDwKwWKIwQLGi9VlSSmKFh76JyEDVNNx2ls6p9S+2p50lLSqG5
	 MotQrlljtQXau/oWLxjbyzcRCUJAiFVqdteJczBmvpb5ChveQprAJ+7nKwHDmUW1Wi
	 Ioy5JL9YfmPQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F5A1546CC;
	Wed, 16 Dec 2026 12:49:15 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:44 +0800
Subject: [PATCH 11/12] riscv: dts: sophgo: Add the Sophgo SG2042 Pisces
 board
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-sg2042-pisces-v1-11-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
In-Reply-To: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>
Cc: Chen Wang <unicorn_wang@outlook.com>, devicetree@vger.kernel.org, 
 sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>, 
 Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>, 
 netdev@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=6536;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=75FWnLSXraQQaKknxOvK0GWZ46xbIjvpwSg301eptLI=;
 b=HwoAwDboNSJb/N9nE3vD7iYBbjCP4Q5NDWjcBa7C58tU2QRUVCdsvUfkT1P3IdMGTWuGSLeAF
 xNwRiKbrvKeDIwTVNseEjS4+M2exv6FOfOupmyL9p9Q/oGvbA9GubuY
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Enable the eMMC and SD interfaces on each socket with their local pin
controllers. Describe the four SPI NOR devices and enable the PCIe
root port of each socket. Firmware supplies the memory nodes and their
NUMA assignments.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/boot/dts/sophgo/Makefile                |   1 +
 .../riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts | 263 +++++++++++++++++++++
 2 files changed, 264 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/Makefile b/arch/riscv/boot/dts/sophgo/Makefile
index 49639cb0888bef8eacefe4b29f622efff40121be..d2a618ed8a642f6e07c15712bfcb2f6c12726a08 100644
--- a/arch/riscv/boot/dts/sophgo/Makefile
+++ b/arch/riscv/boot/dts/sophgo/Makefile
@@ -10,4 +10,5 @@ dtb-$(CONFIG_ARCH_SOPHGO) += sg2002-milkv-duo256m-eth.dtbo
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2042-milkv-pioneer.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2042-evb-v1.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2042-evb-v2.dtb
+dtb-$(CONFIG_ARCH_SOPHGO) += sg2042-sophgo-pisces.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2044-sophgo-srd3-10.dtb
diff --git a/arch/riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts b/arch/riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts
new file mode 100644
index 0000000000000000000000000000000000000000..2b6152684956847600031da383f2d41ed58649b5
--- /dev/null
+++ b/arch/riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts
@@ -0,0 +1,263 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (C) 2022 Sophgo Technology Inc. All rights reserved.
+ * Copyright (C) 2026 Institute of Software, Chinese Academy of Sciences (ISCAS)
+ */
+
+#include "sg2042-dual.dtsi"
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+
+/ {
+	model = "Sophgo SG2042 Pisces";
+	compatible = "sophgo,sg2042-pisces", "sophgo,sg2042-dual", "sophgo,sg2042";
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		key-power {
+			linux,code = <KEY_POWER>;
+			gpios = <&port0a 2 GPIO_ACTIVE_HIGH>;
+			debounce-interval = <100>;
+		};
+	};
+
+	poweroff {
+		compatible = "gpio-poweroff";
+		gpios = <&port0a 3 GPIO_ACTIVE_HIGH>;
+		active-delay-ms = <300>;
+	};
+
+	restart {
+		compatible = "gpio-restart";
+		gpios = <&port0a 5 GPIO_ACTIVE_HIGH>;
+		active-delay = <300>;
+	};
+};
+
+&cgi_main {
+	clock-frequency = <25000000>;
+};
+
+&cgi_dpll0 {
+	clock-frequency = <25000000>;
+};
+
+&cgi_dpll1 {
+	clock-frequency = <25000000>;
+};
+
+&cgi_main_1 {
+	clock-frequency = <25000000>;
+};
+
+&cgi_dpll0_1 {
+	clock-frequency = <25000000>;
+};
+
+&cgi_dpll1_1 {
+	clock-frequency = <25000000>;
+};
+
+&emmc {
+	pinctrl-0 = <&emmc_cfg>;
+	pinctrl-names = "default";
+	bus-width = <4>;
+	no-sdio;
+	no-sd;
+	non-removable;
+	status = "okay";
+};
+
+&emmc1 {
+	pinctrl-0 = <&emmc1_cfg>;
+	pinctrl-names = "default";
+	bus-width = <4>;
+	no-sdio;
+	no-sd;
+	non-removable;
+	status = "okay";
+};
+
+&pcie_rc0 {
+	status = "okay";
+};
+
+&pcie_rc1 {
+	status = "okay";
+};
+
+&pinctrl {
+	emmc_cfg: sdhci-emmc-cfg {
+		sdhci-emmc-wp-pins {
+			pinmux = <PINMUX(PIN_EMMC_WP, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+
+		sdhci-emmc-cd-pins {
+			pinmux = <PINMUX(PIN_EMMC_CD, 0)>;
+			bias-pull-up;
+			drive-strength-microamp = <26800>;
+			input-schmitt-enable;
+		};
+
+		sdhci-emmc-rst-pwr-pins {
+			pinmux = <PINMUX(PIN_EMMC_RST, 0)>,
+				 <PINMUX(PIN_EMMC_PWR_EN, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+	};
+
+	sd_cfg: sdhci-sd-cfg {
+		sdhci-sd-cd-wp-pins {
+			pinmux = <PINMUX(PIN_SDIO_CD, 0)>,
+				 <PINMUX(PIN_SDIO_WP, 0)>;
+			bias-pull-up;
+			drive-strength-microamp = <26800>;
+			input-schmitt-enable;
+		};
+
+		sdhci-sd-rst-pwr-pins {
+			pinmux = <PINMUX(PIN_SDIO_RST, 0)>,
+				 <PINMUX(PIN_SDIO_PWR_EN, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+	};
+
+	uart0_cfg: uart0-cfg {
+		uart0-rx-pins {
+			pinmux = <PINMUX(PIN_UART0_TX, 0)>,
+				 <PINMUX(PIN_UART0_RX, 0)>;
+			bias-pull-up;
+			drive-strength-microamp = <26800>;
+			input-schmitt-enable;
+		};
+	};
+};
+
+&pinctrl1 {
+	emmc1_cfg: sdhci-emmc-cfg {
+		sdhci-emmc-wp-pins {
+			pinmux = <PINMUX(PIN_EMMC_WP, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+
+		sdhci-emmc-cd-pins {
+			pinmux = <PINMUX(PIN_EMMC_CD, 0)>;
+			bias-pull-up;
+			drive-strength-microamp = <26800>;
+			input-schmitt-enable;
+		};
+
+		sdhci-emmc-rst-pwr-pins {
+			pinmux = <PINMUX(PIN_EMMC_RST, 0)>,
+				 <PINMUX(PIN_EMMC_PWR_EN, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+	};
+
+	sd1_cfg: sdhci-sd-cfg {
+		sdhci-sd-cd-wp-pins {
+			pinmux = <PINMUX(PIN_SDIO_CD, 0)>,
+				 <PINMUX(PIN_SDIO_WP, 0)>;
+			bias-pull-up;
+			drive-strength-microamp = <26800>;
+			input-schmitt-enable;
+		};
+
+		sdhci-sd-rst-pwr-pins {
+			pinmux = <PINMUX(PIN_SDIO_RST, 0)>,
+				 <PINMUX(PIN_SDIO_PWR_EN, 0)>;
+			bias-disable;
+			drive-strength-microamp = <26800>;
+			input-schmitt-disable;
+		};
+	};
+};
+
+&sd {
+	pinctrl-0 = <&sd_cfg>;
+	pinctrl-names = "default";
+	bus-width = <4>;
+	no-sdio;
+	no-mmc;
+	status = "okay";
+};
+
+&sd1 {
+	pinctrl-0 = <&sd1_cfg>;
+	pinctrl-names = "default";
+	bus-width = <4>;
+	no-sdio;
+	no-mmc;
+	status = "okay";
+};
+
+&spifmc0 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <12500000>;
+		spi-tx-bus-width = <1>;
+		spi-rx-bus-width = <1>;
+	};
+};
+
+&spifmc1 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <12500000>;
+		spi-tx-bus-width = <1>;
+		spi-rx-bus-width = <1>;
+	};
+};
+
+&spifmc2 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <12500000>;
+		spi-tx-bus-width = <1>;
+		spi-rx-bus-width = <1>;
+	};
+};
+
+&spifmc3 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <12500000>;
+		spi-tx-bus-width = <1>;
+		spi-rx-bus-width = <1>;
+	};
+};
+
+&uart0 {
+	pinctrl-0 = <&uart0_cfg>;
+	pinctrl-names = "default";
+	status = "okay";
+};

-- 
2.47.3



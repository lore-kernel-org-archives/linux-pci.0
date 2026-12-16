Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425355;
	b=j1n6xtU/r7skI6E3tR6mrzmJzY1KGPRxXNDRmPCmqyWaHM5wQDtTbTDz/FP3wkmzmG8O
	 ZkzF/mI1IDwznzGe1WNsGsr9RUYTmcv7Nr0yq50Ndo/f2YbRANRA8Hu4+fFq0JNavWpkg
	 vuw+fC1WZHmnJnGWutj7fl9LpI+z5tK616UVG/4YQ/PEO8WoyNBgZFgIeDUtC1ySVQL57
	 JacaSEoQXpo/Eau8DHpIUZDHENtWfgRK9uUkjP15I2rH7NWklQXHsGVebV3vPIoxliDaz
	 Ev7+yR5rZNSKx94SKNEXz90EP89W7Tr9Uze+vbIwlcowFKB7EvMOVHPaXWtaH1f5QJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425355;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5URN7oN/uU6Z0xjcYhcRHZfI8txkzJd5mRONsTMhjAU=;
	b=tJxXTE4CmtbBtw5BE91ahQG5HFSgfeHE9KVRt1361oZMrGeRACqcJl/cgoi56oObiLI2
	 qauMO7eS+KR9iI8+Lzu+EC4tnysh9JxfYrW4klgEnSRn9SUpYNn03Yixn4xEdb82pV8xd
	 mT6DS6j9vzoiUjGd0JtZuuMdjTMtW8wIFluqW4j7GZxINGjsKCksFk152FYP91cONDBQd
	 xIbeB982N7aud3ab8UgPGtLLNmwx8YiHO7OVaPTMtSUo5CHM1ZEk5eXu59UGsA9uxIy96
	 iwChjMzsaBq5TUbrYMvgAQkXENh75mkWUSY5zncnj7Bs4N0OhyjlbRh+8Ed+8HUQCWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0lAvhH3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E69B606A687;
	Wed, 16 Dec 2026 12:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0lAvhH3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425355;
	b=QSKdj0EyV9ff/mIIk/T3vGmx5MWsNK9xl/YGKxsEEiuQbqnvj+CSxc4p/ydi7RbdgEwY
	 I08FmY0pAHLOB96PFk+MkPIyEroCnsBOwlNX4vR2TMoQ0suT0pbziMqtv69a5QMBMGa84
	 5efoUDd3utVHbY7XrWhKx2jx7IStx0D2A34Xshp5+KFqEMn4/R8dK853OupHZtyIeH7yN
	 8iCTz637Tu5a+eKGe04Ga0elGPpOo5y/j3wVfpxUv4HXTPyDtwDpcBvWz1WYn7BWImR5J
	 6r93eIZDmvXfRfYuys7NRW0HNIxc/C/QAXHpy2Ev8HNOyU3wwhusAsmiDw5pcxkOx6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425355;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5URN7oN/uU6Z0xjcYhcRHZfI8txkzJd5mRONsTMhjAU=;
	b=XBkyXSpPnQYEqWdSf/kzCYPPjZZFq7ZfXSFfSyxyy9wRYNLt209x7XBEcXQg8kLVvN4S
	 JVX2KP+N5QYRizF5r/3NnY2q0uTkzpHsadI74QZSDlhdVz+ohk+nKHgjBwdHnFp7WFJW1
	 SEjy0mESboSvfXNjICjcnk4NIbP1CPKWCzWqJW2A9NHm8xusH0KiJXJG4yY3XvDRXAGph
	 jxrJ9cYIvEusxrqKWYR07qZKQ3AOoc7mdCYP267RE5V4Dqz3HeLsX+LLO6Ypr7SPA5vgF
	 DxENaiAA0b765gSicoierUZ2uEZDOeDunY1TPp1/1NAJHKMsw0Hj7ku93Rsc6gNKq2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 263921F01568;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425355;
	bh=5URN7oN/uU6Z0xjcYhcRHZfI8txkzJd5mRONsTMhjAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q0lAvhH3j3XcOBWCiWacBqe2+VWZCV/u0nEE6XYXCXcjahIk0GitW/4N6EffWWDCx
	 BrUcFLW8YXNO7vDv45xztScnJINQBIybigcQlUEA8Aw3ycS+lrDxvDZF4/OQ702UnR
	 VAMBWtijticcCPq+tQV2u2V2/e9gTqibYJ65cl3Xz3cbKdbniz+O8m8k/cCT+VglXE
	 gcuThQINf7dwO879li2NeQWsPrVMT9yvYJ+cVYZrNRIwb+/B1gDnGERrQcYWwmGRR+
	 EwQyH+mWLjI25SCU7jVkKVyYPfViiF85dQRi7kq/4pp6K3CVE6Vwe5ug5ycJMcFnK8
	 Cisn6KSbfpMww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A2944546B1;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:36 +0800
Subject: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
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
Message-Id: <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=5205;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=pw2rGHp0h/lkjY9K0YEeNMMzq+HAP4OZAh6u6yCEi8g=;
 b=E3emuEbFKVdxgWo9icjbPkb9JfobWhyQETTeCRztifkONt5ROItTGY+vPwnevQbGPQc43iMt2
 jp49BFz8t3CCvmrYPy0RXeSUQ0fTo0ajLKyvJU39z8XCdmC+qB5Syqt
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Each socket on a dual-socket SG2042 system has its own ACLINT MTIMER.
Register the shared DesignWare APB timer as a clocksource and as
sched_clock. Give it a higher rating than the RISC-V timer so both
sockets use the same counter for timekeeping.

The APB clocksource has no vDSO clock mode. High-resolution
clock_gettime() calls fall back to a system call. Coarse clocks
remain available through the vDSO.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clocksource/Kconfig        | 12 +++++
 drivers/clocksource/Makefile       |  1 +
 drivers/clocksource/timer-sg2042.c | 93 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 106 insertions(+)

diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
index da83483296d5a0aacb9b857b0cb02626f0e1bd0b..cb921f0b3318ce0fde076e55d8ce1a89f569202b 100644
--- a/drivers/clocksource/Kconfig
+++ b/drivers/clocksource/Kconfig
@@ -73,6 +73,18 @@ config DW_APB_TIMER_OF
 	select DW_APB_TIMER
 	select TIMER_OF
 
+config SG2042_TIMER
+	bool "Sophgo SG2042 shared timer" if COMPILE_TEST
+	depends on (ARCH_SOPHGO && RISCV) || COMPILE_TEST
+	depends on OF && COMMON_CLK && HAS_IOMEM
+	select DW_APB_TIMER
+	default ARCH_SOPHGO && RISCV
+	help
+	  Use the DesignWare APB timer of the Sophgo SG2042 as clocksource
+	  and sched_clock. On a dual-socket SG2042 system, the harts of both
+	  sockets then use one counter for timekeeping, instead of the
+	  MTIMER of each socket.
+
 config ECONET_EN751221_TIMER
 	bool "EcoNet EN751221 High Precision Timer" if COMPILE_TEST
 	depends on HAS_IOMEM
diff --git a/drivers/clocksource/Makefile b/drivers/clocksource/Makefile
index 464ec6690ab6630437656495b4928f6e050c36d9..85c291634dc77a43302eca28d3235bd3fc65d614 100644
--- a/drivers/clocksource/Makefile
+++ b/drivers/clocksource/Makefile
@@ -22,6 +22,7 @@ obj-$(CONFIG_OMAP_DM_TIMER)	+= timer-ti-dm.o
 obj-$(CONFIG_OMAP_DM_SYSTIMER)	+= timer-ti-dm-systimer.o
 obj-$(CONFIG_DW_APB_TIMER)	+= dw_apb_timer.o
 obj-$(CONFIG_DW_APB_TIMER_OF)	+= dw_apb_timer_of.o
+obj-$(CONFIG_SG2042_TIMER)	+= timer-sg2042.o
 obj-$(CONFIG_FTTMR010_TIMER)	+= timer-fttmr010.o
 obj-$(CONFIG_IXP4XX_TIMER)	+= timer-ixp4xx.o
 obj-$(CONFIG_ROCKCHIP_TIMER)      += timer-rockchip.o
diff --git a/drivers/clocksource/timer-sg2042.c b/drivers/clocksource/timer-sg2042.c
new file mode 100644
index 0000000000000000000000000000000000000000..8a3324916761fd99537601c62c56176c3fcb7942
--- /dev/null
+++ b/drivers/clocksource/timer-sg2042.c
@@ -0,0 +1,93 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Sophgo SG2042 shared timer
+ *
+ * On a dual-socket SG2042 system, each socket has its own CLINT timer that
+ * provides the TIME counter of its harts. The SoC also has a DesignWare APB
+ * timer that all harts of both sockets read at the same address. Use it as
+ * the clocksource and sched_clock, so that timekeeping uses one counter.
+ */
+
+#include <linux/clk.h>
+#include <linux/clocksource.h>
+#include <linux/dw_apb_timer.h>
+#include <linux/io.h>
+#include <linux/mod_devicetable.h>
+#include <linux/platform_device.h>
+#include <linux/sched_clock.h>
+#include <linux/slab.h>
+
+/* Higher than the rating of the RISC-V timer clocksource */
+#define SG2042_TIMER_RATING	450
+
+#define SG2042_TIMER_CURRENT_VALUE	0x04
+
+static void __iomem *sg2042_timer_base;
+
+/* The counter counts down. */
+static u64 notrace sg2042_timer_sched_clock(void)
+{
+	return ~readl_relaxed(sg2042_timer_base + SG2042_TIMER_CURRENT_VALUE);
+}
+
+static int sg2042_timer_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct dw_apb_clocksource *cs;
+	void __iomem *base;
+	unsigned long rate;
+	struct clk *clk;
+	int ret;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	clk = devm_clk_get_enabled(dev, "pclk");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable the APB clock\n");
+
+	clk = devm_clk_get_enabled(dev, "timer");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable the timer clock\n");
+
+	ret = devm_clk_rate_exclusive_get(dev, clk);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to lock the timer clock rate\n");
+
+	rate = clk_get_rate(clk);
+	if (!rate)
+		return dev_err_probe(dev, -EINVAL, "the timer clock has no rate\n");
+
+	cs = dw_apb_clocksource_init(SG2042_TIMER_RATING, "sg2042-timer", base, rate);
+	if (!cs)
+		return -ENOMEM;
+
+	dw_apb_clocksource_start(cs);
+
+	ret = clocksource_register_hz(&cs->cs, rate);
+	if (ret) {
+		kfree(cs);
+		return ret;
+	}
+
+	sg2042_timer_base = base;
+	sched_clock_register(sg2042_timer_sched_clock, 32, rate);
+
+	return 0;
+}
+
+static const struct of_device_id sg2042_timer_of_match[] = {
+	{ .compatible = "sophgo,sg2042-timer" },
+	{ }
+};
+
+static struct platform_driver sg2042_timer_driver = {
+	.probe = sg2042_timer_probe,
+	.driver = {
+		.name = "sg2042-timer",
+		.of_match_table = sg2042_timer_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+builtin_platform_driver(sg2042_timer_driver);

-- 
2.47.3



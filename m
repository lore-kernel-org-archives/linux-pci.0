Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425356;
	b=K9Yvnj+wgPP2bSRsrt5UoGeZ35AJP3j8yG72fmfnDH6RbHClF/CdVAATBo0nJhEBqYl7
	 8uYTkefMPYzvFktkH/LZ6HFIudeW/69T0MB866JEp1cY7SHQrjEHq/oWiX1gN30ie23KP
	 OEvzCW7n4UwoijJD2XjXhxgbIatoujXUNDOmGPh2TKkV9KEZGRh8m17uvifFbM25WgVJE
	 qQ2UeDcivKvn9OraxBtFgIaHvmlthv0bHAISjUlmxeos1qjBrsdd+BftfBlqyRn+ckS0G
	 ymO0sylSXaoNqqj+KE972Ky8dAT2oo2pz1DHYX5QG2EI46Ys6mAL7DMkoRJxAZ4SyBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425356;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UQiVoGsB7PR23u+oPDCJ6CczVifG4X5zMKFrKCYxAQU=;
	b=dzf+fCsKGUktGVEzIDJN54P5nKRzCU2Xq9b8X7WnS3Pzgo2BIWZwSSrvB46EntiLLjxi
	 4pHJmFl1Ij0EjbmEB6P1uBg80sVwkOPmSSHfLi754RWJD0LQoESHX5IHd7jgpGTCATbRa
	 k/jRbnhJOR57yIsen7D0kcWxm/8BFfIXsyDcoCr1sZcfTk0JwZ1mH7/33q6qnTH7RG3nX
	 1uAY3xHYrWN27X+4CB4Lpwwhg6EAHo/Pb6FR48Uwp4mFZfwaJHJcj3xZDbXbf/8Z7OBfs
	 fQamgm3bYcafE3UwU7/ZB6vH+SwElA7t0KBJZz3eWSB92LZ2BvnG2NwtYRHPWn7mBqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baZxTy6n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A698F606A686;
	Wed, 16 Dec 2026 12:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baZxTy6n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425356;
	b=gOwsp+NV4rj+2ZleV6G86j+GaNBLlXYKBgOWF2VPpFeTNOHUAK0k3ipeOeS5UjwVJ3Fa
	 V9FBLOoiPrKmkJke5uWE8aEjptHSD9uupTi3Cxw+ean+mNLC8RANvW90UxGt1zcCfyzKP
	 Zt7L0D5JjseAeN/BFEea+tztfYZ3yEFsW650TlkUf3oJf57yTUvpwVkYH6kNJ3OkfBhjC
	 t3OeE7dvd/5poHQN7K0JvsA8W1y/2/18d0tnOravHWZVRveUe+cKfuKYkLtxavAyYB2TW
	 ybjUV8q01TDCC2xv7xEMlDLxZMo4QRKcWknIH4OsD4GEApvYhQxptTl6bYba9tZQ3Ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425356;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UQiVoGsB7PR23u+oPDCJ6CczVifG4X5zMKFrKCYxAQU=;
	b=obqhb98ACWDQaAJIZOjYOtn7USY1/JyKfsBaRGsCx9SslyUqsUCyGrsEl4n9Y3Q5u3Dk
	 bUDhlDhv9mEjuNoYzeMGvyRpf+UKhjFhudfBhewaDm5tGKs7fJcdDERrA6gNl4zxHP7I3
	 QqHj1hVLEMzNzSFkheBkUgJcprKduNfEk4q0C/3EgLBWQGbqpbyFzcvuYYPMGMUZR+M4q
	 nBx4sFqRd+UAhFGfMnl/su0iZKV6jG5GYEO0Hip2nA8AJyP7ZR8wHYDtiIH6NBIjKmkK1
	 M8zmXlTNEgzDvrzmE1rLxY4ogP4FG6PZjumCYvjcfhAib4GRK4eXB3U++xNWjfFen4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 079751F01566;
	Wed, 16 Dec 2026 12:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425356;
	bh=UQiVoGsB7PR23u+oPDCJ6CczVifG4X5zMKFrKCYxAQU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=baZxTy6nuT3c++vPOwBAb4XoRGujk6VBnUHslhSFZuzQMnQKut3IRordMp5PqmvoV
	 +3i81Bn0TU+GJD3wgBpgcCARSVaAEXzxXymH1qLhHESxSavLU/AntnVB+W1i6d8OKg
	 wJogWiBimfwkzO6faSgzLQ5iGs8Pue5BAv1VJPhgKfyFUc9B2xv8AUGOTxw098mtH8
	 HkBKOuSGET4AqW5OKwdfSImxds3Pq5I43JE39w5hgWQlJHq4lU7/BHpw25wt2B3fKd
	 EW9dE+Qr54PkXYTwHgdm2d0nVDF0WO5H+3oAgEeNdsHwAYUGkzb1iHugv6CbslqzzE
	 OrA7+Co9pgQqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85629546BF;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:40 +0800
Subject: [PATCH 07/12] clk: sophgo: sg2042: Prefix the clock names of the
 second socket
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
Message-Id: <20261216-sg2042-pisces-v1-7-f0466c2bda53@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=7319;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=PMqH1nv2CYDY4pdAepTzmAbAewMRQ3hZ2UTwpC9DuAQ=;
 b=HfDEkypTGABxXpE2jXaKgMMiUwHHViFCi1uP6f2fJcOZZTBdSZ/QjRKvK52xi5rXqD88uJ9++
 qf+gwolJwtlBXCer+PVovwZ9kdKSYoczYwMO52DaY++NzRnlif53+Ur
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

A dual-socket SG2042 system has a PLL controller, a clock generator and
an RP gate controller in each socket. Clock names must be unique, so
the controllers of the second socket cannot register the same names.

An SG2042 system has at most two sockets, and the registers of the
second socket are in the upper half of the 40-bit physical address
space. Prefix the clock names of controllers at these addresses with
"s1-". The clock names of the first socket do not change.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clk/sophgo/clk-sg2042-clkgen.c | 12 ++++++++----
 drivers/clk/sophgo/clk-sg2042-pll.c    |  6 +++++-
 drivers/clk/sophgo/clk-sg2042-rpgate.c |  7 +++++--
 drivers/clk/sophgo/clk-sg2042.h        | 26 +++++++++++++++++++++++++-
 4 files changed, 43 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/clk-sg2042-clkgen.c
index f87294fb2b4245eb64bc7d82ecdba81c2286b2cc..b63afd6236f41ccb742082fb544e9c977c7b3535 100644
--- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
+++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c
@@ -829,6 +829,7 @@ static int sg2042_clk_register_divs(struct device *dev,
 		const struct clk_hw *parent;
 
 		div = &divs[i];
+		init.name = sg2042_clk_name(dev, clk_data, init.name);
 		if (!init.parent_data) {
 			if (init.parent_hws)
 				parent = sg2042_div_hw(clk_data, init.parent_hws[0]);
@@ -888,7 +889,7 @@ static int sg2042_clk_register_gates(struct device *dev,
 		hw = __devm_clk_hw_register_gate
 			(dev,
 			 NULL,
-			 gate->hw.init->name,
+			 sg2042_clk_name(dev, clk_data, gate->hw.init->name),
 			 NULL,
 			 parent,
 			 NULL,
@@ -922,7 +923,7 @@ static int sg2042_clk_register_gates_fw(struct device *dev,
 		gate = &gate_clks[i];
 		hw = devm_clk_hw_register_gate_parent_data
 			(dev,
-			 gate->hw.init->name,
+			 sg2042_clk_name(dev, clk_data, gate->hw.init->name),
 			 gate->hw.init->parent_data,
 			 gate->hw.init->flags,
 			 clk_data->iobase + gate->offset_enable,
@@ -998,7 +999,7 @@ static int sg2042_clk_register_muxs(struct device *dev,
 		hw = __devm_clk_hw_register_mux
 			(dev,
 			 NULL,
-			 mux->hw.init->name,
+			 sg2042_clk_name(dev, clk_data, mux->hw.init->name),
 			 ARRAY_SIZE(parents),
 			 NULL,
 			 parents,
@@ -1045,16 +1046,19 @@ static int sg2042_init_clkdata(struct platform_device *pdev,
 			       struct sg2042_clk_data **pp_clk_data)
 {
 	struct sg2042_clk_data *clk_data = NULL;
+	struct resource *res;
 
 	clk_data = devm_kzalloc_flex(&pdev->dev, *clk_data, onecell_data.hws,
 				     num_clks);
 	if (!clk_data)
 		return -ENOMEM;
 
-	clk_data->iobase = devm_platform_ioremap_resource(pdev, 0);
+	clk_data->iobase = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
 	if (WARN_ON(IS_ERR(clk_data->iobase)))
 		return PTR_ERR(clk_data->iobase);
 
+	clk_data->socket1 = res->start & SG2042_SOCKET1_BASE;
+
 	spin_lock_init(&clk_data->lock);
 	clk_data->onecell_data.num = num_clks;
 
diff --git a/drivers/clk/sophgo/clk-sg2042-pll.c b/drivers/clk/sophgo/clk-sg2042-pll.c
index 774dda1bbed6bc201d554f596609f8925c1ccf7d..c269dcf68bf7d6238e8ce031a5ef6378f12d86b0 100644
--- a/drivers/clk/sophgo/clk-sg2042-pll.c
+++ b/drivers/clk/sophgo/clk-sg2042-pll.c
@@ -475,6 +475,7 @@ static int sg2042_clk_register_plls(struct device *dev,
 	for (i = 0; i < num_pll_clks; i++) {
 		struct clk_init_data init = *pll_clks[i].hw.init;
 
+		init.name = sg2042_clk_name(dev, clk_data, init.name);
 		pll = &plls[i];
 		pll->hw.init = &init;
 		/* assign these for ops usage during registration */
@@ -499,16 +500,19 @@ static int sg2042_init_clkdata(struct platform_device *pdev,
 			       struct sg2042_clk_data **pp_clk_data)
 {
 	struct sg2042_clk_data *clk_data;
+	struct resource *res;
 
 	clk_data = devm_kzalloc_flex(&pdev->dev, *clk_data, onecell_data.hws,
 				     num_clks);
 	if (!clk_data)
 		return -ENOMEM;
 
-	clk_data->iobase = devm_platform_ioremap_resource(pdev, 0);
+	clk_data->iobase = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
 	if (WARN_ON(IS_ERR(clk_data->iobase)))
 		return PTR_ERR(clk_data->iobase);
 
+	clk_data->socket1 = res->start & SG2042_SOCKET1_BASE;
+
 	spin_lock_init(&clk_data->lock);
 	clk_data->onecell_data.num = num_clks;
 
diff --git a/drivers/clk/sophgo/clk-sg2042-rpgate.c b/drivers/clk/sophgo/clk-sg2042-rpgate.c
index fb86f86bd67e27d55922003bdd62ebd10f3464d3..4d08c9b2d63d396aa60b3753534d228065c568a5 100644
--- a/drivers/clk/sophgo/clk-sg2042-rpgate.c
+++ b/drivers/clk/sophgo/clk-sg2042-rpgate.c
@@ -200,7 +200,7 @@ static int sg2042_clk_register_rpgates(struct device *dev,
 		gate = &gate_clks[i];
 		hw = devm_clk_hw_register_gate_parent_data
 			(dev,
-			 gate->hw.init->name,
+			 sg2042_clk_name(dev, clk_data, gate->hw.init->name),
 			 gate->hw.init->parent_data,
 			 gate->hw.init->flags,
 			 clk_data->iobase + gate->offset_enable,
@@ -224,16 +224,19 @@ static int sg2042_init_clkdata(struct platform_device *pdev,
 			       struct sg2042_clk_data **pp_clk_data)
 {
 	struct sg2042_clk_data *clk_data;
+	struct resource *res;
 
 	clk_data = devm_kzalloc_flex(&pdev->dev, *clk_data, onecell_data.hws,
 				     num_clks);
 	if (!clk_data)
 		return -ENOMEM;
 
-	clk_data->iobase = devm_platform_ioremap_resource(pdev, 0);
+	clk_data->iobase = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
 	if (WARN_ON(IS_ERR(clk_data->iobase)))
 		return PTR_ERR(clk_data->iobase);
 
+	clk_data->socket1 = res->start & SG2042_SOCKET1_BASE;
+
 	spin_lock_init(&clk_data->lock);
 	clk_data->onecell_data.num = num_clks;
 
diff --git a/drivers/clk/sophgo/clk-sg2042.h b/drivers/clk/sophgo/clk-sg2042.h
index ed06beb6f7b72b1b9303af390ead7015537155fa..b77467a0a7f6c70e063735f7c83bd1be6525a235 100644
--- a/drivers/clk/sophgo/clk-sg2042.h
+++ b/drivers/clk/sophgo/clk-sg2042.h
@@ -2,20 +2,44 @@
 #ifndef _CLK_SOPHGO_SG2042_H_
 #define _CLK_SOPHGO_SG2042_H_
 
+#include <linux/bits.h>
+#include <linux/clk-provider.h>
+#include <linux/device.h>
 #include <linux/io.h>
 #include <linux/spinlock.h>
-#include <linux/clk-provider.h>
+
+/*
+ * An SG2042 system has at most two sockets. The registers of the second
+ * socket are in the upper half of the 40-bit physical address space.
+ */
+#define SG2042_SOCKET1_BASE	BIT_ULL(39)
 
 /**
  * struct sg2042_clk_data - Common data of clock-controller
  * @iobase: base address of clock-controller
+ * @socket1: the controller belongs to the second socket
  * @lock: protects the registers of the controller
  * @onecell_data: used for adding providers.
  */
 struct sg2042_clk_data {
 	void __iomem *iobase;
+	bool socket1;
 	spinlock_t lock;	/* protects the controller registers */
 	struct clk_hw_onecell_data onecell_data;
 };
 
+/*
+ * Clock names must be unique, so prefix the names of the second socket.
+ * If the allocation fails, the NULL name makes the registration fail.
+ */
+static inline const char *sg2042_clk_name(struct device *dev,
+					  const struct sg2042_clk_data *data,
+					  const char *name)
+{
+	if (!data->socket1)
+		return name;
+
+	return devm_kasprintf(dev, GFP_KERNEL, "s1-%s", name);
+}
+
 #endif /* _CLK_SOPHGO_SG2042_H_ */

-- 
2.47.3



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425357;
	b=WIjfqOGs8sB0wTOBFoc6gXzVHMXUH9q8zi0iR74ixINMzerwRg94MO8fPtEP/AkQhNhc
	 IQ4joZ78X6w7iM7QjGOYTVyORkSWfhym7UljBKeHmU117NoLj8dudNr1MujtHrwcyX1EG
	 YCOYl7DN2h9ZYN8S+NjCfr+bCCSJ0f57QVXA1sfP2cyc2kTpGbdxNbucjR9TAN3Nbhcx8
	 /mjCuvZO6oR44PXtF6Op58eWuYJ9hFTG5xEyor4LdOoBeRkM1VG4gC4+jnaV0K9OK2pQo
	 kKZVLhkQrkYYvHfKCPVdV9fLRPrNrSY8+X768NHa6MX4yEB7n40W3U19ISN4XW04LJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EG/QK1AEAYxlfzLbwYyoer0Wnrfzd51NzX/9NaIG9HA=;
	b=nwqmJ+SJHfEBAg+n+pD4cPypgD3bga6V6Jk58m1d5arxU3Cica/mQpCIskmH0PDXh6OA
	 kyLmegdmiY9OcL+35QMOA8H8BJ1lcs0ixKxsyDoqJdDGx6DkNpNf3KJmVExqYmQjsPJkk
	 S8ytSx3PR+gjnrVd7gCXbLbBT3xAUk3kL1n3BWHM+Ql2s7BNEh+lGNpAArw2ThRN35wRW
	 4i5e28gThhTU6flOqUTY+DEkp7hff43Lo5OfaV5J+kuZDXzvTlI4fZbNWZnw7p2x1J75Y
	 jnKHZHfETcBUbn3OzDKReBVVOC1h3mjrR0TMnuNUqHKidh8A5aRO43QDrYoEzTQp00Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZduv+c+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3169B606A6B7;
	Wed, 16 Dec 2026 12:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZduv+c+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425356;
	b=j8eB+ct4Kf0i1NctiYfGUb502bn+YGTFEUpU6Pjm+01LECnUT1qvz7BkEEgDEiIcQEgI
	 TD+M5jQG7mYwk/shBwzyhemyEBU+chUu0fflSf9gCApKeSkNj5kXe1APsHLsBMJKeX/3i
	 1cm7FnkOeO9BFmBL/fHUzF/6BjD3+A7X6kDj0t3uiYoPoISxQKTMxSu1OiNjedRjPOBqQ
	 Jl/JNRDQ19L4LEb/is+nSBM/bdhrbTCjMVGRpoYReXoeFsONcDd/E6jT3hC+HUXaSjpIp
	 EgzFDgrNiGt377lm8cDxWE3l+tqsdIV//jTbHcBANFfiUdvsnym4wRAA/LJ7ER3Dpkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425356;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EG/QK1AEAYxlfzLbwYyoer0Wnrfzd51NzX/9NaIG9HA=;
	b=yPiD9UIsRZbq4UmYSYFuxL8Wz+KEX8vcdq6gxNuna9kDZ4soD8Lz0YICTB5AlScS2Wvi
	 PuMHVTOqwN9SL2Wlt7j0xuDqiqBAU7uS/VQjjsJrxTa5yLDRI8mKtR9CDJ36anRbqJwTU
	 maPUrYP9/QeLhTvxXM0FLZMD7H1szDIEznmrZx/zeWwLb72EO1dwcMP0suqfQVQ30TAHn
	 Gyze7Mq8bglW/JrzRaPvOEu4Vx8s6k9wnUB4O2H40sCLr2jGHIZp8WjLFf2qpX6bpRitM
	 968CASAXIlQki5jtWcpgRhqqOwYTYbnfdRTGYjCSOXUQVrXFh4rNuCzKkXIIRRrirdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9A8B1F01565;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425356;
	bh=EG/QK1AEAYxlfzLbwYyoer0Wnrfzd51NzX/9NaIG9HA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TZduv+c+lQ6/p6u3UkuXuWtjf1IGPr1DwuRVSBg2UXvteoy6GaUTNdC283KMk1Wmt
	 hF/dIuhGjfF5pijiv5WQFOzLPqlvaykiCl8bYdorwj6hU8Wu0XJjYe9LazXQ4YkkTB
	 HAykgCFQnFp6ZG0mhgDPMi1lUPHOTnVs0Xbn5L3epofANe2p/5VO/+WTwzd4VmmyXD
	 MJBw2Vuo5yIqw7Q3ibG5gXl+YG4IWTO7H0p95PHoPKG+zFWhbLevrZR2enlMgQPv9s
	 8rliBHs2G3HkDTp67CkN4yvGqxD5iWiSd+brF1u0jrOPP3CGhWbadZbKFxN7ZCdnR0
	 Am/8WYTexEsXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FE42546BB;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:39 +0800
Subject: [PATCH 06/12] clk: sophgo: sg2042: Use a register lock for each
 controller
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
Message-Id: <20261216-sg2042-pisces-v1-6-f0466c2bda53@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=5969;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=L52gu7yaPPUgZ+rDE2AzX6wMaejmABXfCmGc8Eb2sJE=;
 b=EoJrKnvwXz7fiSTDkIengNyn2LKggyAiXxK0hWFJ6dDm74X1zoCJxM1KCiooT4nHkNViflwcs
 b6c8sFXbvkvC+ICP2HFSEyw2wKCtsFmlvtv5Fe3x6g8o/LXiTHBy6kG
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

A dual-socket SG2042 system has a PLL controller, a clock generator and
an RP gate controller in each socket. The instances of a driver share
one static spinlock, although they program different registers.

Give each controller its own lock for its registers.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clk/sophgo/clk-sg2042-clkgen.c | 11 +++++------
 drivers/clk/sophgo/clk-sg2042-pll.c    |  5 ++---
 drivers/clk/sophgo/clk-sg2042-rpgate.c |  5 ++---
 drivers/clk/sophgo/clk-sg2042.h        |  3 +++
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/clk-sg2042-clkgen.c
index 31bb65274e701aa38c19f9d6ae78bd73e39a227b..f87294fb2b4245eb64bc7d82ecdba81c2286b2cc 100644
--- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
+++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c
@@ -805,8 +805,6 @@ static const struct sg2042_gate_clock sg2042_gate_clks_level_2[] = {
 		       R_CLKENREG1, 12),
 };
 
-static DEFINE_SPINLOCK(sg2042_clk_lock);
-
 /* Static parent_hws entries refer to divider templates. */
 static struct clk_hw *sg2042_div_hw(struct sg2042_clk_data *data, const struct clk_hw *hw)
 {
@@ -852,7 +850,7 @@ static int sg2042_clk_register_divs(struct device *dev,
 		}
 
 		div->reg = clk_data->iobase + div->offset_ctrl;
-		div->lock = &sg2042_clk_lock;
+		div->lock = &clk_data->lock;
 
 		hw = &div->hw;
 		ret = devm_clk_hw_register(dev, hw);
@@ -898,7 +896,7 @@ static int sg2042_clk_register_gates(struct device *dev,
 			 clk_data->iobase + gate->offset_enable,
 			 gate->bit_idx,
 			 0,
-			 &sg2042_clk_lock);
+			 &clk_data->lock);
 		if (IS_ERR(hw)) {
 			pr_err("failed to register clock %s\n", gate->hw.init->name);
 			ret = PTR_ERR(hw);
@@ -930,7 +928,7 @@ static int sg2042_clk_register_gates_fw(struct device *dev,
 			 clk_data->iobase + gate->offset_enable,
 			 gate->bit_idx,
 			 0,
-			 &sg2042_clk_lock);
+			 &clk_data->lock);
 		if (IS_ERR(hw)) {
 			pr_err("failed to register clock %s\n", gate->hw.init->name);
 			ret = PTR_ERR(hw);
@@ -1011,7 +1009,7 @@ static int sg2042_clk_register_muxs(struct device *dev,
 			 BIT(mux->width) - 1,
 			 flags & CLK_MUX_READ_ONLY,
 			 sg2042_mux_table,
-			 &sg2042_clk_lock);
+			 &clk_data->lock);
 		if (IS_ERR(hw)) {
 			pr_err("failed to register clock %s\n", mux->hw.init->name);
 			ret = PTR_ERR(hw);
@@ -1057,6 +1055,7 @@ static int sg2042_init_clkdata(struct platform_device *pdev,
 	if (WARN_ON(IS_ERR(clk_data->iobase)))
 		return PTR_ERR(clk_data->iobase);
 
+	spin_lock_init(&clk_data->lock);
 	clk_data->onecell_data.num = num_clks;
 
 	*pp_clk_data = clk_data;
diff --git a/drivers/clk/sophgo/clk-sg2042-pll.c b/drivers/clk/sophgo/clk-sg2042-pll.c
index 9f4be81bb8cf98f96f24870305b90a361c233bab..774dda1bbed6bc201d554f596609f8925c1ccf7d 100644
--- a/drivers/clk/sophgo/clk-sg2042-pll.c
+++ b/drivers/clk/sophgo/clk-sg2042-pll.c
@@ -459,8 +459,6 @@ static const struct sg2042_pll_clock sg2042_pll_clks[] = {
 	SG2042_PLL_FW_RO(DPLL1_CLK, "dpll1_clock", "cgi_dpll1", R_DPLL1_CONTROL, 5),
 };
 
-static DEFINE_SPINLOCK(sg2042_clk_lock);
-
 static int sg2042_clk_register_plls(struct device *dev,
 				    struct sg2042_clk_data *clk_data,
 				    const struct sg2042_pll_clock pll_clks[],
@@ -481,7 +479,7 @@ static int sg2042_clk_register_plls(struct device *dev,
 		pll->hw.init = &init;
 		/* assign these for ops usage during registration */
 		pll->base = clk_data->iobase;
-		pll->lock = &sg2042_clk_lock;
+		pll->lock = &clk_data->lock;
 
 		hw = &pll->hw;
 		ret = devm_clk_hw_register(dev, hw);
@@ -511,6 +509,7 @@ static int sg2042_init_clkdata(struct platform_device *pdev,
 	if (WARN_ON(IS_ERR(clk_data->iobase)))
 		return PTR_ERR(clk_data->iobase);
 
+	spin_lock_init(&clk_data->lock);
 	clk_data->onecell_data.num = num_clks;
 
 	*pp_clk_data = clk_data;
diff --git a/drivers/clk/sophgo/clk-sg2042-rpgate.c b/drivers/clk/sophgo/clk-sg2042-rpgate.c
index 639fb3b4627dc47925f85ffe96d0b68a76519076..fb86f86bd67e27d55922003bdd62ebd10f3464d3 100644
--- a/drivers/clk/sophgo/clk-sg2042-rpgate.c
+++ b/drivers/clk/sophgo/clk-sg2042-rpgate.c
@@ -187,8 +187,6 @@ static const struct sg2042_rpgate_clock sg2042_gate_rp[] = {
 		       CLK_IS_CRITICAL, R_MP15_CONTROL_REG, 0),
 };
 
-static DEFINE_SPINLOCK(sg2042_clk_lock);
-
 static int sg2042_clk_register_rpgates(struct device *dev,
 				       struct sg2042_clk_data *clk_data,
 				       const struct sg2042_rpgate_clock gate_clks[],
@@ -208,7 +206,7 @@ static int sg2042_clk_register_rpgates(struct device *dev,
 			 clk_data->iobase + gate->offset_enable,
 			 gate->bit_idx,
 			 0,
-			 &sg2042_clk_lock);
+			 &clk_data->lock);
 		if (IS_ERR(hw)) {
 			pr_err("failed to register clock %s\n", gate->hw.init->name);
 			ret = PTR_ERR(hw);
@@ -236,6 +234,7 @@ static int sg2042_init_clkdata(struct platform_device *pdev,
 	if (WARN_ON(IS_ERR(clk_data->iobase)))
 		return PTR_ERR(clk_data->iobase);
 
+	spin_lock_init(&clk_data->lock);
 	clk_data->onecell_data.num = num_clks;
 
 	*pp_clk_data = clk_data;
diff --git a/drivers/clk/sophgo/clk-sg2042.h b/drivers/clk/sophgo/clk-sg2042.h
index f13fed399c6eb72b699195ae314d03f74def8059..ed06beb6f7b72b1b9303af390ead7015537155fa 100644
--- a/drivers/clk/sophgo/clk-sg2042.h
+++ b/drivers/clk/sophgo/clk-sg2042.h
@@ -3,15 +3,18 @@
 #define _CLK_SOPHGO_SG2042_H_
 
 #include <linux/io.h>
+#include <linux/spinlock.h>
 #include <linux/clk-provider.h>
 
 /**
  * struct sg2042_clk_data - Common data of clock-controller
  * @iobase: base address of clock-controller
+ * @lock: protects the registers of the controller
  * @onecell_data: used for adding providers.
  */
 struct sg2042_clk_data {
 	void __iomem *iobase;
+	spinlock_t lock;	/* protects the controller registers */
 	struct clk_hw_onecell_data onecell_data;
 };
 

-- 
2.47.3



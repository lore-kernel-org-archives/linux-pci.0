Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=218.76.62.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003651;
	b=Oy3smhZN1NXPokbHZnu1q8OCYpuKBZhayOL3zcnnTdKKj8LnFJ8emxGD2AvXRZVFvnmN
	 8cH5y56FYcFg4vC7qi7iEQCVaRKz+W4IcoC994/tl9lvMG7al0YeewDP+5iOKyEx684hz
	 0rTCT9WgQ2JS/mV/kf7JbmmCL91jEqpc7tlEe4qVMjNbpT00OZcORxUN1RQFGmvxo0AAA
	 nvL1r2eVOE/9LfsVx+8m6RB+vOGzNFI+ri3j2FqtzHoeGjaw0NkeWNWbYV61NDQhXC6mi
	 MTJH5G5ZZUtaRnpxAVzyhjkzFZjU2sYzTb2WKm8pNahpqb090BrsBiObqzslrzWfdNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003651;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vfMVZRncHqUMaBMa445593Ij+AshkNQMrPItwwp9CMI=;
	b=TXOtoKUkyb+AZdiiDvqSF1+qIPy9Rq1zutZbU74hSBKXXSpZAT2OhRHxVKOaP6P3j5r1
	 shf0ft/ebtIiJV4wD5ju5yQkA3dtmdvTU/RTf9jti5xwzu0h4ff/Rv3k/m/fclUYwAv4B
	 J9fQcU6nGJIsxolHce6d5lIAM/DGIJDHx8kY8aMLkACA/7PYKcFAeMSfBLx9v/9vlh04l
	 fXY3Z+Pa4x6YM6e6aijOvx9OoAU11WG8qiaidVu2yAcrCxR+XNpZPA8wQ6uWKQgvtv+ev
	 28ALeT8Th0Pv/S91tjmOLgQLSTSt1TG+ONXKQ5DCI4usOLsXPNgBFHgcV+ILHSA5lnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ultrarisc.com;
	spf=pass smtp.mailfrom=ultrarisc.com;
	dkim=pass header.d=ultrarisc.com header.i=@ultrarisc.com header.a=rsa-sha256 header.s=dkim header.b=VLPPygfn;
	arc=none smtp.remote-ip=218.76.62.146
Received: from ultrarisc.com (unknown [218.76.62.146])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96F4C606A325;
	Mon, 30 Nov 2026 01:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F4C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ultrarisc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ultrarisc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ultrarisc.com header.i=@ultrarisc.com header.a=rsa-sha256 header.s=dkim header.b=VLPPygfn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=ultrarisc.com; s=dkim; h=Received:From:Date:Subject:
	MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	To:Cc; bh=vfMVZRncHqUMaBMa445593Ij+AshkNQMrPItwwp9CMI=; b=VLPPyg
	fnSTbCvQTeGRnlZ0anMxf2Br4jX7z4ftxptj6tL8bmqaHwXlZtlqAkP2IyVx597q
	8stn8Wjpk+s9KJhzYxKUN0hL58ShYU9O7VNepY3ymzmXSyBzCw6OfBk+VOLnDvhR
	c1FaknOJmxPmPc3oZW3STgAquzwYiw5EnILuw=
Received: from [127.0.0.1] (unknown [192.168.100.1])
	by localhost.localdomain (Coremail) with SMTP id AQAAfwCnYwUJ1wxrZPAEAA--.2114S2;
	Mon, 30 Nov 2026 09:53:13 +0800 (CST)
From: Xincheng Ji <jixincheng@ultrarisc.com>
Date: Mon, 30 Nov 2026 09:53:01 +0800
Subject: [PATCH v2] MAINTAINERS: Add UltraRISC driver co-maintainers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-ultrarisc-maintainer-v2-1-6e16e8ba081f@ultrarisc.com>
X-B4-Tracking: v=1; b=H4sIAPzWDGsC/22NQQ6CMBBFr0JmbQ1TpIIr72FYlDLIGCmmLURDu
 LsFoysXs3jJm/9m8OSYPJySGRxN7HmwEeQuAdNpeyXBTWSQqVSImIrxHpx27I3oNdsQj5woVd4
 UeYlSZzXE14ejlp/b7KX6sB/rG5mwbq1Gxz4M7rV1J1y9b0L9T0woULR5cUyVpkNWmPNP25uhh
 2pZljfTx19VzgAAAA==
X-Change-ID: 20261110-ultrarisc-maintainer-965d85912a3b
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Rob Herring <robh@kernel.org>, linux-pci@vger.kernel.org, 
 linux-clk@vger.kernel.org, netdev@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Fei Chen <chenfei@ultrarisc.com>, 
 Conor Dooley <conor@kernel.org>, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Jia Wang <wangjia@ultrarisc.com>, 
 Xincheng Zhang <zhangxincheng@ultrarisc.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, linux-kernel@vger.kernel.org, 
 Xincheng Ji <jixincheng@ultrarisc.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796003602; l=3351;
 i=jixincheng@ultrarisc.com; s=20260922; h=from:subject:message-id;
 bh=KkSmezCG0J4I18rNVED8GgH0XQwu+z7fnPoRRdB7DSI=;
 b=ykQDAhHpQBXuAu3d1EIBsnH7hfe8o+lm8Wpob60LIDwh0gJMl8MgjV2uWMZ9DUo4Q3jyYblXs
 XCJU7uGUC3KBkIT2iIvTeKWpZb+yK6B9YohO8AUNF96/mIEj+1AA/xw
X-Developer-Key: i=jixincheng@ultrarisc.com; a=ed25519;
 pk=n848dcS5D6g0vLad/rjp4Gf/1eedTe1a3pYUrkt2260=
X-CM-TRANSID:AQAAfwCnYwUJ1wxrZPAEAA--.2114S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZry7ZF18CF4xGFyfZw15CFg_yoW5tF4xpr
	4DCF15Ar1kJr15Wan7K3WfAas5Jay0kry5G3WDKw15AF45Kw18JF98Ka15Z3WDuF4UCrZ0
	yw1a9rn7ta18Za7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9G14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r
	4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwCY1x0262kKe7AKxVW8ZVWrXwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26rWY6r4UJwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20x
	vE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v2
	0xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxV
	W8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7sRiuWl3UUUUU==
X-CM-SenderInfo: pml0x0xfkh0wg6xo325dul2uoofrz/1tbiAQAEDmsH1zIAHwAGsb

Add Xincheng Ji and Fei Chen as co-maintainers for the UltraRISC DP1000
PCIe, clock, DWMAC and pinctrl drivers. They will share maintenance and
patch review to provide continuity when either is unavailable.

Retain Jia Wang and Xincheng Zhang in their existing entries while
awaiting confirmation of their future involvement, following the v1
review feedback. The new maintainers can take on review work without
waiting for that confirmation.

Link: https://lore.kernel.org/all/20261112-legend-outcast-c2226b5e02a1@spud/

Signed-off-by: Xincheng Ji <jixincheng@ultrarisc.com>
---
Hi all,

This v2 adds Fei Chen and myself as co-maintainers for the UltraRISC
DP1000 PCIe, clock, DWMAC and pinctrl drivers. We will share maintenance
and patch review for these drivers.

Following Jerome's feedback, this revision keeps all existing maintainer
entries. I have not been able to contact Jia Wang or Xincheng Zhang to
confirm their plans. Their entries are retained to allow a reasonable
response period before considering any removal separately.

Thanks to Jerome for the clock-specific Ack and to Conor for offering
to take the update through the RISC-V tree if the subsystem maintainers
do not pick it up.

Thanks,
Xincheng
---
Changes in v2:
- Retain Jia Wang and Xincheng Zhang in their existing maintainer entries.
- Add Xincheng Ji and Fei Chen as co-maintainers of the four driver entries.
- Describe the change as an addition rather than a maintainer replacement.
- Link to v1: https://patch.msgid.link/20261116-ultrarisc-maintainer-v1-1-f58706ae438c@ultrarisc.com
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ccbcdc0799b9..703323f929d1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21871,6 +21871,8 @@ F:	drivers/pci/controller/plda/pcie-starfive.c
 PCIE DRIVER FOR ULTRARISC DP1000
 M:	Xincheng Zhang <zhangxincheng@ultrarisc.com>
 M:	Jia Wang <wangjia@ultrarisc.com>
+M:	Xincheng Ji <jixincheng@ultrarisc.com>
+M:	Fei Chen <chenfei@ultrarisc.com>
 L:	linux-pci@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/pci/ultrarisc,dp1000-pcie.yaml
@@ -28750,6 +28752,8 @@ F:	include/linux/ulpi/
 
 ULTRARISC DP1000 CLOCK DRIVER
 M:	Jia Wang <wangjia@ultrarisc.com>
+M:	Xincheng Ji <jixincheng@ultrarisc.com>
+M:	Fei Chen <chenfei@ultrarisc.com>
 L:	linux-clk@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/clock/ultrarisc,dp1000-clk.yaml
@@ -28758,12 +28762,16 @@ F:	include/dt-bindings/clock/ultrarisc,dp1000-clk.h
 
 ULTRARISC DP1000 DWMAC GLUE LAYER
 M:	Jia Wang <wangjia@ultrarisc.com>
+M:	Xincheng Ji <jixincheng@ultrarisc.com>
+M:	Fei Chen <chenfei@ultrarisc.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/ultrarisc,dp1000-gmac.yaml
 F:	drivers/net/ethernet/stmicro/stmmac/dwmac-ultrarisc.c
 
 ULTRARISC DP1000 PINCTRL DRIVER
 M:	Jia Wang <wangjia@ultrarisc.com>
+M:	Xincheng Ji <jixincheng@ultrarisc.com>
+M:	Fei Chen <chenfei@ultrarisc.com>
 L:	linux-gpio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/pinctrl/ultrarisc,dp1000-pinctrl.yaml

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261110-ultrarisc-maintainer-965d85912a3b

Best regards,
--  
Xincheng Ji <jixincheng@ultrarisc.com>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245151;
	b=vVtd7DMWn1pRGFRfqXPkoBtGQJkDbkcCv3MbSHSodfHvH4lbe5VPAB4QcH4YZuS4yiQC
	 GmUKLMhAGhs0kiSlM4heKIAgMQno8mbzhUfE9H3RmptcKs0tCbNlGanSrIA3k5OUlLn0F
	 q2LQo+Q/5AcmmT70aMlBqvwDh0xFXiYqDuiYi8zaGEo59tpJg6NW+ukwqIMEfULIu/2zB
	 yX3StG7yeltf65lY/9tmm1tAE5qBMGzC1bX/JLx2Os/q1gtpGBW+8vPhQKPm9pfZrDAJ9
	 mouQecGyToAEVweyRSHaXj8ne69Su3kDbzkq5tmXeL/exDMAe91/0DU2+7FL8Z7WqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PbFbAPst34bcNS77Zxl6uVF9aodH05jBrqtRpFOJ9/4=;
	b=D2pJxmXsiJjHQaXtu0Rl8/xxgYx+OybgTUOsIJSEErocYHKCNLuHOAOPnhplS7KWqU83
	 dsvQ9rvVDng5gcmwWZzswrlb6mfiwXYU0giQ0s079XEWegz7i8pbGanXg4ls0Y0IdVqif
	 yNyE/6oR4RI+4/ViGjAbNViMIlK1ygPhY5KnOMbPATst1Lf9YQmDN3j3Rv/8jbwRWifC/
	 T2MuVknbdR5K5yxVLdRBYoqbaLiqZjGfWd/a+BsqIoc4B9gpG56N+dGiDdBKemLLDCvvG
	 GxXLqj0gSBQ9jlr/PJ1iUe6Gd48hspRbwg+uky13R2Q2+BV/kldnCbcMC/bBXDYjqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B9mfx4K/";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA0B606A320
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 00:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA0B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9mfx4K/
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so4983353a12.0
        for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 16:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245150; x=1798849950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbFbAPst34bcNS77Zxl6uVF9aodH05jBrqtRpFOJ9/4=;
        b=B9mfx4K/2Nfnc85M4Qdwci5obHSNtuxtJ1aZaNzokrx2ETXo2f1DmuFGnFB0R99pjs
         ZZhdKjzLovsc+Jo3YE3rka48rsX9chu6AB53J1xVrZI3wXnd+M81j9KOwksAf17jVcq0
         PprzL4tOOPfav/bcr4WbRJOs0vztjgV/StNH7RLZ5qIfuEK8HWmdibBdTwwNb3HeAt0I
         c2WggAZqrmoqfW7wmxsomwxkQPRBl8CxHg6JOA9gEi/QO+1OwaTmv7xXql+E+ijgBsKv
         90STr2OGhs8yLz9d+Byrv/9OvMI5BlaDDNJIk90T/LiXLSftfuCk38VjE2BTRcRb/FL6
         /dPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245150; x=1798849950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbFbAPst34bcNS77Zxl6uVF9aodH05jBrqtRpFOJ9/4=;
        b=YnmixC/tTlJsMuTAuAxU/dNjUNKxJ2E+tXqRdoX5byIT2HwUhgb1yC77cD7JdB4/wW
         yT5J1j4ILjijwWh7q5n70rJMpceWutChw2v2bNQ12LMumC2vm38RIB1f++yMtOnj2mB7
         +lNAAabFMOYATzt7X4PsbGYLvqEu12/BGRkI7dRbN3hxzMFQ9T/PCyTj0sCVTKLJ9v8l
         VP3wBu3Da1R7yw5RBTsy1BsURH5LdeSu5ZvkwTsECXoGvbX+QDpA/HPiOG9GjIbnCkSc
         L/383dWrDpaLyyy4pOJJNCY99pdTr9JmLdpvSD/hz77cfhGvIixK6NUaygNKCPgyImNk
         ETeA==
X-Forwarded-Encrypted: i=1; AL+hErEy0Sf8BddZX4rdNlacipAIIjKA7ioIlv0UY+zZEFHpIdlGCt+qd6KEOC8Z42ZrGUW/VVx2SMK9Xu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXMvh6ghAL4/5fPMoyzb42HjGvJYaoAUH2IsBLU8yCmE6Hz8mg
	9jgvizG7w8rqUrGn4H8OkZ4symLorQhGwVGl1rS+Uuu46K4p8t2PMIWa
X-Gm-Gg: AZFdTZdlAFHcyGnzIQGA51MhSILOQ/4LjZmjL5ddQttb8DqPgfSXFr1KQkdbIHMhH9O
	A/OByfMVtXKSPvLwcKj3Wagi7ekU5jwDtZLFvky1k5lOpaWlA6qziBZ4HZygRQHY2avFRU4j3Mn
	0BUGayql/gQWYvUVowl5h1Z3ZshfzqEQF46DAXjKvqU4PovBGgAQoiavzPSDNfp7GmqWyb2FJZB
	3eerslnLlmPv3iOQv8LvnzRgMIlSPpLs5ChmgZqJ52X9UEh4wOhCoWbRF0Q/jQWg9+Vx/OvLNHH
	bz2bJ+70yRaC5/SrWPydJxL6bQWPlXfTX14oMr0MWhDyLkRT0dcKPoCsvdJeKxlzQOB2GMG8ZKJ
	fwfh4WmZa6guXAR+jUQ6v/BDvQxM08avj++JPohaGpirJ+PZOyX8rRTe1jbnlLV48IoV+sw2DkD
	x501OjW1KjS9CT63Vdy++WN7giU5y2ijsUv3sC+x25+c4qLE8tuTyrLfL69ObPpMS213PNKad3x
	Xek9dU9NN7SNkzuxtV5RHTEdFvef7wI2ffyH4mYryEH6YiBJhi+mDXQIfHt2d9OpfhsKXPzrCyD
	rT3cTNhtDgm/aLmf/HzgAa068ViWeTQ2JBHe2UhcKJXrxIVjKTzj6FhlGGEC3GPBbv5PDOyIy4b
	5v5TRcM5O53Av0l+7Elqp5Q==
X-Received: by 2002:a05:6402:234c:b0:6d2:9149:4415 with SMTP id 4fb4d7f45d1cf-6d300086841mr6807807a12.29.1798245149725;
        Fri, 25 Dec 2026 16:32:29 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm3414853a12.10.2026.12.25.16.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:32:29 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Jim Quinlan <jim2101024@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Anatoliy Shulika <shulikaa@icloud.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-pci@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 1/2] PCI: brcmstb: Enable the inbound windows on BCM4908
Date: Sat, 26 Dec 2026 01:32:25 +0100
Message-ID: <20261226003226.2560732-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226003226.2560732-1-kudzo51@gmail.com>
References: <20261226003226.2560732-1-kudzo51@gmail.com>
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

On BCM4908, an inbound window stays closed until the access enable bit in
its UBUS remap register is set. The driver sets this bit on BCM7712 and
BCM2712 only. On BCM4908, the link comes up and the device behind the port
is found, but its DMA does not reach the memory.

Make the check for these two SoCs a flag and set it for BCM4908, too. Skip
the windows of size zero: on BCM4908, these are the ones that the driver
keeps disabled, and the other two do not have any.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/pci/controller/pcie-brcmstb.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/pcie-brcmstb.c b/drivers/pci/controller/pcie-brcmstb.c
index 1c142f52f227..99495281013d 100644
--- a/drivers/pci/controller/pcie-brcmstb.c
+++ b/drivers/pci/controller/pcie-brcmstb.c
@@ -310,6 +310,8 @@ struct inbound_win {
 #define CFG_FLG_HAS_ERR_REPORT			BIT(1)
 /* SoC uses a Broadcom variant of the MIPS-1 ISA */
 #define CFG_FLG_IS_BMIPS			BIT(2)
+/* The inbound windows must also be enabled in their UBUS remap registers */
+#define CFG_FLG_HAS_UBUS_REMAP			BIT(3)
 
 struct pcie_cfg_data {
 	const int *offsets;
@@ -1132,10 +1134,10 @@ static void set_inbound_win_registers(struct brcm_pcie *pcie,
 		/*
 		 * Most STB chips:
 		 *     Do nothing.
-		 * 7712:
-		 *     All of their BARs need to be set.
+		 * 4908 and 7712:
+		 *     All of their enabled BARs need to be set.
 		 */
-		if (pcie->cfg->soc_base == BCM7712) {
+		if (size && BFLAG(pcie, HAS_UBUS_REMAP)) {
 			/* BUS remap register settings */
 			reg_offset = brcm_ubus_reg_offset(i);
 			tmp = lower_32_bits(cpu_addr) & ~0xfff;
@@ -1980,6 +1982,7 @@ static const struct pcie_cfg_data bcm2712_cfg = {
 	.post_setup	= brcm_pcie_post_setup_bcm2712,
 	.quirks		= CFG_QUIRK_AVOID_BRIDGE_SHUTDOWN |
 		CFG_QUIRK_NO_RGR1_TIMER,
+	.flags		= CFG_FLG_HAS_UBUS_REMAP,
 	.num_inbound_wins = 10,
 };
 
@@ -1990,6 +1993,7 @@ static const struct pcie_cfg_data bcm4908_cfg = {
 	.bridge_sw_init_set = brcm_pcie_bridge_sw_init_set_generic,
 	.num_inbound_wins = 3,
 	.quirks		= CFG_QUIRK_PERST_PCIE_REV_CUTOFF,
+	.flags		= CFG_FLG_HAS_UBUS_REMAP,
 };
 
 static const struct pcie_cfg_data bcm7278_cfg = {
@@ -2038,6 +2042,7 @@ static const struct pcie_cfg_data bcm7712_cfg = {
 	.soc_base	= BCM7712,
 	.num_inbound_wins = 10,
 	.quirks		= CFG_QUIRK_NO_RGR1_TIMER,
+	.flags		= CFG_FLG_HAS_UBUS_REMAP,
 };
 
 static const struct of_device_id brcm_pcie_match[] = {
-- 
2.98.0


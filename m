Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411630;
	b=QHj2FMi6YNDKTz2ny+vdzLe1Wa08Jyfvgypa0620DaWqLaleS72U4O8fMjCKUWJWdK17
	 oCE24DduF5wBZQd8jIrcVL8IOz3lCkbMVJ4LDr+MQeTTl2daAtNDRy5+FkJXNW/SVRTMD
	 5VItV3NjiwGJ8hIDTPgFb0CCihaef0JGDaN2Kpk8d/68uHTC34yxbzsLGAplRztD9yG1t
	 LZsKOSl6HUkuy1k/MxOnE8C+wm88QjZAXG+OPLvhhKnvyD4xCvF/20akRj0JfnChHR0Me
	 mp7fI/3maDMaswnADrlk/dk4XlkTeh/kGsXBslDJMOerKt2N7pFxEbIpnNN4XzvhpRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
	b=vqjyxzqg1lH5JjEp6hKlGRjmCxs+OZ5b61AU3BK0/afCar9ZofbD/cL1S0J7D8H4VO0d
	 neOkJZ8gbgvJZMDTBJ+aTI6+bmPq0I1TKK9WPSMsokgjy1drs8ydgTmWn+EZQ/POiLw/z
	 erYPCOP4AkExGLCARv9JMxF87RLatNBBbTVojGYX5uyvzrGyl5/WWPQ3fYTgM9s1zq+Vk
	 iCKg1SlpUAzfyjW+wao8u+6y8jlBqaF+05mvVcIbEaXcp8j68USoUHdlLf7DkWdPBDFoh
	 ySlg0cEH9B0uXM6x/ZOvlTenJtdRDPEqC7a1h38nyRPFbM0epVVrpev+8N0CK3mn5FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwatwutt;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF9C606A6B8
	for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 22:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF9C606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwatwutt
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso33636165e9.0
        for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 14:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411629; x=1799016429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
        b=mwatwuttWe52sYMvO8k+XfWiSSE65+Nv8QC5YPLvPXHC9OjwY7dFq7Tk4nP4/80Zxy
         DgPraBWEFgmvuJyP1CI8YYrz5wy7Z+DSem/nHAvx/6rSG8pqWPreu/nRwArnf/oTMhR1
         Oq+XVw/sGshd8lQ/LIoem0+0erB3sl/PArDDjsOuBzGccgpwdVSdno2iTWsCc9KQPIYv
         O8kzWO2W/krKrvzb3ItjocrfzjJgM+jgVaNbhiHjRfIJlvvo6n1g8GjOMRjjEdeZyrYX
         Qu8fIpQ3QQ/6/f/ZAVC1VHxy3GQ6nojvuR5j86hce5Kr2Sir/rQO6pKYyUJU6dCqDWZ6
         Acrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411629; x=1799016429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+bXMnEZYOFTg/1kVKc/F7easBIbufz/vr0l8W5dVDlc=;
        b=ricJgLSvK5hVjeLwDgYGDl9rPqxgsL1WO9LmOcTeDyrt+MoeTL0Q/ObzBG9Hmli9bo
         HDZHPQlfW8HuUo7a1ihjVg4Jo0XrTpeE3yDn/dIAye4gFH8rAZ8DuCHdhRsu7iSARhri
         59FFTk1rYOTm5l1i5HJI+x3oc6ZPcP47sLuKd7bIATF14vVGxoYt2XLG72bcup1Eb/LL
         l7vjhV9N1oplPdn/Tpa3pJlHAcu6XjbRoemL6zSr5x7RwImb1a0ePt+zz895Rlg5CtX1
         JOS0+3UKS8RmvicsOFXock8pxeVKdp0m8mQnX66k171bT23Omo3lLQ2rTjGlzmdn3msk
         Cmgw==
X-Forwarded-Encrypted: i=1; AL+hErGJT3gCD5e50k8utVa2AemGvvBPXgzYrslmjqCX+ms4ZIKdp1Z4aC6hh9zsIkfNdajvQwgIwj8Feb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3Rhvxn+wfch6u2njM0EG3EFb+bh/SKOVOHY3uWfpRL1fJi8hT
	HltTqofCDcu0XARa2YeVfoYBhrViWYs7dgYolyMGpFHS9OJhQ4FS50RP
X-Gm-Gg: AZFdTZeBbfB7dIn4IOHW+p79aR0HRHDANFpoChvfoOCFYAvJJjOtFBcILuaqWG/gVWK
	y66+Iqo7Zq+JKFsp4qMOe6JMEnigQXjS8aCFEJC9s/NzmOa+HQcPdgN26RtLAv2bLxiESMHJJuw
	YoOts52AKj4qVn6clHhibXsfgt+gj/I84HopUnwlHyCuyX95FniIqGqomER/GrXuCKJwJU9tD4C
	XJky6IPkLfPa2NkS86Dkyd6CMWD7Dalxjf4vjjNxlp8PgtNA7TwZb9WcItbZtVY/XB2fUu7I9tg
	156GN0dDxt8Q8m7Gbpo8TmnuL4xySHAU0NX8nPkYDlmsTQVYWQXjfTaR+N8oAKtsjEc/DeM1myL
	mCM20f1bLPoKwuG6oj3aO/C8owsJDyC5HFB8ZfRRj9CGGEoxCIl/F/1BYacyZSfbHa4WU/cIT6L
	hR30VzQdh+adfJ3A8Md/wOVCMAhO02388O+Q+RFbCCzgk1b2BFz8BFGndjr/zvRvLlgBUnIjp6w
	LGqbxRQXupFAT23iT194g7a9xEzZWoOTkP7kOv95Q2OxFFU6KoavzBQZR94++Dzj3v4dbVWpjlY
	e19dIMub/YMzTe8N+UgzwuOmqAW09vnxJ+87cXrWTqIAWK7RRhYlIskEti4peXsSaCqFuzuJh0r
	Du2zG/Ew2AsMZK24IMlJ3RlocAwFu0axj6RXw26MfDRbvXbNZfzyV/SPVZ3M61rMbfcpvXFb9C8
	dEvS2n9EmdKlcdDMHcE1J6qYc2sic1OQ==
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr267554845e9.1.1798411628982;
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH 5/7] PCI: rzg3s-host: Wait for VC0 flow control initialization at link up
Date: Sun, 27 Dec 2026 22:46:56 +0000
Message-ID: <20261227224658.152862-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The HW manual states that no transaction may be initiated from the AXI
side while PCI_RC_PCSTAT1.STATE_VC0_NEGOTIATION_PENDING is set, and that
software has to check that both this bit and DL_Down Status are 0 before
using the link.

The driver only waits for DL_Down Status to clear before it starts
issuing config requests. Wait for VC0 flow control initialization to
complete as well.

Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 551206bbb153..0a2aa710fdb1 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -103,6 +103,7 @@
 
 #define RZG3S_PCI_PCSTAT1			0x408
 #define RZG3S_PCI_PCSTAT1_LTSSM_STATE		GENMASK(14, 10)
+#define RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING	BIT(1)
 #define RZG3S_PCI_PCSTAT1_DL_DOWN_STS		BIT(0)
 
 #define RZG3S_PCI_PCCTRL2			0x410
@@ -1517,9 +1518,15 @@ rzg3s_pcie_host_init(struct rzg3s_pcie_host *host,
 	if (ret)
 		goto teardown_irqdomain;
 
-	/* Wait for link up */
+	/*
+	 * According to the RZ/G3S HW manual (Rev.1.10, section 34.3.1.35 PCIe
+	 * Core Status 1 Registers) no transaction must be initiated from the
+	 * AXI side until the RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING and
+	 * RZG3S_PCI_PCSTAT1_DL_DOWN_STS bits are cleared.
+	 */
 	ret = readl_poll_timeout(host->axi + RZG3S_PCI_PCSTAT1, val,
-				 !(val & RZG3S_PCI_PCSTAT1_DL_DOWN_STS),
+				 !(val & (RZG3S_PCI_PCSTAT1_DL_DOWN_STS |
+					  RZG3S_PCI_PCSTAT1_VC0_NEG_PENDING)),
 				 PCIE_LINK_WAIT_SLEEP_MS * MILLI,
 				 PCIE_LINK_WAIT_SLEEP_MS * MILLI *
 				 PCIE_LINK_WAIT_MAX_RETRIES);
-- 
2.56.1


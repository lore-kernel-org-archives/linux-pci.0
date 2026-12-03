Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318250;
	b=EW6/T2GkWizDEnPTk8uDKwqn2SFzAZwEx8X7od1qLQydGqVhAlqxInigrSuZxYkmwY+u
	 l/HpSusec8kCeRVveQBz1jTA7a6C8qFW7cCprH2oOLZWK1Evv25Ag900oC+bAzo/2mTrQ
	 qV8q48T8q+2i0nrPqHO4c0zdhSpy7McJ3t5aHwYvsABLOa6ddsFThYIMCFKCVO/EUl8zo
	 fNG6XL1xn61o4D4RAyPHYfM35dDQISfKE2R0epWR9w9jpUKy5wBeyuJNqYb7aktQ3Vj8D
	 D5u0jTpVrYLgDQ6t1toP5XdcTdsrLn61OCRfnREsLyZH9V6Gs71JSIrFA6bcaUl3JqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
	b=Mwt5qCDZSmtBsyv6xqsA5qFuhFTvlAsv2HOniBkT9P6RqRgbHnICo6LxS4P5xRLDQUDz
	 Xxf7m4jvOdxuKFCNFH44ivwD9NftpPtsAWKNelvXqnLypzHVBmmGC/d6oplJ3oQkWAW1h
	 NIpZXulasTeoTcESw7h51UTRkhaRzn7pc0EQVzVBLIJBG6v+Vx1Srr+eey1Y1W5TCTUPk
	 GHPg8HB8/e8YnuGeIudSJvUVXRNQpUCxZHw+KMf6Duxz+PnkWGTeGyrBwGl44PvZCFZzm
	 TrqlcGtOMBceaYuDbX616pL4pF7rRU9VIXxHe3RUuJt7XOFRCEc3nGv0Km8Fl9tqvNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GO3KWahh;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B70A606A333
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 17:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B70A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GO3KWahh
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-702a9029845so11221686eaf.2
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 09:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318249; x=1796923049; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
        b=GO3KWahhRNNj7OYQyg+w2KOnf8cVaVKrKY4BH83K5/J1ZJTIn/pl48sfT1/mMAIOmz
         y1XWy5RY9p77tnM1Dp11xBXw9VnAv7v+NJ5/hVzsbdreIfKyKTHgeQteSo5GSKzFewEU
         XLyQRM/Zh80+7AS8VwYAsN7cKWulaVXFGvkXKstDn+vJCb35YOWdG3sryYpXq1aB85TJ
         DDWoyE9uXg412K6MxWHbsDVZc6FWFWbk3BEXiX9UmWhNNdhBPjKOfkZa/Sp5nNwCzxOn
         sLXfe8ExoaG+G/wud9HSGunh9s7QCWFtGKT9U3j+vcPycBbQq2EI/BzyolBhZj2wDM3l
         X0AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318249; x=1796923049;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
        b=1bPgPmmuaFMPbZlA34NqmcT5lKMqtDYS38xETl6FOEwE9gWgtTTzu1PeU5zDoQ+LSy
         NwbsaaP8wBU3YAQPvqtA7wIoeNVzei/0qR8YQrRCbLH3qSySU+Sud/OmvnBqptPcp76J
         H6PvawJsnTvWd6OOd09VkO4brZy8oLn79LqZwGXfFScyZYWiQho0dC9l6lGC5BZ9SoEc
         rkfyzydRFb+470mIOBKnN32zdB0zgOrx52+IcjT3llwUVOVKStgjD7EnmT8VDhFPSBIt
         fipDyk/sdLTqjXAXgBeGkKuCDaBPIExduSq29yqnvVNCz8i3A4UFbtU+wVHTjv8ArqSf
         d/PA==
X-Forwarded-Encrypted: i=1; AL+hErH8IE5QoY2EEdQUuN7pLGILRkCon6pIxp5Y91Q+M301xYwVbJGVbcFzFwp8TTYn0vJp0M3Oe+Kw8z0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9D9Krh9a2o4mj9Ksm5AKRHzlHnhP8CBggQePUhfTr3eJaqmqSW
	JJ/a8GHoSSwqFU+fe+LkuB9F9vukJ3mMs4yUDmzOMaUlJhOpYmWyYBujulE0dko084J5DibyoGK
	QG/mR48ValQ==
X-Received: from otbek7.prod.google.com ([2002:a05:6830:7107:b0:826:a87e:af1b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:441a:b0:71a:f498:3048
 with SMTP id 006d021491bc7-71b394384c4mr34060941eaf.25.1796318249042; Thu, 03
 Dec 2026 09:17:29 -0800 (PST)
Date: Thu,  3 Dec 2026 09:16:41 -0800
In-Reply-To: <20261203171642.440891-1-irogers@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203171642.440891-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171642.440891-3-irogers@google.com>
Subject: [PATCH 2/2] PCI: endpoint: Set .owner = THIS_MODULE in remaining pci_epc_ops
From: Ian Rogers <irogers@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-pci@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, Jingoo Han <jingoohan1@gmail.com>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, 
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Shawn Lin <shawn.lin@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

pcie-designware-ep, pcie-rcar-ep, and pcie-rockchip-ep are currently
bool Kconfig options (where THIS_MODULE is NULL), so omitting .owner in
their struct pci_epc_ops definitions does not affect runtime module
reference counting today.

Initialize .owner = THIS_MODULE in all three for consistency across all
struct pci_epc_ops definitions and to prepare for annotating
pci_epc_ops::owner with Clang's require_explicit_initialization
attribute.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 2 ++
 drivers/pci/controller/pcie-rcar-ep.c           | 2 ++
 drivers/pci/controller/pcie-rockchip-ep.c       | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index e6060bb0bbbd..d5223597b5c9 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -8,6 +8,7 @@
 
 #include <linux/align.h>
 #include <linux/bitfield.h>
+#include <linux/module.h>
 #include <linux/of.h>
 #include <linux/overflow.h>
 #include <linux/platform_device.h>
@@ -949,6 +950,7 @@ static const struct pci_epc_ops epc_ops = {
 	.get_features		= dw_pcie_ep_get_features,
 	.get_aux_resources_count	= dw_pcie_ep_get_aux_resources_count,
 	.get_aux_resources	= dw_pcie_ep_get_aux_resources,
+	.owner			= THIS_MODULE,
 };
 
 /**
diff --git a/drivers/pci/controller/pcie-rcar-ep.c b/drivers/pci/controller/pcie-rcar-ep.c
index e33c66caa1a6..b9df4699178c 100644
--- a/drivers/pci/controller/pcie-rcar-ep.c
+++ b/drivers/pci/controller/pcie-rcar-ep.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/pci.h>
@@ -463,6 +464,7 @@ static const struct pci_epc_ops rcar_pcie_epc_ops = {
 	.start		= rcar_pcie_ep_start,
 	.stop		= rcar_pcie_ep_stop,
 	.get_features	= rcar_pcie_ep_get_features,
+	.owner		= THIS_MODULE,
 };
 
 static const struct of_device_id rcar_pcie_ep_of_match[] = {
diff --git a/drivers/pci/controller/pcie-rockchip-ep.c b/drivers/pci/controller/pcie-rockchip-ep.c
index a20536d50c9c..4a6c9dfeab83 100644
--- a/drivers/pci/controller/pcie-rockchip-ep.c
+++ b/drivers/pci/controller/pcie-rockchip-ep.c
@@ -14,6 +14,7 @@
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/irq.h>
+#include <linux/module.h>
 #include <linux/of.h>
 #include <linux/pci-epc.h>
 #include <linux/platform_device.h>
@@ -704,6 +705,7 @@ static const struct pci_epc_ops rockchip_pcie_epc_ops = {
 	.start		= rockchip_pcie_ep_start,
 	.stop		= rockchip_pcie_ep_stop,
 	.get_features	= rockchip_pcie_ep_get_features,
+	.owner		= THIS_MODULE,
 };
 
 static int rockchip_pcie_ep_get_resources(struct rockchip_pcie *rockchip,
-- 
2.56.1.839.g22a8290db9-goog


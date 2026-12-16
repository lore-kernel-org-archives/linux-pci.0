Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464504;
	b=5Zkp0dr8gpMkxeClRGSYYatg3SHeYdvRy6qojzp2YGYp5M/w9Wp+xO7ST6yr+04fEUZC
	 Vb1PCXQfXVgjJRNPqFRAw7cGnwu/6RwF1CdgeXVSr52KaCETr2Br2GhCLSfQJJDGVtMgH
	 bKiRe/TOGiv8/7Gnf0OpjS5MOTSXA7NJdyW4c73CmRnmI7Sujalg60tkK4nScZQFoESge
	 p3ORmFf3UEJGIwwbRVCWcQ6MmfLqH8OAiXBZ6Gm6MGTh/cJy+jy7ccG6R0ppyBBHcyykj
	 MvtbzSoCEHFX9iTzuWJv9dpB2HDDRSMqdZNMDPltDIxSKngb9S/7DQtEFi5tQ+nR0MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vrt940AP9V/rLzElVpIuFdOctQq4WDO08nclKsflNpo=;
	b=XLgRkXGN76O3zo0OBBHCTw8dd8JTRff2p8HAC2d2XX2Emo2D9oIn+ivtcdi09+5028J6
	 qXdJeeHZiqABznzwFd7PrhfdiGzsX8pDmJ9SHJUqmMrjkVAKOsGaW6B6alGDsMebPMkBF
	 BPFtzHzSAXvwKKrVg5qYNV10RW6DhI2GFyKPmePnI4hHZ5JVXRQFtQcFcvZpuiOokBqNa
	 BthEJ1dwl1QK8OOtPL4uzerMKN9IQhk/AGh/g6vll1fHpOQgWXEJvKXUOXuxxE17ZzwLm
	 m/R0u6YXBR6oNiIhmGckTPcnLRpcvF1WDFIxpRAn3ZYjVV887ahLarfV3jRXdORllLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEQc1BTI;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90092606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 23:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90092606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEQc1BTI
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f3f8e00920so749795ad.1
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 15:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797464503; x=1798069303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vrt940AP9V/rLzElVpIuFdOctQq4WDO08nclKsflNpo=;
        b=oEQc1BTI6r8KhYZMmzK0KqlK3ZbI+bGz1nJrtXN7FnzIl3LX9DUiEkCy4gXfw5ZMk1
         kE03o6U4NRpTxr80aAgGN018jhHEa7i+jkwuZ5WLVVgOJiQkiV5SApY5VGrJMGrujmR9
         +2Rfu561gTyx96XrELo1Ddx0/efEEMEgxbPkudaPThOOQSXYDYfZCkxSdUI4mScCIgyi
         pkUDYiuKlM9lT3+J8VdaCW7pJZK/ON1ckA0ic85YyLMZJ3KKhYa2sEcosOu+PjixDcdP
         SJIl5nLQ00YQW2Sv9j5ak9yesIrVwSvC+70rJJE5c8+Evi002FzW++fkO7ve/E6tvNkV
         L7pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464503; x=1798069303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vrt940AP9V/rLzElVpIuFdOctQq4WDO08nclKsflNpo=;
        b=loygXpptTVlOJsvsiDEMFOiLtcRMYREdshQ7R2tBBXU3SQxb2KES4WoFrToEULdLf6
         SthEFXfLGTt3HQk8meai8gipPXFRd1L++gZ2ozFAXd58ygtAAzZNKvSUGnzzpby2bmJK
         hjiViYLNCQ+Jgw2FNuzRoqIx3Mrfw7VlqmQDmM2ple9E8EpR/N5eYcyc3mRAsmLyOtLs
         P1IPYtwdGAVlMV4vadu0OiFokLuz6pkI7stU86jaKVGtg7LVE2tni7jiSmCqaefeq+q7
         q7kD+lZlnMQtkExORsv16oheBpJ0TuOa1sj9ya1uY+WXtZURHGj6k16p/EjL+6vREHZz
         b6oQ==
X-Forwarded-Encrypted: i=1; AL+hErHCwsS9itt2kzDrI+pAZfg9wNN38AjakuKDEQGcmv1Ose97KZh5LcL4iiVqKSqWRbsk3VRfgndawN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYOJ/rr6NLl5TUcp2Sqb0rRu8Zzzbf7BE67EqJlJwExUVfcalE
	YVRaJvXNtk83RxcPOyyvT/O5wdFcBg3Qg6w//KtEwfH176PmWTEePPHG
X-Gm-Gg: AZFdTZeidyzCxaWQOxMcjruN2MeoxHKnykJozZfPcvgv5qlGqMF3Y1rz3xhrrS62rE/
	1IvHVTkd+/F96FWket5KvXreMkdbdPxPWlln1jWBebEb0jbSYDIM+M9yK/OOP+yPf3AsZI/L8WQ
	OMkds+CycMHLjNVYQIbFoDhdqkldhaQa2YfNzCjkzKbaedGmoN/FYjkttXtL4w/cB6xs2oYIard
	pLzW/BDSrDqms0Q0qTDn5HUzmOq3JikRc2STB5tao/465Xm2dgmpzMr636Gy9IpSfyqmmO5cwCu
	6OOjibseoBzXfN5IT564OAc9sqzRvi4IoR6wSTi6l6/UpPK6PyhbEwrrSck+pw9GrUS9YcDRRql
	iuUdgjEFGuZBEYhtwRppM+l52m6JciIIWpdUMlP7WSez2lE9QvS5IKuoO0D6i5QAJz6kPaH7XdI
	GfFg/XWEfAEFUeTZA94mWFrijKv44LKOTFOHQzdJxBFr9kHlvePcPkkbWBwBiLEjkJjjDnGWpqK
	zb0IONLNvcReviaEoEiB/6JY270LQuigEJcQZiKFQdUUKQDzs/Djb79zwU2Q3ya5F11hCIV4H1w
	+mZybFnNUyLhQ4AiVfFigEzWUASSwjbB01dvGbTyjPo9UyNftQh3H6trG8SPAotIz7ccGnYsG7N
	xIGXMMltO6/OXm6GuBNGucNKw2D8RPv6YvUwxOMt+dsCt4KLRIDOVbCB9PjLpbU22ida8ytodYf
	BZzR0mxh6lr8mMZa6VIQH49zdNBcOnFFT/aVI0jdA1FcnowKk46aSoaZxlHF8=
X-Received: by 2002:a17:903:41c3:b0:2f1:6bf0:af1f with SMTP id d9443c01a7336-2f53b4351d2mr11099375ad.12.1797464502782;
        Wed, 16 Dec 2026 15:41:42 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56039sm55920055ad.27.2026.12.16.15.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:41:41 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4] PCI: mvebu: Assert PERST# during Secondary Bus Reset
Date: Wed, 16 Dec 2026 15:41:35 -0800
Message-ID: <20261216234135.270591-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A Secondary Bus Reset of a Root Port makes the emulated bridge put the
link in hot reset (PCIE_CTRL_MASTER_HOT_RESET). Some devices don't reset
fully on a hot reset: the Marvell 88W8864 and 88W8964 Wi-Fi chips only
return to their boot ROM on PERST# or power-on, so once their firmware
has run, the driver can't be bound to them again until the board is
rebooted. A "bus" reset is the only reset method these devices have.

When the port has a reset GPIO, also assert PERST# for as long as
PCI_BRIDGE_CTL_BUS_RESET is set. pci_reset_secondary_bus() holds the
bit for 2 ms, more than the 100 us PERST# minimum (Tperst), and
pci_bridge_wait_for_secondary_bus() then waits for the device to come
back, as after any bus reset.

Config writes run under pci_lock, a raw spinlock, so do this only when
the reset GPIO can't sleep. Ports with a GPIO that can sleep, or with no
reset GPIO at all, keep the hot reset alone.

Tested on a Linksys WRT3200ACM (two 88W8964 radios, PERST# on MPP45 and
MPP46) by unbinding mwlwifi, resetting the device through sysfs (its only
reset method is "bus") and binding mwlwifi again: without this patch the
driver times out waiting for the boot ROM every time, with it the
firmware loads again every time on either radio.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
Changes in v4:
- Drop the core patches ("PCI: Save Root Port state before resetting it
  with reset_root_port()" and "PCI: Export pci_reset_secondary_bus()"):
  instead of implementing reset_root_port(), drive PERST# from the
  emulated bridge's Secondary Bus Reset bit, since PERST# resets the
  device below the port rather than the port itself (Bjorn).
- Only use reset GPIOs that can't sleep, as config writes hold pci_lock.
- v3: https://lore.kernel.org/linux-pci/20261210234128.373447-1-rosenp@gmail.com

 drivers/pci/controller/pci-mvebu.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pci-mvebu.c b/drivers/pci/controller/pci-mvebu.c
index 4e9544d61622..b08c1aa42b12 100644
--- a/drivers/pci/controller/pci-mvebu.c
+++ b/drivers/pci/controller/pci-mvebu.c
@@ -775,12 +775,23 @@ mvebu_pci_bridge_emul_base_conf_write(struct pci_bridge_emul *bridge,
 
 	case PCI_INTERRUPT_LINE:
 		if (mask & (PCI_BRIDGE_CTL_BUS_RESET << 16)) {
+			bool reset = new & (PCI_BRIDGE_CTL_BUS_RESET << 16);
 			u32 ctrl = mvebu_readl(port, PCIE_CTRL_OFF);
-			if (new & (PCI_BRIDGE_CTL_BUS_RESET << 16))
+
+			if (reset)
 				ctrl |= PCIE_CTRL_MASTER_HOT_RESET;
 			else
 				ctrl &= ~PCIE_CTRL_MASTER_HOT_RESET;
 			mvebu_writel(port, ctrl, PCIE_CTRL_OFF);
+
+			/*
+			 * Some devices only fully reset on PERST#, so hold it
+			 * for as long as the Secondary Bus Reset is set. Config
+			 * writes run under pci_lock, so only a reset GPIO that
+			 * can't sleep is usable here.
+			 */
+			if (port->reset_gpio && !gpiod_cansleep(port->reset_gpio))
+				gpiod_set_value(port->reset_gpio, reset);
 		}
 		break;
 
-- 
2.56.1


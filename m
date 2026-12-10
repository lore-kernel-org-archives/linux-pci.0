Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946102;
	b=kfDG14jjzhW2CnV9airG4EXivs5jN/TBrgEkPJobzv2fWDZJzH5WZ+0gaMwuCT+HNq54
	 vz4O6+t7t7qn5E8sC4dobkTixN5jjov8mtP3rz4KPNLzcLP1zNyK7sn59275DMFeXwxNH
	 knRMxi6/9ieTC1DNNkx7YRnbW/hdJacZHB1U+DH3MSdjJZ8o61xP5X6iddx8sIzB5tzxs
	 tQzCHpsdldTZYIQuY0XTxR/MRrfIsCVdw8+ot98g1YVQ5cRrpl+nG3163jiRJpTEukKng
	 QPzb0mjKvZ+gvBlTd6SG36FzzP9Fd7JcB8cIaPwrl88Q25A6fAOgrU6i/+3raTOdxwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZPGiiN1rSN3SIbJ8aXkrkTp8iUSKMo3PjoeXpn7uu/c=;
	b=EcSPyZqM5UYaG5gIsXs3zr8JTWQdorl3Eqr/u3Q6B3GLzc3XO52dYaiVQm1dDsP1gvIG
	 WM0lTB71Hm8gBD2zvbacItu5cZVUrwWVXSatv0vf7xrRraqY6/xPxZKZ14nnNsatiDz0p
	 5K6roD5iDH9sBpQkYP1GDrBOiaSr4n2zFfdcurauui7V2TCoQlqKlF2CoFK1w49fBtrW1
	 W9m8iYyPdRd4p55sczJqSZWR9/BtZeSLtyAWYONZDh18nefSv79juTJ5eUtoQLZmjPru4
	 LanIo/gcgsZIQ1Jo8BZyG5igsrFjObh1sEerVqhp9+BsVpT6ff9LwAYYPyFHB9VaxLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgdCNJl2;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03900606A31D
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 23:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03900606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgdCNJl2
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso561036eec.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 15:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946101; x=1797550901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZPGiiN1rSN3SIbJ8aXkrkTp8iUSKMo3PjoeXpn7uu/c=;
        b=zgdCNJl2sUrdXfIFy3eVyjsV83hNAYIixzEOJ4Z1rHpZ0RnGLdWZ+O0B/9aCS35+uT
         IQsFpepZYKNYwAh+OW/bEUpZCcddjWibzfVQaXAVGIs7hh6pIKGGaWjTjdqa/Sgsry9l
         DwPrEgRWaUqepfQHZN2c+sFX0HhqPyb7tURhc15FcSSbq3Cj7Bh0FIGPYFge6opvK2hj
         68XlXN2kfcMM3Dmjg/6GrL6PD6R47rs41f4gBwF1OquJ4ijVfKH6qzD78lC6QmQBsAEs
         5IFkGG7AOyHpHedBbN9NWbGhb67TwWBUJBWHUHH6PVn+5R9qLAPSnIVGELrvO/6O3ZE+
         wadA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946101; x=1797550901;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZPGiiN1rSN3SIbJ8aXkrkTp8iUSKMo3PjoeXpn7uu/c=;
        b=CyNURpIO374xCtG4Cae2wbcyFPjT57PoQMzkbYclJFbZAGid+edTs6ce0+v/+QBxEd
         4U2/MpnwzckMTupGGX8qe/6e1IsUV2KBksJhwktX5HmxBfr9ZxaWkiTB2UP3ftJDdBEe
         hcBSjvbP6LHiu5rcaC1OMvGUn2ZF7VtNyTkdP0aphiPoIzwDHq6thOcmJhiXfQ8hdqBi
         lYo5t7VFrGBTnwKnppDnM4c1uw4C85IkO7/pxbvjMY8ArRaobnPz845fa+DJjWN6ua1/
         6Ziw1D1oaHSGI6/lbAeOmTwD1ndz1Rp2kIzWxLbomo4A2MTkjlNPYhEeRsBgnZAveSy3
         rAww==
X-Forwarded-Encrypted: i=1; AL+hErFdwaUkt19/E8H/lTlgSrRMZ+BJXC1glyflm2+yMIJgK4OzR5VoAM4Y4XQN4vztV43bQH0g2gexJCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+KQcY5N4wDf214iCS5PsfQdNRCUheqSXCLmZkfvCVLl3JNiux
	p46dc6LuU25+jqPkAn74gD6A+YxgPytzBnVAMQxOc1GIIbVpuLkwTOXS
X-Gm-Gg: AZFdTZdbGlQCi9ifEGQ03dgLhkQ4G+62jvNdER1nrD87UxwQC7Ndgq1Fy7n42LdZXri
	JeAgJ/Fol2opzMwhw2O7fsg88urOwNdzpEK0WQepKngKyjSv44TgQVddZtlemXQIZUoKhKakBZy
	J/0rBJ70BlBp5mBz2rUSm4FI6NMJmoXqgi9ahf2MA6jn9l/6Yold4SOUvFlE8HodqoaHWTftsOF
	o50pLZfFeXUAU7qmtB3OYBhXTztmR5sdTvtlviHFWKl7MS+++fB7penNYXnWXABs30Z2W9JsE8k
	Iq5z25nsKQ3fl5u9ar3bmuMLr5XyFCX6ZWYIEIgcnvUnQZWWksheg8x5VjNjYOkmK4j/spitjJA
	fb+LOT8aQkUNS48pSk8dbE6HLnDLboafLSX4IyZNk7cFUMeCQKQ8BWIXQjoMXWm+WrvVbsaKuHe
	g8TYjfMdjIdYZOeuQ7jM23U76halK/jDOWgYBAR7C5Uum3Efem1/IrbheD7ZW41dxPfRi2nlrXj
	UJEZ++EzjxuPURTMVFMQbST/4lZ81BKpMg7WO1rqSIfKtAWfJ6Iwag1fiTfM8S8VXc0I8GZ9CnP
	xoi7hIlKbYK/Byh/jDhl9uRbBgxhBLkWmjO/vq/IZobxObkQCeqeyQ7aHVhdYvNDpP2A5EygUE7
	0ytw23ZqXBZ8GxnQFjDMO5K6lmxYT4+f5/sDGJZZZw8K3Hk6JCmR5aU34TsJIylViXvQalD351c
	TiKlheLjFis/xhDpYodm5Se1AGQBZKZHBE4JZedw==
X-Received: by 2002:a05:7300:80ce:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-389e3623e07mr793804eec.13.1796946100820;
        Thu, 10 Dec 2026 15:41:40 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4ba6sm1014192eec.23.2026.12.10.15.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:40 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 3/3] PCI: mvebu: Reset Root Ports with PERST#
Date: Thu, 10 Dec 2026 15:41:22 -0800
Message-ID: <20261210234128.373447-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234128.373447-1-rosenp@gmail.com>
References: <20261210234128.373447-1-rosenp@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A function reset of a device whose only reset method is "bus" ends up in
pcibios_reset_secondary_bus() on its Root Port. Without a
reset_root_port() callback, that triggers an in-band hot reset through
the emulated bridge (PCIE_CTRL_MASTER_HOT_RESET). Some devices don't
reset fully on a hot reset: the Marvell 88W8864 and 88W8964 Wi-Fi chips
only return to their boot ROM on PERST# or power-on, so once their
firmware has run, the driver can't be bound to them again until the
board is rebooted.

When the port has a reset GPIO, implement reset_root_port() by pulsing
PERST# instead: assert it for 1-2 ms (more than the 100 us Tperst
minimum), release it, wait the same time as at power-up (reset-delay-us,
by default PCI_PM_D3COLD_WAIT), and wait up to a second for the link to
come back. A link that stays down is not a failure (the slot may be
empty): pci_bridge_wait_for_secondary_bus() checks that the device came
back, and the Root Port's config space must be restored either way.
Ports without a reset GPIO keep the hot reset, through
pci_reset_secondary_bus().

With the callback registered, pcibios_reset_secondary_bus() also
restores the Root Port's config space after the reset, on every port.
It saves that state right before the reset, so this restores the
current PCI_COMMAND rather than the one saved at enumeration, which
has memory decoding and bus mastering off.

Factor the reset-delay-us lookup out of mvebu_pcie_powerup() so both
use the same delay.

Tested on a Linksys WRT3200ACM (two 88W8964 radios, PERST# on MPP45 and
MPP46): unbinding and binding mwlwifi again, with mwlwifi calling
pci_reset_function_locked() when the boot ROM doesn't answer, now
reloads the firmware of either radio.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/controller/pci-mvebu.c | 59 +++++++++++++++++++++++++++---
 1 file changed, 53 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/controller/pci-mvebu.c b/drivers/pci/controller/pci-mvebu.c
index 4e9544d61622..6d33ff7247b1 100644
--- a/drivers/pci/controller/pci-mvebu.c
+++ b/drivers/pci/controller/pci-mvebu.c
@@ -14,6 +14,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/init.h>
 #include <linux/irqchip/chained_irq.h>
+#include <linux/iopoll.h>
 #include <linux/irqdomain.h>
 #include <linux/mbus.h>
 #include <linux/slab.h>
@@ -1358,6 +1359,16 @@ static int mvebu_pcie_parse_port(struct mvebu_pcie *pcie,
 	return ret;
 }
 
+/* Time to wait after releasing PERST# before the device is accessed. */
+static unsigned int mvebu_pcie_port_reset_delay_ms(struct mvebu_pcie_port *port)
+{
+	u32 reset_udelay = PCI_PM_D3COLD_WAIT * 1000;
+
+	of_property_read_u32(port->dn, "reset-delay-us", &reset_udelay);
+
+	return reset_udelay / 1000;
+}
+
 /*
  * Power up a PCIe port.  PCIe requires the refclk to be stable for 100µs
  * prior to releasing PERST.  See table 2-4 in section 2.6.2 AC Specifications
@@ -1372,15 +1383,10 @@ static int mvebu_pcie_powerup(struct mvebu_pcie_port *port)
 		return ret;
 
 	if (port->reset_gpio) {
-		u32 reset_udelay = PCI_PM_D3COLD_WAIT * 1000;
-
-		of_property_read_u32(port->dn, "reset-delay-us",
-				     &reset_udelay);
-
 		udelay(100);
 
 		gpiod_set_value_cansleep(port->reset_gpio, 0);
-		msleep(reset_udelay / 1000);
+		msleep(mvebu_pcie_port_reset_delay_ms(port));
 	}
 
 	return 0;
@@ -1397,6 +1403,46 @@ static void mvebu_pcie_powerdown(struct mvebu_pcie_port *port)
 	clk_disable_unprepare(port->clk);
 }
 
+/*
+ * Reset the device below a Root Port. The in-band hot reset that
+ * pci_reset_secondary_bus() triggers through the emulated bridge does not
+ * reset every device (some only return to their boot ROM on PERST#), so
+ * pulse PERST# when the port has a reset GPIO.
+ */
+static int mvebu_pcie_reset_root_port(struct pci_host_bridge *bridge,
+				      struct pci_dev *dev)
+{
+	struct mvebu_pcie *pcie = pci_host_bridge_priv(bridge);
+	struct mvebu_pcie_port *port;
+	bool up;
+
+	port = mvebu_pcie_find_port(pcie, dev->bus, dev->devfn);
+	if (!port)
+		return -ENODEV;
+
+	if (!port->reset_gpio) {
+		pci_reset_secondary_bus(dev);
+		return 0;
+	}
+
+	gpiod_set_value_cansleep(port->reset_gpio, 1);
+	/* PERST# must stay asserted for at least 100 us (Tperst) */
+	usleep_range(1000, 2000);
+	gpiod_set_value_cansleep(port->reset_gpio, 0);
+	msleep(mvebu_pcie_port_reset_delay_ms(port));
+
+	/*
+	 * An empty slot has no link either: leave checking that the device
+	 * came back to pci_bridge_wait_for_secondary_bus(), and report
+	 * success so that the port's config space is restored.
+	 */
+	if (read_poll_timeout(mvebu_pcie_link_up, up, up, 1000,
+			      USEC_PER_SEC, false, port))
+		dev_dbg(&dev->dev, "link down after PERST#\n");
+
+	return 0;
+}
+
 /*
  * devm_of_pci_get_host_bridge_resources() only sets up translatable resources,
  * so we need extra resource setup parsing our special DT properties encoding
@@ -1622,6 +1668,7 @@ static int mvebu_pcie_probe(struct platform_device *pdev)
 	bridge->child_ops = &mvebu_pcie_child_ops;
 	bridge->align_resource = mvebu_pcie_align_resource;
 	bridge->map_irq = mvebu_pcie_map_irq;
+	bridge->reset_root_port = mvebu_pcie_reset_root_port;
 
 	return pci_host_probe(bridge);
 }
-- 
2.56.1


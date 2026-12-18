Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797556115;
	b=AlOwR0W1dbVZyRiV4JxKCRiU7jb0eM+OYZf8LpUnlNMOMVGNwWDM+H5ZmdEncUvder00
	 +g/qkFSCWizd+uO5ZcAz51RQI0s1HynG5vC0NrJsc3gWFu/rlVnftfA4pw4NXcmsh4ghG
	 8imfqKphFUgOpX4VpeQkhJSHRV4fz0p6Hf5plg5u5Poh+W1n26yZ9bmZhHqvkJWjfPIrv
	 kIm4sMK/YXCn6YJcsgHy6Q/CiojCbgWgS7fWPHmhpnhyv9aYcbOQrhKie/e8GKzazKWbc
	 5xedCUui+R2NzoB/Xj6ErCdG4uZMiyPrtXNWDxMh/Vk5mxMSCCGF2/bvVUNG4iix1GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556115;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HoMrzAGjz8lnH7TYuYbXYhWK65llpnAVHoiouqtt3Ic=;
	b=fNjA07xxeMOd16xhh5BZQ7hzO1nssQTnxUCUGL0bhTekZH/jfXpIAFYSdBmSrco7ZbQu
	 hrqzmdFfmWm4jypb3+163kJyJsLTAFXNqPWLoIJBFQVajp0YYB4fLOXXeE/JzLoyGvPek
	 sbM4J+XH/m+lxgfLop9liI+DD6+KreDxEp7bK9Cj0eFtnWvDJa3scME1WLUjaey8YG/nL
	 V6NxvGZvWtT0vNNRgYhDeWVfXd/VzmI7R9O7J5sTv4sioGD3ax/x6df0nm5TlnJlYDyS/
	 cryQ3w+peH2ftz+rsLwmV87KODFG9gyABQo/xDCZsFhVPXc5TcC+hPrU0bhU2BB8yrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hOE/kBQy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0015560A3816;
	Fri, 18 Dec 2026 01:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOE/kBQy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797556114;
	b=bFZRtvH9LBP98aMS+q75BlrO3O4J0+QNC+zuqrbeUNCCoG3Oq3NHyC6e5rw8vWhLV5+N
	 neMVFBlYPThhmFj/urOLadv7Vn/Je3Ne4lthwOkk45+Q4ANaK5YLQup1CYwtchNlAOSYG
	 JxiOrXGzMiuP/vwWs9f5ME/mdR+WQHjVRhUCe5lCylfwxS/v6EcdS8Zy+bFm05XbDzbb4
	 ovl8W/lJEbnylwoqZuYLuXtQdvmXxwARR5/3yunGlamJwFTZca2fo+dGFQr9AOQWhNmKi
	 rno+h49b0ondgtmVxNeHXqvOzyNJ4mDewOp57BCd/6fOQtEUagEK0bxgrx906adyn0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556114;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HoMrzAGjz8lnH7TYuYbXYhWK65llpnAVHoiouqtt3Ic=;
	b=Xu/IVL51OkDJfvhmEhvbHT9/OGVRGEbGogkxznatSsvaSe9x3fHTINlqH8bTVqxjiqNc
	 ZcV54QyNAX5FcjEt2AFVrDpO4JHO/26Cj4FQ6KlHNEWj38b/cfTeZpHPoDlGx8l4OlA4N
	 jc1/NKDnnjeXY3FpxVhl1WcVr7NDqel38xfyZPc5mk/hLy7ggzSKQKlJEmlJg3hy10PYC
	 U3PlR9oMNJTsLEiiZgmvyhS55x414me5VPWBoLTQlsYK6vdRYLrbf1h89BLFEAHe4iYVd
	 A5d5H0RUuU3iuNmEiqhiUHXBGk9Lsylm4KYBLTf/kHBw9rznrmEAJXlgKXRSkqrGNlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 82F6A1F000DB;
	Fri, 18 Dec 2026 01:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556114;
	bh=HoMrzAGjz8lnH7TYuYbXYhWK65llpnAVHoiouqtt3Ic=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hOE/kBQy7T0P35lC0V1lYEJhFeEfxcjOGRhX0uOjyTtl1YN9Hhq5qHxfos0MI7vp0
	 VR+k4djW5T3OLRm3g3oUkGh5zvMB+viambKw2lQG7Wz1GMekrKyiMSsm5gI25xX1Sn
	 OHbXGmyPqxQD79J3+2GPGGYSN7ICuaVZ/HstjAZ0dGlvTKVdO/vx0NH22fzJCe541P
	 qev84udwgDAALV2brc4roRjz3lqWLW8okghtpHS2o8vW/9O0/ays+tP/ptiFTpUaG6
	 zytlG3w1ZeHaFhXMUbnKMIUaLu+Zi19S3aIjNLShyVqlrlUBVEz6eqrj8qrsUD8gXz
	 GSdvecF2t4b0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0176F42251;
	Fri, 18 Dec 2026 01:08:33 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Fri, 18 Dec 2026 01:08:27 +0000
Subject: [PATCH v3 2/2] PCI: rockchip-host: Power the port down even if the
 link does not enter L2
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
Message-Id: <20261218-b4-rockchip-pcie-hib-v3-2-07d30efb6636@iav.lv>
References: <20261218-b4-rockchip-pcie-hib-v3-0-07d30efb6636@iav.lv>
In-Reply-To: <20261218-b4-rockchip-pcie-hib-v3-0-07d30efb6636@iav.lv>
To: Shawn Lin <shawn.lin@rock-chips.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Brian Norris <briannorris@chromium.org>, Anand Moon <linux.amoon@gmail.com>, 
 linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2340; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=CII433FdCcK0RgSUH0Ha61XFR3eGKsa5Q7lM9FPmq+c=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkq7X07ZNRW7k04yBqapWE1pztPYOP860dZQh7pmW+0j
 V+x8ltkRykLgxgXg6yYIsuEQxq3MpZc/evvYf4AZg4rE8gQBi5OAZjI/fMM/ysFr/p9sPgQcfso
 h7yf3ubAFs1/ipo3fhc+nsbinBTNGcLI8NCJTTH6KQdr//Opj9yYrKv/pLMVb7gZepn70Ub3A02
 sTAA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

rockchip_pcie_suspend_noirq() aborts the sleep if the link does not
enter L2 within 5 s of PME_Turn_Off. PCIe r7.0, sec 5.3.3.2.1 recommends
going on with the power-down even if a device does not answer, and
dw_pcie_suspend_noirq() does so.

Warn and power the port down anyway.

Fixes: 013dd3d5e183 ("PCI: rockchip: Add system PM support")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/pci/controller/pcie-rockchip-host.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/pci/controller/pcie-rockchip-host.c b/drivers/pci/controller/pcie-rockchip-host.c
index bc55c50dc381..fe757b102778 100644
--- a/drivers/pci/controller/pcie-rockchip-host.c
+++ b/drivers/pci/controller/pcie-rockchip-host.c
@@ -826,7 +826,7 @@ static int rockchip_pcie_cfg_atu(struct rockchip_pcie *rockchip)
 	return err;
 }
 
-static int rockchip_pcie_wait_l2(struct rockchip_pcie *rockchip)
+static void rockchip_pcie_wait_l2(struct rockchip_pcie *rockchip)
 {
 	u32 value;
 	int err;
@@ -838,12 +838,9 @@ static int rockchip_pcie_wait_l2(struct rockchip_pcie *rockchip)
 	err = readl_poll_timeout(rockchip->apb_base + PCIE_CLIENT_DEBUG_OUT_0,
 				 value, PCIE_LINK_IS_L2(value), 20,
 				 jiffies_to_usecs(5 * HZ));
-	if (err) {
-		dev_err(rockchip->dev, "PCIe link enter L2 timeout!\n");
-		return err;
-	}
-
-	return 0;
+	/* PCIe r7.0, sec 5.3.3.2.1: power down even without PME_TO_Ack */
+	if (err)
+		dev_warn(rockchip->dev, "PCIe link enter L2 timeout!\n");
 }
 
 static void rockchip_pcie_power_down(struct rockchip_pcie *rockchip)
@@ -868,7 +865,6 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
 	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
 	struct pci_host_bridge *bridge = pci_host_bridge_from_priv(rockchip);
 	bool pme_capable = false;
-	int ret;
 
 	if (rockchip->powered_down)
 		return 0;
@@ -888,11 +884,7 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
 			    PCIE_CLIENT_INT_CLI, PCIE_CLIENT_INT_MASK);
 	rockchip_pcie_write(rockchip, (u32)PCIE_CORE_INT, PCIE_CORE_INT_MASK);
 
-	ret = rockchip_pcie_wait_l2(rockchip);
-	if (ret) {
-		rockchip_pcie_enable_interrupts(rockchip);
-		return ret;
-	}
+	rockchip_pcie_wait_l2(rockchip);
 
 	rockchip_pcie_power_down(rockchip);
 

-- 
2.53.0



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797063593;
	b=lUOSOp7RRkqqTTjRfq+n8lA+TsR528Le5TARuq95ED2I2G4uPDFQ6c/AKJR8MR8mY5/F
	 qYzfL3x6ZLwDcc8JkLpHRubp1CY88ehGZYk+x+SvXExcxPDnX7rHwfxcp7C5SisOVhtX7
	 YABddOL0u/RgFniH0uwQMzb8/QzVibXLGpbAne4iE2ukO/46/OSSOIl+q/1lyKmAx/uGi
	 kv51QBFtRcUZDUtJU4OehLOwfeUIkFtugG7jXzFe4p59MypPacJMtZPznK4UaBeZNJkLW
	 5pvq/N/K3qUJ6+r3VeBTGHiUrVA/fD7NzcPf7thJupXpdsvVnV2hVUPn3xqdE/fQTVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063593;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SiefS1ELokiey6gVzyQez82YzRRax5RKEXG5OJzUZZQ=;
	b=JUNh2gfjhH5hvbxLuy5sH3mqhJvtEvxxixOZST4xjJOJSHRx3VPTxrMaITcLVcR5uGwy
	 VFjdTk0gvnB/5zIusJP/Zca/U3zWoUmRDOumUGNslf8JHOfbI8BLH1+g3bfWtuURsyUaB
	 LYJlJvC1ED+iQYPQFNIf3PIsxh2rLI60VQbTHAK7RAR8KaWlg0DmL4g0Jef9RCv1OYkhQ
	 8wSW3Srssob4k6inOoaSWpq9f3xXKROPg9U4fcXNnQhpJyGr7YYGmdlDozHmao266DPCZ
	 pVVomQIf3aZfA1BQVipAFjLX2rfR0SSnBAME3GTqyYIIlm/85cAafTpzPfGQxzP4QbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xfdhdsn+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4195E606A335;
	Sat, 12 Dec 2026 08:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xfdhdsn+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797063593;
	b=A7udBm2kLJogIYTsoaQI60AZ0J+AZQFbpT9PFY89Vcfqt5ifx5907/twTyVxzk0sQ6fo
	 +pg7ROqHzWU7AWFe6zDKQvhywbrHAOfD6L2FaveKuWhsR61GZ/G2+PaSweWRsjVvsozSf
	 U5aEFL9zJ48nFaTUJvHfpLVyvgqWWydG+s9nOFMi609gpndYI21D7reTCc90oD+8hKKG1
	 gKoRCHAxJgiY4jEi6DC5Ni0QrQQD2gx2t6uttPI19lc6ijZrbYyhohla3vKQ6gmKsf1TX
	 4ze1ZVr1H82eWgK7SW3uNQ3gz9lHx6Osx3aTGviicPVEE/rrHm9cRMW/D56g9fCuWug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797063593;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SiefS1ELokiey6gVzyQez82YzRRax5RKEXG5OJzUZZQ=;
	b=MM+ozTjM6EmKzIJHKEC1f264CjNY3sFtuugxoD1CdFgCIQ4D4ALVhI9KDk1IvxRW7Gpm
	 rg3XHbIIFZqNNUleYTReYi9ZylHjx6HpkTbbEBPjmbieKr2lVpPbAJpDWl9vrjMqgOV8S
	 pq/mnNzFjpCbk92QfjsVdzaG+YOEjI5q/uR2Ig0ieJ6ClhT2w4wpFBHpLqnpXR4NxwYj6
	 50VwGpUa3j/gWZNPga1gBeYlKNjuBczhAF3EgPRbQWdxD+tDePVrIcMZX3CyhvDj6WxgT
	 1q0Lv3C4zFCGdDJNX36ki29yCJIR5Q1/Pq+10aGcUfmQaprtmtNqdQRixIN4qMJX20A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C0DAE1F01564;
	Sat, 12 Dec 2026 08:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063593;
	bh=SiefS1ELokiey6gVzyQez82YzRRax5RKEXG5OJzUZZQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xfdhdsn+dkgfwa5a04nZE6loEne9Kvdk9Wbv4ixQ5sdOmFCICWV0oy26NVmsabwS5
	 4gZz48nQHHnyV1vEBDr1KFXtBeA8axq+6zqcIV6h/fDPxNndZfoVPZQnTUyHjwr/4s
	 nc/MdWLLgl/Nb++tVbOYyu1ds/fgxGA56c45mydEZeMlybnzBJXQpWahN4h0FQ2lSz
	 IpFlqnaIfy33HlY2jMYe7U6Evs8r5BfBJ8BNmQFWrg8zUXDReTlnD3gRTsh8Sj51uf
	 +t184hXkY0BOAgNIJTwTBDqKEPSHc0vyA5/7Iqhe0kJdXfCsmi90+MyeRsKWl8lWFH
	 mlHq8kqVPTx0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B3A152D3F;
	Sat, 12 Dec 2026 08:19:51 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:19:50 +0300
Subject: [PATCH v5 2/7] PCI: dwc: Allow a host to reuse a configured link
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
Message-Id: <20261212-b4-cs7542-pcie-v5-2-896fa694d6f6@gmail.com>
References: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
In-Reply-To: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797063589; l=3472;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=94agvtKvSEfQXa+XUMgtzv1W79mAf+uFe09ngsc0EHg=;
 b=99zBuusNcoDnjp3MoKujNBENVFLQN7bulJsLlXRAskA06xha3G9AQtKiHahdj6lZdEOgzJvnh
 Jfl6DumyAFKCjL7QmAx8Ig85LKz4JPOnroZhSJ3++J1Suaf66tdvZwg
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

A Root Port can outlive its software bus when the endpoint shares a
reset with devices on other controllers. Reprogramming the width and
speed or retraining that link can leave the endpoint inaccessible.

Let host drivers explicitly opt in to keeping the existing link
settings while rebuilding windows and interrupt routing. Require the
link to be up before scanning. Keep the usual training and timeout
policy for all other hosts.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 26 ++++++++++++++++-------
 drivers/pci/controller/dwc/pcie-designware.h      |  2 ++
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 1d076bb62783..00ae5215f493 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -656,17 +656,23 @@ int dw_pcie_host_init(struct dw_pcie_rp *pp)
 		goto err_remove_edma;
 
 	if (!dw_pcie_link_up(pci)) {
+		if (pp->link_preconfigured) {
+			ret = -ENOLINK;
+			goto err_remove_edma;
+		}
+
 		ret = dw_pcie_start_link(pci);
 		if (ret)
 			goto err_remove_edma;
 	}
 
 	/*
-	 * Only fail on timeout error. Other errors indicate the device may
-	 * become available later, so continue without failing.
+	 * Normally only fail on timeout. Other errors indicate the device may
+	 * become available later, so continue without failing. A retained
+	 * link must already be up before scanning the bus.
 	 */
 	ret = dw_pcie_wait_for_link(pci);
-	if (ret == -ETIMEDOUT)
+	if (ret == -ETIMEDOUT || (ret && pp->link_preconfigured))
 		goto err_stop_link;
 
 	ret = pci_host_probe(bridge);
@@ -1133,7 +1139,8 @@ int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
 	 */
 	dw_pcie_dbi_ro_wr_en(pci);
 
-	dw_pcie_setup(pci);
+	if (!pp->link_preconfigured)
+		dw_pcie_setup(pci);
 
 	dw_pcie_msi_init(pp);
 
@@ -1162,7 +1169,8 @@ int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
 
 	dw_pcie_hide_unsupported_l1ss(pci);
 
-	dw_pcie_config_presets(pp);
+	if (!pp->link_preconfigured)
+		dw_pcie_config_presets(pp);
 	/*
 	 * If the platform provides its own child bus config accesses, it means
 	 * the platform uses its own address translation component rather than
@@ -1179,9 +1187,11 @@ int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
 	/* Program correct class for RC */
 	dw_pcie_writew_dbi(pci, PCI_CLASS_DEVICE, PCI_CLASS_BRIDGE_PCI);
 
-	val = dw_pcie_readl_dbi(pci, LINK_WIDTH_SPEED_CTRL);
-	val |= SPEED_CHANGE;
-	dw_pcie_writel_dbi(pci, LINK_WIDTH_SPEED_CTRL, val);
+	if (!pp->link_preconfigured) {
+		val = dw_pcie_readl_dbi(pci, LINK_WIDTH_SPEED_CTRL);
+		val |= SPEED_CHANGE;
+		dw_pcie_writel_dbi(pci, LINK_WIDTH_SPEED_CTRL, val);
+	}
 
 	dw_pcie_dbi_ro_wr_dis(pci);
 
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index 6d788aa00011..279787049e37 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -443,6 +443,8 @@ struct dw_pcie_rp {
 	bool			use_imsi_rx:1;
 	bool			keep_rp_msi_en:1;
 	bool			cfg0_io_shared:1;
+	/* Register a host on a live link without reprogramming link settings. */
+	bool			link_preconfigured:1;
 	u64			cfg0_base;
 	void __iomem		*va_cfg0_base;
 	u32			cfg0_size;

-- 
2.53.0



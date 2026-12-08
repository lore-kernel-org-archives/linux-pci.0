Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760982;
	b=ouYEq5+AYBCTvSKWSjbbSSH8n5w/eB+9QJ2FrwoUX42BhMbNGMWjRDpl/fDaa3j1IYTQ
	 xbYN2Vi5erLxXjkVjXyRV5yuERTogYJKztAgOEEtLvhrBuwE7CswHrijXaSLuqODQ9Zyl
	 L+fzkIa53WhbJoi3WnfTMNVf2mE/GGtoxDD9AjJdhYxVmOAlp2MtGG4ZZjDuEqVXOi0NK
	 xiCOKR7pler9WqA/RYLTMeYRmLwlAhT2keZxQK2WY181R4p7IK2X4irHBOb2HBd7HTS44
	 bwPvCEMNXt7nBC2M9TH+4xEC6SAZHe0+B+hzBzUgkNNSxWA98m4PC59FRle0N2q0nkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VNBIX+Rn7DrUk3tlHJx7lmeLRfOHEIHHnc/BWNRGuu8=;
	b=r+bvaeKiMYN8MqsCTiZTdZxTpMlxmC5IHErLDD5l7mYGQX2IhHTAGuz2qQUg6tE7pKcP
	 Ro/YbMR8xT41GllKrs6VrNUUPU9smBibRQkMKOq/HOUthIhvBbMrQh9QEfnErFM59T/y6
	 jc65ludxMGC0rZfsqEK6eHerw5KarnhNhoxaBQEGuVX1xNoa++qL6MgmF8KfOUrserys9
	 AIMn9afwWhRJtyj15OeDVUGf1EdZnTNghtaM0dSt3XSWUymv56pZIElER+ByoRZRjIKDq
	 sizIMrT4knEyKsaruGcCLwchccwDjUpTWYDyAbO6MQaH9B8IOIWWJN5DfpEP4w04K6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYVj1D5r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65591606A31D;
	Tue,  8 Dec 2026 20:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYVj1D5r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8D01F0092B;
	Tue,  8 Dec 2026 20:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760981;
	bh=VNBIX+Rn7DrUk3tlHJx7lmeLRfOHEIHHnc/BWNRGuu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LYVj1D5rwcE7ydA/AoOgwcmdCPyuhKwBg5yPCzUlqThl860lu2NO5yAJOP3c+Vm6Y
	 e5779A5pSzehNxtdmrWGogpkuwMuXFMmabVeNCVRQr4iLh9k3q8wmXM3e7TXoJ6j2v
	 RyeSXpILgBLayZ64znv93l4iWXgRyJqF88457tzwK5CEXEGkgzHVeOvVFWS7kM1BS8
	 RxumXV9HaJtmU9na+QHvT9MzzgpEqoowXinxKWVkF+QnNigsYy60XOF+458NSzi0ni
	 CUKSiTSdt0Z2Pkmx0UnVWI50xYW7xaDL8hUDsdaq266wBDR0ZlhwvfplKjz6R+MJz9
	 lMnqsU+171ArQ==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	p.zabel@pengutronix.de
Cc: claudiu.beznea@tuxon.dev,
	linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH v2 1/7] PCI: rzg3s-host: Track the controller suspend state
Date: Tue,  8 Dec 2026 22:15:59 +0200
Message-ID: <20261208201605.4099948-2-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
References: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

When rzg3s_pcie_resume_noirq() fails, its error path leaves the
controller powered off, with the runtime PM usage count dropped, the
reference clock disabled and the resets asserted. The PM core does not
track resume failures, so it calls rzg3s_pcie_suspend_noirq() again on
the next system suspend. This drops the runtime PM usage count a second
time, triggering "Runtime PM usage count underflow!" and failing the
suspend with -EINVAL. Had it not failed, the suspend path would also
disable the reference clock and assert the shared resets again,
unbalancing their reference counts.

Add a flag to track whether the controller is suspended, set on a
successful suspend and cleared only on a successful resume. This is a
preparatory patch for the upcoming fixes, which use it to skip the
suspend sequence and avoid unbalancing the refcounted resources.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---

Changes in v2:
- none, this patch is new; was added as a result of Sashiko review

 drivers/pci/controller/pcie-rzg3s-host.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 2c2ee9d4d324..bef8e625770d 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -326,6 +326,7 @@ struct rzg3s_pcie_port {
  * @intx_irqs: INTx interrupts
  * @max_link_speed: maximum supported link speed
  * @controller_id: PCIe controller identifier, used for System Controller access
+ * @suspended: true if the controller was suspended
  * @num_lanes: The number of lanes
  */
 struct rzg3s_pcie_host {
@@ -343,6 +344,7 @@ struct rzg3s_pcie_host {
 	int intx_irqs[PCI_NUM_INTX];
 	int max_link_speed;
 	enum rzg3s_pcie_controller_id controller_id;
+	bool suspended;
 	u8 num_lanes;
 };
 
@@ -1944,6 +1946,9 @@ static int rzg3s_pcie_suspend_noirq(struct device *dev)
 	struct rzg3s_sysc *sysc = host->sysc;
 	int ret;
 
+	if (host->suspended)
+		return 0;
+
 	ret = pm_runtime_put_sync(dev);
 	if (ret)
 		return ret;
@@ -1964,6 +1969,8 @@ static int rzg3s_pcie_suspend_noirq(struct device *dev)
 	if (ret)
 		goto power_resets_restore;
 
+	host->suspended = true;
+
 	return 0;
 
 	/* Restore the previous state if any error happens */
@@ -2018,6 +2025,8 @@ static int rzg3s_pcie_resume_noirq(struct device *dev)
 	if (ret)
 		goto rpm_put;
 
+	host->suspended = false;
+
 	return 0;
 
 	/*
-- 
2.43.0


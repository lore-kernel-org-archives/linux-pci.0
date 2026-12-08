Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760989;
	b=ebjT++DrBg/megoLlwv005/w6nBSHqpGJRoiXiF/G7gj/gchEZVUJzfFnXA+aPh0BVE5
	 VD7YsBVXtcK7REECN0n9LI6IIjldK3cb+USwhSgVY4Ja65BhSaSL4iU3YOXFoTekWh+cs
	 w3Zy7y8s1CUNoyunDtENWjWpJ9ASTA7Ge0RJ0jV8R9PUOvdfkF7D3ING6otAb2BMUn34D
	 NMmHPXddbmuqoBXJPwmlfkZTeJFH/9aF8ix4x7yHw8KEMw5l7R61F67ZpqD6s3n04KW0l
	 zeXf204q/qyUnnDCvWwFyaQcFBFDjbZhbzBd4zZPrhuEjfjTS6yalgzsOjHa5nEmR5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=apEhFXihjUlRETfjVRyezGHwPWDztxDGQjhsW6E5By4=;
	b=KqHVu+QSZ4XsUBKBxX59V6AHf/t391A4szq44fVQOrYPT1Dd7j4lG7NfBa2Qn3Ws9i2F
	 WS/jRnDCOTuUxSw2Ek/bGmdkQ/kcbhTRsvZPNJP/GqvfAW38Taz9Tj3f7UXTtzB4VT3eo
	 fZDKh4YsR9arOxJCL7E7+VcZCQGecIQ3YWIeXBbF1e654IVxnQSUS20tb7OC5/zwv0BAE
	 +U06Pf1xWkhfpZuj3IdgkJHNgAML1Nte7AWlZkqNGBxXO4Z8c1g9y6wvsm1ae0+An8fPb
	 jHbpXCgydJVLgbMaMYXQ4VeCQ23ioJFJPB8iLGUZLcPztzmPpmfgQYfgPE6Be/i3F6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCk3w9yv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB908606A31D;
	Tue,  8 Dec 2026 20:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCk3w9yv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80D601F00A04;
	Tue,  8 Dec 2026 20:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760989;
	bh=apEhFXihjUlRETfjVRyezGHwPWDztxDGQjhsW6E5By4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XCk3w9yvZinOptkNM5CObeN44X4nTYkSETrpcvOxQm7YV3UgjBpRLVsw0S9UaQwLG
	 LFitbhcWaRnFNYxV3fOIzGGoEToorNJ/lEuzq6bOZLjVnkai6WqNJ0KH3Z+A3FMOcc
	 D/aAAnAPeA0VJ3hL3qhTLZBbGGegWqgXaHMWv20YaKZHQ7tLdZQqlIzbCtcUsnE8n/
	 7fmvyEXhweYuCKCtsSnKJtRwXaOznpft57mVUoqztBfXXA8+DMU9FOyahGT39che8Z
	 F42+Sy2rxyMsJDfeIAltPJX/+gIbbm1WxlfUHp5Fp4uG6MzOjV7htklcHFrCcV4J64
	 HVT5sTNrknpWw==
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
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	stable@vger.kernel.org,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH v2 3/7] PCI: rzg3s-host: Fix runtime PM handling in the NOIRQ suspend/resume phase
Date: Tue,  8 Dec 2026 22:16:01 +0200
Message-ID: <20261208201605.4099948-4-claudiu.beznea@kernel.org>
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

The runtime PM documentation states the following:
- During system suspend, pm_runtime_get_noresume() is called for every
  device right before executing the subsystem-level .prepare() callback
  (in device_prepare()). In addition, the PM core disables runtime PM for
  every device right before executing the subsystem-level .suspend_late()
  callback (in device_suspend_late()).
- During system resume, pm_runtime_enable() is called for every device
  right after executing the subsystem-level .resume_early() callback (in
  device_resume_early()), and pm_runtime_put() is called right after
  executing the subsystem-level .complete() callback (in
  device_complete()).

The driver's .suspend_noirq() callback is invoked after .suspend_late(),
while .resume_noirq() is invoked before .resume_early().

If:
- the device is not part of the wake-up path, and
- its runtime PM status is not RPM_SUSPENDED,
the generic power domain .suspend_noirq()/.resume_noirq() callbacks
(genpd_suspend_noirq()/genpd_resume_noirq()) invoke the driver's
.suspend_noirq()/.resume_noirq() callbacks and call
genpd_stop_dev()/genpd_start_dev() after and before them, respectively.

Calling genpd_stop_dev()/genpd_start_dev() allows devices whose power is
controlled by generic power domains to be powered off and on during
system suspend and resume, even though their runtime PM usage count does
not reach zero.

Since the runtime PM usage count is incremented in device_prepare() and
decremented in device_complete(), runtime PM operations performed from
the driver's .suspend_noirq()/.resume_noirq() callbacks are no-ops. The
actual power transitions are handled by the generic power domain
.suspend_noirq()/.resume_noirq() callbacks.

Moreover, attempting to runtime resume a device while runtime PM is
disabled may return -EACCES. This may cause system resume to fail when
resuming after a failed Root Port reset, as described in a subsequent
patch adding hot-plug support.

Remove the runtime PM calls from the driver's
.suspend_noirq()/.resume_noirq() callbacks and rely on the generic power
domain callbacks to power the device off and on.

Fixes: 7ef502fb35b2 ("PCI: Add Renesas RZ/G3S host controller driver")
Cc: stable@vger.kernel.org
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---

Changes in v2:
- adjusted patch description and the GENPD specific comment in
  rzg3s_pcie_resume_noirq()

Changes since [1]:
- collected tags

[1] https://lore.kernel.org/all/20261019065025.2146539-1-claudiu.beznea@kernel.org

 drivers/pci/controller/pcie-rzg3s-host.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index c86d9f64acf1..f6f9b46937fe 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -1962,21 +1962,20 @@ static int rzg3s_pcie_suspend_noirq(struct device *dev)
 	if (ret)
 		goto config_reinit;
 
-	ret = pm_runtime_put_sync(dev);
-	if (ret)
-		goto power_resets_restore;
+	/*
+	 * Since the power domain's genpd_suspend_noirq() will disable clocks,
+	 * there is no need to manually invoke runtime PM API here.
+	 */
 
 	ret = rzg3s_sysc_config_func(sysc, RZG3S_SYSC_FUNC_ID_RST_RSM_B, 0);
 	if (ret)
-		goto rpm_resume;
+		goto power_resets_restore;
 
 	host->suspended = true;
 
 	return 0;
 
 	/* Restore the previous state if any error happens */
-rpm_resume:
-	pm_runtime_resume_and_get(dev);
 power_resets_restore:
 	reset_control_bulk_deassert(data->num_power_resets,
 				    host->power_resets);
@@ -2014,13 +2013,14 @@ static int rzg3s_pcie_resume_noirq(struct device *dev)
 			goto assert_rst_rsm_b;
 	}
 
-	ret = pm_runtime_resume_and_get(dev);
-	if (ret)
-		goto assert_rst_rsm_b;
+	/*
+	 * Since the power domain's genpd_resume_noirq() already enabled
+	 * clocks, there is no need to manually invoke runtime PM API here.
+	 */
 
 	ret = rzg3s_pcie_power_resets_deassert(host);
 	if (ret)
-		goto rpm_put;
+		goto assert_rst_rsm_b;
 
 	ret = rzg3s_pcie_host_setup(host, rzg3s_pcie_msi_hw_setup,
 				    rzg3s_pcie_msi_hw_teardown);
@@ -2038,8 +2038,6 @@ static int rzg3s_pcie_resume_noirq(struct device *dev)
 assert_power_resets:
 	reset_control_bulk_assert(data->num_power_resets,
 				  host->power_resets);
-rpm_put:
-	pm_runtime_put_sync(dev);
 assert_rst_rsm_b:
 	rzg3s_sysc_config_func(sysc, RZG3S_SYSC_FUNC_ID_RST_RSM_B, 0);
 	return ret;
-- 
2.43.0


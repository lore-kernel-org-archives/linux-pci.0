Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959905;
	b=EMZEMkmIDXs2X9//hUSJrH4BLmxbP88ait6vhtb+KJFOrOGLx16x4ojI3eKU5ruiNlZT
	 WXzWtEDmAcor+Ckz1VvF3cPyGciLWvIu+ylvzm8w3HXYqdZi3uHSTFdsHJTSEowMkGBRJ
	 7rYXyL5uHCDHN4acQI3jYn7KbpPQxhr6uwT9ZaLpWy1Qa7N6aVi8dyFaZyyS+s+efoDu/
	 geW5VAqfoYyw+rxMmjZhj1770819vT9SfyKGQm01DJeMlzdIF7lHJ82a7abU5R7/vyHlZ
	 JaUj+JAYfq/Tp+Z22kCcSiO2gOgdn3sIdtv2faSWPe7LRGe2Ya9miRJmZiQ9vNx3mrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959905;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=38mkc4OuisHrImB4aHNUYRxZoS9zoo4oC0VbWVVncK0=;
	b=LxXj+zETYvb9KOjKD7DrH3gRsAP/5B66vS0qap/gCzD0nFUWL4zAnPH48j8fyaATd1uB
	 UD55qyDypuSun/9Kuju1DlYb9HshzqCGKrSQoIO51c9Agtdm+YgAf9kVFs2y3EitFbCvN
	 sxS58JENaD6tw1c4rQs/kjRVvVNaiTJO+nDwMwDHB6qFJBRbTdsmjo994Bq3IfXhFp4N/
	 9OgIv69kX0jIW0W3EmVZzM4WtZb+krt8Mu+SO6n7PtUTsibB0FXb37FHNFpF7SKbs9GW2
	 pgcNjm97xbSCKhMfR+A4Xbjupw1tPwE4OGQAlg/Oxifao+5me/wCNzIYd6MU6e3o6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=shDHVbee;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96001606A329;
	Sun, 29 Nov 2026 13:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96001606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=shDHVbee
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959899; bh=38mkc4OuisHrImB4aHNUYRxZoS9zoo4oC0VbWVVncK0=;
	h=From:To:Cc:Subject:Date;
	b=shDHVbeezcAd0k9LclKbEvYMBbhBb0ifYCn2s78g0rbXRgroEFSUgJHayvYsxZHCE
	 Ie7ZcSkhQgP3lhcJyrNkQun/WQDXCdIHWwUFqkmx4syoewDou6KouXDTQaDcDtER1q
	 PYCHgL/FrOPKTzACUsgiBI1J6y7hu1Mp/j2V2YPE=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id B3720EC3; Sun, 29 Nov 2026 21:44:55 +0800
X-QQ-mid: xmsmtpt1795959895t8bfisi2j
Message-ID: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznCBa1KHWt1RcveI0I6TyKXjhBYywKDFFeXkrrZTSQ8JzUTmd7SE
	 SJdd8JI32Sitbaq/oxBAyL3powfPrko22IBTB7wwHc4eKp/YB4ib5hYbrPaNNHiQmdTmGG5JXZYo
	 itEhA1KV5LvWm6pZkwflKbeMU3XK6J1qZwhWDh4PmNhh/+W1Vm9DMMalLD+uL1ETXdPkX+noPd6K
	 75expFrMGal89nrNPgRL20RuBz5g9qzuRMscPR1BLMoqLwSUkd9acNdWRJqPKBFcHy/4kHD6niuh
	 YQ8C/ZM5tmml/kFylJPBP7DE0sje1w+q7iCtu8CnyGpwKPqUIkzZQlTtSPiQfyZX9PEU29wJKCe9
	 gnBPyFFuIKUO8s0HHj/oYGqDOzCmEtYHdPiwxKHgj5HV8jr3ZcWEQ7j0HyOSwjXQaSyz6ifgTU+Y
	 8QmqHyQR5kfCv0nWfl0yVbbI7V0chFUxOML1aRzzOpPfW1SinQyisd/4v1jFEIuclogY5vHumFot
	 vSSjesbPUl7FokMpQQ+av0ST+S6SGloN3lVd7Hq27km3ClupM33IF8DzDb8ds+yfGWbUTt6gVHRM
	 Wklg7u2k/1syPt5/PoFppP4JZwm112fac7In9Kr7ATo7Zbmvz8wbacuH8eedIviCNB5XvZo68Qaz
	 AI4mdpvnurkGxyj6cUL3+fJKGpMekS5X8qivP3xeuaJeXn/zCGoKtiutV8Xm8B1nf1gbUZa4Ihwz
	 E2k11Jij6VpIIP4YnaMkEB6TO+uwsSXfsCENmfKeC01cZaaYy15SQyCfR6ZGMpcFmCMww/dXBG/r
	 TpGqAhx/wpGFjAviA1zGWi/W6BXpibbJsuXUZjBLfqhdp79RYEvgDpkdOpzJZL9yPGY552AQ0p3s
	 e0GINDmpmFqkyGk9VXjmueQ9o6QEKNEPAjGTDfLaH4DCl3oR26u92uNcnhD2e67djCyxjqmz9aoS
	 0nu6MDIvywszYNkm7JXqS0mxFKBSUuaoD+s8OsnrWY2DTlbYhe7PJ6JswePHcJxEmGj/mOvE5FtJ
	 6+HURVmpnrlN2XAPDMIUWgTOEtS8ciJdZ4aAEuTlMogPjP4NfOEGhs+bKuUxifj4nqhUtn8g==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jiawen Liu <1298662399@qq.com>
To: Conor Dooley <conor.dooley@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] PCI: microchip: handle clock cleanup registration failures
Date: Sun, 29 Nov 2026 17:44:54 +0400
X-OQ-MSGID: <20261129134454.1613957-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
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

mc_pcie_init_clk() enables a FIC clock and registers a devres action to
disable it. If registering that action fails, the reset helper disables
the clock immediately, but the ignored error makes mc_pcie_init_clk()
return a valid clock pointer. Probe can then continue without retaining
the required clock enable.

Return the registration error before proceeding with PCI host setup.

Fixes: 6f15a9c9f941 ("PCI: microchip: Add Microchip PolarFire PCIe controller driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/pci/controller/plda/pcie-microchip-host.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/plda/pcie-microchip-host.c b/drivers/pci/controller/plda/pcie-microchip-host.c
index ae26afbb73dd0..c118eef73d60a 100644
--- a/drivers/pci/controller/plda/pcie-microchip-host.c
+++ b/drivers/pci/controller/plda/pcie-microchip-host.c
@@ -521,7 +521,9 @@ static inline struct clk *mc_pcie_init_clk(struct device *dev, const char *id)
 	if (ret)
 		return ERR_PTR(ret);
 
-	devm_add_action_or_reset(dev, mc_pcie_deinit_clk, clk);
+	ret = devm_add_action_or_reset(dev, mc_pcie_deinit_clk, clk);
+	if (ret)
+		return ERR_PTR(ret);
 
 	return clk;
 }
-- 
2.34.1


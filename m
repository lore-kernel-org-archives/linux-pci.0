Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261429;
	b=wNwzwwKvd3/fOzHTE+oLfPyf3wti4Tq4J0ScqACvCRo5vMlutcRDs2O7iiBMoQqxUEqU
	 wXJ7v5mKOSRSlEn56CbcUhKWayd2FHdgR3/OiXdtTDleLw6lTJLvo7+wq6T0LlGSnRKbM
	 BQaE8BWEmktRppO0AbSMD+eUPLgaEp/O8ThwHdOx+4aZsEOPDqayEFeN81pdrOu5C3hUT
	 u/iFaaFt3hjrrL9yzF9my6NYwOQ7Pg9SprDwL1+aFuT4nWwXx1o+PpEVQfdND8XI/n06Z
	 03mtlYzy3UAqyTRaYxzzAUDp0nsHqsLsragKvit4+nzThv+Owj/1mWhcI6AuwDoK/fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261429;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GomO6JoQdG9y2V96E3JMPSGVu5ozw7dPYscxUH6Kdzw=;
	b=RjVoJcoGvjEzFpjSenT9SABgKYnbmm0nn5JtzIZT/Al/7W+Z2kKeKGlsrgBMYORgG5AI
	 AK/crwKLKQ5csa6HV2/TFaggoBQsYfkml/i5dFPw8vNLV9sbRD5OT3dfIT6+047W1PXKh
	 4SU3ILY2eWNzQzdp8DLAhW6E72k7zWC/hDUvetU733nRzNlUnRmzo+NzHywEefDs1XAgM
	 SOu/1gScMX3CV/9F59lUSRW6fBjpz5oGyXR/FABBUkV/qTMDfbFWrFKkTk8Qv8Qj/246v
	 Bml+4POJN0PXZIIquS5E8CAn7cg8BzjsFXsjgNnx8QAIcBz97JwHfVyWqrTA1sQZ4HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H70324Z7;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B112A606A31A;
	Sat, 26 Dec 2026 05:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B112A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H70324Z7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Go
	mO6JoQdG9y2V96E3JMPSGVu5ozw7dPYscxUH6Kdzw=; b=H70324Z7qtHysitvQ/
	EA6XMkkNU/omFkSfxxdbr9itcmlD51DGdPZ4/wsPQ9bhPk/h75st6nDQyf8Mu7Sa
	M97jROHZd9Gd73FuCjJecu7L5/DHIY24j5KutwLvhbcySXGlObOF0tfsoo0aZ+Dj
	zjc6FOhHEd9tiuHN3yZgOENIY=
Received: from niu-virtual-machine.. (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3n+t7Si9rbMFIQw--.11765S2;
	Sat, 26 Dec 2026 13:03:01 +0800 (CST)
From: niu xiaolong <n482525715@163.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-pci@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	niu xiaolong <n482525715@163.com>
Subject: [PATCH] PCI: dw-rockchip: Don't fail suspend if L23 ready times out
Date: Sat, 26 Dec 2026 13:02:49 +0800
Message-Id: <20261226050249.3565-1-n482525715@163.com>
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
X-CM-TRANSID:_____wD3n+t7Si9rbMFIQw--.11765S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF15Kr47Kr4kWw1DCr1DGFg_yoW8ZF48pa
	98ArW2yrWUKF4Svr1vka1vvFyfuF9Iv3yDAa4kG342vasIqr1rKry5tFySqr1ftr4rC34j
	kr4qga4DAFsxAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piA9N3UUUUU=
X-CM-SenderInfo: rquyjkysvxiki6rwjhhfrp/xtbC4AVavGsvSoXAzQAA3F

Commit 659ec6aafb18 ("PCI: dwc: Fail system suspend if driver PME_Turn_Off
fails") made .pme_turn_off() return an error that aborts system suspend.
Its commit log says that Rockchip only returns an error when PME_Turn_Off
could not be sent, and that the PME_TO_Ack and L23 ready timeouts remain
non-fatal.

The code doesn't do that. rockchip_pcie_pme_turn_off() ends with "return
ret", where ret is the result of polling for L23 ready. If an endpoint does
not get there in time, -ETIMEDOUT is returned and the whole system suspend
is aborted.

Return 0 once PME_Turn_Off has been sent, as documented. This also matches
dw_pcie_suspend_noirq(), which only warns if the link doesn't enter L2.

Fixes: 659ec6aafb18 ("PCI: dwc: Fail system suspend if driver PME_Turn_Off fails")
Signed-off-by: niu xiaolong <n482525715@163.com>
---
Tested on an RK3568 board with an NVMe SSD (Gen3 x2), using pm_test=platform
and a test-only hack that forces the L23 ready poll result to -ETIMEDOUT:
without this patch suspend is aborted with -110, with it suspend and resume
complete and the SSD is still readable. The timeout was injected; it was not
seen naturally on this board.

An AI coding assistant was used to find this bug, write the fix and commit
message, and run the tests.

 drivers/pci/controller/dwc/pcie-dw-rockchip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
index fbcd89864..246e9ae81 100644
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@ -500,7 +500,7 @@ static int rockchip_pcie_pme_turn_off(struct dw_pcie_rp *pp)
 	if (ret)
 		dev_err(dev, "Failed to get ready to enter L23 message\n");
 
-	return ret;
+	return 0;
 }
 
 static const struct dw_pcie_host_ops rockchip_pcie_host_ops = {

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3


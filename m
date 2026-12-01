Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152584;
	b=2OGv/vNeWwDxhP7MJEjrwwGoR8KWt3tRuy51OZbHREb+zjtZ78hgG7kW6y4LlyM3v6RM
	 Tx+KCNGwyUL8nlhIij6ELvgYh5jZxdHqVNke99JgFFt88s5oZ73OBE5MTAcjWXGcjdH3o
	 3njrQ1Yddio+wlI08kXnX4nbjtShtbl9YoL+w5e5N96PwFi7jiolaGiP77Tjil5VpoySN
	 xPlW5x3qasJmaxU4DQLxhkOvKomtpyiqltAVATbQJ9tOStNjC87553hMZW0Bo2A1a83Yb
	 KcSZkuhQrZgZWemtCrtzuayHRKdftiMTLw385UnxwnsQmZCAUSyNYopuKdDUsUowJYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152584;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=neVYGIti0lh5HoGANpaZrV2q1Sm+AunPRgtYP15bj7s=;
	b=AFD2Ufyn3iWK/2yoZRMEXwPldGPUYrTOGjYdzU4DPzMvXPFFtwG+5z3gxMhDoveHVgBQ
	 XGNAjYzl2stHjDB5FeKIVwX9ityVzOGehxqLZjhPrYsJdbGM3JYVucUPhrPnrP0hWmkkV
	 nTyg8GqtZJ0BcYpo1Io3zEVEY2S4Hgw79xYq2f7B5XN9f0EjMzxY0BTydnigVWXxeE2hn
	 AcrO8QWqet2+Y9b7Tck4V/yJYyfPh/8MyURBOH1vrCfkDHk/p401xq3C5tEzO4rIBMnc5
	 tcVxZpWTUbMdbX87cpf8QQYkkUluKtKb7XyddDPYXG0YoTs2bS65eaqFc1zLiNQcKrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GboV5+hk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E038606A322;
	Tue,  1 Dec 2026 19:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GboV5+hk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152583;
	b=iKR/mPssSpjOUtwPjY1bhVZhsEicGtoNXogbysxckVcxGaY/aIhYFOBHUPdkjBah4h3C
	 mOt+E0cp/cCM8wCxEUcPYwM9eSj+Uch/kOcqGmr19276AnYJVOp7sLTapYXWdQzik5xLX
	 4FdjMgaYEJ9GoraN+qpKRxBmyrKC6T3JQgVPPZs/UAKQ0rLCaw2x06vVk6IjI2Awals9R
	 V4O3oqhARSWe0GJ0YsnLjAlcWXQkqu2v0SOgN8fCJ6iRkg2LpSwsJl8iUk92QUhzcUhc0
	 h/f4rMdCpoEof4oTTlY6ZFqXCMmpm3rSBRX4DiMtdMygtC8dj/yjznK+qeL2J5tg7Zg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=neVYGIti0lh5HoGANpaZrV2q1Sm+AunPRgtYP15bj7s=;
	b=oNi4kKk4Z0DzLQW7ZQMTYsJ6UlibLs6bHuDKxd5n2FRWiMJVvs2aSZHU2S9RyaPiBhxR
	 97nzju/oWmhImzF9IAIIhbK9/vEElXBz6nNGbuLuOUkvSlPkeeprRdAdMfihof+8VtjLS
	 NX6ImAQ8vjucLlWPh1ODuY23zdeh1EtpCm+MpFqPMBKlbrnc3FAqnSnAfbJtXxWbphRsH
	 lYMd2dQkrdWNjsrW6w0yAQvzfpSmPCOltePFseKL7+pi1olcuCUaDlA7kO1EJNaNW8m1T
	 EWOiaZFDzRe0bghqzhZ9cmnXl3GhrtDhhNKo3Eov14VenpKO4TerptvBJGbxKUeS4JA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 545A21F00893;
	Tue,  1 Dec 2026 19:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152583;
	bh=neVYGIti0lh5HoGANpaZrV2q1Sm+AunPRgtYP15bj7s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GboV5+hkAaQ/aFxRVUWo1hfE1pKCZ6Le1Jt5/ubM5bdQoi99WGx4O9Fa0T+XiIp/g
	 U9FRZmjvZ3d/5T7kVebqxEHfmWQdtR2vJxg7v65Z8VaDccecqxzFghYsqEh0ni4Klq
	 8WCbgCcDrgCIQXAT/xBsonM6IJYOq5GnsMZXveDbBfxT1R/ONK8BGXTv05FIx2KJIj
	 rkS25g0oPhsJYNy9YP5nWEb0ar8gTceAv2Iz2PEqGih58KNgW0VQrMT/eN1kEoiS39
	 8ikNF3WtY6qoCeZqJw8BgAVN1hcSqhCDqa4pKcmLMf1raSYZrWpA5mpuVMYzB9OAAN
	 y8WS34U7YAUaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2CFB4EF5B;
	Tue,  1 Dec 2026 19:16:22 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:14:13 +0400
Subject: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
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
Message-Id: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBQFryJv3UCSihivUrqI5qvfRZR8lULw7
 k3rcoZhMoQSk6CrMhKdLLzGAuZRYZh9nEhxKAyrbWOsNkrspoLRT1Vr713t2t61ASXfEo38+a9
 eiLTjfUs5+oWG/TfBdX0BchpjWnEAAAA=
X-Change-ID: 20261201-s2p-d103-40aa9498b98d
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Philipp Stanner <phasta@kernel.org>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152581; l=2145;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=rFvvbm+G/C1TFRCWgLXbVSwvaHvzktYa44u7OeGvpRE=;
 b=bWXn+vizcWOQjMhOIiiMTzKwMozEJL32rbICRLDFZa5w8K5l9+A5dvU3GL8C4h9+8wZkpH6yC
 fGfR0TN0dvlDTLYlxw90E9Zl4Q9jFZhHb4qxfojbL9CauHWEeNgKkmD
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

intel_eth_pci_resume() calls pcim_enable_device() although the device
is enabled in probe and intel_eth_pci_suspend() does not disable it.
Since commit 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled
status bit") each call raises the enable count. Since commit
f748a07a0b64 ("PCI: Remove legacy pcim_release()") each call also adds
a pcim_disable_device() devres action. Both pile up with every
suspend and resume until the device is unbound. The call does not
touch the hardware, because the enable count is already above zero
there.

The device stays enabled across suspend, so drop the call.

Fixes: 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled status bit")
Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
I found this while checking the other drivers that call
pcim_enable_device() again on resume, after the discussion of the t7xx
fix:
https://lore.kernel.org/all/20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae/

With the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix. Not triggered at runtime. Compile-tested only,
not tested on hardware.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
index fcd8008545c2..d624f61a35d9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c
@@ -1269,15 +1269,9 @@ static int intel_eth_pci_suspend(struct device *dev, void *bsp_priv)
 static int intel_eth_pci_resume(struct device *dev, void *bsp_priv)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
-	int ret;
 
 	pci_restore_state(pdev);
 	pci_set_power_state(pdev, PCI_D0);
-
-	ret = pcim_enable_device(pdev);
-	if (ret)
-		return ret;
-
 	pci_set_master(pdev);
 
 	return 0;

---
base-commit: c712df600d056cc35ef7621e43c8e12513bae886
change-id: 20261201-s2p-d103-40aa9498b98d

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



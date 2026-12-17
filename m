Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468667;
	b=C11IUOO4RWuXYHoa83LdMJ5o7P2hOu6wPakXeAIfNZ0V3uRtD4GVI4sQOxWWnw2Am7Ms
	 Qyw0a/1oQr8oPhmrN8hNaCU4oWodW6XOwhQFmS3FuVp9k92X9vpZgms+v2JVHXQOXoGmb
	 hJIjAMlnADlvLBcX0ZQo4I3gnTlMEZ3qlTCwlfNzqNxL3r8lB/hrWS1YK6FaTkatHey1s
	 kfDUzysRHDa+TaXhAuCs/lB+cQSxfnKRNHIyLUDGw9U3blPCVPZpc7Qxqows8jOg9KanB
	 eCVttI6OrWxoBhd4GnbkAkxN+Uf5wLtj1iYvg0KcRcS/HSmeS1GN63Ns4NEBhd5bskQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tV0CXi9swzWGdYyN8eQcrMkr8XVgb7wziyDsd9lDcnE=;
	b=SNP3xCwNhxG0NBrk1TWm7rcgjbRNbvi0XA5VTgS07UnyLUrnSzp1C6LOkZ9RHQNEqrMG
	 oTILo0Krxy6YfazwD1FeLjxCCOlYC8zGcV6JXTK2J3Kf+X8ikMOMsb2SD7O84C5X8YERi
	 ahbtU7zfS04P6hJrtQDqN49DCVQNdLoYDdhs3toRx3/S1Zm2yfw+k8nPDUgwVpAfMcO0j
	 fxE3rAzdf3pttzbnqQQvkLTl5fh1ZaMyL1SXcGAFuhq9qFIcjKaaYDzXCrHJHpZdKpipk
	 VHI1Obird3RZjiiVpKr0chl6xejh6vMiNAdyCue/9V9zQjacAB/7RIZ7468G6sAkr1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Thtp4XdP;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A1B606A320
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 00:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A1B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Thtp4XdP
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f533b196e9so2486085ad.1
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 16:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797468666; x=1798073466; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tV0CXi9swzWGdYyN8eQcrMkr8XVgb7wziyDsd9lDcnE=;
        b=Thtp4XdPD7J0dJAzvrbBZiZ80nSv+d8Gl9K+Vv93SHCmlr9tNkdkWOr//4PYDnCVwh
         2KfGw37JlF+82p0/JkjJ77F92wtz465oo6WeUWqONRglP/nK1qaKAeYMDgT2n42YJoDF
         /VZ4cfy36j5zqpDeiJUOY8OmwBQJc84VHLd9ux7wsB9fSEmULaJb+O9VDO94TtRjB2JJ
         lyvCo2uC9q54EO5i8uUBHCKY84AivQWEINwJ/K4H6hI8lBMNO2G/+8pTfWREmXWABtbw
         MUZS/wk+u6ObxR3BC0bKRVjEf3ww+4rydNvGsW+6FyRDYWDGAKXkecAsiLiAO5Qx5sym
         bKfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468666; x=1798073466;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tV0CXi9swzWGdYyN8eQcrMkr8XVgb7wziyDsd9lDcnE=;
        b=Y5uDhFf3Z1C3DVbPuZwI+qfwc7EkO8vCumm7W8Mp6NwYb1pv+y8/JsBZOKrmZVrdBD
         45G/zpSei6XmfibRHwscdTafjJ2wmTtBXKL6yMftX2NOEYuS17c/7Infj75Ie4PoI/is
         bh9OoK+69nvZMfZqpLkmr5GKIt6nlBkwyuTkhmvYtrqA9U0CUn53hXMw/6noyibz43gE
         b80a3IFLqQc17LsJ2WxY9jyIFtJkOc6sB49SF3S7uyzLzjNwbmlERsbSUT/Jy2HUQmaR
         mR4zEltxi69/9ENSWXG7cgDkPDswqzko7zStE0C/tP67vd9Ke6q9Fv272xkyYwWYNflu
         eMvw==
X-Forwarded-Encrypted: i=1; AL+hErExgaV8jC4Fa4CjeSRYs+k93kPT5Oki2tAmRj+9GcAE6JZgpFperUhFRrgH/LgvolP0cJGQpPro2tY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBKuWLWiU2m1WYI/A+rRMs0ye2YXydVJCBVCAIN81L90uub4Zd
	yHQPDrNhhQfF3I67KDCIMwKlbhFS5pUAoVUeR09svLQzKBbLeN4+myAw0PQWZfmUrJwR7q1wwQ6
	QAoe3tfPKObhq51tjonah3TrhFhoI11JUiA==
X-Received: from plpw20.prod.google.com ([2002:a17:902:9a94:b0:2f5:3bb2:19f3])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:18c:b0:2f0:340d:ddb1 with SMTP id d9443c01a7336-2f548b62a96mr2181435ad.13.1797468665697;
 Wed, 16 Dec 2026 16:51:05 -0800 (PST)
Date: Thu, 17 Dec 2026 00:51:05 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217005104.1826390-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/portdrv: Restore Bus Master on slot reset
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>, Jonathan Cameron <jic23@kernel.org>, 
	Sinan Kaya <okaya@kernel.org>, Keith Busch <kbusch@kernel.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pcie_portdrv_probe() saves config space after pcie_port_device_register(),
which leaves Bus Master clear on ports with no capabilities (returning
before pci_set_master()) and, since commit 834171efeeff ("PCI/portdrv:
Allow probing even without child services"), on ports where IRQ or service
initialization yields no child services (calling pci_clear_master()).

When a subordinate device is enabled later, pci_enable_bridge() sets Bus
Master on the port without re-saving config space.  On subsequent DPC or
AER recovery, pcie_portdrv_slot_reset() calls pci_restore_state() and
restores the stale PCI_COMMAND with Bus Master clear, blocking DMA and MSI
from devices below the port.  System and runtime PM are unaffected because
the PCI core re-saves config space on suspend.

Re-enable Bus Master via pci_set_master() after pci_restore_state() in
pcie_portdrv_slot_reset() when dev->is_busmaster is set.

Fixes: 874b3251113a ("PCI: portdrv: Restore PCI config state on slot reset")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Example trigger sequence (e.g., RP -> Switch Upstream Port -> Switch
Downstream Port -> Endpoint):

1. During pcie_portdrv_probe() on the Switch Upstream Port,
   get_port_device_capability() returns 0 (upstream ports have no
   HP/AER/PME/DPC/BWCTRL services), so pcie_port_device_register()
   returns before calling pci_set_master().  The same occurs on any
   port where service or IRQ initialization ends up with no child
   services and calls pci_clear_master().  pcie_portdrv_probe() then
   calls pci_save_state(), snapshotting PCI_COMMAND with Bus Master
   Enable (bit 2) clear.
2. When a downstream endpoint driver probes and calls
   pci_enable_device(), pci_enable_bridge() walks up to the Switch
   Upstream Port and calls pci_set_master(), enabling Bus Master in
   hardware and setting dev->is_busmaster = true without re-saving
   config space.
3. If DPC or AER later resets the upstream Root Port,
   pcie_do_recovery() invokes pcie_portdrv_slot_reset() on the Switch
   Upstream Port.  pci_restore_state() writes back the stale
   probe-time PCI_COMMAND with Bus Master Enable clear.
4. Recovery reports PCI_ERS_RESULT_RECOVERED and resumes downstream
   drivers, but all upstream DMA and MSI/MSI-X TLPs from endpoints
   below the switch port are blocked until Bus Master Enable is
   restored.

 drivers/pci/pcie/portdrv.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index f1beb440a3dc..5a82f959bd06 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -756,6 +756,9 @@ static pci_ers_result_t pcie_portdrv_slot_reset(struct pci_dev *dev)
 	device_for_each_child(&dev->dev, &off, pcie_port_device_iter);
 
 	pci_restore_state(dev);
+	if (dev->is_busmaster)
+		pci_set_master(dev);
+
 	return PCI_ERS_RESULT_RECOVERED;
 }
 

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e

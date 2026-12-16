Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422388;
	b=F+tBHJYPp0JznO9CpHfH0mk7lqrme4rB64E7F7CroAA7WDU3PgStKhJRnXBZVREfsKNV
	 vWwyR+sW/Sv4/X8GKyqPj39GIWh4vS8OokPTtTreXlJj/t7iNc3M0W7akDd/Nu55LF59t
	 lkvNOpwGiI8shMFudJGze/XSzpF976mjeuoI1M4TV/mjGypAsdPm+nVl7yqCm098obsQg
	 1Xprc9Eq1CanWCBEZ3BSK079Yts7mSQlzs9us37olIt8/2bnCUh5tzbBD2GEkSFhdApwW
	 sAj/easPdEZNVFhBocNmJzEMyvrSLM6y/U/N3gAfyzIeO1KIRR0bWgu2m/YdhnontIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422388;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=09NXzxWnJsUGZE5mQ2/Y3jI8FWH32QkI60n0iBKHUfM=;
	b=sE7lYjAB5/UZpkTWXP9PyLNsTlyc0MIuSPWIOyOqXjeleaAUKMFsnPSVNwJxyHBA+VZC
	 zhKnUgPrXsTNqsK98gnJHShSOHvJ7B18A4VKlM86RB0GqAFw2r63J2yeBaqEeP/KAwCOM
	 nsdaFHUK1SxJtEkwv4oZpJVYzqcNsnlDk/jGBwV+LAmgE8FNE3npfMfL/PSEc6aLbSRgV
	 Ha0TlDSexZeR47imQotprq49LwWbKw5gTJODapuujkqH645YjBqqdF1wKSI89GFgMKqFr
	 9JmirQCMh+2hbf2WKiTBKQEpcNxpyVP+9eMfrot41DJSfyxA/8W5k9rCWww9iz+IWxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XwgMlEqE;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CBA606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 11:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82CBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XwgMlEqE
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2C28D4E419E0
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 11:59:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EEB8B60887;
	Wed, 16 Dec 2026 11:59:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 59C44103C124B;
	Wed, 16 Dec 2026 12:59:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797422381; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=09NXzxWnJsUGZE5mQ2/Y3jI8FWH32QkI60n0iBKHUfM=;
	b=XwgMlEqEG2W6iz7+3TgkA3uT5tcwCx1gCITv6NlS0pkZponnkIWK9DWlqc+KVIWHiqV8je
	D0iuZitKxAB6HMlA945k5ROm+4BPF+yTACkPbfvetQm7C/p4Zfu1q9ZJ41ExE2xKrxnZJB
	Ir9ZvGCc3lFkGr1ipxCpR6pxHB0NXwinEwlZEA4GcklIzKWyyvpfjdYNqNK4u7fc3J2Gtj
	qIP4Kyjx/9a1+UK8lkTEEHXTZ6ns/4UnjZZf1GF14T2vc1CCuH8nPssBeMtOkgo2JM9EPP
	pvUSrb+m8Z86kuV+ZVRrqD6dQfX1FsGfRk7O6CgcWdP7h4DZRb44O2OELf4MBQ==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH 3/4] PCI: bwctrl: Fix failed-link retrain leaving link at 2.5 GT/s
Date: Wed, 16 Dec 2026 12:59:04 +0100
Message-ID: <20261216115906.103709-4-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216115906.103709-1-paul.cercueil@bootlin.com>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

pcie_failed_link_retrain() will retry a failed link at 2.5 GT/s.

If the retrain fails, it will leave the LNKCTL2 register configured for
2.5 GT/s while the cached "bus->cur_bus_speed" will still be set to
whatever rate was used before the retrain.

pcie_failed_link_retrain() tries to address this by re-setting the
previous rate using pcie_set_target_speed(). However this function exits
early when the requested rate matches "bus->cur_bus_speed", and fails to
correct the discrepancy.

Address this issue by restoring the previous value of the LNKCTL2
register on retrain failure.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---
 drivers/pci/pcie/bwctrl.c | 14 +++++++++++++-
 drivers/pci/quirks.c      |  1 -
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index d48021bfd844..a4746e914e72 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -88,14 +88,26 @@ static u16 pcie_bwctrl_select_speed(struct pci_dev *port, enum pci_bus_speed spe
 
 static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool use_lt)
 {
+	u16 old;
 	int ret;
 
+	ret = pcie_capability_read_word(port, PCI_EXP_LNKCTL2, &old);
+	if (ret != PCIBIOS_SUCCESSFUL)
+		return pcibios_err_to_errno(ret);
+
 	ret = pcie_capability_clear_and_set_word(port, PCI_EXP_LNKCTL2,
 						 PCI_EXP_LNKCTL2_TLS, target_speed);
 	if (ret != PCIBIOS_SUCCESSFUL)
 		return pcibios_err_to_errno(ret);
 
-	return pcie_retrain_link(port, use_lt);
+	ret = pcie_retrain_link(port, use_lt);
+	if (ret) {
+		pcie_capability_clear_and_set_word(port, PCI_EXP_LNKCTL2,
+						   PCI_EXP_LNKCTL2_TLS,
+						   old & PCI_EXP_LNKCTL2_TLS);
+	}
+
+	return ret;
 }
 
 /**
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 2fae23f65691..263329e3776d 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -131,7 +131,6 @@ int pcie_failed_link_retrain(struct pci_dev *dev)
 	return ret;
 err:
 	pci_info(dev, "retraining failed\n");
-	pcie_set_target_speed(dev, PCIE_LNKCTL2_TLS2SPEED(oldlnkctl2), true);
 	return ret;
 }
 
-- 
2.47.3


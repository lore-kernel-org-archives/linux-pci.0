Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422389;
	b=UskNsjTh/RF4hYkNobpWT/x23Jd18nGTTK1UqmUWLypmMJ13EcfMGz7Evtz0f7Fqk0zP
	 l4DAOVwq7S8QTQ6vnA7idLvbetVuKhQZDTdcqcYmdUbEmbmslPB60uyVgL3++7XWODzhR
	 M9N34Zds8pHVofrXPxwGz9kMn+ulblKWrU2pciWjLL6yJyOleQyMVeLU4d4iKesIOTGfi
	 PeUoZfIRrWbfYhn3/9FeFuWe80X7VU9ygJT0a871r8KPqlXU635IPJOl9KxUk9etEiHcU
	 6jPxNrHu9Wu6n2JMslscUNINLIA4SL4qmFi3p63cPxYJfOCMojQveCR4eKN6RGGO1XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422389;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=cW4TneXD8ArWtt9u3TOXKOL3cQfF+vZZtHqyqQqVvVk=;
	b=lV+z66LriG3NPMCtRTJdKosE2lHoF2XcQzYtTMO4bGNSiKHv9x+ZNKnjhQg2Hc+KUEKF
	 9o3NwgLJgtzLhv8L5ELeetTeD4WXtT4FH3FbYBRHzZMQebdnCcesoC3Y7F6IoM8WQ9xJK
	 KwNJi6GaFH9FZGYj0hCtgHap6gyGBhl9xQuySF6o0m8wM9tmE6Yii8jp2YW3PBNusfDoG
	 6Zva6mMcSoFc3HZ1Jq0n+bnSOT14pf7a4jt1F1H8XkL9bLPH00AtO5fnaCTFaypRhlNUO
	 xYP7Kt6AbkX3G0Fo8op4MufC0+k3CI90HVcWJQ0IgsWLrkcCAVtcJmpUeUJV+BpK7SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GT+AIgns;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E34606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 11:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GT+AIgns
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D3A264E419E2;
	Wed, 16 Dec 2026 11:59:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A25C660887;
	Wed, 16 Dec 2026 11:59:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CA535103C1BE5;
	Wed, 16 Dec 2026 12:59:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797422387; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=cW4TneXD8ArWtt9u3TOXKOL3cQfF+vZZtHqyqQqVvVk=;
	b=GT+AIgnsJCMw70oWjfgsJSzRenPb0JDBMWwfqpD2Oj45Ff0vL7+beV6eJXv5tE6+ydw+BB
	h2JwFRRejZe/KRJHv3436WoTSMT1xCOulRkQ8iE+SqQmr27/WeV2X6JQ/lKUFBWgF2dqwW
	vMAl0BquUVe0+gPKwVxVp5XYMowsYBNSDvyhus1rSZcYyeaFUF+WiwQ98SfN3q5RdhpzLB
	NpYielBjSLOkIDIFOnwG5pwxbJKqclPvMJZZjqdW+YarkMqPSNZf1gm5V4wF38Oi/RkFbe
	3d9aYZV8leWlj6Dij8kZuNUaNC/vD1zQ35x3j72Q7Lz5D861uZtkLqoYEt96cA==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH 4/4] PCI: Skip failed-link retrain on empty hotplug slots
Date: Wed, 16 Dec 2026 12:59:05 +0100
Message-ID: <20261216115906.103709-5-paul.cercueil@bootlin.com>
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

pcie_failed_link_retrain() retries a down link at 2.5GT/s.
If the card is unplugged, the link retrain will fail and leave the
controller in a state where the next insertion trains only at 2.5 GT/s.

For hotplug-capable ports, skip the retry when we don't detect the
presence of a PCIe card, since the retry mechanism is intended for a
present but broken device.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---
 drivers/pci/quirks.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 263329e3776d..0add22353e6f 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -46,6 +46,16 @@ static bool pcie_lbms_seen(struct pci_dev *dev, u16 lnksta)
 	return lnksta & PCI_EXP_LNKSTA_LBMS;
 }
 
+static bool pcie_slot_present(struct pci_dev *dev)
+{
+	u16 slot_status;
+
+	if (pcie_capability_read_word(dev, PCI_EXP_SLTSTA, &slot_status))
+		return true;
+
+	return slot_status & PCI_EXP_SLTSTA_PDS;
+}
+
 /*
  * Retrain the link of a downstream PCIe port by hand if necessary.
  *
@@ -111,6 +121,8 @@ int pcie_failed_link_retrain(struct pci_dev *dev)
 	pcie_capability_read_word(dev, PCI_EXP_LNKCTL2, &oldlnkctl2);
 	if (lnksta & PCI_EXP_LNKSTA_DLLLA) {
 		;
+	} else if (dev->is_pciehp && !pcie_slot_present(dev)) {
+		return ret;
 	} else if (PCIE_LNKCTL2_TLS2SPEED(oldlnkctl2) == PCIE_SPEED_2_5GT) {
 		return ret;
 	} else if (pcie_lbms_seen(dev, lnksta)) {
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776300;
	b=OYufFQcNT6rQuPmT4hHJHPR8Iol64Bnq5/Rh2/PQfh00i4UBAtZNJqV8ggWLabCoQ/zd
	 9jkzysJ6h1CV1KSH13Gopw1c8pN+IzH1ZZG5x97QRaaSvuns19GcMQVWKt2f0y8HGM+Dw
	 2b3E/ni9lcJiv/Ri7RNcoXbFZuQ8C0XcmAqoMMm1l+dytaK2/eob55O+rgQRPtAGrOFWD
	 6QBDp/Eb9pUOnekGYc8+cLX5HMKMQ4+Pkajcvl4/Facb4xSr66cqv+jDeibSpkZaTZ4C0
	 bCTSuV2fsBwq0+wXA16vgC8ZXudEXzrEamSP28xPJSPvlFUdpMve+aWhtd8mRdPyFlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776300;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cXgvTiuk1GcMKgzhDN0EiDR0ch34D456AXHJ4sLwACc=;
	b=j+2O9A0PwxUMuUYCQdEalpuSHUYOoAF7hZRCgHyMEZ7RyxuRxCJF93FhX1otuNBmQuen
	 8k3XPMiWq2EWTOL792oHbAW+V/p9Bcoe4G2i0vt9avqt99ErRhdu1oa1JD4M2moTlB+pO
	 xO2GkVDHdsqJHciNO3aiLpPwvwVYWC1gR1FYdzDnBmsJyNOwn6yhwd+1NeSK6f9iz11gQ
	 jacUQvBOHmJFNaBo0eEp6ajtStiIGUP8VEzIBisXCoXklK9tRdjQCCHLZ8yzwpNl4LbQg
	 JxfG79xpZg7fPZixxT8J44CT+7C7HWJO4dXORC3YDDxspqleWB7jWwlRlxRjVkjyGBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=kbHosSkW;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484D9606A31A;
	Sun, 20 Dec 2026 14:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=kbHosSkW
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 0D60522D552D;
	Sun, 20 Dec 2026 15:18:17 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id JquY4LQnjAB2; Sun, 20 Dec 2026 15:18:16 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id 37D1722D552A;
	Sun, 20 Dec 2026 15:18:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1797776295;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ezWstaqDpwbkX8KLNP/3pblzLJ9Me8LDuHLpZEwDKhQ=;
	b=kbHosSkWjkNNJ2bMu8Z/9NulJ/PGvQttJHSdCCrKivQv5HnW6IcfGnproX4YhqBI7QJrsl
	cqg64tWHsf5oWzi9OJRS6eBXiEatHOFCWNtTDVGQi2fZylQ5VWmorf8hG+mx2eGt5nfbKQ
	bS3tHypXg1GHLekyJoLHwgpBfJwWQL/jblb1tFTokPBsyncUll2ALo7M8LS9DK6C92z0C1
	BopjyhPZwvSYpNG6DMSHa764sk8vch0TGd6zfKZmFHTd3DA7QtTgpQ+2wtXkInEPXDf99H
	lZCvkuFTlFLA19ncOxQdFlZOukgq9MCVOVsIcYhi9DiO4Qn+izrURpEXNr7ASg==
From: Oliver Schinagl <oliver+list@schinagl.nl>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Oliver Schinagl <oliver@schinagl.nl>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] PCI/PM: Restore bridge bus numbers before platform power-up
Date: Sun, 20 Dec 2026 15:18:06 +0100
Message-ID: <20261220141807.22462-1-oliver+list@schinagl.nl>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

From: Oliver Schinagl <oliver@schinagl.nl>

After S3 the bus number register of a PCI bridge is back at its reset
value of 0 until pci_restore_state() writes the saved copy. On resume,
pci_pm_default_resume_early() calls into the platform first, through
pci_power_up() and platform_pci_set_power_state(), and restores the
saved state only afterwards.

Firmware may need those bus numbers in the power-up method. On
Broadwell-era MacBooks (tested on a MacBookPro12,1) the _PS0 method of
the root port that holds the AHCI SSD (RP06) polls the class code of
the SSD behind it, until the link is up and the class reads as mass
storage, for at most one second. AML locates the device below the
bridge through its secondary bus number, so with that still 0 the class
never matches, and every resume waits the full second:

  pcieport 0000:00:1c.5: PM: pci_pm_resume_noirq returned 0 after 1074549=
 usecs

Write the saved bus number register back before powering up a bridge.
pci_restore_state() then finds it already in place. With this, the root
port above resumes in about 70 ms, the fixed delay in _PS0.

Signed-off-by: Oliver Schinagl <oliver@schinagl.nl>
---
I've been using this for a while and it's shaving a good second of my
suspend/resume time. I'm not sure how this affects others of course,
according to my AI Assistant, who helped me figure this out and solve
it, stated that this was a _PS0 bug that should be solved, and not a
macbook 'guard'.

As I don't follow the list, please be so kind to include me in the CC.

 drivers/pci/pci-driver.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
index 7efe808..e589b1b 100644
--- a/drivers/pci/pci-driver.c
+++ b/drivers/pci/pci-driver.c
@@ -609,8 +609,26 @@ static void pci_pm_default_resume(struct pci_dev *pc=
i_dev)
 	pci_enable_wake(pci_dev, PCI_D0, false);
 }

+/*
+ * Firmware power-up methods may access devices below a bridge, which th=
ey
+ * find through its bus numbers, so put those back before powering it up=
.
+ */
+static void pci_pm_restore_busnrs(struct pci_dev *pci_dev)
+{
+	u32 saved, val;
+
+	if (pci_dev->hdr_type !=3D PCI_HEADER_TYPE_BRIDGE || !pci_dev->state_sa=
ved)
+		return;
+
+	saved =3D pci_dev->saved_config_space[PCI_PRIMARY_BUS / 4];
+	pci_read_config_dword(pci_dev, PCI_PRIMARY_BUS, &val);
+	if (val !=3D saved && !PCI_POSSIBLE_ERROR(val))
+		pci_write_config_dword(pci_dev, PCI_PRIMARY_BUS, saved);
+}
+
 static void pci_pm_default_resume_early(struct pci_dev *pci_dev)
 {
+	pci_pm_restore_busnrs(pci_dev);
 	pci_pm_power_up_and_verify_state(pci_dev);
 	pci_restore_state(pci_dev);
 	pci_pme_restore(pci_dev);
--
2.56.1


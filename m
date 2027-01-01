Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797062;
	b=Z6fp7IjXtQvbcsvI2vRt/O9JWPNXk5mU7y1l11u3CzjrYwKkvIS37sYnNH25qGC9s3TC
	 8sk9Mwg9eySdlrfv5jZ0H8AK+8lxXTypQETfs0y3y4OD6Ir5tB9rlwFV8+fCJLfcVkovj
	 QbCc4KLoktXA8uGGZurALDXI3lnvHg03M4hv0PZ4L/ijRAHUQRuRHm/HGo3sGQpzThfZT
	 BznqWVDqwR6/V8hMUNiGWnZvCa6mtAUsuAF07japmuKgs1kLs+AsPZj33+UcJDL+b0kgc
	 lAnMLdH1NRAsUW8C3oBMvgwVJrS95qjkT0QePpeC+VFBhxvwyvHxbdsGsUuwE3P022g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797062;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GqBBVZy+BeHBIaKEgo1La6JO2w1J1UNBESxndMlTGFw=;
	b=fgB+Gq2sU5uQNGti2Lb+S+UFP838YUuLjyuesD2u5QclJheozomU+HYt0e3m2sCiable
	 d0uVsmdvQK31gpnMjw9w09lbaUpi9KUVpjTSXI/rgv/VYGPgzSnqVnP7kqUZXfC9BN99s
	 zJcCeG8K8BkHDtlhPx7uza6WUTDRwsX0/ui2vNUDKU8P6ogq1EWjFtppsKfaUNd0wGpoA
	 p+Q3Xcsh1/7YBhNjOFU3kBuURqb5WP6bkEix/WBmlhQDs+YQ3LgZ/sFURs2lDi76oDvMC
	 TwnNb40q0Ta5gD4sXV/6cb18+GPEnz64iGzBcAO68ycjPw0VQYlayzcSJMFcE/0Axlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=G6d6JdMk;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2357606A31F;
	Fri,  1 Jan 2027 09:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2357606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=G6d6JdMk
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id BCEE322E1A24;
	Fri,  1 Jan 2027 10:50:50 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id dk7GiXDx0c0Y; Fri,  1 Jan 2027 10:50:49 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id A712522E1A21;
	Fri,  1 Jan 2027 10:50:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1798797048;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=t0Ax+3oPaxQ5Wg/iXTp8TnMaYp0zPrU5qYxBOCoeupU=;
	b=G6d6JdMkQzv6KMz7PSnYx13VqOHDbSTpI7bsm8u7pKivHoF3gJwhu44LvaHQT+uZ+7s3q3
	a/VQGFu8eXBO9XiW7m1QwI2V7uAJ6fZs7+kPJsluXU1+mWEzNRyAAElDFoTAT+KBIIFdsg
	vabn2bT8mIk1Gvi7bnn6GVrAuJ8E+LK/HVroNCFXhqtd9/qzQMGQOtlcTVqiChc0koVotC
	d93wwbcbiqnbCJerIncqWwxv84Fxx66Sqkr2G+yRu+DO6/HynMrSWLDI4FwddzKX4XzOCy
	TX+GYiW5L7gpxQTZWhpDXNGz1eIXqRc14TmniOPfIv/Y5vULhj+WkNbpgM89Kg==
From: Olliver Schinagl <oliver+list@schinagl.nl>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Olliver Schinagl <oliver@schinagl.nl>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Subject: [PATCH v3] PCI/PM: Restore bridge bus numbers before platform power-up
Date: Fri,  1 Jan 2027 10:50:32 +0100
Message-ID: <20270101095043.51419-1-oliver+list@schinagl.nl>
X-Mailer: git-send-email 2.98.0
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

After system sleep the bus number register of a PCI bridge can be back at
its reset value of 0 until pci_restore_state() writes the saved copy. On
system resume, pci_pm_resume_noirq() calls pci_pm_default_resume_early(),
which calls into the platform first, through pci_power_up() and
platform_pci_set_power_state(), and restores the saved state only
afterwards.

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

Do this only from pci_pm_resume_noirq(), not from
pci_pm_default_resume_early(), which runtime resume shares. A runtime
suspended bridge can be in D3cold there, and its config space must not
be accessed before the platform has powered it up. For the same reason,
skip bridges whose current_state is PCI_D3cold during system resume. Thei=
r
config space, including the bus numbers, is restored by pci_restore_state=
()
after the platform power-up, as before.

Signed-off-by: Oliver Schinagl <oliver@schinagl.nl>
---
Changes in v3:
 - Move pci_pm_restore_busnrs() into the CONFIG_SUSPEND block, next to
   pcie_pme_root_status_cleanup() and its only caller. It was in the
   CONFIG_PM block, so it was unused (-Wunused-function) with CONFIG_PM=3D=
y
   and CONFIG_SUSPEND=3Dn. No other change.
 - Review: Sashiko and the kernel test robot reported the same warning
   on v2:
   https://lore.kernel.org/oe-kbuild-all/20261231030818.sDPsvmjh-lkp@inte=
l.com/
 - No change for a bridge that was surprise-removed during suspend, as
   Priyank asked about: pci_read_config_dword() and
   pci_write_config_dword() return early for a disconnected device, so no
   config cycle is issued, the read gives PCI_ERROR_RESPONSE and
   PCI_POSSIBLE_ERROR() skips the write.
 - No change for hibernation restore either, pci_pm_restore_noirq() is
   left as it is. The boot kernel has enumerated the bus and programmed
   the bridges before the image is restored. On the MacBookPro12,1,
   pci_pm_restore_noirq() of RP06 returns after 246 usecs.

Changes in v2:
 - Restore the bus numbers only from pci_pm_resume_noirq(), i.e. on syste=
m
   resume, and no longer from pci_pm_default_resume_early(), which runtim=
e
   resume shares. A runtime suspended bridge can be in D3cold there.
 - Skip bridges whose current_state is PCI_D3cold. Their config space is
   restored by pci_restore_state() after the platform power-up, as before=
.
 - Reworded the commit message accordingly.
 - Review: Sashiko and Krishna Chaitanya Chundru pointed out the D3cold
   access in v1.

Previous versions:
 v2: https://lore.kernel.org/linux-pci/20261230114054.18269-1-oliver+list=
@schinagl.nl/
 v1: https://lore.kernel.org/linux-pci/20261220141807.22462-1-oliver+list=
@schinagl.nl/

On the poll question: the class code poll is not in the kernel. It is in
the platform's _PS0 AML for the root port, which waits up to one second
for the SSD behind it to show up as mass storage. The kernel only
evaluates that method through platform_pci_set_power_state(), so the only
thing it can influence is the state AML finds when it runs, which is why
the bus numbers have to be back before the call.

Tested on 7.3.11 with this patch plus temporary debug prints (not part of
this patch) that log, for every bridge, current_state and the register
value at system resume, and current_state on every runtime resume:

 - MacBookPro12,1 (Broadwell, S3 only): all 11 bridges are D3hot at
   resume and read back 0 for the bus number register, which is then
   restored. No bridge is D3cold, there is no _PR0 on any port. The slow
   pci_pm_resume_noirq of RP06 (1074549 usecs) is gone, wake to tasks
   restarted takes about 5 ms.
 - ThinkPad P16s Gen 4 AMD (s2idle and S4 hibernation, no S3): at s2idle
   resume 5 bridges (00:01.1, 00:01.2, 00:02.1, 00:02.3, 00:08.1) are
   D3cold and are skipped. The other 3 are D3hot and already hold their
   saved value. Runtime resume of the empty hotplug ports 00:01.1 and
   00:01.2 sees them in D3cold (with state_saved set) many times,
   including during boot, and nothing touches their config space from
   this patch. Resume from hibernation is unaffected. Firmware has no
   native AER on this machine (_OSC), so I could not use AER as a signal.
 - ASRock B850M Pro-A, Ryzen 9 7900X (S3, hibernation in shutdown mode):
   13 bridges are D3cold at S3 resume and are skipped. 00:08.1 and 00:08.=
3
   (no _PR0) are D3hot, read back 0 and are restored. AER and DPC are
   natively enabled, and no AER, UR/CTO, MCE or abort was logged.
   Hibernation with RTC power-on works.

I have not tested a platform where the _PS0 of a D3cold bridge needs its
bus numbers, as the one in the commit message does. If someone has one, a
Tested-by would be welcome.

 drivers/pci/pci-driver.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
index 7efe808..546aca4 100644
--- a/drivers/pci/pci-driver.c
+++ b/drivers/pci/pci-driver.c
@@ -878,6 +878,27 @@ static void pcie_pme_root_status_cleanup(struct pci_=
dev *pci_dev)
 		pcie_clear_root_pme_status(pci_dev);
 }
=20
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
+	/* No power yet, pci_restore_state() restores it after power-up */
+	if (pci_dev->current_state =3D=3D PCI_D3cold)
+		return;
+
+	saved =3D pci_dev->saved_config_space[PCI_PRIMARY_BUS / 4];
+	pci_read_config_dword(pci_dev, PCI_PRIMARY_BUS, &val);
+	if (val !=3D saved && !PCI_POSSIBLE_ERROR(val))
+		pci_write_config_dword(pci_dev, PCI_PRIMARY_BUS, saved);
+}
+
 static int pci_pm_suspend(struct device *dev)
 {
 	struct pci_dev *pci_dev =3D to_pci_dev(dev);
@@ -1036,8 +1057,10 @@ static int pci_pm_resume_noirq(struct device *dev)
 	 * configuration here and attempting to put them into D0 again is
 	 * pointless, so avoid doing that.
 	 */
-	if (!(skip_bus_pm && pm_suspend_no_platform()))
+	if (!(skip_bus_pm && pm_suspend_no_platform())) {
+		pci_pm_restore_busnrs(pci_dev);
 		pci_pm_default_resume_early(pci_dev);
+	}
=20
 	pci_fixup_device(pci_fixup_resume_early, pci_dev);
 	pcie_pme_root_status_cleanup(pci_dev);
--=20
2.98.0


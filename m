Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630876;
	b=akJ+j+fGDslKVJoIfuX0vUYGm03dbYful+CyfpWAFwwfR0yh0maHdWICTtqR9FITaZxs
	 jDWAWxcF+htoxntDw9myeCXEBYiy57R39LJs6HoM6Aw9a5kfy9w7lCEB4rOe4VuoC77pO
	 6uAjqnyD/+Dq5qRHPPWGHQH1zrmsCedYNd5e5vthLxfx0RotA2zRWe+9IYqnShuj8omxx
	 g5ON+zdVXNeKtOp4VGmgslstFFl4dHR1OWmNTgaxfdufLVOGHrF2jCxqKMtbfo9FzMfmW
	 QzR7UoYJYvlLDdAUjIK03AzoMyjeirNJNDqEbKJ82W0/BGQqXdCJDhVgogvr2+todkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630876;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qmsOSIzY+2C3YVlBz/MHRc5rM51GDLJf/iKkNMTELC0=;
	b=CwOF5GS9SogNDSUnEguIqJ1Y0LQMlt37WDX6ROioxzUbTyRu3XzimbEzmeusl+vhp7v7
	 353nWMgy8qQfiyC4/dFoaV03udqL5435iwJuf+5LTHyw64mpUjytE0aIxlaf1avyXSHZT
	 efV1gYH1ihc3bTdG/tI4+kT50jNHrXncAKp2/JKXIIsmNVqUJECHeRkyrmNPhTVYhF7QJ
	 vr+VUIL5tJgaGm+/z0PeXmIg4V3LX7ijeyGqgcuRFaGa38GepsrcgfMHlVBHNx5Anhykp
	 zRbhLezbH7xZUugGtpgmSX5LQuvCk/xyzh4lzlzZfwv4M7Arc0QYtZhOxS6gIdj+geQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b="hJAF/EIO";
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64116606A31F;
	Wed, 30 Dec 2026 11:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64116606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=hJAF/EIO
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 8991022DFA0F;
	Wed, 30 Dec 2026 12:41:05 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id Btl26Z5owHGP; Wed, 30 Dec 2026 12:41:04 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id CBE3622DFA0C;
	Wed, 30 Dec 2026 12:41:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1798630864;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ZDFqOkDghCbOz9IX29ghacVwVooTTsDNXaDZATPj7Oc=;
	b=hJAF/EIOm/OALT6v9pkoMXEDA5Lm+687JTkHDtUqNyD6AgrTpPzrYBYBGz/NGM7qQQ/XQ9
	96cKIi9GdACFasOoQKQeIgDbTmXuPvFlxmm4Rtmx629femAc1ZkeKq4Tr/YbZalN7jX2cm
	Jp61pDmqLfdEgnHUmL8zeCMg4Kg7xKZGvzrK1LIzoBkJGP7s+tZTtLU5v6w1gN1OzbnnnP
	gakjzxz433QJuRkJGXgoglFyC+NjGRhiwhGtusxP4dTTBt8wWr9SRYnqNvDyRVeCbfgk5u
	C/vyNfIbaG1xNbPvRdUeqBixaZQcJ1mnqOkUI9c4P084hsoihL5iv8peuFLvgQ==
From: Olliver Schinagl <oliver+list@schinagl.nl>
To: Olliver Schinagl <oliver@schinagl.nl>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Oliver Schinagl <oliver+list@schinagl.nl>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Subject: [PATCH v2] PCI/PM: Restore bridge bus numbers before platform power-up
Date: Wed, 30 Dec 2026 12:40:54 +0100
Message-ID: <20261230114054.18269-1-oliver+list@schinagl.nl>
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

From: Oliver Schinagl <oliver+list@schinagl.nl>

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
 - v1: https://lore.kernel.org/linux-pci/20261220141807.22462-1-oliver+li=
st@schinagl.nl/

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
index 7efe808..3558504 100644
--- a/drivers/pci/pci-driver.c
+++ b/drivers/pci/pci-driver.c
@@ -609,6 +609,27 @@ static void pci_pm_default_resume(struct pci_dev *pc=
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
 static void pci_pm_default_resume_early(struct pci_dev *pci_dev)
 {
 	pci_pm_power_up_and_verify_state(pci_dev);
@@ -1036,8 +1057,10 @@ static int pci_pm_resume_noirq(struct device *dev)
 	 * configuration here and attempting to put them into D0 again is
 	 * pointless, so avoid doing that.
 	 */
-	if (!(skip_bus_pm && pm_suspend_no_platform()))
+	if (!(skip_bus_pm && pm_suspend_no_platform())) {
+		pci_pm_restore_busnrs(pci_dev);
 		pci_pm_default_resume_early(pci_dev);
+	}

 	pci_fixup_device(pci_fixup_resume_early, pci_dev);
 	pcie_pme_root_status_cleanup(pci_dev);
--
2.98.0


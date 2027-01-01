Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762217;
	b=fQ3SA7Cu/HUQ3p77MNaJGiEPdPnhzbIaR1kqYZEQ2nVZLpvGzPP9qYpCK4eojaXVLdBq
	 aFI7ZQhGGNp8bWwAZC/4SQxgSyWsvgM1UMPfwzA+NWJq1KFHSQ8lQImkCuU5apcSzfgDO
	 VBo822A95dBGw17NaoNEdqduOyErpNA3eR4xIDD8/OXhlLdHJlX9h2t+zq6aKrUlx7Vvq
	 3RJAE4n9wyPfRPIPrCR/9uXwUB//yrtSXGvHYxCp2PyFwN9C/rz4URvZnqpu7o1jg1dWX
	 aUuWrAXUwz78lgDGoHa2kSedhBlkfbHM06LdjK75nC6WDHhP3ECinNNnTyXzmDDjkag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M7h17c+wcPW2uOOpIV3BEeNFtn2PdlelDpXQY2ZKXOs=;
	b=PU1zZBnjpDVNccHavo1CFBBunfM5T9YqnENfGJIvsFFFv02Elziu159tRTSepd7I7XXk
	 IEuVkLrXOODPiZU6SBWylhTWlP3nUWEwZ6gp0AZ1FuWIGwEWFyCSicsYPXSfjQhMFgaMl
	 msqPRIyNZQlqxSU1Wldvw0WFNIfslj+dalid6ZT2TVYf0yQUpeYqFmDu1i43y4QjO0nza
	 nltqt8WMJfESfAjJhYW/ahujoUfILjzo0T1oiWvTXi6S1AsXDhTZ2ghVmmrpmqs0aRhwn
	 GfjCj1TilB1jaRX51QZnj+zJKhxJKCP6Vu1hSF2HYZ0dtXRFC9hetgapvUmMy67uaqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNksIosR;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08F8606A31F
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 00:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNksIosR
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso13451507c88.0
        for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 16:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762216; x=1799367016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M7h17c+wcPW2uOOpIV3BEeNFtn2PdlelDpXQY2ZKXOs=;
        b=qNksIosRi0Y781HYb9LJ6MOcBBD1PNKTTc6cB6mKCGtrraY8AouvvEz+Xc7J+PLqtw
         NPxbbdUzyKUZSRzmLBCTfT7ygLeogcIieW+raAPaMTIBhFpUfhkyYPSQVEMyndZCmUxF
         bXT/XmCyOyfSevBJ2Ve/4SZnCbQU1Zsq52A1E7/qjarKxte8sIY/fYSjFPEhGyIm/oCg
         fpdDQ4PZMyp8l/VxVVKcYLhsnfYPvWDrTGUAVcUAqp44JwIzE8Acvic8ZyVeWm9S9eVn
         XcvoC1BIqXvVEX6CY18vphI2EUxSd1fex8HTZwpzQG/UU8Q/yRWZd4vadtSJ1Zk1g6kQ
         pqBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762216; x=1799367016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7h17c+wcPW2uOOpIV3BEeNFtn2PdlelDpXQY2ZKXOs=;
        b=CMB1oFyJAMPHLJbEO9vdHjeoDhpTIRnPlzaFGM0T5iGax8MCFyKuJkuoODR9Bq24VY
         5D8y5hnuiYiVW6noK+YAwhNy7rdXFOGqccKKEuMX79nZ/VexmIkkhgCnpB060yXGKf8K
         s18M1+ZoIvCx9XCxA66iQMrj9s0QEx185ePIz6tNfRxGGybyw93D5YbSk66WHBXT24Ap
         c3rljam5Xa3awkpIjvcFBzW7ekJmIH8zawBlgmepchIzUMgUZ+tlQdrlBJlpSkXfHSmt
         mVLxxhur+WEk58bDcj7QeLTsdELFgSYk/fQ6PwbnYQfYyGCEfc9XHO3kmyG7aFeFhFlI
         F6uA==
X-Gm-Message-State: AB4q+uEsbo55ApIJsko7FjPkxAu3jSW96Euqo7LYDBBtpsZ2Hgyjw9z1
	eWlTyzwRJfD1mK68ktML3Omf+128u0SHhQVctwQUUFyMcUX9yHYZ4CHCgjvYOw==
X-Gm-Gg: AZFdTZccodTO9/l3XmUW2Z6Esjky5u25SqNexYZOlNj2yujgN07KhBAjIjuRZI6yp4e
	rMOEPiA9ytVAbixo+bcl76GJzEZYg+ncb0mByU59JwFYK1GvOwLgH3tat7LzbMAUIOQOB5WE4ye
	wRdXXCIVUtz0/Bku/NZc1crhLBAmFySsaw0fsicbFcByh5NCQpsnIbo6+3c1zRdTk01dxy6cSrx
	H4cVPiNnZGA9yGbAH6ZCWUdN6/gg0kBoA+NnsoTtl8YvgNiG4zHI4BwHx/XzTFog3til6wHqJi/
	vC0dbzn416l4U/4L9smq9Zt62cxV3Rgnl4YlZbsg6WyEyKPJYwzWaTA5xWoL3B9RgF6iY0DBWAX
	4pBhgiDDx0iaLkF5CNu7TcPgOTCovWiWdBvaciDDPglSd6SMsN7Y9lXK+YryNxUvneceVsCyn0N
	uRYu4zuhLF7kwaa6MdrmfGd5EY6t8C/Acq8vxbZnZCOXCqBmI+/NUNU5eAueTMlCy7ef0JqRBZf
	nezCLHIVTA1gNc27NrJzHWzeN1chR/g2lOw/jJ7lWtjMbDnuxUcSRatq7qS3nhVajllqKasDsUL
	N08UdvtzseISxwycNuoCGuWBeIHJFBGKwH/oIxFpJPmCtFWlrXBo/i5/Q/7OtkSDl40TUt3p+h5
	LEp5m22Sn33jeceOnfDGHaSXa+lhNHuUEP+9jUNsWsOTXlfUKDxaaxsM2+5OnRTcmgSVLqOCZnh
	msX1mpIcEVt6oqPgWgN9RsArbUVNvJ34dvGYz5Up1x245zM3ItBbKNQUkBZqg=
X-Received: by 2002:a05:701a:cbdd:20b0:1c3:b66d:e161 with SMTP id a92af1059eb24-1c9b76f9b86mr29063657c88.11.1798762215720;
        Thu, 31 Dec 2026 16:10:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm110306710c88.14.2026.12.31.16.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:10:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	"David E. Box" <david.e.box@linux.intel.com>,
	Vidya Sagar <vidyas@nvidia.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: linux-pci@vger.kernel.org
Subject: [PATCH v2 1/3] PCI/ASPM: Don't save Link Disable when the ASPM configuration changes
Date: Thu, 31 Dec 2026 16:10:05 -0800
Message-ID: <20270101001008.28142-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101001008.28142-1-rosenp@gmail.com>
References: <20270101001008.28142-1-rosenp@gmail.com>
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

pci_update_aspm_saved_state() is meant to update only the ASPM Control
and Clock PM bits of the saved Link Control register, but it replaces
the whole saved register with the current contents of the device.

That is a problem if the ASPM policy is changed while a device is in
D3cold. On some laptops, the _OFF method of the power resource sets Link
Disable in the Root Port before it cuts the power of the GPU, and the
_ON method clears it again. If the policy is changed in between, Link
Disable ends up in the saved state of the port. On resume, _ON brings
the link up, but pci_restore_state() then disables it again:

  nouveau 0000:01:00.0: not ready 1023ms after resume; waiting
  ...
  nouveau 0000:01:00.0: not ready 65535ms after resume; giving up

After that, nouveau crashed with a NULL pointer dereference in
r535_core_fini(), and the GPU was unusable until a reboot.

Reading the register back is also wrong for the device in D3cold, as it
returns all ones. This would enable L0s, L1 and Clock PM on resume, even
if the new policy disables them.

Update only the bits that were changed in the saved state, with the
values that were written to the device.

The update is now a read-modify-write of the saved state, so serialize it
with pci_save_pcie_state(), which may run at the same time for runtime PM.
Otherwise, it could overwrite bits that were just saved with old ones.

Replacing the whole register also updated Common Clock Configuration in
the saved state of the port after a hotplug. Do that when the link is
initialized instead, so that error recovery doesn't restore the old value.

To reproduce this on a Dell Precision M4800 with coreboot and a Quadro
T1000, wait until the GPU is in D3cold, then change the policy and wake
the GPU:

  # echo performance > /sys/module/pcie_aspm/parameters/policy
  # echo on > /sys/bus/pci/devices/0000:01:00.0/power/control

Tested on that machine by changing the policy from default to performance
and back, each time with the GPU in D3cold. The GPU resumes in 2.3 seconds
both times, Link Disable stays clear in the Root Port, and rendering works.

Fixes: 6d4266675279 ("PCI/ASPM: Update save_state when configuration changes")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pci.c       |  4 +++-
 drivers/pci/pcie/aspm.c | 41 ++++++++++++++++++++++++++---------------
 include/linux/pci.h     |  2 +-
 3 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 691dd3013c92..ddcbf89f4de4 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1835,7 +1835,9 @@ static int pci_save_pcie_state(struct pci_dev *dev)
 
 	cap = (u16 *)&save_state->cap.data[0];
 	pcie_capability_read_word(dev, PCI_EXP_DEVCTL, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &cap[i++]);
+	/* Serialize with pci_update_aspm_saved_state() */
+	scoped_guard(spinlock_irqsave, &dev->pcie_cap_lock)
+		pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_SLTCTL, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_RTCTL,  &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &cap[i++]);
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index e7988ab30932..22cc873423a4 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -322,28 +322,26 @@ static int policy_to_clkpm_state(struct pcie_link_state *link)
 	return 0;
 }
 
-static void pci_update_aspm_saved_state(struct pci_dev *dev)
+static void pci_update_aspm_saved_state(struct pci_dev *dev, u16 clear, u16 set)
 {
 	struct pci_cap_saved_state *save_state;
-	u16 *cap, lnkctl, aspm_ctl;
+	u16 *cap;
 
 	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
 	if (!save_state)
 		return;
 
-	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &lnkctl);
-
 	/*
-	 * Update ASPM and CLKREQ bits of LNKCTL in save_state. We only
-	 * write PCI_EXP_LNKCTL_CCC during enumeration, so it shouldn't
-	 * change after being captured in save_state.
+	 * Update only the changed bits of LNKCTL in save_state. Don't read
+	 * them back from the device: it may be in D3cold, where a read returns
+	 * all ones, and platform firmware may have set Link Disable in the
+	 * port above it, which must not be restored on resume.
+	 *
+	 * Depends on pci_save_pcie_state(): cap[1] is LNKCTL
 	 */
-	aspm_ctl = lnkctl & (PCI_EXP_LNKCTL_ASPMC | PCI_EXP_LNKCTL_CLKREQ_EN);
-	lnkctl &= ~(PCI_EXP_LNKCTL_ASPMC | PCI_EXP_LNKCTL_CLKREQ_EN);
-
-	/* Depends on pci_save_pcie_state(): cap[1] is LNKCTL */
+	guard(spinlock_irqsave)(&dev->pcie_cap_lock);
 	cap = (u16 *)&save_state->cap.data[0];
-	cap[1] = lnkctl | aspm_ctl;
+	cap[1] = (cap[1] & ~clear) | set;
 }
 
 static void pcie_set_clkpm_nocheck(struct pcie_link_state *link, int enable)
@@ -356,7 +354,8 @@ static void pcie_set_clkpm_nocheck(struct pcie_link_state *link, int enable)
 		pcie_capability_clear_and_set_word(child, PCI_EXP_LNKCTL,
 						   PCI_EXP_LNKCTL_CLKREQ_EN,
 						   val);
-		pci_update_aspm_saved_state(child);
+		pci_update_aspm_saved_state(child, PCI_EXP_LNKCTL_CLKREQ_EN,
+					    val);
 	}
 	link->clkpm_enabled = !!enable;
 }
@@ -1107,9 +1106,10 @@ static void pcie_config_aspm_link(struct pcie_link_state *link, u32 state)
 
 	/* Update latest ASPM configuration in saved context */
 	pci_save_aspm_l1ss_state(link->downstream);
-	pci_update_aspm_saved_state(link->downstream);
+	pci_update_aspm_saved_state(link->downstream, PCI_EXP_LNKCTL_ASPMC,
+				    dwstream);
 	pci_save_aspm_l1ss_state(parent);
-	pci_update_aspm_saved_state(parent);
+	pci_update_aspm_saved_state(parent, PCI_EXP_LNKCTL_ASPMC, upstream);
 }
 
 static void pcie_config_aspm_path(struct pcie_link_state *link)
@@ -1219,6 +1219,7 @@ void pcie_aspm_init_link_state(struct pci_dev *pdev)
 {
 	struct pcie_link_state *link;
 	bool allow_aspm = pcie_allow_aspm(pdev);
+	u16 lnkctl;
 
 	if (!aspm_support_enabled)
 		return;
@@ -1254,6 +1255,16 @@ void pcie_aspm_init_link_state(struct pci_dev *pdev)
 	 */
 	pcie_aspm_cap_init(link, allow_aspm);
 
+	/*
+	 * The state of the port may have been saved before a hotplug. Since
+	 * then, Common Clock Configuration may have been changed by platform
+	 * firmware or by pcie_aspm_cap_init(). The state of the devices below
+	 * the port is saved later, when they are added.
+	 */
+	pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &lnkctl);
+	pci_update_aspm_saved_state(pdev, PCI_EXP_LNKCTL_CCC,
+				    lnkctl & PCI_EXP_LNKCTL_CCC);
+
 	/* Setup initial Clock PM state */
 	pcie_clkpm_cap_init(link, allow_aspm);
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index ce86b6254691..35ab7fcf995d 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -524,7 +524,7 @@ struct pci_dev {
 	pci_dev_flags_t dev_flags;
 	atomic_t	enable_cnt;	/* pci_enable_device has been called */
 
-	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
+	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in cap accessors, saved ASPM state */
 	u32		saved_config_space[16]; /* Config space saved at suspend time */
 	struct hlist_head saved_cap_space;
 
-- 
2.98.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611588;
	b=v3sRbSvf1DxgM1c/fpTx02SXBxcap0e1VjJ17p2Ifw+a+hklLKCpSFbP9Nl+cGO8fkOt
	 La7hhhTjgX5FSIqJflz2xR9jrA+HocjMMaN+osycF+S1pRthG/3+fDWVqKzsdlQHvQ3lg
	 LIlnWVva7jDk4cHPCw0Y7Rig/i3xrps5Ovr5BUTPZ8KeOR/0nJ4pTbab4GE9ne/LM1FC5
	 qZaQPA+911hG9RFalvsdBZWfpOCEoCHY+ZD5P/jSY8uTgJ+GcIpoxHmGbcrGG5Zz58pbp
	 menRO5RxQys73abx42K3JmBng0pYQgXKpCVPmvHTNzemJthsztTDXStxS1JhlP3GXxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1S6huPlPHl+9Z1X09CQsaMrlGLFV1BCIaIzq1pnSqrY=;
	b=YE+0u8WwmuMDbfSRIz4ADeiCU0ErDeViL/h+3c8Okjb2Q232PlA/OYZ/WZSB/nDDaWxL
	 J+jAcr07t9vKSfhW37Z8OrfgTPtwY/2uk6Hw92B8uvjeDMhMqk62M1KH7H7jREZ8yQ/Bv
	 kRwzv/5XDNtd2tBDB0wSxaMv4wFWi7SdwgbTtF+4DFRuu2hHjjYHzyYvP/hbb/OMNHJbi
	 yV9/aamTUtg2TjyG7zjx/yIiVucXH1wl/FmZGNHXsDHts/Atm4u/yXZPSVjT3w3GYFvn2
	 6zB87zPaC4//TyL+gsy4hZWSEkwWMpZzhSDiZUJGdL++tX/b+W0S0s0zpgKKf5ntCkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMGLSBaK;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E68606A685
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 06:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E68606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMGLSBaK
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f23e273f34so3089936b3a.1
        for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 22:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798611587; x=1799216387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1S6huPlPHl+9Z1X09CQsaMrlGLFV1BCIaIzq1pnSqrY=;
        b=pMGLSBaKp1jRj4hv0e+yjiSlPSqCT77ceG6ZU2Zaw5nkfYJiiHyNZCgyMLbNv/9vmC
         QTQN9Q2EihoTPodBk5gg90+CYcnZl4/l1iBmCnoeqxuKC1v7miCsD3UIu6Hf8pgvV+9C
         q7/1IG+ZYGeOqOzbZKMA7PmJi2gLyj9OIJRrL/M7KAUUzusiiHwUPLcN57TGhVPcL5DF
         0gA0J5cREcbNdZqafDSErbzmfJtCqHcQrBRjvUuRYD4PTSuM9OydjwgKPZJq9Fzpyv6t
         U2t0tRIT0buSD4uLnlQSK+iHuMxCQdApXYsLEsFmH201s1eDVBYkx2Aicc2FwDzE7W9O
         yupg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611587; x=1799216387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1S6huPlPHl+9Z1X09CQsaMrlGLFV1BCIaIzq1pnSqrY=;
        b=yrH6cU+3lOr1PTpOtKZz5NnBDAWaIPIRe+s5DlQDbcaiXEzVXdIauMfspD+v9LD/2w
         hRTmje+ke5udwqO0pMkKoQNQd6OiWFLOl3EYydXGZs36cc2AiiAo+Azjf/t5czgDg/+D
         2jVuQUQ2FIXy2+z1RwCJn3b4g1S/cFxMa6edEBn0QPdWP7mVBPfkjGdKu7gDb1G9WRP0
         yDQVRVRSD6WqSVi8vb3wdtw1Qwni7Xob0oLVXGuP0MpAo0DBlwMHpYzTeeHeqVVyepFP
         agMSOZoLzwWidsNyfHqAvkHNlN3KIG0+b8TLpJbF71bcbQAgC9yQslEFk0IgEW86Gvot
         jUJQ==
X-Gm-Message-State: AB4q+uEsJVx3nCLCe+sxH9Guzkr5p7VjnoA6/TIFdfie2lAF8JXtT34x
	q9kFyLIfoeXqRhLdkIzktR3vj348xdxGUEoEht0T+ZVhIbO6CVjkQecW9Bk4tg==
X-Gm-Gg: AZFdTZfsv9VdSwRIZnctzrQ00Avvn18chsNn3ptGhN7ajCEQ8d5X9K4wFz2LpfwbGlw
	DVUYXmUIZ8Bf28oUrrTANwuVBR8SzPKUSQ3k9BrTHV3UKI0pct62iibQN0Acnn228XnS7iJ2sTN
	/p6mU9v/Dx7wwXuRsbbIA9f8Owzzf7Tu/URZPek0/qFhE7PxixTXYW31ZwYdqyRqGC2tpOR5eCb
	eywcmm1KvkAQqeop9eG6PuLuy+bbX2lAft4De6NhnDGOd/D4qRLq62pfP/jkMznqe4UeOOha/Ss
	uelYAT4Z7mNmiAdWL9UfuqhSed1WVxW0S6Zt3cKSlfr9bhRk1wdO4FsWX9LX3/6bX4nHSEZJEVA
	3o0BTdFCy499fFY4GrMNs38LaGf+ysNd7NDU6H2Y9x/V5L0mVbt7WzD6bPc05vWmtl3SxSi/jow
	tUzfeqnX+psL4LAx4EBgVWfy+wRbQ28ArRYMkpo4ofXa9snVuA+WlQqEWgXxkRwhVuk4y187JD5
	BsycmlOn6bG2bCW/Fcwa7H/WBu8ap8kLz106zK4qeGd6lfLwxm5J9qootyPdI5VVMJCV78qXST6
	0beJTm5BrjzJ2q8oGdKiduOFJHBx24VdPycUcnmFBwW14r88NQBIPlKAIGZR4maJmhPYAhTSvIA
	xedDJlLYPVOBHO+BDIYvW/HCSfs/MtXHktlAAeEB4Vx/31JWliCe5mz6pn1cZBOvGHJA9AbXBAd
	PygmKWjkO3cF1IlR5+9h5LYxpXMgHqt5fVDxr+KOWR1ZKhcf3IBFjDYuVZiFs=
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5963662a91.1.1798611587509;
        Tue, 29 Dec 2026 22:19:47 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm20046068a91.4.2026.12.29.22.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:19:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Vidya Sagar <vidyas@nvidia.com>,
	"David E. Box" <david.e.box@linux.intel.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	tianyaxiong@kylinos.cn,
	rathodpriyank@google.com
Subject: [PATCH 1/3] PCI/ASPM: Don't save Link Disable when the ASPM configuration changes
Date: Tue, 29 Dec 2026 22:19:25 -0800
Message-ID: <20261230061927.1659072-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230061927.1659072-1-rosenp@gmail.com>
References: <20261230061927.1659072-1-rosenp@gmail.com>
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

Replacing the whole register also updated Common Clock Configuration in
the saved state of the port after a hotplug. Do that where the bit is
written instead, so that error recovery doesn't restore the old value.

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
 drivers/pci/pcie/aspm.c | 36 +++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index e7988ab30932..ff5239301df6 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -322,28 +322,25 @@ static int policy_to_clkpm_state(struct pcie_link_state *link)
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
 	cap = (u16 *)&save_state->cap.data[0];
-	cap[1] = lnkctl | aspm_ctl;
+	cap[1] = (cap[1] & ~clear) | set;
 }
 
 static void pcie_set_clkpm_nocheck(struct pcie_link_state *link, int enable)
@@ -356,7 +353,8 @@ static void pcie_set_clkpm_nocheck(struct pcie_link_state *link, int enable)
 		pcie_capability_clear_and_set_word(child, PCI_EXP_LNKCTL,
 						   PCI_EXP_LNKCTL_CLKREQ_EN,
 						   val);
-		pci_update_aspm_saved_state(child);
+		pci_update_aspm_saved_state(child, PCI_EXP_LNKCTL_CLKREQ_EN,
+					    val);
 	}
 	link->clkpm_enabled = !!enable;
 }
@@ -471,7 +469,14 @@ static void pcie_aspm_configure_common_clock(struct pcie_link_state *link)
 							   child_old_ccc[PCI_FUNC(child->devfn)]);
 		pcie_capability_clear_and_set_word(parent, PCI_EXP_LNKCTL,
 						   PCI_EXP_LNKCTL_CCC, parent_old_ccc);
+		return;
 	}
+
+	/*
+	 * The state of the parent may have been saved before a hotplug. The
+	 * state of the children is saved later, when they are added.
+	 */
+	pci_update_aspm_saved_state(parent, PCI_EXP_LNKCTL_CCC, ccc);
 }
 
 /* Convert L0s latency encoding to ns */
@@ -1107,9 +1112,10 @@ static void pcie_config_aspm_link(struct pcie_link_state *link, u32 state)
 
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
-- 
2.98.0


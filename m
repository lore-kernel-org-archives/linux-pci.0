Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762218;
	b=4vlgVxGBCxKv6r3aoic453MtFqOICM5lISJWlsupLhNMfqgCSofGFk1XzK1vL6A+M+8s
	 ffLZjbu26PMVp6OrXFujwgxjSb2dw8SvoZme7uWj7+UrSOv3ipAXSFhNh76V1yjCMNEHk
	 SC5LIbI+aVmZAcr7S+pPaL4tpJYqSwFeomNMMV7WnmMyROr6UZj4vh0CKsbButecRvxGn
	 T+wfc7KrjrmmflUt2wBygUkD9DHuv7dXSd5lDy2sTl74A0r9wKzLcWoViH4fW/41Z9PHU
	 BTHvxmXrh5VlPZi9FenxJY4braQz837u0cs8rozVl8mqtRnxKORjh0TtABIoxmba6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lqV51ivnD8VPsLl1ISbsB/KQQQ6DEi4Bgb3ZlJkZcaY=;
	b=LBeEjs116rVQUlzK6KD7AwOFgyaHFBSXywQaDWoAF2TrkmKcUt9Ng3zdfZmD3UNwSO8e
	 6LBc0LDASwAOl8r1f+0KoItqymiVNRwJxNvp1r2cG+2juWwZDUlk3+mSRLAInze+gvMlJ
	 EjoZl832DrQXzjhCaCHikma6+9kuShfvCWh14c4XUjvSZah8Y2LTLLl7VAhI96dBCaMwy
	 rp07G4rLV9DNcBMMVAaQyYXYqrwr72qlHI8INryEVvpIoQdmhqLAumOFhDFRyGCOMxitR
	 LFouiAES68WBWX0gb5idTUL7w12WS+H/nIaCTftTZjoR5hbDCF19Y9tW/g1cgqaFX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDUb6rwQ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4DD606A69D
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 00:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4DD606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDUb6rwQ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15820591eec.0
        for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 16:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762217; x=1799367017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqV51ivnD8VPsLl1ISbsB/KQQQ6DEi4Bgb3ZlJkZcaY=;
        b=tDUb6rwQMc0KNVMVZxjvyld1Dd4LQ+Q/7G+Gp8fMxFQoW2wSkYlsGVzWSoldP9t16o
         ZBZLw4kAYBWrHk38I+keOqx0qExI8Vx/6MQO9JbXnC2czCumsEytYv1DN88qVSVUF34c
         E8IdnCxvLuabmN83VELwu6Mfszang1MoG31ZT8BCjLI5r7QDHMfvC0CUUYZygxTS4eY8
         oSrG4Cca9Jfy725Ap+h0MQgE5Nwf6gbEmve82ZDVlvOuJOTQcJsD9u/geuw++aS22Tb6
         cxXuGMmPgVN6BQYJXNsZfgJ7YvS2srVet00NBpaf630KjF7KAb3rMxqcLCcNjGaxiKL8
         yU/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762217; x=1799367017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lqV51ivnD8VPsLl1ISbsB/KQQQ6DEi4Bgb3ZlJkZcaY=;
        b=kTai69e4tDx3It8aodvvKx7oGCATfqm/GEYGzWNjLRGR1yPGMbOSD1KNCzs126JE4Z
         Cm+cXc78ZT5LhE/X3bIRPP3hJxjd9czIZTe1fBoUpqHELlBmdPBydYpBDfO1GT9tmIYC
         802uzRIz7GkcMup/D+7mySF5XV2JUfVXgaWeAerG2uie3YHPE89fRzIMFadjaT24hRGD
         zCRCHoq+wFJDC6uPKfEeqFsujnStn2peIXXGE7QDHJEylLsnF94al8LFs8RepO8AGoV6
         4K1L26MUXxLdO4FWNsWInyWbMHJNu5dhRzCshg5dFSjXhBtvaPGJqlrAr7dxtWi3teYy
         3jDw==
X-Gm-Message-State: AB4q+uEtBL7ca+xK7J0ofo02DxWAeaF91pbCvn87A8y32457jMNc0rON
	QBo9vQqzkPMXkLnE0EWb2l3Tez7H/EcEdAB9qUmI+kmhDC/EXmdILK9M
X-Gm-Gg: AZFdTZdk3D3S7HUNF/WXjC2dJ7lHA6lf/RU9rjGRuFCr7RAZbTjxTe/X5lmCeMOHqTf
	w0ugeoXgSWASChGXeurMOuBw29x9i2j1CiezwmBoLMtoPmSm0XllStMl8J66FFqgsHHSoJM59B6
	VZ6YH6dEBKSw+cKSqBvTEjz6luViN3wayizjQzAugS8lRiwzQQkG9AJ1NL2Vof26MAO3y/Q/38e
	J9zVLreAXPCafMJYLQFOWvHnrfXU3zFP9A7dXbjumJSSzprHKSpkzGDFWvQFKQOqXN6Saj810sG
	MfJsJBaRyp9eLUfEOIsjMwDnV8OZ6iFWBakge726xM1/LTwZpKGeH3GE5kvRu/sMwlCrVozUUez
	8XkWrHpybQbzYuMZ0j2NwO3O3nIiARFFip9ypun3Wnc1GjdiASEc0NKrK/CpVcxaWEFShNNkksB
	uZFCxHj8zAdvoWMq5FPG6Ef1rKi36vXCAI6Em9Tn4iZx2d9SR0JTHfJQbwKuX2VFLzwdko44Fdw
	X10K7wKnbRIvAWoZq1MdCjJoBaxiR5eob9bKHdSK95EhwFfuCDStRhhUqgahAiUAsRpWh55rseB
	LIgwnpgbwQjzlBlGHJnzdI0gQu886ixH3+WKugKy2OtYw84G/5rOFVvULYd0xRqMrdw3hFTVvM/
	pc5JltgNPnItFA6R+entbUorZcg8TR5Gsw1r8gsPA8SDaP/4cFQpmT2w2vEkdoHbOAVhbRrcmd2
	aUOdsA0SQuYBMCOIQgBD+90sSy0u6OrhCNbyXOyd6hcqQo3Q9iYvUYeMYSdUo=
X-Received: by 2002:a05:701a:cb94:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1c9b7f9cef6mr30640945c88.12.1798762216748;
        Thu, 31 Dec 2026 16:10:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm110306710c88.14.2026.12.31.16.10.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:10:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	"David E. Box" <david.e.box@linux.intel.com>,
	Vidya Sagar <vidyas@nvidia.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: linux-pci@vger.kernel.org
Subject: [PATCH v2 2/3] PCI/ASPM: Don't save L1SS state read from a device in D3cold
Date: Thu, 31 Dec 2026 16:10:06 -0800
Message-ID: <20270101001008.28142-3-rosenp@gmail.com>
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

When the ASPM configuration changes, pcie_config_aspm_link() calls
pci_save_aspm_l1ss_state() to update the saved L1SS registers with the
current contents of the device.

If the ASPM policy is changed while the device is in D3cold, the reads
return all ones, which replace the saved Control 1 and Control 2
registers. On resume, pci_restore_aspm_l1ss_state() writes them to the
device. This enables all L1 substates in the device, even if the new
policy disables them, and sets invalid values for LTR_L1.2_THRESHOLD and
T_POWER_ON.

Update only the L1SS enable bits in the saved state of both ends of the
link, with the values that were written to them. The other fields are
only written when the link is initialized, so they don't need an update.

Serialize the update with pci_save_aspm_l1ss_state(), which may run at the
same time for runtime PM or hotplug. Otherwise, it could overwrite timing
fields that were just saved with old ones.

The call for the upstream end of the link is not needed, as
pci_save_aspm_l1ss_state() does nothing for a Downstream Port.

This was found by code inspection and is only compile-tested.

Fixes: 6d4266675279 ("PCI/ASPM: Update save_state when configuration changes")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pcie/aspm.c | 44 +++++++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index 22cc873423a4..b9186f0cb9da 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -105,9 +105,12 @@ void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
 	if (!save_state)
 		return;
 
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2, cap++);
-	pci_read_config_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1, cap++);
+	/* Serialize with pci_update_aspm_l1ss_saved_state() */
+	scoped_guard(spinlock_irqsave, &pdev->pcie_cap_lock) {
+		cap = &save_state->cap.data[0];
+		pci_read_config_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2, cap++);
+		pci_read_config_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1, cap++);
+	}
 
 	/*
 	 * Save parent's L1 substate configuration so we have it for
@@ -117,9 +120,11 @@ void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
 	if (!save_state)
 		return;
 
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(parent, parent->l1ss + PCI_L1SS_CTL2, cap++);
-	pci_read_config_dword(parent, parent->l1ss + PCI_L1SS_CTL1, cap++);
+	scoped_guard(spinlock_irqsave, &parent->pcie_cap_lock) {
+		cap = &save_state->cap.data[0];
+		pci_read_config_dword(parent, parent->l1ss + PCI_L1SS_CTL2, cap++);
+		pci_read_config_dword(parent, parent->l1ss + PCI_L1SS_CTL1, cap++);
+	}
 }
 
 void pci_restore_aspm_l1ss_state(struct pci_dev *pdev)
@@ -838,6 +843,27 @@ static void aspm_l1ss_init(struct pcie_link_state *link)
 
 #define FLAG(x, y, d)	(((x) & (PCIE_LINK_STATE_##y)) ? d : "")
 
+static void pci_update_aspm_l1ss_saved_state(struct pci_dev *dev, u32 enable)
+{
+	struct pci_cap_saved_state *save_state;
+	u32 *cap;
+
+	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_L1SS);
+	if (!save_state)
+		return;
+
+	/*
+	 * Update only the L1SS enable bits in save_state. Don't read them
+	 * back from the device: it may be in D3cold, where a read returns
+	 * all ones.
+	 *
+	 * Depends on pci_save_aspm_l1ss_state(): cap[1] is PCI_L1SS_CTL1
+	 */
+	guard(spinlock_irqsave)(&dev->pcie_cap_lock);
+	cap = &save_state->cap.data[0];
+	cap[1] = (cap[1] & ~PCI_L1SS_CTL1_L1SS_MASK) | enable;
+}
+
 /* Configure the ASPM L1 substates. Caller must disable L1 first. */
 static void pcie_config_aspm_l1ss(struct pcie_link_state *link, u32 state)
 {
@@ -872,6 +898,10 @@ static void pcie_config_aspm_l1ss(struct pcie_link_state *link, u32 state)
 				       PCI_L1SS_CTL1_L1SS_MASK, val);
 	pci_clear_and_set_config_dword(child, child->l1ss + PCI_L1SS_CTL1,
 				       PCI_L1SS_CTL1_L1SS_MASK, val);
+
+	/* Update latest L1SS configuration in saved context */
+	pci_update_aspm_l1ss_saved_state(parent, val);
+	pci_update_aspm_l1ss_saved_state(child, val);
 }
 
 static bool pcie_link_has_aspm_override(const struct pcie_link_state *link,
@@ -1105,10 +1135,8 @@ static void pcie_config_aspm_link(struct pcie_link_state *link, u32 state)
 	link->aspm_enabled = state;
 
 	/* Update latest ASPM configuration in saved context */
-	pci_save_aspm_l1ss_state(link->downstream);
 	pci_update_aspm_saved_state(link->downstream, PCI_EXP_LNKCTL_ASPMC,
 				    dwstream);
-	pci_save_aspm_l1ss_state(parent);
 	pci_update_aspm_saved_state(parent, PCI_EXP_LNKCTL_ASPMC, upstream);
 }
 
-- 
2.98.0


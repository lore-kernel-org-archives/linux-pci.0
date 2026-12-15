Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371664;
	b=tZDa+sG45aHo7Kbnbob56lnogb0RhttZPVfx0Le7rEBeTxejKUCNVXOMwYeCu4BxyjET
	 avBfKZOlWP4TxsT8wHYZcCPDnMLelncfxX3xhd8RUeRnzHKCgspeQzRCxwQ2gKMRrLoc4
	 xKEEUrVMbJj/hMY4Fi7kedFh9OO4zGZbQ5Yg4z4cqBXyaztfuFUpcbp1prDSwd24IGEYg
	 qK26VfdpGKspn/+cMtLVoFszMPkWDnn6GN+bhZGXnigjM0cHdAFof8FZNa/IQpDTftksM
	 4uZQ4aKzLI0+2ECUqGY0gZCdi8IQwzEncH35eDS5A0u4otiiO3QtFxZKpEHDvaUygCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
	b=iRsS0mdqmecOgNBeDKL20R+ZQfJFvehV66WJTnysrg0w5wJdUNAcO6L55JDNWob0lrBl
	 MjQlpwr6qvVHf04DuT86Igu9EnGKpHqqkR8f7G3p5Mu461tzJ/j19cZqscVMlS+SPeVOH
	 Sz5LgPjYcVagLejrZmcMeNGyqVolMPOvrX3ZKDUy8XMlfNla0jCbTHyHn6rVURVLcRVC1
	 0sz7WBlPAE/P3WMe6NYCQh44EbywoYRYDrsc59mJ4OvlKTAAGAoLxUqGJe/fu9szXfokh
	 mR2kBa/GTL5gCYd1FCfVRhfxMJyqOifpujmKvEAvCMQagriA5HmjLWirWdKiIzf9vqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aQcJZC7w;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E277860A260C
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 21:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E277860A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aQcJZC7w
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-702889d6f22so720215eaf.3
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 13:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371663; x=1797976463; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
        b=aQcJZC7wDpwwjfZIFxIohGt8Rtyx7pz3uN5fEcUmYx1CJdyBc1HxjUlB4YCMMeFJx7
         eZ6u15a0vZvwSJrxrNZCx9QwJ6KugBmV27Jw7cdaH9GdZ1tauAkC/5APv/DghkgKqNkM
         Wj6PUHrBPbW9f9qlKFFjT60sFrcmPyvX4SF/e6//CLEcohcOISJU0kVu5jC85dVsoBcD
         KZUNEn7v3aJn/179UCfuIRGR/qhZe14Pyz8p8cKpla7M0fICC1v6/9GJsv+SN+PHSoCh
         zE9jlUur6nROF12VzLhVnwrLgD+haIAIeLnjhMBXc/hFVdfcZkFFH3NgFlFoG25De9/z
         ysSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371663; x=1797976463;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
        b=WI10tgeN2L/YXpWMGlYQcssPAXnI6MmkR7n2OFRtwBlt+9OvTzF9KRLL946IcYDmjy
         BtkE/h7HdjBzBQ5gCC+fbqfOs8PKkwELbLj4UOIRDPqsUCtrBY8mFfWmne43S+Wpcz7L
         UJrjNiXkAvopPqKnGCwO91L+1SohYsQQOBVCUUjhulb0S5GmySwaDL3EZwLiSds8ZwoJ
         dGOhoorv687NcTNHDgYI3x3/rqUnF5g9WJQ6BLbAuZ6RBicT2pP7BrfAd//XLOlxY3WG
         SrLpnosqwNA/8fXYab6OL8EuoGhRNlPFrXRk4viGYgJRBTcKcGD5OAjDt93sjTWLcTxf
         vBgw==
X-Forwarded-Encrypted: i=1; AL+hErGORwSbd2SmHXJ2xB3F/4vwSrUUm9+TKm/PG3t9PwoM+Iaqrn6278wiL0oj0aDC/KgChxd7o645pwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4vMHbFPaImEJCc29P3ATMGPwYCSwT3y43tJU1MJ/gEnZ0wO89
	qIZ7ObWp6iNZmqiPUqkdHZ2ozdMQJS8JyC/CwP2XSgyF7z8xXwUGRekLJaII9QDnH/CaNpQXz1a
	HRBmf0cPk2LRe8Q==
X-Received: from iovs22.prod.google.com ([2002:a05:6602:2bd6:b0:9e9:e318:2af9])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:e18:b0:71a:fb85:d073 with SMTP id 006d021491bc7-71ff902cf91mr46795eaf.85.1797371662743;
 Tue, 15 Dec 2026 13:54:22 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:58 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-13-dmatlack@google.com>
Subject: [PATCH v3 12/20] PCI/PTM: Save PTM state in the saved config store
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Save and restore the PTM Control register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

Reserve the register in pci_reserve_ptm_state(), called from
pci_ptm_init(). pci_ptm_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pcie/ptm.c | 33 ++++++++++-----------------------
 1 file changed, 10 insertions(+), 23 deletions(-)

diff --git a/drivers/pci/pcie/ptm.c b/drivers/pci/pcie/ptm.c
index bd3bd39f6372..b932d0b40b04 100644
--- a/drivers/pci/pcie/ptm.c
+++ b/drivers/pci/pcie/ptm.c
@@ -34,6 +34,11 @@ static struct pci_dev *pci_upstream_ptm(struct pci_dev *dev)
 	return NULL;
 }
 
+static void pci_reserve_ptm_state(struct pci_dev *dev)
+{
+	pci_saved_config_reserve(dev, dev->ptm_cap + PCI_PTM_CTRL, sizeof(u32));
+}
+
 /*
  * Find the PTM Capability (if present) and extract the information we need
  * to use it.
@@ -53,7 +58,7 @@ void pci_ptm_init(struct pci_dev *dev)
 
 	dev->ptm_cap = ptm;
 	atomic_set(&dev->ptm_enable_cnt, 0);
-	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_PTM, sizeof(u32));
+	pci_reserve_ptm_state(dev);
 
 	pci_read_config_dword(dev, ptm + PCI_PTM_CAP, &cap);
 	dev->ptm_granularity = FIELD_GET(PCI_PTM_GRANULARITY_MASK, cap);
@@ -90,36 +95,18 @@ void pci_ptm_init(struct pci_dev *dev)
 
 void pci_save_ptm_state(struct pci_dev *dev)
 {
-	u16 ptm = dev->ptm_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
-
-	if (!ptm)
+	if (!dev->ptm_cap)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_PTM);
-	if (!save_state)
-		return;
-
-	cap = (u32 *)&save_state->cap.data[0];
-	pci_read_config_dword(dev, ptm + PCI_PTM_CTRL, cap);
+	pci_saved_config_save_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
 }
 
 void pci_restore_ptm_state(struct pci_dev *dev)
 {
-	u16 ptm = dev->ptm_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
-
-	if (!ptm)
-		return;
-
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_PTM);
-	if (!save_state)
+	if (!dev->ptm_cap)
 		return;
 
-	cap = (u32 *)&save_state->cap.data[0];
-	pci_write_config_dword(dev, ptm + PCI_PTM_CTRL, *cap);
+	pci_saved_config_restore_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
 }
 
 /* Enable PTM in the Control register if possible */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


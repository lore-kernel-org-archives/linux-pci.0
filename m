Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914748;
	b=b+yfZ4BoG/d00g7RAgxVuZrbJmEoi/xNJgP02xHmWLzKWLmgDTWN8nZiHEEG2WSPWUlY
	 QiGrKN3aCYXJ82m6cQhEerW9NVGz3jYo5CcOZS+H+nBPpk2WtGObH6nMdoWWLAez6aBrL
	 rzNR+rM3K02d8X/QihNWOAg4zVCcJv3Oz30jncaH39iQ5MOZqeYZq8EHnCtZlW3xQ5OFX
	 ALjV7ZJdgCRvQN+xHmQjunTeu+g4/WOufzSwXLAeGu7qGBpV+vTrnobOnqQMJk5I9dz4S
	 D/km0fgZdXVO129e3cPO2D0ttlJPy+q7414/C6e3CsNpuJnJjC5j5ncA0TDovNVG+NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2RL9Hf1tWsoEB+GzwDmdBJsgMHzSW5riUBw2Iw7VDRM=;
	b=XSVftPydWj2uWRPQBmFHcG/4mKzE6MJJiwFEJCsvzqlTj55DrsSkzP4WaJLbyf8VVdOn
	 N5+JerBVmf+uePjaEmizLedx54qQ1O29NqSXlBMtuknpQOxBV9OaYF8jAP557vAHos+Ja
	 /S+fbwKTUIz5BO7S7HHp/AX03K2nbAp4Owo/VUcxJIdnwd34g92/ml0lPhNGcQ3EuPFPO
	 gP9/h+1DHxBiPSD5mPeyjojzPSgdVQTtU4yLFdjgORwT3mxZiBsz2XIzsGsOQHvUsr3BH
	 Lh+XC0em0YOnyiHbtqkaepP/o24h3RmgZKKEHUk8aNVcI+U+C/WQJDGjpGMPigUrMzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fcwciMav;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8B2606A687
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 04:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8B2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fcwciMav
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f731a544d6so7200135ad.2
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914747; x=1798519547; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2RL9Hf1tWsoEB+GzwDmdBJsgMHzSW5riUBw2Iw7VDRM=;
        b=fcwciMavv5yRhnMHPPN2tKU+2wFjmRqBGAOCJk6E8I7eIJwUEXjYSIcmQkbADl9ekf
         74I7iUl6qMEbyge4jKnozeSKMxemE2By4x96EmqIGEke0w0qiY2lhgUP97QWs5cHJ8SL
         DZUFtCkFX9S3PJRk7n0ZVj7ZytFvcGgmJqEm7UVoHabo6BHZxrfYYb9iLVSOH4Gelwxp
         8bxPxMVtn/ZB7TbjeXVH3xBlWDzZpnmYb70b0DTM0lFsgvUz1JBNKGP+WJgI2vqdlZ0r
         Mbye9UZIvgJedrA7ZG1P/8GVdZRXwlnQtGe3cMn1j9jPMCOP20SCJThrgVnCS/hFZN6h
         HsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914747; x=1798519547;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2RL9Hf1tWsoEB+GzwDmdBJsgMHzSW5riUBw2Iw7VDRM=;
        b=GXbv0+3zf7VpIU2UEvzQzofHq/CIB0e1HQJE7Gls3afQVCQfg0O0yQozgWxSIVxH1H
         eMNVk5NI1ND9RNK+2UB/8DNyW9BBfphSUSmywslej2PrWOcht4rL4RYhlpPgMLA6ySCn
         eOViiyWWSqJDuj2jJxkN8SC6ShX3czIVvTx6du/luG7PTz7nsP1sRN5Y4XTO0nvOh+bF
         kxKcnjMZ5dBB4trXsD0/4iSgVqVh1wpOZmRPsPgQKzDHiMTuOQlBmPidsb8m1CahiYD9
         YgzKbs2aRowWyV28ZSkIHBH0HoOC/560KfjTStyz/XiUy6f00Jkep/eCGh/RlvbHlX3K
         uWcA==
X-Forwarded-Encrypted: i=1; AL+hErEoWTMoGx6/6J54PuNI+bwM0E7z4MxlpqAjkiqqH2NcXeniDKZOWUW+VzAIP+6FdhGRqx67ce1VKqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+gsEg5ke9S9Hg75RMI3hOAgkD4fMjm4Wwh/f1nuGilljABeTT
	zhpGojIC8/HHkIJ+KXM31614IXus1uLFOyL1gxDB23dhXC7IdeIklnU5uInegFSVJ536+63Hfh9
	7N/V1O1TYMCOBcFm1gMlAOcAXzcOZUefnng==
X-Received: from plru4.prod.google.com ([2002:a17:902:b284:b0:2f5:361f:990d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:4405:b0:2f5:595d:d3fa with SMTP id d9443c01a7336-2f77232129bmr5457735ad.33.1797914746613;
 Mon, 21 Dec 2026 20:45:46 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:43 +0000
In-Reply-To: <cover.1797914708.git.rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797914708.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <520b9ad219e1a4faf853258cae1a0ede1e1983ad.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 2/6] PCI/ASPM: Check for saved LTR state before searching capability
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_restore_ltr_state() walks extended configuration space before
checking whether LTR state was saved. On functions without saved LTR
state (non-zero functions, Root Ports, Switch Downstream Ports, VFs),
this wastes config reads and stalls if the device is unresponsive.

Return early when pci_find_saved_ext_cap() returns NULL, matching
pci_restore_pcie_state(), pci_restore_ptm_state(), and
pci_restore_aspm_l1ss_state().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/aspm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8466..60bed5248a59 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -58,8 +58,11 @@ void pci_restore_ltr_state(struct pci_dev *dev)
 	u32 *cap;
 
 	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
+	if (!save_state)
+		return;
+
 	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state || !ltr)
+	if (!ltr)
 		return;
 
 	/* Some broken devices only support dword access to LTR */
-- 
2.98.0.rc2.307.g244b56dba8-goog


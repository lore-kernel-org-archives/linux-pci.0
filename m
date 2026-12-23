Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003596;
	b=LAV6N2e9ZA4rRt/pLwsRD99u3acNYWXPSXd0pWAgbFLBvGqugZlFspu77Hp3Djs1ZDkN
	 ULDnydZNxFiclfZK8LLOXtj4yoZeD5bMDnzVYCET1dnkqaUWmg+KruERPnNvMFpIVU/Mq
	 B+sV+oZ1l3fKcurv7iW1w3LLRKnYmxKiRi6oPqanbCbaW0RtYO4A6cpkdqg8EkrBvcQTC
	 qHccbLAEUOWFNbK75vXHYO22GIcFlOF0hQh0oiOJAOdLGmRiVBlYvoysXtagpr2SNYBZd
	 9zXRsxYNjy2qmk62gWcRy1X8ItNIuu3WL8O2/uZLwusuxBPbiEUXoulw0JzW2y2D0uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/y+CG3RnsRWIDjc9NJS/wT68hwGa54Xw5gFXO69tiAk=;
	b=DzaithP9LHxuG4K6AqiZMmD/qa4VeAS1mj38elkaDyHz3KTWlcaPUEAFf1clYrbngYy5
	 6zekhE+YK+2OCwV3mtcj7qklyFUEnnBHduTnEFLdklFG9h9ZNZzSBIzVYUo+bM8keULr3
	 7ftearlwoXWav/1aaQzqVkufazv97CTiBuGUaFu3uRP0sPNPoUA56U/ibH4/kMQVW6rFo
	 pCNZ4XHGB+qxD3FDOqVCyvOctoX/ulIrL+Ozn1PlTQXIHbvA55AK/HAgSIpayKxU8vRls
	 mFjvThXOIHS19w741Fjh3KJH9wNv5jUlBIo+Gz59h1K9ow9Xgv+ljBXnG/53BFJjZlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A01Xb8Py;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6494606A695
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 05:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6494606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A01Xb8Py
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso1495577a91.3
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 21:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798003595; x=1798608395; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/y+CG3RnsRWIDjc9NJS/wT68hwGa54Xw5gFXO69tiAk=;
        b=A01Xb8PygcKV50oA5IOM/HvYGf/QBz36V9HzTQ+spK41XIkg4zEvWshpfvTcpJ1Bdi
         qaXhp8KUgNtj/laN1VnGJzd8kfOW1q3vfOvf7l0MXu0P7u8aIIzC3FNqa7OEZSZTznR3
         0hoM9w9X9MWwsoPSrPopqMcme+bvX7k1SYG6Y9s89aonehmaydj/lvQOHSN7MR4dQ6Jq
         e+fbfREoqNmieD+plFuECl3wEo6TsL/OXiBzcG79ZRBB5J/TrL8bv5rXFepozikLJ/ni
         lXffOoSuJe3T+zUeJgiOD9Rs/bGLmZ1Zzu/EX7QrE0q5pWK065Vm3xZh59M0z4RZ/y/F
         WnzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003595; x=1798608395;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/y+CG3RnsRWIDjc9NJS/wT68hwGa54Xw5gFXO69tiAk=;
        b=X04tvKKg80xaPr0+hIdXtWRNpQkVtMAPzkezXS/5hjsUu6IlzX17FbB8/13D5FPiku
         VlvudErtPqAFPeytrtfoaFhweI/qfzVZ7PMYieoCOd04CKwTGjDh1gFpfgEv5jA7OeN+
         NLFu7LgMcIdsshbSvdMvKeRcbSrM01TroxfuGBnHC/HC7YEcUrkM+MSw6lxH3YAZic2o
         0c5J1C9REX5ltT3W4Pelad8JiQOBYrks0RctRI+tdc9aBHXcXwCUxw9cKnMjt5X3IE9K
         XDoI77u6uifD4UxHhloxklz8S8RqLMwTNZ6kywQ9xaEt4pwtTlbkVgLZe6RK76j+uT0Y
         7y5Q==
X-Forwarded-Encrypted: i=1; AL+hErEhssVezwXqVObHbDqU5LBY7YXVKIFYnkaxUxYW/bAAxWCTe1xZqH0+bFvFBtTARgmBB0Ja7dUSMSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmtVoFJo0GR/W+zr22gktUuomiRMq0JwapRhs168YfDPkJUBs5
	4NkVm4o0AWwACnEXAyWgLezFj8Szq/s3b1yWYFiEck+Q5z10dQREYuUqxp5aQIRVv0gYWpT4abU
	OptirGe+nlhuoWsgRbgLMnN1bLCY+xJpLBA==
X-Received: from pgjb14.prod.google.com ([2002:a63:cf4e:0:b0:ce1:5095:5532])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:d00c:b0:3bb:8e3c:38c with SMTP id 98e67ed59e1d1-3bbbb9da8b6mr3810204a91.57.1798003594859;
 Tue, 22 Dec 2026 21:26:34 -0800 (PST)
Date: Wed, 23 Dec 2026 05:26:31 +0000
In-Reply-To: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <d20fdf23016db137d568fd6ec1ea4f1742e0d863.1798003391.git.rathodpriyank@google.com>
Subject: [PATCH v2 3/7] PCI/VC: Check for saved VC state before searching capability
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_restore_vc_state() searches extended configuration space for MFVC,
VC, and VC9 before checking whether any Virtual Channel state was saved.
On unresponsive devices without saved VC state, these three capability
walks generate unnecessary config reads and can stall resume.

Check pci_find_saved_ext_cap() before calling pci_find_ext_capability()
and skip the extended capability search when no saved buffer exists.

Fixes: 425c1b223dac ("PCI: Add Virtual Channel to save/restore support")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/vc.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
index a4ff7f5f66dd..d61e5c9a6b3b 100644
--- a/drivers/pci/vc.c
+++ b/drivers/pci/vc.c
@@ -395,9 +395,12 @@ void pci_restore_vc_state(struct pci_dev *dev)
 		int pos;
 		struct pci_cap_saved_state *save_state;
 
-		pos = pci_find_ext_capability(dev, vc_caps[i].id);
 		save_state = pci_find_saved_ext_cap(dev, vc_caps[i].id);
-		if (!save_state || !pos)
+		if (!save_state)
+			continue;
+
+		pos = pci_find_ext_capability(dev, vc_caps[i].id);
+		if (!pos)
 			continue;
 
 		pci_vc_do_save_buffer(dev, pos, save_state, false);
-- 
2.98.0.rc2.307.g244b56dba8-goog


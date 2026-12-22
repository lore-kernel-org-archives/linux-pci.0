Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914748;
	b=0tQNolVu7kbGU2vWVDF28VxM4whebytin1tDzfCuO28UEAe2UG7vjtCFSOKmb2qFSCl/
	 33DTgwlykjv17VdBk51PXHDfYrfAgU9QbLNcH1lDZSJ2j0roFacYCIvuTbM1Isw27yA17
	 dmpk7BkhiSXWQNQ/TRw5U8CwCa+N4mPhV8P4nydUUHahEUYwIKz7YF7KbVm39zxWKJKXV
	 GlWrMHpcZThzp9NeqJ0xBh1zt7wv/VMPIg0VDc3AG53IvTM/ayu6pTBqnl1RGeV0jVs8B
	 RqUFRcw3qrTzNiD5cf0PiCXQeF+qxjujDeDvaTLr0Mn2HAZ/TDdxhZrumX8YdsZdvUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hmAwOZrFFIKj8NTYlgvQatk7DxYDpvt3MSZK20swwl4=;
	b=G1oj4fcvbrkUHOXet+4DjXoShkA2rIEnZ7sUDjFAMTPZ1jNLFqYyEsZQi83bIiMTMMqF
	 w0PQeFRmuP0M3CSciQmH6mY+l7vdiwxQQnkeoC1KFaiNN4vfwDFk+5ZYEj49JovWodiwJ
	 vQ97iTdn2l4eAzXcP76ZEjqbINWQWgE8Ge36AeDDlGEmL9mlYFwMAP4Z8Ydm7AkXs7A3c
	 GnT2yyFRwumtrlHZ1BFzpsMlQrun6Tv+E24qkDTRAUTgeCULueQHorZjRRAGjEEJDImNU
	 0V1AZfpujBy2IMrYFh6OMUkgqHGtGm8NYI0xA/9mcb0rI0Ae0kiVnNgyf8b+T53+qtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GN5lV5TH;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806D5606A680
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 04:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806D5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GN5lV5TH
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f24b1c3349so262049b3a.2
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914748; x=1798519548; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmAwOZrFFIKj8NTYlgvQatk7DxYDpvt3MSZK20swwl4=;
        b=GN5lV5THC00PANzcaExvqumKfMy9RegUxNW4+jAgXJaDk9nKyxBAw16/u4rGEXhm2s
         e+APXYPbK2gvm9mm7PtUTEIt+ElBXp5r/g36+5otXNeDDkrvkK0Ax0v+jQN8+XcbdaUm
         Ze60XAvMa1dQUHf9bgOTI3uYue/XpaLAFquE5LVRdAsO6ecP4c+Q5FOtla/O5d8tJ/sh
         3VJwoRvKM4lL0Yw6UuM4On17PkcyALDW5lEZ6VQXgDj2R2WfBxB43mGBHmtKpdt0Ohtp
         q4q8T8yeTzfJvN0ERCX2WNnNw9N731NPbi3BRqCcKinEm0FYWDUOQZG9hHkNqDp7fc5H
         ZlAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914748; x=1798519548;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmAwOZrFFIKj8NTYlgvQatk7DxYDpvt3MSZK20swwl4=;
        b=nr3fqVwTgfPtC2jktTxgrIbS9TDG638DsT9Ku9dsttkzzQ/+2QtcNLU5fxOddLwNSK
         TPZwTRNr9BgRhe8yjjplNaRQH75QIHWxfZlC/M96c2Q/1CiqBYy+MUWrcoN/LP6Q046w
         ihogCzXFypgGayRSBSpWTWgcB8vcPWRkRZczy0eLISsQGe3QlTEY8fIxvt33SksnVJML
         8M+2zwkS5JTqqazyMPSCRvdVxEfL5atOCXbH14foCOSs9oPHu6WtxADDacgd9nRr4zId
         +QIzOaafCneIF9FOKazjDBiwsIsQJ+LRmnkSCONuObRv4D1VbQHdwrgH977FBC7zuCQk
         6i7w==
X-Forwarded-Encrypted: i=1; AL+hErGaBcH9Igse+tUxrm3za/Rbbx3uH6Um9WrhIvbSjIzTQeMMY18mXXQD9H2id5rgq72zVWf/p5Q1/cc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXXOVAmYHDUFIsx21ggIAPIinhGP+qBNfbATcNKYv2d4ErmKL2
	wTMfY3h0noSUuBnFHr3jRoRCufg/An8dwdDrQW44caJY6bnpPQmsueWrTB5HQKkhLOBFxpl+vVb
	XV2zsa8ZoO2IbnVnwO06LbB6+rxeMl4zGFw==
X-Received: from pfwp35.prod.google.com ([2002:a05:6a00:26e3:b0:8b6:9f1c:546])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3d55:b0:8df:b7c9:8405 with SMTP id d2e1a72fcca58-8f274dd60c2mr777870b3a.26.1797914747439;
 Mon, 21 Dec 2026 20:45:47 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:44 +0000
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
Message-ID: <c4e7e949c9831003298c2d9e80f9e60ed26d94fd.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 3/6] PCI/VC: Check for saved VC state before searching capability
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_restore_vc_state() walks extended configuration space three times
(MFVC, VC, VC9) before checking whether any VC state was saved. On
unresponsive devices without saved VC state, these unnecessary walks
can stall resume.

Check pci_find_saved_ext_cap() first and skip the capability search
when it returns NULL.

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


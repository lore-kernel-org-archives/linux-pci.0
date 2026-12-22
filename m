Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914750;
	b=b5vuqfaXAq/Ko7hzL6xd5XbGMNqe2qmaFLNeTx2r6cDK+K6nt9Gj/M4O9eo9v4ozJtvT
	 qZqQl/KLbHdEvsbCIkNXaXXuwbcVsAjTw+HYW+qwLXj8xhgUJmJbi2LM+6KLx5aXICzLe
	 JDTl59kpGUFaJYFUOvK0GNnEszg9JhC2j4UaJzhjQbMucczzzNdLoi+IJaxV9gx7ouuIn
	 2fNTQQxPbilrlAI54HfEksNKHusD4khQgIIvghr2LLJobLvQMUS1Xvh/WJj5eyENtPj48
	 m2KzvT3ndh8eNhPyniMJY+/kyydZ6MQIOHD+6KJ865P/afPDXH4VQFBGfBD3xcw3teg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1reQBa5HENvXVdwZnLJKwOVUm2r7saUUeXQTFibEmyE=;
	b=KrtsTwp/g6xJobVNTKJddVocoHrXC9lnRvn7ocMfWcylp2zoTJRbxxE5qjG5NKl+Oc6X
	 WMpeCU7759cQumXW7w3HVtdmRaXJ+1SYf1XnCaRkLBf/XpmcQ0YEmZs2SM4p9Q89uBbxw
	 HpIe8LytdJjN1WGgeZWyi2UKoZiA6DMKWvz2eDbOR7DJinGpIVkUYIcgZS97qLXyOFpJa
	 KdPnLcyfz+pA2w+AtZO1zH29ZdN3JXkSA++1icDWdH8Nj36HZBh6Zs+bSaihLNVoYNWDm
	 TK1MKlpyTW8VtGZgOLd+ngiO+m5sHIpH33ypanq3j1ijEEpNdxY6zzp9A2C/0XcOjPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BVxk+LeN;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFF1606A6AC
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 04:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFF1606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BVxk+LeN
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f55dc6138cso4829435ad.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914750; x=1798519550; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1reQBa5HENvXVdwZnLJKwOVUm2r7saUUeXQTFibEmyE=;
        b=BVxk+LeNpZrA2dtvYaG3+CQuVDnKz7+9CqHUxmgM95trY2F607yYwPc3PYY2wSM1Ko
         1TLYheGvNmpWYV/VUEtPNek5PfAz17BLVUzPLO7dH8VJIJoyFF3QpSJOkiGKENkM/xfC
         06q3GKbNkXEZ+DYekWnr61pygxMmXxsZz1GU3UQMQCQpfhR7Jd5P/9O0m3lNED+unJdi
         beJcId4Ezoen5CTOfzMzBZUZ06yL+wJeCpvxxomtCIGryHV7gqjtr/Y6Cktkl0eR7rqr
         13rxO1KqJIQP9MMNSePFXszRNCpxsGaIW6iwWd6G9i+ENf3/PNj4vwCZzg7lsQ/yoVj8
         rYFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914750; x=1798519550;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1reQBa5HENvXVdwZnLJKwOVUm2r7saUUeXQTFibEmyE=;
        b=PtHPKOdiXhD5Xd0tCuXw8ljNuxowd3i0oLMFuVVh7vhEEKEs9r9nOOdSbtyL1YUIfE
         Z2QYv3YixxqcSfmDvfJ/pf20twpQ6advyRKR9DmyaixYu5rm7HWXLAOVq89LxhHUkMYO
         cDB8PfVsZbasdkl718qUMica3aR8jI/wkzZnhrL38KDg7efwFz3rYsmzTylUw8vi63Ty
         aE5CmoQ+LXn+4L94u9vqDlT4qIVgg6hi3Aef7IS1vZHuf25uiIF/6WAbqvK8uZw3rt3e
         OwrBynQ4RJ16ZStRlw1qkpKrmumuRrZ+Pg/5NEnt07LbvF1kFIwBYhN+xMwCGkSCxVP5
         0l/g==
X-Forwarded-Encrypted: i=1; AL+hErEPyz/mrHip/IacNJM1Ki1X/erKhV8VWve/k6B9biQkmOtfeisM6fc7e/CiYT5ACmt9vC0TgHL0S0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfs5+0yXPB4eUIZGfWp2mBcS1347xcujd7Jtn1oy3VyDNYI3q7
	k6Cvq+6ki2Iug+4aHhoZtTYBjjFTpvACfscmCOoxgsI6Ib4pbUbPJJaYJbdc/7OieRYxwmUTs1f
	l1Pf9NugX4gFve54Sori4o0cMnm095iGc7Q==
X-Received: from pltm4.prod.google.com ([2002:a17:902:6bc4:b0:2f0:40fe:b59])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:41d2:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f77213c98dmr5406215ad.10.1797914749707;
 Mon, 21 Dec 2026 20:45:49 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:47 +0000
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
Message-ID: <dc4b6fe42398868a0a2a3bf710b6c91bfb9fac39.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 6/6] PCI: Skip restoring saved state of disconnected devices
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When pci_restore_state() is called on an already-disconnected device,
pci_restore_pcix_state() still issues config reads via
pci_find_capability() bus accessors, and pci_restore_pcie_state() still
rewrites the upstream bridge's L1SS and LTR settings.

Return early and clear state_saved when pci_dev_is_disconnected() is
true. Keep pci_channel_io_frozen intact for callers such as
eeh_dev_restore_state().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index fbdab874a808..3c3c2cdd3d40 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1861,6 +1861,11 @@ static void pci_restore_config_space(struct pci_dev *pdev)
  */
 void pci_restore_state(struct pci_dev *dev)
 {
+	if (pci_dev_is_disconnected(dev)) {
+		dev->state_saved = false;
+		return;
+	}
+
 	pci_restore_pcie_state(dev);
 	pci_restore_pasid_state(dev);
 	pci_restore_pri_state(dev);
-- 
2.98.0.rc2.307.g244b56dba8-goog


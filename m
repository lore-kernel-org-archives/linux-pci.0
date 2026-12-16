Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394164;
	b=o08ssPjRrr/2efLLllFsyN/yzugFja6xRRsQCX3rPFY2bAI+JCMlP+WQyJrXvzb5Pf9s
	 8Kh0ZRE73ZGB1ozFxHsOeouUxw8ajjokATHz9YbVtxvKf+ngr4A7wzb0wdoDhrgKJVPEn
	 FaQdGNqa0ZRkOUUWIQXDbMVVQY0LzfR1ylLIxSS+nWWcE3I1JZOnJtbYWXCP84Qa280ED
	 l5j8sVTbnTq4rt/52Wr+ZXdinKd41Kg0OiKkZhR8TqCOemWvYOSx/jh3p4KBNdKUHkj/I
	 3A51foNuJRCTI3Evjm6dQV7UbN0ereKqM7Bxpm+yZoptW7+cvIdLHN0BWHO5WzCdzPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7I8rL3NBhV1kr7M/F/uP/fpxIruQv8fH9l8wprXgSqI=;
	b=xw/ToR/VBzKl7tathLX0GC3e98qE+iXxBovn0v4g5klDgGco7J9d6WRHQCy8w4quXg/G
	 vwcQNgy22OqS20bpr46vnGqCH+lb0NesriQ31x5rkoP1Gh0swId+XR+KPIMkofIMKM9rU
	 puPE0AerEhMSRtlpWIyc16iuJgBDJeiQS+auUwGYuv3n+suKdJnmGecqyWz46QJjZe2T2
	 sRHcHf0txpwfGhL+AQykekljbp+FD/8Q3yrTJgD56sEm9BFyFIe5vs+g31UsbjqLFIjSH
	 uggtMipOKaENJf+HH2ImBhwyJnw/qyWSdFCSZvfQJzFC5ac53up6Dlb+m/ykPGAIAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HsGl4G8Y;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5F6606A332
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 04:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA5F6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HsGl4G8Y
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1760837a91.0
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 20:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797394163; x=1797998963; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7I8rL3NBhV1kr7M/F/uP/fpxIruQv8fH9l8wprXgSqI=;
        b=HsGl4G8YEgDMR9FvTp0GiGMxwyCue+xR0tOBndYhFyQPv1YJv2R187M9LMUbzsNUHz
         X3vg8TRPczKdH33bE5ZHXlwej+dwORQP4T8CflJ89ASrkY+2wL5gQs+FUvsC4hVV730K
         ap/3ig8nV+Vl8Gf3mkS/b04axG6leAa+OHOT5OFFKlcLY90dxXeuA2SKDzu5QHnQOLTY
         XCk7QzCtx4Fr4bUM6l6OS3mBUypFkkCdKWkNd8DeXhTqf5QKaTH7/GFrdDFHz8+uhOgi
         UR4NwJSe2+kkyb2T0GBfSLA7OZ3CCDhQZc9sRrryCBG33vG8edctuuwNmIeoBa971DDo
         Ywww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394163; x=1797998963;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7I8rL3NBhV1kr7M/F/uP/fpxIruQv8fH9l8wprXgSqI=;
        b=2iooAefO42RICWWPzHpPTXSG0V48CmYoXswJfzKtxG0CzpwHNleJY8H6s3YxA9CzfT
         nwyda+0IT4ADdebam2r9lpiCKqpOJCcnDF9s6JfZ28CbMvzR3po59bGfXEsRo1q05Acv
         KQ4NR8gV7ULGm0pHzUqol5FDz7d/qnN9uhfqruBpld97Vx+v49FY66ZG7NdS98A80jQ6
         pBHcAsztuh8pZm02ek3NDjDEtXXfM5BxUlF1Vc1Mj0tD6UU1pgJduHkZb7WXpOW3BdXS
         T7TMMu1KDlQ5oyYmZPia99kxr5tpGBexxolSJTYhziF6ksnNsyXAGObItP0SLN2k9tdw
         LCcw==
X-Forwarded-Encrypted: i=1; AL+hErGHF39Gs5N3kgLfc8P3Ryu0KmaiiChhV2Hc8uSACBNP2rDQTxy+tYmwaXEd0hLpvgR4RH2WqPpfkGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJZAKvzD7+owMsNd7XyUF+p4S1EW5dxwKU13x3Kg9st2nwEeLV
	S1CMnpjAOVFCOoTVpreGE9FydbP6Zw+72QRVrnXWZiNspibqd8itI/7tCIzORx2Z9AfUuUsjEoy
	HveZNpW/gObhZXfSWYoni+IsXuKrM6lfrzA==
X-Received: from pjbgb19.prod.google.com ([2002:a17:90b:613:b0:3ac:3bb4:e960])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2652:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b94c9fb00bmr626926a91.61.1797394162814;
 Tue, 15 Dec 2026 20:09:22 -0800 (PST)
Date: Wed, 16 Dec 2026 04:09:22 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <20261216040921.1060098-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Avoid NULL pointer dereference if Root Port has no
 subordinate bus
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dpc_process_rp_pio_error() dereferences pdev->subordinate to determine
whether the TLP log was captured in Flit mode.  A Root Port may have no
subordinate bus, e.g. when bus number allocation failed during
enumeration, in which case an RP PIO error dereferences a NULL pointer.

- Treat the TLP log as non-Flit if there is no subordinate bus.

Fixes: 7e077e6707b3 ("PCI/ERR: Handle TLP Log in Flit mode")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/dpc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..c5b24bf675ef 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -210,7 +210,7 @@ static void dpc_process_rp_pio_error(struct pci_dev *pdev)
 	pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
 			  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,
 			  dpc_tlp_log_len(pdev),
-			  pdev->subordinate->flit_mode,
+			  pdev->subordinate && pdev->subordinate->flit_mode,
 			  &tlp_log);
 	pcie_print_tlp_log(pdev, &tlp_log, KERN_ERR, dev_fmt(""));
 

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e

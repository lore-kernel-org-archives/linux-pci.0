Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370002;
	b=LffpzNyYJSRv2jwpSLrlplJPKpYp6thirmLIwpyEdFtxRZK6rVTCUu7QbeJStR8WcM2c
	 RykYn/bkIOM54UypTSlDMbcmAyT5YqkFaQgkf234x3YWAZ2pKYZjzxp7/9OhcJR34ObHc
	 8NrgqwXwTiDX1bYonyvMWmV6mwFhTHCXhJ6KjP9WOyUWOV3lQROkODfLd9Oer1jkbmqNo
	 Ls/dzgsH0WKCZ6LCzsptsypq2tgTJvDM3/2OuvmFzKko88EOIgpzg2mNOsljqUJZ4FRYf
	 3zi6rxFGHZEXhixNmLVS1zfZ2MCC121vsx7IBdoA5mpKVWZelqvyfMrZwuQojBbDzgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Cod/AdKhOa5QZ3EHbZ3g6zjHZlAM8ocpcO3GoWQ3oaI=;
	b=XfdZqWkk3nNsoKny+4jUErkGk47sA8OeySUVAngLTgORmTfBkuO+JkxKrRl/OaWTtEbV
	 L17GoiYRvXOeEuc/2iD75savT4yYoGQrqAJW66Ds7MwOzxI7GUFX0GoIFp5BleXGN8/TI
	 PrkgX9OJ7WpbClY7hoLjwRKMemFTEBKADZt+ULDy4wDjh9ZaJtL2NT2gNTp4ZcRs/D6jX
	 HgJs6FJoGbg//gJ32S3jZwlEBDvtm9YmFFY2PukJFhIfYcTpbTMae6Lih1d0KqlX297+H
	 79Hk+3E91RIavB0NdlbIZFKBeyoHzFyI7VelNJEz197LfA9NM3JKoGJPqffrLS15jEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLv+FLlm;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E648B606A326
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 21:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E648B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLv+FLlm
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57fc242db57so766753b6e.2
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 13:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370001; x=1797974801; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cod/AdKhOa5QZ3EHbZ3g6zjHZlAM8ocpcO3GoWQ3oaI=;
        b=qLv+FLlmrhN6CTuedebzK0EM5F/LHpWp8mJuzSZFgfb9XZisiFpbPKQ5UJu0imCQQx
         fjNJdOXr53AU6btv4HxgBGPbvRQLTrWH+r542bzvnj2zJoQwsxTfl2mqjYjgvNiskj55
         S9+BQnFTpMGQ0m4CXcz2mzAModtb77F+tYNEyF2muNDWzBMuBajtK7NG7j5yVKJovKik
         quhUa31A5Z2WKvo8LUMucoROuDV6Au6AAQc12VQV4hCqdhGoow7mmy80pPx0vUnqfNJC
         cCMJskwArkn3rS/78FSsYcx8Zjit9cU2uzPNEudAePDB9U4pwfLNkc6eqFbCB+Oe+12G
         X8gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370001; x=1797974801;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cod/AdKhOa5QZ3EHbZ3g6zjHZlAM8ocpcO3GoWQ3oaI=;
        b=hOeV2tLNa2GTdOT/j661++itSY6nUIzkKJRRBq+MRDikcy0c/gjX0y4q7eM0hkKcmC
         h/Zi00efJOQiHwcND9uRs3JpAHX+6EOufOQl4bt9Bv9p7T2F4pWy/DkuAZ2eeYABNskT
         I9Zhtms8dCBdK061Zq1BWRT7p5ckJ6LlMoulc8IxACcS8Csy8bmcu6+0wp7xzRKx0nLz
         1byTcxXhWLgwHczCFbxStuzBrmgqnmZVxf1dSGdddsJB4x8xqeK/M3cBo2iRg9iAEPm5
         qp841nPRuhCAXB4iesNvQmIrec71M+U6Dg8iveCpdVGTogSmQFSryrUQwIiyAs9Exw8Z
         WU1g==
X-Forwarded-Encrypted: i=1; AL+hErFjbW5iK/caES5QlwrOdzMl1JHk4MpEpb6vmU+FPxhG4SrDLBZYzyfpsULGN8wu/3Pve9KsviwQjw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWOYynSfAsQFPNxIC1xj8b7aVNLD4SrWVaN/gmp3tm3/F0MhjM
	z4hAaD+AtVM53zwGIr6a2WxWZmtrMUOZxT2kNc4fdlUV7TEM5QnypfQpJnPBtQg3munM/jkm8Y8
	vJX0BA5HwK/D/9w==
X-Received: from oigq23-n2.prod.google.com ([2002:a05:6808:8917:20b0:56d:f9ec:4f2a])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:244d:b0:552:2c0b:905f with SMTP id 5614622812f47-581e55fcb67mr934391b6e.10.1797370000507;
 Tue, 15 Dec 2026 13:26:40 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:37 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
Subject: [PATCH] PCI: aspeed: Use fsleep() instead of mdelay() in aspeed_host_reset()
From: Mo Elbadry <elbadrym@google.com>
To: Jacky Chou <jacky_chou@aspeedtech.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	=?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-pci@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aspeed_host_reset() is called exclusively from sleepable platform setup
paths (aspeed_ast2600_setup() and aspeed_ast2700_setup()) during
asynchronous driver probe, alongside msleep(PCIE_RESET_CONFIG_WAIT_MS).

Holding a CPU in a 10 ms busy-wait loop via mdelay(ASPEED_RESET_RC_WAIT_MS)
wastes boot CPU cycles that could run concurrent asynchronous probes on
2-4 core Aspeed BMCs. Replace mdelay() with fsleep() so the thread yields
cleanly during the reset assertion window.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Base commit: 9e74372f2d5d (torvalds/linux post-v7.4-rc7).
- Cross-compiled cleanly (W=1 KCFLAGS="-Werror") for both ARM64 and
  ARM32 (GCC 13.2.0) under both CONFIG_PM=y and CONFIG_PM=n;
  scripts/checkpatch.pl --strict reports 0 errors, 0 warnings, and
  0 checks.
- Audited all callers of aspeed_host_reset() (aspeed_ast2600_setup()
  and aspeed_ast2700_setup()): both execute strictly in sleepable
  aspeed_pcie_probe() context with no spinlocks or atomic sections held,
  alongside msleep(PCIE_RESET_CONFIG_WAIT_MS). Verified fsleep(10000)
  dispatches to usleep_range(10000, 12500) (25% max slack) or msleep(10)
  depending on HZ.
- Not tested on physical AST2600/AST2700 PCIe root-complex hardware
  (compile-tested and statically audited only; no physical PCIe RC
  hardware or PCIe RC QEMU model is attached to the build host).
- Disclosure (per Documentation/process/generated-content.rst):
  Analysis, initial patch drafting, and changelog drafting were assisted
  by an AI coding tool; all code, caller audits, build checks, and
  commit text were reviewed and verified by the submitter.

 drivers/pci/controller/pcie-aspeed.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-aspeed.c b/drivers/pci/controller/pcie-aspeed.c
index b7027e2d44..971f11a4e2 100644
--- a/drivers/pci/controller/pcie-aspeed.c
+++ b/drivers/pci/controller/pcie-aspeed.c
@@ -4,6 +4,7 @@
  */
 #include <linux/bitfield.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
@@ -786,7 +787,7 @@ static int aspeed_pcie_port_init(struct aspeed_pcie_port *port)
 static void aspeed_host_reset(struct aspeed_pcie *pcie)
 {
 	reset_control_assert(pcie->h2xrst);
-	mdelay(ASPEED_RESET_RC_WAIT_MS);
+	fsleep(ASPEED_RESET_RC_WAIT_MS * USEC_PER_MSEC);
 	reset_control_deassert(pcie->h2xrst);
 }
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1.987.g2ec0ab4260-goog


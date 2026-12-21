Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834443;
	b=jvkhm/KFAvRLsU7JOFxjzQryVzxsVd7//3bYMUSv/H1OCsDewo5zgucaP1D2eDoJ3JHR
	 Ugl9ARPW0JJ1ALzYKySsVhkg8bRo6apx+uUET+PH2mD9y8ZlAvbRs4Fq5a7hsPkqjFUKC
	 EgTgutQ5u5om2SUjFsYBAButK/cM1genyZyBGEJYUeVvZ1aZEwCN4yDThg2AavvaCmP1d
	 IJbkdLVVWb3NOS4FEZrf9Z3Kg3SgdoB1TSF/nuEQp5ieq9rSY3VnEQ8uY4lLLb3bOGvTL
	 xKWpay1+1iQ4frfXS0t9F1AC/eBgKbjYbydvTsF7rK2XsGpJB2eVBWTUpcCaUCRBizA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Nn5oAuqILSwcT3+e/0JAIbzgszFyvfTi7A+Cr9OFnL4=;
	b=LXlG5wgroVhb7W7TOdkTNDAWtuPbhCp/v61sJJ9EM02BSBZv4V+inPfser4kWTZiJqnE
	 b6ymEkhKvxjLofX4J3l585+yr7Q+HmoMbMV5WzOgBwpBSVx+QhfSqSlBR3MgAEK0WbSlz
	 CAVZHUScXkxxrtGd/EjRVn8suZofNfCNF5Wom2CN4nQDqJpH8uztPIhXuPtVIoqGBlrEZ
	 mqzeqR3+IkPohu8ZtgiC5w0goxqFwzbXUG8SfYjsIC3rfVOOeOAGFbhZD0f3FU1ZVAeN8
	 Wok3Y+ENN8LO4xUpark3wMXasCaJNYVARDISvzNK6Bv2Lgq2O512sP35y7TPgLkuE2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qE6drIbd;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B03606A33A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 06:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B03606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qE6drIbd
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so5781454a91.2
        for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 22:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797834442; x=1798439242; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nn5oAuqILSwcT3+e/0JAIbzgszFyvfTi7A+Cr9OFnL4=;
        b=qE6drIbdSm+NvpdUy0uVcT7NHaxp2ExcJXH2sWmGuizwyROUBFnO1jm5XtJcKL3A6X
         HhF8xSw2zQVR5uBTyW7fH4L2txqHXQoBAhltbetGuK1X4SDz5RgcY8NxdUjMDHbFu0a9
         RnSmBCgoJERhc1ZRY4ySyHA/bMxfDQVhHuvaaHbmP0ZfkdzHiv49qZfwy4eMTFvk55sj
         v46YbYe9OzIPvCLv47Jo6k79I3brvLuYtgZPzzf2YUCJ8g+GCTPK/ZZ3jYAlQ/M7BlCg
         J9f7g1EsqEJlRX3OWNWKfd81uSslvmS+U97+g0OY7dnCNpiINRhsy1ezOutXsLdWF3HP
         VACA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834442; x=1798439242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nn5oAuqILSwcT3+e/0JAIbzgszFyvfTi7A+Cr9OFnL4=;
        b=SZ0Rv+mJPpqnwET2j+LO4xxFqzMq1CaeWi0R1GFv0lFEapypKM1fLZnYbGV6XhLFsA
         94QzhXj0IYQ0XuuVA0UoI+nd5V04ohhQG6aVdQ6eW60n8dKvDJsvtyi2QRTjfN4GbvBO
         Iyg8rRYqb3HKrqoBipDPXfkKjZpxm4fUWcsZ+6H++qao2TigqfIPJP/K06SV9KqoTFqV
         hluxLULtqiOFpDYu+uRIkE+mCAYMgSdhMEyESWrIi7lMpmE1fu1CWN/SW84PNmglwTWG
         fHzjliTgfFpGxyjv9cbMLBEMPhyjxlGxfcKc3MtCANLpE8HLhUArvlUvzyLL1LNgaFj8
         WtuQ==
X-Forwarded-Encrypted: i=1; AL+hErE66oBv6O+2fO5s7AFbLMjZtAATtXT5jht1JB+Pb+Xmzog9XZs0/DQo61sveZAO1OaswLZusoKdoAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdjoR8zfF9EdmhHOR+GtNTvUH1Hp2L4TcDUXMTbGo6YW2l2rLv
	+X8mGkB0TpDa/bNZhl3jM8eE4uX2Jr+om+ny4dePzn/ZQkuxJGXMLaenUMo7fQwcBpgpqfQLvLp
	yfNTmi2HA8EeYMbgwD0Ej0xir/iAFBOBG/w==
X-Received: from pjhk93.prod.google.com ([2002:a17:90a:4ce6:b0:3bb:7778:db05])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2704:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b9b6540e30mr4380153a91.3.1797834442199;
 Sun, 20 Dec 2026 22:27:22 -0800 (PST)
Date: Mon, 21 Dec 2026 06:27:21 +0000
In-Reply-To: <20261220145252.12310-1-runyu.xiao@seu.edu.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261220145252.12310-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221062721.3267342-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4] PCI: shpchp: Fix poll timer teardown and cleanup ordering
From: Priyank Rathod <rathodpriyank@google.com>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jianhao Xu <jianhao.xu@seu.edu.cn>, 
	Ziwen Wang <ziwenwang@seu.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Runyu,

The two-pass cleanup_slots() split (pci_hp_del() before draining
slot->wq and pci_hp_destroy() after) and serializing the SLOT_REG(i)
masking look good.

One thing I'd fix before adding Reviewed-by (matching Sashiko's note):
taking ctrl->irq_lock unconditionally at the top of shpc_isr() puts the
spinlock on the shared-INTx IRQ_NONE fast path and lets shpchp_release_ctlr()
hold it across up to 31 MMIO read-modify-writes to SLOT_REG(i).

Since ctrl->creg stays mapped until after free_irq() and INTR_LOC is a
side-effect-free read, checking `!shpc_readl(ctrl, INTR_LOC)` locklessly
first and only taking ctrl->irq_lock (then re-checking ctrl->irq_disabled
and re-reading INTR_LOC) when non-zero avoids that overhead.

Thanks,
Priyank

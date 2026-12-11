Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029035;
	b=y8/0+kJNqtDaYRDBLbd6L7yuY1WD5QDVRrhlhwSZzlCsaBhNLyz1Asxt9c35EzZhiUx+
	 FUsTPkjO7PaE/ht2T5eInweHdkyCoUL1HXRvyxK1QPcCWjZHlgjzkqbYZfLi2T9AQK4tu
	 Tu6t+yej6EsVD2PnSvRUMJpTCaSXuCEd8iM7qw93Ovi7F9zhIXmBCDlaFWmI2qFOWLsHr
	 834DmGLVws10JCEtlk6fwmfBy2CPrLDE5gGwM/8H0xMwVuWzvyigOdXLKk7sQjZHJ+d09
	 HxIxv2YBUXWAU0GtbiCn+dzh9YPDgnYcTAHTH5N4U4VC37PpqTNwhE0PdvP7WOPgyrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YPb62KzffDhFYe1pCfpIbRTUbvZ5nYzlxpnUVTn+Bqc=;
	b=oCngDzE5MMCHBkwT+PE1k7Yhxoz1u9ZfYu5H7InWEDjBuIv5lnSrsL7bCNFhgH2q4Qqy
	 hD3Imuje8UHBFS7Oy+rbLkJixwob/sQiFQRsYF4ySno5ydU5zspwCSTJcaqUYQDrJlUQi
	 wlRoqy1ihj4jc1VDIv+nRZ5hSL3HIUadnrZeXWi4oaOTB5F9sWQVw2I/U1iWE/NdQXv00
	 fx1Om9xve3Rbd0ND+Do30Mau05F0SE1R7Akt8l397DLcAWBVy9ASm7+CKnKKKisQYREzP
	 FdzlEAnB+JQr+l9Y62aPT4RZYVdZ+W2Z5AyegdyHV0wGj2FHgH6C856GLWdC2w7OACg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G7swRVih;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4A8606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 22:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F4A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G7swRVih
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57fc242db57so951373b6e.2
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 14:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797029034; x=1797633834; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YPb62KzffDhFYe1pCfpIbRTUbvZ5nYzlxpnUVTn+Bqc=;
        b=G7swRVih2t5LugbtozTiVM+rmG+2s2KjkmANsDFl0i125a2UlFQpgT95XpPytzOdI9
         sIVTTvpfycS9iNX2OB2ZHeikj/cX8GUmebI5S3Od+mYbIZLyPDQJic27ebDEi4+zpcjk
         CNCD4zZOIiobksGXBqxCFwjxcdv+VCgHhSJtA9eLi27Vvjz8eQzyHYC6t0WwoUXNldrB
         4R5WKdSBR7BdefJwKnCjQ9x1Dmfnq0dAI8QbEgUu7/vxI4RSrm/Zst5EbI/l6dLy1cyh
         0AjpUjkwN0IuJAIl5jpJEb9A2jrysHGg4xtMlkzzamcXESPsXdwAJIIBFC/aRAT22uFC
         GaRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029034; x=1797633834;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPb62KzffDhFYe1pCfpIbRTUbvZ5nYzlxpnUVTn+Bqc=;
        b=U7h77xme4wckV2WineY6yUspjylAVReBRMtSAak4yQyjwch9kvacb+j/F+MU71c0BJ
         cRo+VXFjFZCYzJ+TEa/Yk2Hx/i9sA7WUpvPKiUVq95afevaldtzz6USRbTPQJqWBWZ29
         b+AHtc1R2c6PRO+mw8wJ6RY8z8+yg3Zeh6Lqa8jQ2Te+2TOuQ/N6stUzY/+vWeOYlulK
         tg70LBYqfzXU2Zokhjs5fWNXlqTuKsNc/gEBul/WyKvBe4YGbEM85T9srfjyTYTOminy
         TgLZ2IfVd0A++hLLzsBL7KR0RzvLuknDWbRejh5bKciZYGFWMnwt/PXJy3gv3pVaPlBr
         pQhg==
X-Forwarded-Encrypted: i=1; AL+hErEb37eAt6wj51aHm0N0vkbavbhuyXMUnRqjHb9DJtogcebnBdN3Qc6dQADwZyxwTU+diswEWri37Qs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gElAK0ONG9YBc2ImEIyreda9ZEpYBdmC7myqj6P514tL4KAtO
	lR1eNP0tQw8JOIJy2u6GValg1P8Lcqnd4vFLYLcAOgYrRhCZT/0gecY89xBG2mNPC77KjdYr3r+
	Elgi66At/vy2c5P8A/vGMYQulkOyc8Q7jdQ==
X-Received: from iocqz3.prod.google.com ([2002:a05:6602:a8c3:b0:9e9:e439:7535])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4704:b0:567:cbf5:bbab with SMTP id 5614622812f47-57fc63b0e35mr4627287b6e.60.1797029033869;
 Fri, 11 Dec 2026 14:43:53 -0800 (PST)
Date: Fri, 11 Dec 2026 22:43:52 +0000
In-Reply-To: <20261210053419.85778-1-feng.tang@linux.alibaba.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210053419.85778-1-feng.tang@linux.alibaba.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211224352.638659-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: Skip MPS/MRRS bus walk for PCIE_BUS_TUNE_OFF mode
From: Priyank Rathod <rathodpriyank@google.com>
To: Feng Tang <feng.tang@linux.alibaba.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Niklas Cassel <cassel@kernel.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Thu, 10 Dec 2026 13:34:19 +0800, Feng Tang wrote:
> When pcie_bus_config is PCIE_BUS_TUNE_OFF, pcie_bus_configure_settings()
> still walks the bus and calls pcie_bus_configure_set() on every device,
> but each callback immediately returns 0 without configuring anything.
>
> As TUNE_OFF doesn't touch MPS at all, and pcie_bus_configure_set() is
> only called by pcie_bus_configure_settings(),  make it bail out early
> in pcie_bus_configure_settings(), skipping the unnecessary bus walk.
>
> As commit 07558df913a0 ("PCI:  Configure Root Port MPS after scanning its
> hierarchy") handles DEFAULT mode inside pcie_bus_configure_settings()
> already, so remove  the check for it too.

Hi Feng,

Skipping the walk for PCIE_BUS_TUNE_OFF looks like a clean improvement.
I checked pci/enumeration (and compile-tested drivers/pci/probe.c with
W=1 C=2) to confirm pcie_bus_configure_set() has no other callers and
pcie_bus_config isn't changed after early_param().

Just a small commit-log cleanup: checkpatch.pl --strict flags an error
on the extra space inside ("PCI:  Configure..."), and there are a couple
of extra spaces in the paragraph above ("make", "the").  Also, since
Bjorn moved the mps branch to pci/enumeration, that commit is now
0fda29334ade ("PCI: Configure Root Port MPS after scanning its hierarchy").

With the commit description tidied up, feel free to add:

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Best regards,
Priyank

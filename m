Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564989;
	b=F4rbV6HGy34ep/ILrlPWnM5lESpGnWU+9xpxvzpv+UrlDppty0vXiFq2eGnacla9+52h
	 Tr9rmbmnagVSPDQ97NMI3cjAnAXTCbUZHxO4OFL3jk5XVX8lOubaQ4Jlr2BJHMrrLrFVA
	 JOJK/mmaDf5/20pRhwhMR9o2xvtMCwV2l+IQDJMc0pxCEg+ljuEP6hT/SlqZm6EORzkV4
	 X3Q80a8uhTnoNcTiCcAaTIkmOoKU2LFdEO1jgv9w/M25W8Gw18vHJbWS2rC8zUz6fbb/C
	 8nxgy0korIdJDWgOGuKnBcc/EvWAa2rLVC06eE0tD0feBihu+iluMcabihWwb6n1d+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pyN032oty2YOobolhDikooRgz1CyrGcEHt4u1Q9AtFQ=;
	b=xMS8ln9zh+n2yihnFgBF4XQFc9qfgmMW5KbsPh66BL/i+IVCB2JzFFv9b0z4u95WqVi0
	 z5SCca3mI7tOdtN2RKlmy1poo2fB+w+HWFI4jCLeL3aAb5+gnX5OXiV3v9+NdX/fUMs7l
	 lQ6RbpUK3NOMyx35Ag8gW25Oc+K7UwOMAQqnyGDO8s1AIrdJJryFSv/VMnh2tXzbsrroa
	 JXycUXDim1UWRwRHnSoGFx4FbnEaoOtmC3I8VR+6D1Zz04pK48UhO+v0HxijwU8GqQv9W
	 d2VUStY+WGDK03A8Gu1FyPdAe62QigG9Beiz3EDR0q/2XEvhZHlVYbPxsb+2V2lh3ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gdtlc1vs;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DB9606A32C
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DB9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gdtlc1vs
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f5319947d3so22052425ad.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564989; x=1798169789; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pyN032oty2YOobolhDikooRgz1CyrGcEHt4u1Q9AtFQ=;
        b=gdtlc1vs3kydaGDRUFf0FiKuV821xEWF3/mH+m7Abwgjio25lpNEwG3fFw2qlwvCiq
         rlTAuc0nQHOOK9nsvUPRFwgaXfGOkQ9ONt+WJwARdAJsult4bF9b2oy+W3o8q1TWIU+5
         wkeRR72QoGPqo+HO4NaVXrQo39WSZeaWbMcXS+BAnGZvJk9cavGSJy+skSRRISNRJlKe
         gunJGKf72EFzUzlBKB6Up+UPFlJiappTrXcsASlG1CNRhoAz3OLaEvKddYcA51yDNwW9
         WKsOK9kptBHflkgqKflxy7YT9nSnj4i2WBsuMNitkYNXbQNByz/23mjjOvuoqmX617KS
         tVlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564989; x=1798169789;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyN032oty2YOobolhDikooRgz1CyrGcEHt4u1Q9AtFQ=;
        b=xXYE2KCDQ8rbokgEAP61tKXszOuDgTNkFijT7I1aqikaykBbaEnurajZxkgNA7bLnA
         WXIAvhYR0rYrJmW31iZn/AKE+vtI4t0zVcV6dCWNmJ7XgDiX3Y4m0y8izt5bGa0jMcHS
         ZxfV+PziM9M5FtgsyFHD0QnjkfInsxZ30CsPXqI46vsW8CnPYxJleXfUFDHhSnUJ2ogj
         H0CEfdRdZu9+i77rP47GLnUHuyfoXA4BYanLctsOsuUP1yxdobZJ7CHtW/pQkQDjv67a
         DYloqx8PuMR+pqq3SU4WDvNww0iIgPSEuPkbkX3Lj+7M3iZ9wfuFC2fvfkYUIOFdXJ+2
         io8Q==
X-Forwarded-Encrypted: i=1; AL+hErFwcyMbKgXescDrLA5O2cWHi7Kg0c99PH4JXxn3XU/JZoKE1DU6+cDWJUsJwWnmzApT8S4GireOBlw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdMWGhy0ylqTOrdEasULpWa7qD9Bb6NMF2jwSpP3X+zxS2aUFG
	PlTaDpbNr4UTJBY7rwoIUJztXbII9HWEpFdWcG2ijK1qhjfkRU47tgjmqeEI9xzIb6a4GFQFzAZ
	PLQnvIAJPL5uvwh/LVGamrRGWIpBzRtwAiw==
X-Received: from plfh14.prod.google.com ([2002:a17:902:f54e:b0:2ed:1d20:a33a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:2acc:b0:2f3:feb7:1cf8 with SMTP id d9443c01a7336-2f548fe94dfmr33377655ad.52.1797564988348;
 Thu, 17 Dec 2026 19:36:28 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:27 +0000
In-Reply-To: <sashiko-outbox-275753@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217170427.754875-2-rathodpriyank@google.com> <sashiko-outbox-275753@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033627.3472701-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/IOV: Add error handlers to pci-pf-stub
From: Priyank Rathod <rathodpriyank@google.com>
To: sashiko-bot@kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Good catch. On a multi-function device where function 0 becomes ready
before a non-fn0 PF, pci_bridge_wait_for_secondary_bus() only polls the
first child device, so pci_device_is_present() in .slot_reset() can see
Configuration RRS (0x0001) on the non-fn0 PF and abort.

Handling that inside .slot_reset() isn't clean:
- Sleeping in pci_bus_read_dev_vendor_id() with a timeout would block
  while pcie_do_recovery() holds global pci_bus_sem (and
  pci_lock_rescan_remove() on EEH).
- Polling a non-VID config register like PCI_COMMAND relies on RC RRS
  retries, which on architectures without CONFIG_PCI_LOCKLESS_CONFIG
  would spin with raw_spin_lock_irqsave(&pci_lock) held.

I think multi-function post-reset readiness belongs in the PCI core
(pci_bridge_wait_for_secondary_bus() waiting for all functions after
reset) rather than working around it in individual .slot_reset()
callbacks.  Keeping v1 as-is here and leaving multi-function RRS wait
for a separate core PCI fix, unless maintainers prefer a different
approach.

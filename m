Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376582;
	b=DcCXMtC256A9J7e91xVzgTzsMCBDtIfsfzedsDiW5lx3PBfeJ1yCM8M1cFcbrYKMA7nU
	 Ryew9XPrSnXYAadp7BbvesRxAbZF0jKCNSdd456aqozyDT5U7VfTLPz9lLyZwd2cQ2RXT
	 RQVk7eEnnBFCyvVZIgpeMhk71C9Lp7f/O7isYgjxmeuuLwiaSQxFwgLMESClmMNj0qV1z
	 Psr5jCWBGXYoN9q8kEKo88muWYgSuMNiOrw+uGawGPcx3TG+K5wPiYKVIyr+b7jjKpXeb
	 kW4syYiCMex++dSz5BfJeQjzLpM07cfqVBh0Y7UYmp/vkicg+YIaclWzApZYKkiA4Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kP2VxhEcVciRB3uubKBBA3kYnIXh2AOQUBvOZ2TSvwE=;
	b=EhCVDVMOZOeB0LTSVEVH9pKyp5+WDGtrRiJDjaIj2NQ7hNO72r1V8sGEyby87OvI+CsP
	 bmmqbgnjAwoWSbaT2ke/WFl/8qZnU2yQFwDnnbDgBWYScbigck2Kn++OFX6EYHMsMOI3T
	 6/kvifaK2ojChraNFXXHsUj8R4OmFxod439dLl5tR3XrKZDZQqpvcXVdEqOuoCibKXjbS
	 OjG/oRjlIugI7HMNLDz5kWNdo0Lj63M+pqhKDh+HU2Evfq8RFRF1Z2UXcR3JFMjcwJ9QU
	 KqtvuEMG22tsuB3vJcKwt4xDSNReYeXWUVsP1zOiWk1WJTrcP7nYa+4f8u0iji1wmjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SvkDLTO8;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B27A606A329
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B27A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SvkDLTO8
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so1471033a12.1
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376581; x=1797981381; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kP2VxhEcVciRB3uubKBBA3kYnIXh2AOQUBvOZ2TSvwE=;
        b=SvkDLTO8eBp3zCwBcZTGG8LXh1f0hhcE8gP0B2xkYfh5SpQQ0V8pCjRoWNSNY05Iqd
         G0hjxAKb7SoJu3dN+/oza00jnKez2641zMapulOWrr042KnwSzGH0SKugF1I8+EjZImE
         H6hZhWBx1EjBp3/Qv2e3czAhuQAK6TEftHAWth8JKxxLgVbK1cKqaudfKqHD1BCH0yR6
         W4zuqhRlT6bes0cZm9ItLP/ouv6guTlpkkjikGDt4y4szu6A51e60cv8zuctHq0a+B0q
         SQy2lmunzhpiYgL63b5YEGSEW8nk46DVl5Js1xUhovlFzjbmFtcXs020yJCNUHsL76Eu
         TA9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376581; x=1797981381;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kP2VxhEcVciRB3uubKBBA3kYnIXh2AOQUBvOZ2TSvwE=;
        b=eNLpirqHA560MZVjybt3/cNmnIwIm5xejzsrw5yhAimYkf8osP7b7sFeAUXItclhzb
         EivJKffat1mOfS7uo3UBhLZwRW4PVlsXgUE6TBiMtwy7Zh+neYkD9GFMtfHWW30Esp7K
         ixHyHBqI1jgEw9bfNn4R2qz8FuMkVtfH5/N2OImLS9QRRDE4Z25a1D4XOG228iGxQsFi
         727XE0ET+mbOQqjW56a/yGUoasmCnPcF9uP6JcexmWDEmNf9wX31uNDoMrb1qgF4fRGI
         mqjL8o/e09GTc3DDI3tTazg/N79Q0FTOhK35ydY910MZ6ft5apbMeRmVmyawV5wd/3xC
         OFCg==
X-Forwarded-Encrypted: i=1; AL+hErF5c+TemWj5oQge0QjvUA/9jTaOqaXEeIlvlxt783FvJklm0LoMYqSLBXqDHh5gMou/npfTDfwRhpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpBzoPkzhgAacQMu95P6L5SBmLaxVvibHH/X9NI0Rk3g0xdtPy
	74Tfyht82VK4hHsDcqGifwgmr0syoqvnCdbb101+5wl1/6xd21MLN/YDaqmgLlSsQg7NvdtPr12
	WN31v17nNh2KXq5uQrnDDoHOqJo34zEsyEA==
X-Received: from pgfy29.prod.google.com ([2002:a05:6a02:851d:b0:ce1:be20:ccb4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:6104:b0:3f8:f0b1:e7bd with SMTP id adf61e73a8af0-4285fc8c876mr330414637.39.1797376581382;
 Tue, 15 Dec 2026 15:16:21 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:20 +0000
In-Reply-To: <20261204181556.1418843-4-yazen.ghannam@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com> <20261204181556.1418843-4-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231620.142691-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 3/6] PCI/FLIT: Add support for Flit Logging Extended Capability
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

A few things I noticed beyond what Sashiko flagged:

1. ECAM ~0 responses in RMW and save paths:
   On ECAM platforms, pci_generic_config_read() returns PCIBIOS_SUCCESSFUL
   with 0xffff / 0xffffffff on surprise unplug, DPC, or D3cold, so checking
   the return value in patch 2's pci_clear_and_set_config_word() (or
   pci_clear_and_set_config_dword() in patch 4) isn't enough on its own.

   In __flit_cntr_ctrl_update() and pci_save_flit_state(), checking
   PCI_POSSIBLE_ERROR() explicitly before writing back or storing into
   slots[] avoids poisoning slots[] with 0xffff and having the next restore
   set SIG_SFW_EN and trigger=0xff.

2. flit_drain_log():
   - Breaking on !(err_log1 & PCI_FLIT_ERR_LOG1_MORE) checks the pre-pop
     snapshot; per PCIe r7.0 Table 7-99 (bit 13), MORE can transition 0->1
     while VALID is set as new errors arrive. Since the loop is already
     bounded by FLIT_MAX_LOG_ENTRIES, looping until
     !(err_log1 & PCI_FLIT_ERR_LOG1_VALID) avoids leaving entries behind.
   - Writing back only PCI_FLIT_ERR_LOG1_VALID is cleaner than writing back
     the full err_log1 value.
   - Worth checking the read of PCI_FLIT_ERR_LOG2 for error (note
     0xffffffff is a valid syndrome value in Table 7-100, so checking the
     read status or verifying the cap header if needed is safer than
     PCI_POSSIBLE_ERROR(err_log2)).

3. Stale RW1CS INTR_GEN in flit_probe() and flit_cntr_remove():
   Per PCIe r7.0 Table 7-102, clearing EN/INTR_EN (1->0) does not clear
   INTR_GEN (RW1CS).
   - In flit_cntr_remove(), if INTR_GEN latched right before
     flit_cntr_disable(), free_irq() can leave a shared INTx line asserted
     and trigger an unhandled-IRQ disable affecting PME/HP/BWCTRL. Clearing
     cntr->sta before free_irq() avoids that (like pcie_pme_remove()).
   - Similarly in flit_probe(), disabling the counter and clearing stale
     INTR_GEN before request_threaded_irq() avoids a probe-time race on a
     shared IRQ if firmware left status latched.

4. Port eligibility and slot_reset ordering:
   - PCI_EXP_TYPE_RC_EC isn't a Port or RCRB and has no PCIe link (PCIe
     r7.0 sec 7.7.9), so flit_is_port() doesn't need to match it. Also
     worth gating on Flit Mode support/active link so Gen1-Gen5 ports skip
     the config work and save buffers.
   - pcie_portdrv_slot_reset() calls .slot_reset (flit_cntr_restore())
     before pci_restore_state() restores PCI_COMMAND and MSI/MSI-X, so
     re-enabling interrupts there can lose an early event and leave
     INTR_GEN latched. Also flit_ist() doesn't take pci_cfg_access_lock(),
     so it can race with SBR/slot resets on switch ports.

5. Even with full ratelimiting deferred to a later series, using
   pci_warn_ratelimited() in flit_report() is a cheap safeguard against
   dmesg storms on noisy links.

Thanks,
Priyank

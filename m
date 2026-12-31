Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696171;
	b=Kf2SxULSfciSh2RZ55821pMeomhnELjX6LCAz2rtqyFzzjN785r+wZF+jV2myNbytQw5
	 TsWVoozoT55jV4hEaUvWBgkk5QyDq0+o5augNrOZceum/Y/PEK04fJWyNRskSUW1yKeJY
	 A6x0PiERuk9eNIr+3wEk7a8/bsX917PCpbXRsyMO6Kb78jCYV6eCr6yBg7CBF5aax0j+N
	 Tt1vCKmUJHza3tlw2kVu21yOVoCp0J43q+vR4iZzk01ezAMGoV7uxPO+WIejZ5brUCUGm
	 kV5KOm7s2zxBsrh3S1Jt6PJtU0om1+jSfWzld7qWVLLZzSw8pub+eV2GCNAPG4F59gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/AMmxXYKZNMdc+Ub+4i8bv04ex3T18TyviemLRSKEm4=;
	b=nsXk3bfejUU4AYzJ1Ck8N95BrWxB8+SS7IYH49eFbk5hYkBytPnCfPN/xjKhuTVA8TH1
	 wxSsslwdrLkK7rXXYxovdfNGecObB8irtTysXOM78GrbEcbd/uFMGPZ5AxIayvPu1pk21
	 IDPK8IbYBH57qQSM03AKMx8xNnufw7rTbirHMo9UqgkBRdj5SZaMY1jnJzV/1GXhTFF+Q
	 zMdt7zHt9w/U+lwjsfL1QOGFEmc7dIyO6cI86xl2EFsBo2jjh5KkBAopRnua6VAMVtOt2
	 8/Fdj4wZVNfrIPqwLrP5O73Zrlkv0xJEAdz0IvAqc3xRAYvjGu7jVPv+Gxv0Frhn8KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UKueRx1c;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAD1606A31F
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 05:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UKueRx1c
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso5662930b3a.2
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 21:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798696170; x=1799300970; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/AMmxXYKZNMdc+Ub+4i8bv04ex3T18TyviemLRSKEm4=;
        b=UKueRx1chRh4DPpzO49M3vK5gcK3hwdtFQK+LeNwl/ZpRKkv1y9s/+DmSZAfb6OKJY
         ykfDTG0rSdsb79cc+zLFFF+pjoH7yJQ40MZH+f7SZYW6BAZXRi5CItROtRLLjWDGl4qO
         nMRz6iQU0fazkELV6ykVnsswN4GFIr3nCrRt6+QLF5BYRAgG+zb4O6hRfSy9lSNHIB8L
         1NG0uvNEYiYGkDxzmsSSq7BtLg0KpbF4aOLX1AqSF6lm2n1v7WnVjmknpme4OFXZS5pF
         5bajFNDqFU9HtYG3ThJVjfRn8vVz/vk86+EEkKA564t9WkTNY7Vcr+OZDAN2ujhGIi9p
         yhgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696170; x=1799300970;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/AMmxXYKZNMdc+Ub+4i8bv04ex3T18TyviemLRSKEm4=;
        b=NUqzKgUfWtx+1+yLBIHASqhTknXwuv4jq/R+9Eyv3u1pZJjGqrp10X8qIcvmZkRs8X
         PIRvWMW6KhJ60Y6Z4rUA0DDa6Q6kyqwwtrpxJ9gMM6xk1abBNLGnD7U9/tw2H3n3Xh0i
         0Px2QOo5Qiom14Wg67EumCjU64JGgYWKIgN2Phzy40rOoQ/Lyht8jLo4NGa0wPgQDZx/
         5IlmBntNP6c75BUr9AOY78eYFoQ+zZ+ZFiK7sBTdI9oVrw52DKGVm1PA6NMNf0kzZZol
         a7l6TRTtEGvcQP6LUjcPA8m60137xjZx0dnv2hi/iNgyy82n3wbJ9tVEz7c2Gtj+2eQM
         p9kA==
X-Forwarded-Encrypted: i=1; AL+hErGHzhUswmR59/l8obc/r9OhTwAZf/Wx9MwoLpiPPjF/yjUj7FAvmNIEbbItKz+2LBzhl9OGCu+h/h0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhKk3fSxJuZMDkcfvCIsyxbPn48rRpik7cfWLOJpICcHZoWv5U
	26ykY2eO2SZxIvMvWXKTLxTPeaoMA7NkxnozcOU5fKWwQcfdts/ATDKyJ+TLWjKHOOTPmVp60Ve
	3Aur0PFqfwpltirLouaDn9TiChoVyN8+DdA==
X-Received: from pfhd28.prod.google.com ([2002:a05:6a00:cb5c:b0:8f2:2634:200])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:27a1:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8f274c0c3cbmr23917888b3a.2.1798696170109;
 Wed, 30 Dec 2026 21:49:30 -0800 (PST)
Date: Thu, 31 Dec 2026 05:49:29 +0000
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231054929.3641867-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
From: Priyank Rathod <rathodpriyank@google.com>
To: "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Mika Westerberg <westeri@kernel.org>, 
	Lukas Wunner <lukas@wunner.de>, Marco Sousa <marcomsousa@gmail.com>, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	x86@kernel.org, linux-pci@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mario,

A few things I noticed while checking v3:

- Patch 1/3: portdrv also binds to switch Upstream/Downstream Ports
  (e.g. inside USB4/TBT docks), and pci_save_state() does not check
  pci_dev_is_disconnected() or PCI_POSSIBLE_ERROR(). On a surprise
  unplug after pci_pm_default_resume_early() while current_state is
  still cached as PCI_D0, calling pci_save_state() in resume /
  runtime_resume will snapshot 0xffffffff into saved_config_space and
  saved_cap_space.

- Patch 2/3: pci_pm_resume_noirq() unconditionally calls
  pcie_pme_root_status_cleanup() -> pcie_clear_root_pme_status() before
  pci_pm_resume() -> pcie_pme_resume() runs. Since portdrv doesn't set
  DPM_FLAG_MAY_SKIP_RESUME, dev_pm_skip_resume() is false on normal
  resume, so any PM_PME latched during sleep while PMEIE=0 is cleared
  in resume_noirq before pcie_pme_reenable_interrupt() ever sees it.

- Patch 2/3: when a no_d3_pme_irq port suspends from D0 with wakeup
  enabled, pcie_pme_suspend() calls enable_irq_wake(srv->irq) and
  pcie_pme_suspend_noirq() then disables PMEIE without balancing
  disable_irq_wake(), leaving the shared port IRQ wake-armed across
  sleep.

- Patch 3/3: pci_set_acpi_fwnode() already runs in pci_setup_device()
  before pci_fixup_header and device_add(), so setting no_d3_pme_irq in
  a HEADER fixup (with pci_pm_init() skipping pme_poll) avoids touching
  pci_dev bitfields concurrently with sysfs / kacpi_notify_wq after
  registration. Also, the quirk currently runs and clears pme_poll even
  when CONFIG_PCIE_PME=n.

Thanks,
Priyank

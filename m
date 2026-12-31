Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698731;
	b=iuzAN9bZv5cmo25NJsCmGPTMO7AHxrjU/swLkDP/meM5Vr49iMriAQivtBcZgPRMoEwo
	 BlRohUqBYlfVHUC1GkuR4WlEWWoAQf1N+6eUgAR/VwPutUmDvExdQLK3uw2UkNcXKW1Uf
	 8LKjUSV76Z5b4MVrkcCg0VtOHpivzzufBZDKX58bdj1XptccN11fqa8izt85oLiPqpWiM
	 I4+D3FarGZFg3jfquFk5xiinln8XZ/Ae2NbgBhN+T9HAeMjdMoC43g7CceWC//hDiU4du
	 HcbRjaLighuURIcgMlqpqGEjNxuWaiMDUmNvQ2pM8SGoNG9P9QB2e0djaRtZ2kKyTYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=w3VGhHdq1lHWQdR1zK5qUeNYOGvUtSZpyI8IXfL+Gh8=;
	b=FkbVcTUWIKq3NxTaMwu5F8LY/jabPTPBSbbpN27h4P4Nj2vxpIUizNyvPTjHI08sojVm
	 Y5i3vb1pLiX0BUXaJX23K4rYvY/j+MhQfuuHUaECMKMyPDGi4N3NFCfhysEwM4tC3KJhR
	 MKAnZASPioiZgpBUfmD4KiEMgRnlB9t0L3CPmQO7RaRJ+wdMh78BL968jMTIAAC8jxbol
	 RJ5M+Hpsgu3sslsyhprlb6iOD9zbe0ZMpRzcshlQiqAw748X72zOS2P/bHsnJRuuQdVog
	 KXjkU6H8f4RniNX6RtwSrBVh3NYtKnF3kao3yRGxZ/LRMazaJ3jS2BIuqmTwzz3zdSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RjWzTIwx;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D5E606A683
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 06:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D5E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RjWzTIwx
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc73849f6fso3285509a91.3
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 22:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798698730; x=1799303530; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w3VGhHdq1lHWQdR1zK5qUeNYOGvUtSZpyI8IXfL+Gh8=;
        b=RjWzTIwxJak5YAzxd6W2DipndarVnjLz0ZxDr0A5DHFhV7hvfPxh3yRQbTCHFOAi1Y
         NLoDQ6+paXYc2iHnt9CzQgM1TPaV87mQQofESLj2sdyaZp2xGPzQ6pMMIpi14x7ssoxy
         Nc7SnNPJhHKa4yZvXwEggkhOjBmu8HOWbynJ5JIXyfZsQa1Fg94PKa2auhJgSdqu1fOh
         mN0wxrABMlBq1w0qWQNQCvsd7mXVMzt4SwIb+vgG9RhXbi/1XtKz0l7tjGOoXK9q01hh
         3Yvv0DiUWCisiM6r05EHq9C9PiRjdFU9jnBGkGXstRX1oxR9uNFwg6C7TiWG9dEkq4fG
         8HUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698730; x=1799303530;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3VGhHdq1lHWQdR1zK5qUeNYOGvUtSZpyI8IXfL+Gh8=;
        b=cVZMcrgHelt2AZrTX+XoBkz2uJ+wPcmLxMIlxeNeu92hjfoRZKwUj9kVYXb9Pf2hqR
         KQkEam+/oUNI/aDe9QKWkkg0yEMPY7oFfMeuXwa3lTV++UZWKk3puKEfqurqjr9iEcHG
         nfi6ubWQq8XSHccWHr0RdyoGvNUKTMJatwPm1vXQ8sKtwMssXOlP0SwGuHAuAJq9iSpR
         ee05RoMlA/d8nai/0UiPWHQwUidTl7r7fAJAWvlbI1p4tIsiO2ggM8fmAeHemAyVhybI
         Zy0dewWAoTygdrLbi7/Q6xzbGpA72pwebFMLywe4cyZcwG5lA+4a0gvNzfY2Hrg1q5So
         5DSg==
X-Forwarded-Encrypted: i=1; AL+hErFCF2aDgMPxQZ5b8u1IF5pkRHI4kdwzrmvzkfeiJQHxcmtrqXhlUfx9ckP+D2GhgSkPlKTUa0Qp15I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh6nwR0N9nppJhh2WZOAmnKMKIPgAhOdNhmm+gjILu2GiS/lFZ
	TrXaPSbnB0dRI1WEn+uk3wvUuDKKnvawYzcT8DFm5w7URM4QDrIfeZVxg6bNxLC+5XhIUeBlsqk
	YApQCrPmthYFmPH2UIkF5V5FRYztBLGeQHw==
X-Received: from pjbgm22.prod.google.com ([2002:a17:90b:1016:b0:3b8:cf9:88fd])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4c92:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3bbbb9d8dc8mr22500606a91.59.1798698729624;
 Wed, 30 Dec 2026 22:32:09 -0800 (PST)
Date: Thu, 31 Dec 2026 06:32:08 +0000
In-Reply-To: <20261230114054.18269-1-oliver+list@schinagl.nl>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230114054.18269-1-oliver+list@schinagl.nl>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231063209.3705806-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI/PM: Restore bridge bus numbers before platform power-up
From: Priyank Rathod <rathodpriyank@google.com>
To: Olliver Schinagl <oliver+list@schinagl.nl>, Olliver Schinagl <oliver@schinagl.nl>, 
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Olliver,

One small edge case I noticed for v3: if a bridge was surprise-removed
during suspend (pci_dev_is_disconnected(pci_dev)),
pci_pm_restore_busnrs() still issues a pci_read_config_dword() before
pci_power_up() bails out on pci_dev_is_disconnected(). Guarding on
pci_dev_is_disconnected(pci_dev) early alongside PCI_D3cold avoids
touching config space on a gone bridge.

Also worth noting, pci_pm_restore_noirq() shares the same
pci_pm_default_resume_early() ordering on hibernation restore, though the
boot kernel usually leaves bus numbers programmed there.

Otherwise the approach looks good to me.

Thanks,
Priyank

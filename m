Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472855;
	b=TDTUZes0MmjE1/56ApRtRFvnEEewpI+vBWZWa1bQdDldkUH9bwTmyTqh0+mCi7A7cYsh
	 brlpBLduPwY6kBjixk/yds9iGnN1Vr7f4zoeaYEkVbd/M6PhjoPWSAGnz8cui5OMIUDj/
	 B2+UVt5NATSRjDnNQ5ErOLJucgnHlbYkbQMulLZXXHXKrTM5PGrKWV9mOg3VyV9helW3u
	 52bf8VNgXtDfvcxGa6eoHea6OWf5k/lJG6XdTenGO+e5s+nZdU1amSdztP8VFb6sJtTGb
	 4I/rDE87Fhzv8gxYeFQ5sW6kMQS2K6kffu2s5wrBMByj0FljKsL5/Y87TZVz16sEeiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EFcIArWeZJmtbZvFwar5KUCbbqHNKGdgjr0uP/riKLI=;
	b=4j33P7SbpUyFR7N+yHE5pytHrF5BDNiLX+wnSERk95QIKwbyjdtS4L/5qHqxynGhEwbn
	 bmcpjHR26/eT8DhmdJyaQN2Y72zwuKlx8//TtHgVswHKMIGyPaZto6fBl+zb1uV+y23U3
	 fqzk0uJSOpoXw8R7hdlNOGxBcw8yGEwq/Jcgx4eZoP3iMFes26AInx9Ue+uT4E1+UttbX
	 uZMOO964NGkyFv9Kgmnw+FImEim2PSuYq+kwT9VCgaGtdZtXr6G5cAC7VZic36CqvGodX
	 sKZ4KLUiRVZduhnyaTF86rEdk644sCEo+0RIPgQrpAEz7d1/oix8tLRjzlakf2iYL4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jPGkULHl;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7B5606A322
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 02:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jPGkULHl
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso148225a91.2
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 18:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797472854; x=1798077654; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EFcIArWeZJmtbZvFwar5KUCbbqHNKGdgjr0uP/riKLI=;
        b=jPGkULHlnaySzi32x+ypogW3altHBelitE8MMWB0GXVPuZc7Ada1jcyccZZbgS1B6O
         UrJxDXU92bVkRtyB9dnCYYrjU7BvagGYfdbQGtvg/ew7rjO6bJmVS3GrjA1JYR/WmXiG
         M9zeJprzQkaPiF9eSwUSMoPuzUyldOKZKio9GBeivLxpGSJHbz6IS839AeqPFV8CJZaV
         NER9WFekd4JO1EZHQXfO3Zh1vOalbXFavjl53R+GtKl4J4V9jVEynxWPmHZj99et2+m8
         S0NXgNr3qi3Lkg66j0BIFd4WWDd93hfoyxb2ZyLwldkkEjaQmUR/8cVO+zDAWYRyG5zU
         yX4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472854; x=1798077654;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EFcIArWeZJmtbZvFwar5KUCbbqHNKGdgjr0uP/riKLI=;
        b=h3XRvVIGEMgd82WPsFk7fb1JLaqybXXOJWoLiEvXq0WTGj2RP6olZwZDkd6BMgrKLP
         G6b6by5qa4M3ystlX2XuztTUP8Fop3ZdQ6tmI/eeLjD027x8Rc4CyP6t/xlVnf1j9nax
         RlJMFqZo1157+tmfQBlj3kmoy6YkUGf+Qp3NArdgr2Jhhaac7cqWVEyTJRygtBV77fN7
         0DmKq4X3QWaDquElfaTlzCY0+OsG+Ttm59wstBmjh3eRKXsHb5JMXQ+ZZTAcOEQJGi5l
         wngG4Rxgz4DKwI5PYWKRmHZo5R/S9nIZbgx2HmTxRPLrFKQZ4RXmi+ezQ0Rjtp3oy1jd
         CfkA==
X-Forwarded-Encrypted: i=1; AL+hErH4tm/KIpkzyxvsM2AKYPARUAVhs3mbDJ+AN4rL4qs4syazkqGp62ErigIrYgxUX6DxJZIo8YyuBnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaL3unrxG8M6HVfRZg4LVl6MPeqXWlSryMUa57QwXin8QzzUbG
	bii8Z+DLwCUf3N4zO9l436t07HClEbr9qjyNeZRTPF66Qoxuk8c2x1DHgyNSMS6zyathM6Djg0t
	F+MHrY67kOVzvKea8nt+AL7yrTvOBmI+hig==
X-Received: from pjm8.prod.google.com ([2002:a17:90b:2fc8:b0:3b7:f0bf:666e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2705:b0:3b9:48fe:a18e with SMTP id 98e67ed59e1d1-3b96fe5b787mr162433a91.22.1797472854197;
 Wed, 16 Dec 2026 18:00:54 -0800 (PST)
Date: Thu, 17 Dec 2026 02:00:52 +0000
In-Reply-To: <sashiko-outbox-274299@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <sashiko-outbox-274299@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217020052.2356407-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/portdrv: Restore Bus Master on slot reset
From: Priyank Rathod <rathodpriyank@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 05:04:43PM -0800, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this check of dev->is_busmaster race with a concurrent
> pci_enable_bridge() call on the same port?
>
> report_slot_reset() holds pci_bus_sem and device_lock(&dev->dev) on the
> bridge, whereas a subordinate enable path such as vfio_pci_open_device() ->
> vfio_pci_core_enable() -> pci_enable_device() -> pci_enable_bridge(dev)
> calls pci_set_master(dev) without taking either lock:
[...]
> is_busmaster and state_saved also share the same 32-bit bitfield word in
> struct pci_dev.  pci_restore_state() clearing dev->state_saved concurrently
> with __pci_set_master() setting dev->is_busmaster is a non-atomic data race
> that can overwrite is_busmaster back to 0 before the check runs.

Thanks. I think this one's pretty narrow: portdrv already calls
pci_set_master() at probe for any port with services, so is_busmaster
is already set before recovery on those. The window is only there for
a service-less port whose Bus Master is first set by a child's
pci_enable_bridge() at the same time as slot_reset.

That race (and is_busmaster sharing a bitfield word with state_saved)
exists today without this patch; today Bus Master just stays off after
slot_reset no matter what. Serializing pci_enable_bridge() seems like a
separate fix, happy to look at it if folks think it's worth it.

Thanks,
Priyank

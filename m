Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618470;
	b=sZWFDIPrsdCRz0U8b8FLkGDX333KGiVTS6nxRtt9R2Ri7cGVVKGMmQLOfxXDrNUUF0rI
	 cMbozHoTdndaqRGGOh8QfoPr9ykAngoziTPe8JcQDwpr+zraY3e2YMmCrpx13soTdwPkt
	 sL5Y//S7l9PJa44GmNsdDHJeFRnGkPRjvAvNpj7fJ2BeJtDqwJ3TiwzAv3cnyAQVoiOkw
	 UaUDLJ8x/1R8tcpP5OXOrtdE7IMRWIrI6rM+ZxgJmSzhKcmtSS232GvdlVVKHmLOxx1sX
	 3Ly0lpMS4a6rKjhtMcA9LlNriXwFd6YzZj0AgN9lEiAIfslQAoBdA/+A8PrYMC7zeIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=WDdsTxgKJGi23RQf9ZdsKF2ySbCxUufDBkGvEDUd2cE=;
	b=jnZGH00z/BJEVU6shc3UN2Fl+gz+LniR3Ji68rmVWQjBt9etk+7PPpBwoSi8cCrMjrAi
	 uenbr9st37B/farDlNBCH8olCixeOjp8TdKEpxLL2TteEGVP1VBpBzUgJBUI7Qn85mAxF
	 CKrLPy6y4Jm4DHfe0/FkXYNArsMEeg5OuX/DU11HhyZhVY5qdOlxNjwW1BJ04Pchn0v2/
	 53CIVlfj1ngxWfm73WCX8DptgnCvelFVwZE/9yfHcLQwYnYhUCmStcOkfhMxG35cP0qKn
	 QTwGXvYaFrE5yMvl3Bt35rqb/j9GuWiZZV2L8QU6t1UnMR2/PHYmv+sZ9pfCkITrlpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="iz/Mkjxm";
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67DE606A32F
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iz/Mkjxm
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1644696a12.2
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 10:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618469; x=1798223269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WDdsTxgKJGi23RQf9ZdsKF2ySbCxUufDBkGvEDUd2cE=;
        b=iz/MkjxmylSfZxDfICFT7166lIUyAuFO4vLf65dGaNZtIx6MPmCPKDO1HtcGUQicaX
         vhWKHlu6TimpZgfbjuDq4pTMPrYyicsuYh0DetuZ352vhRVM6yL9VRn2CC6esG0eJo1/
         2ZDm7+lqUme8N6etok/Jem1FgFerQR+TE1Ov2EJCvOVQI++AbJbX/v/aKz3v+gMb2h2k
         cAxFc/VzXa5AKXpJ6s/6BQWKlRxQHuI96tQ1RSd5QSqOVghxL/NVmNEP74Cy0t4PGIC0
         r/jOnNmXnLx9xzkEzJtaRdYkqaNQdH71ey//Vz0U+UtKNbfz6huxA4Aawv0wfmSPbxiN
         et/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618469; x=1798223269;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WDdsTxgKJGi23RQf9ZdsKF2ySbCxUufDBkGvEDUd2cE=;
        b=c4s0u1DpTDPuJX0eUuXJ9B2i5pY1lXgUkHbMSZSLyueOKeCfDBIcmrkEnAV7hPHBK7
         szPv5mNn/NBi7WwWB4aIcuAV5BqFtmI1/2iI49gAM//43CDga5w6XKUc/1atNz2w6ypC
         vISBOYbpsn2qF115QXkY1oxJOkXuRX09Xf+3KVcfYifjAWuvj0/JbTUpv13K38JUtG6+
         z3jxwXXVGAwJehBcE0Dd9A49gf5jYXSXDcMtVtjmMa24A4mwyxgZxxs4iPaHtGGLqFm8
         I8jmTsGP8iBq0ISnWTCtanfZOUXMtGKpQfKY/Cyw9s/JBLr5GPldmx8l2gdEKatbsTul
         2u3Q==
X-Forwarded-Encrypted: i=1; AL+hErE2ymEKzZt3ICY1VWB+tCAvy2938cSLZBq5ZupePSUWoxJRhfsZEFw3+tOuOGKJP9TW5uj3FxaAb2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT2OVOY6EbqQmjpSWMA7CGvahWv1+Uly/SlqNDrGOqOpuINAvd
	ZpGjjKfjv/0nxAbLwGNYPQkzCYjU2c59kqJ5ZNxhrONmAjixuyqylbe9DW3fv2TwhG7u1VxMsUd
	NQsE0nmJ4yT6/pYrQnx8OYS6qyKgGVbcexQ==
X-Received: from pgfz19-n2.prod.google.com ([2002:a05:6a02:84d3:20b0:cd8:c321:70])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8210:b0:3fa:cfec:227d with SMTP id adf61e73a8af0-429e89a81d3mr6197529637.57.1797618469121;
 Fri, 18 Dec 2026 10:27:49 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:48 +0000
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-2-4a120cfcc83f@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com> <20261217-b4-pci-link-up-timeout-v2-2-4a120cfcc83f@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182748.2253381-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 2/3] PCI: Allow quirks to extend the link-up wait after reset
From: Priyank Rathod <rathodpriyank@google.com>
To: Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Yishai Hadas <yishaih@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, 
	"Nikhil P. Rao" <nikhil.rao@amd.com>, netdev@vger.kernel.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Brett,

A few things I noticed in patch 2/3:

1. Checking `active && !use_lt && pdev->link_up_delay` directly inside
   pcie_wait_for_link_status() also affects pcie_retrain_link(pdev, false)
   (for instance via pcie_set_target_speed(..., false) in
   pcie_failed_link_retrain()), stretching normal retrain timeouts from
   1s to 20s per call (40-60s across clamp/restore). Keeping this scoped
   to the post-reset link wait path (pcie_wait_for_link_delay()) avoids
   that.

2. In pci_bridge_wait_for_secondary_bus(), the early `if (!delay) return 0;=
`
   after pci_bus_max_d3cold_delay() will bypass pcie_wait_for_link_delay()
   (and link_up_delay) completely if a child device sets d3cold_delay to 0
   (e.g. via ACPI _DSM). Also, on timeout the pci_info() message still
   prints `delay` (d3cold_delay) rather than the actual link-up timeout.

3. Since pcie_wait_for_link_status() is already being touched, it doesn't
   check PCI_POSSIBLE_ERROR(lnksta) =E2=80=94 if the Downstream Port itself
   reads 0xffff, PCI_EXP_LNKSTA_DLLLA is set and `active && !use_lt`
   will immediately return 0.

Thanks,
Priyank

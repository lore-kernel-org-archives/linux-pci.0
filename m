Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482883;
	b=p7fZKWVU4Nrpvn8HxFnOVMHQYdpQAfO4pBm3zQ5sD1Xe2CRJwFZGlRUKWmk6Wt1zW0NO
	 gSjyj9mCYYNffFp9+ZJbmM+EfZwDrQ7MpMB6lj5tEqDaqhUEWAZ89UgRrZPv3ImcRP9Ii
	 MoUZSynE7jHL9apPO6mCtKnN65rc7yORqdr9HzvumB/l8QIgT7hgkdnjQboZXvir26BlQ
	 bN//8YBeARF7RNM4du3Gz+3PbiB61w8AIwvf66o7MqsXN6z1PtqWYbtAv6uCWPd5gcozJ
	 zmM2yqr7EHouuiLynGPNDQJhjvkUtU53sA7mjbh3T20FE9409e6QMw+yRKk+wtnyvng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=32SLJz7UmD528+hpuVqdayK+aV80Ue2037u1qPXUjvg=;
	b=N9VSOXDGUk70xHDHGA+Z/Yf0XqY8nVVHdzwuHGbzzONIZA5JlqJxvEMoVWEgcFxRHYXC
	 WD7Prdmyx/PC+WW4/iNOLq1GqsR4KqyW5fRsgr24DdrUazEgr3D16ucXeHoMNekRejUz3
	 LHLeaGgx/RftMdtl5j8/jWdJRlAKIpWRSFH/tA7J3bqXOPAAmM0D41dnHm524rTWx5fXf
	 Doz+2Zk2Qcgv1r3T+BFBZUjmOZQBbYoqlfNugyVGe3VLLLNe/zremD7wskzJLC73Tq+Az
	 hT4o5VSQSKniJtyyTZTvUVwtA/g8KjC+2AYApxcdGtdEBrNBwnR84G2jC7boNt3GICg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eCrvFfgp;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E2A606A684
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 18:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E2A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eCrvFfgp
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7c862f4e7so23462675ad.1
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 10:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798482882; x=1799087682; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=32SLJz7UmD528+hpuVqdayK+aV80Ue2037u1qPXUjvg=;
        b=eCrvFfgpgMpi3BLq+J3uqzqIgi63LPoh9MJdrO8Nv8P+I9DtjQZtXTmn9NtELTwUf2
         dMHD9z62tjRcQnhn6puqWgEE4ekLNq9DCqUH/JHkXa1uxmAGANYzDJ8RCFFDJU4OQ+c7
         1mKaEXjYXufriQAb+PJdbzhPzVnJB2dDsIr1WcnyEnUh4NvkCwTLS+5KEVEk+C+ELmYS
         FAmmA7u1CCpMp5lBHU7RsfLIdMPwZQfvlKQ6IbUKYjufFEprzj1es13j0gmTUZfG1Z4r
         HjnHYVsvKznRun7XdWTCI9R63aQ2qDL/7PX0xjKWlazC9RHFw/ijxaCSXdAk5GvCsC/U
         R/Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482882; x=1799087682;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32SLJz7UmD528+hpuVqdayK+aV80Ue2037u1qPXUjvg=;
        b=xX4gqPhZj7gJf7z11pW+kf7coo1VJXBLe4uTnhKPducZKuWvCNuP+09CycOsLslaI/
         cHm8m4gFg2VOdOQwMa69RQXdtQ3b01wjN+L3QCx1LuBbPYhWh2sBdnXHEwK3sxwxta8p
         PYiOVpLfhBB/u/AGwRfQC9FldoyX94Q4b9fDpIptwBiYdvi5xVeOAKjmBb5+pXWwc3ro
         nzy2TDZloTm36ujpVuZr1q5elPzb2Eqv7GGAyKPd46i98ZdGDNuWvLao92YFaVqMRUV0
         O1kwvu+FVm9NiggC56mdF8gx+Kp3vt1TNL9Uj1qzDtPSfLPQZ3h1AUjf8eEM6SOPG/SH
         tDRA==
X-Forwarded-Encrypted: i=1; AL+hErHt8y+pW1buJl5kBhEOp43sfW+Wp+1bcD214FozfcufH8IEfs3tbvnD1lnwKPvPggLCBN94TV7lCmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO5iUhoZazBHGZrMildQfKEfsb1gthvbUHyZUH2YmFr/Y1uZjG
	VELcWnGb7HdvuNBXme8MpzJQddtAhUAQni6TZ9L1zJRRSvIlvYedA0qYLeDay0qTmo4JiGXv0VE
	L5aZzKOOHDC0Jqa4KUHyb/TRjVwU3F1i+2Q==
X-Received: from plbjw5.prod.google.com ([2002:a17:903:2785:b0:2f7:c861:242e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:94b:b0:2f7:1819:109d with SMTP id d9443c01a7336-2f7722fd2dfmr159300645ad.28.1798482881559;
 Mon, 28 Dec 2026 10:34:41 -0800 (PST)
Date: Mon, 28 Dec 2026 18:34:40 +0000
In-Reply-To: <20261224-pci_wake-v2-1-9f7f9d86029a@nxp.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224-pci_wake-v2-1-9f7f9d86029a@nxp.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228183441.3158737-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI: Release the WAKE# GPIO if wake IRQ setup fails
From: Priyank Rathod <rathodpriyank@google.com>
To: Sherry Sun <sherry.sun@oss.nxp.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
	linux-pci@vger.kernel.org, imx@lists.linux.dev, frank.li@nxp.com, 
	hongxing.zhu@nxp.com, Sherry Sun <sherry.sun@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Hey Sherry,

Looks good, thanks for addressing the cleanup path and splitting this out.

Note as a minor follow-up: the pre-existing `if (!dn && !dev->wake)` check
in pci_configure_of_wake_gpio() looks like it wants `||` (`!dn || dev->wake`),
though pci_device_add() only calls it once today.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank

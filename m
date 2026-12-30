Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636635;
	b=YgfpiiNAnej/p0LR3V/cPYTiz6obAE6pmMkG259lEpVgkQeGgcoR0RtACvFw1FBdX4RA
	 FDpW27YFuLq99GmjiGO02QbNuhCzZmD1G2NWXIUf2b7tc8N5k6AuP5jfeluZB3LbQH0F0
	 pEBMoGANA26edfM+e0rBuye0T1g0AQEcqv69K24JpEKO+ZvSiOlsgREk0YZ16/Zt4WBmc
	 xMJitZvoIeliiijVGivYcYWE3rC8+AoL3sRoB8x2a53R4tiXzS2TNmYlJrsm8OJGnSC8a
	 8icQ58gdIsfyvt/Ax7Z7XTlQi66Gdcud0wvRrWyTOLu8h3I+E4gBHTJnZwIjChRIpDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=L3dqlobB2ImqqLzu2AnM20Su5ZFOwTGRLDhlUm/4a8c=;
	b=j7nj/znTBfmWVq269sbm41ttdirLgGE9jMakN5gfVeITsyQhIwcORdGcbQGZojq6WNYw
	 faBkzSlXFqBAq1rLAEzQ08YkJSIwfbuSsZWOIet+4BhWQinj6+1ZUWeMUseiemog1d4Qb
	 +2WEQ8p6kRetUCuOj/NObKejRrUtOtjrzeGHimEXrtdiYPvtDRgRY6GuHvCWX8Nvt6Wik
	 evlcnsyXbBq/kUb/8gAjJnlS/wV9S9cHYCq8upAJuHTlG4ojJFzSRo5MeHXDr6OhXtUWU
	 1UmkhQCKCK87khgiJcWL+lIbLocn8eXfY1EcgnMPU9QhHMqwe1z7tsuLwgkd9SXvusQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExmWCQEB;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E314606A335
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 13:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E314606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExmWCQEB
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so4471833a91.3
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 05:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636634; x=1799241434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L3dqlobB2ImqqLzu2AnM20Su5ZFOwTGRLDhlUm/4a8c=;
        b=ExmWCQEBXh0ezbwGgwG79+f0yKMpO65ECsEgLg1CX2T0B57fTU1pJtWKi6mQTfZehu
         m6oG8eEMX1Lt4vbHIbK1l/jx36SLhnbrDj+NAy9gd/KA/m1uPPCqOGS25iS/Bh2IFjJ3
         8EuEvWMCIjKH1XkgFrCypuqQje2CVdLaCrpZPlPPxE7qJ5tGH8FaNwg5iAaQQ9ZZmAiV
         WOSe8HzlfEBgNYCKpqfrvNtivcnQ6nNXWLLmSgf9DSxl5N6p6wQSK1U5umZQz0RFEt7B
         sb710ZM+EplFm0Ku5KFaEdhlpC11fq/ToTl67Bj5GjWE7YZsnGGTiMh50rm0+4TUQ4eI
         nuig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636634; x=1799241434;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3dqlobB2ImqqLzu2AnM20Su5ZFOwTGRLDhlUm/4a8c=;
        b=sFJLLazxaT+/uR/u3deYGcmYGJPgHOMW5VyNvQ3Yckj9I+id4SIwbrlfpMf1wSiEJ7
         WcHN0msubvvlAXj0L6kymzSLfJsrMCQzwKfyredxfovehN+pKGJVLwUbLPvxSpQy1Ts5
         lfXCu+gb8d0qYJX572SFeoqDGwQSRuarW6XjckzP5s1+y1CTXUKXaG1Je5nd2NuFAYYG
         xW1iIOzYIjiHBLK30gxmeOCuJ9g3F7MY7C37wvtmrhGaWLXiUMni7b7K9tB4aVRF2pMT
         6N4P1QjHQnRNiffBB15uWLq5ued1p+gW8IR2/Yaz/qcn0+80vRxx+aU7IwIfp7UG5h7g
         A95w==
X-Forwarded-Encrypted: i=1; AL+hErGXuV5cw59+R1UV+2B+cZkL7jNAZoXjEtQOn4bK6TVRBb2N1+gnyILm1UiJ/2jrQSLsMFEWh6r9NRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE79V2MX31TyW0tGdoKixbkpCS9oOTM0FpKQX0NnV7gyDJdtWdY
	cJFkKjttrfWvc+JiBhpMgKZpd1e1VMrR+wShCg/mg04o36hUF7JvhpUN
X-Gm-Gg: AZFdTZdLXj0g1bjZUAQd/ovp1A/J5p4XDnYOKx3dUQgzzmtfa6jAhVbvmISkuy93+6q
	es4dTE0iyWL3bGrnJzc5Vc5sa6Cbij9pc7Z43nkr+wjf6fhuXaXfVGIG4qetWcAgg8FZOa30RWG
	298KWtf7fvdYR9/w7XGbzjo5fUiqcw4z8WYL53Yk/wsY/5gOLhKYcpcPUbpyCZfxtNie6s1agGz
	4QVcnW544H8dRVBS6n//9vd7B3DsDwKzwnbTbiaah0ybKc6fKIXyBR/FWjlTxFHtPpbaR6cPtIS
	n2s2n8I8qEihvEcCf+H/fcbwbkIjS7CXD2Jhdh8jCp8hsf9oUXcsDndJLtZBd4izHlSmfQGkio5
	lebBANmrSlb0EGJUNmdufEjGCj7Jc3rt7oXhWJoN0KkbUH6mCcTqLue6ORs2Fu+lcJGe+PPEwz2
	QPRfLNlo4uv0ib+tNYjZLnW1TeDPL6VKMtMHS2xXnRRpbzmVNvahLp8GIzmqpEWfA5VwIJOnHdU
	jQZsrJycZGuCeSO4tO4qw+Mf+/i/MJvGtFPiICX9n5IdlRaGPXl7jJmIjjuuZqGEmV6Is8yRY5R
	jujldrf5UqcVaxsTWle1JSYsiixd9ocICABVKnJNY81szRkdbpQzOprJZk0LdpJyYYCpk6UsGYu
	ttsTartPr
X-Received: by 2002:a17:90b:4c90:b0:3b9:c2b0:864f with SMTP id 98e67ed59e1d1-3bbbb7c8b8amr23324954a91.51.1798636634502;
        Wed, 30 Dec 2026 05:17:14 -0800 (PST)
Received: from localhost ([47.82.70.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm25879573a91.0.2026.12.30.05.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:17:14 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: marek.vasut@mailbox.org
Cc: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	s-vadapalli@ti.com,
	Frank.Li@nxp.com,
	cassel@kernel.org,
	dbgh9129@gmail.com,
	kishon@kernel.org,
	den@valinux.co.jp,
	nm@ti.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] PCI: keystone: deinitialize endpoint on remove
Date: Wed, 30 Dec 2026 21:16:58 +0800
Message-ID: <20261230131658.1745182-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a3db8ebd-0a99-4436-821a-f12d353ea6fc@mailbox.org>
References: <20260916080030.2960608-1-lgs201920130244@gmail.com> <736ff398-98fa-43bc-9771-1b0d4c2a591c@mailbox.org> <CANUHTR_AAKH13fRAwLY5wzMjhWuzwET=-359ZMNh0VU4tULrKg@mail.gmail.com> <a3db8ebd-0a99-4436-821a-f12d353ea6fc@mailbox.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Marek,

On Mon, Sep 21, 2026 at 04:46:44PM +0200, Marek Vasut wrote:
> >> Could you maybe cache the mode in struct keystone_pcie {} instead ?
> >>
> >>> +     if (data->mode == DW_PCIE_EP_TYPE) {
> >>> +             pci_epc_deinit_notify(pci->ep.epc);
> >>> +             dw_pcie_ep_deinit(&pci->ep);
> >>
> >> Would it make sense to make dw_pcie_ep_deinit() call
> >> pci_epc_deinit_notify() , to avoid duplication in controller drivers ?

While checking all callers of dw_pcie_ep_deinit() for v2, I found two
issues with moving pci_epc_deinit_notify() inside dw_pcie_ep_deinit():

1. dw_pcie_ep_deinit() is called on probe error paths (such as
   err_ep_init in pci-keystone) before pci_epc_init_notify() runs, and
   on PERST#-driven controllers (such as pcie-tegra194) where
   pci_epc_init_notify() is deferred until PERST# deassertion, whereas
   pci_epc_deinit_notify() invokes epc_deinit unconditionally without
   checking epc->init_complete.
2. pcie-qcom-ep and pcie-stm32-ep already call pci_epc_deinit_notify()
   explicitly before dw_pcie_ep_deinit(), so calling it inside
   dw_pcie_ep_deinit() as well would notify EPF drivers twice.

For v2 I cached mode in struct keystone_pcie as suggested and kept the
explicit pci_epc_deinit_notify() call in ks_pcie_remove() to match
pcie-qcom-ep and pcie-stm32-ep.

Thanks,
Guangshuo

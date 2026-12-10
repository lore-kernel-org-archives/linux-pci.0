Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923549;
	b=nlY7EoULmuR5PBSjmuucywEKgxDOXM/WCVvkYGLdAy5jT9c4hT4yp6ezabuQVRGS6EUa
	 luG7iifej2dCK/SsZog5f8b4u7oyx/2aywL5OgdfwE697sdWXp84Z/3eg2Dj+w2PfWzwy
	 wQpiZwwRqxCk1evNPfvGxRHlgTIhBfJ3QnLPZuGZpRDIyeNTfSS7B+soBoMXLkhj8Bg1k
	 CPK4e01L0DJy6G87RiaRUEWC5PBA7uFDZCmMKZvP0F5C0hnc4DQX9wfliSXy6PSZfrbzv
	 R1YbJIZPeVpTDjcjntN157ziFQZGjrU2CuPgz29rVDqYylVnqTUxTYnF9PmefiFxtaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WedJ1RmRPvfk+B1BDNPaWQqig941Mf6N1aOu/vREpZI=;
	b=w507D7X9dFIpVdDnVtY4/KhrY5eWILVD0ZJkUfolZ/J8MviitSpfY0Pb83zBVtWEaIgS
	 urPihjkbZhRfzGWOovuCigNNlDHKVijXCPjA8SE1OZgShVtKhVEHr5xujXPV2cYC+yZun
	 EiYXVdzC3PE4E+Z/XAQxLZhN4guEJgz9cXbiEDxPSptzox1g/qTsE21jctKTUUJvNuTSx
	 XmUAiJIUaqPFuPKvrUIM1IhMxFXJT75dUMOPpm6T8Jm+b8azbFEIk675TlT1pxrlz4XUs
	 oY5h6c3LXwmToM0gea0hqTB8V3JLaCqEmxXkl51KJNQBoaPZciSRJWSO2Xh8QdWZ2pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="lT/Bgg+4";
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197B5606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 17:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 197B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lT/Bgg+4
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c734afb8deso61174b6e.1
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 09:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796923548; x=1797528348; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WedJ1RmRPvfk+B1BDNPaWQqig941Mf6N1aOu/vREpZI=;
        b=lT/Bgg+41n0jNtwePrPgMEbgNa/75uSUPpVYO976FWNFq+gdXhMasNguYvsC4wP6kC
         dr8j0FPYWjDOUQY7pgc7aWpwMTotOVAF9Uk/Ka3GFctYuGZ+rJI1tI0oA35G6TgctiGo
         61LpMZcItUns704fCoV0nUEnOd44CzsCLE1aX6UCdm2UTIM6IoRzdzrJrd9tre/IC7+B
         iuJ1FQQ+xtStMt1+7jkZz49f75+wUgrNu0nfJxJZ2dp/XOOGVW9KVZB/ySiWSoQUrj1h
         1KmEhp1/JEV5vzkqS0hIVKf0XiauWT8FgsjiG7yjpYbqT28Q9ILTUrsh8GnFMQD9+//6
         mEQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923548; x=1797528348;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WedJ1RmRPvfk+B1BDNPaWQqig941Mf6N1aOu/vREpZI=;
        b=vGtppAU8+dxdufQ8yCZo18r+d2tco7NA8pNcvtnKkvk9BbHdH6iNLoNLtZqLby0DfF
         euG0SUyt7XFH4XBlKLGOQhat7uOadgiMW8fnhm5RNoh8ykkTqu80Z3n8EeIP0QLol3aK
         0tXdquGaYe+ZWPw1PXXoYxfoyIRexWFGDYPLBjkU2GblS3+MibeqGopp7D0Lo1vp+zVC
         y6NFNReNOCS8mX6DYhoJf2wXcN1/dj4IpgtNdSY5RCpzVnetA93qoTYyqh/7hVxNDEnk
         wu+ZywEooHbGA5e4qMTXmYzPctoWTepYDxpdwkB3WWjkrQKggaihedRN1xcS3Ud3tcgv
         xefQ==
X-Forwarded-Encrypted: i=1; AL+hErH15SXJpKMMlntux5h8B4q77gW1n3r3ECr03FvK6DuqzqNd6322ZYzxtaGLYYi2djsU2nzXy7gQwsg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qMa359N1283qUMPOD2qbdju536ldNCATVJSqvQEAOFSKINVCY
	eFzl1qjk7EwfuqlNrlvNpJstgOKOYl/XbDuHvZ5N+v+rktPlTZ1N+tJ4RITEGom7nByHAeOyA/t
	SH9HReD+AC6F+1aXmoqwWPr/kpyzr215Yyg==
X-Received: from iobi8-n1.prod.google.com ([2002:a05:6602:c688:10b0:9c3:eac2:1bcf])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f05:b0:57e:8125:7baf with SMTP id 5614622812f47-57f93eb4064mr5805876b6e.42.1796923547767;
 Thu, 10 Dec 2026 09:25:47 -0800 (PST)
Date: Thu, 10 Dec 2026 17:25:46 +0000
In-Reply-To: <20261130014503.165696-1-tianyaxiong@kylinos.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130014347.164678-1-tianyaxiong@kylinos.cn> <20261130014503.165696-1-tianyaxiong@kylinos.cn>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210172546.3450130-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 1/4] PCI/ASPM: Only update ASPM and CLKREQ bits in the
 saved LNKCTL
From: Priyank Rathod <rathodpriyank@google.com>
To: Yaxiong Tian <tianyaxiong@kylinos.cn>
Cc: bhelgaas@google.com, mani@kernel.org, krishna.chundru@oss.qualcomm.com, 
	ilpo.jarvinen@linux.intel.com, lukas@wunner.de, 
	sathyanarayanan.kuppuswamy@linux.intel.com, david.e.box@linux.intel.com, 
	vidyas@nvidia.com, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Mon, 30 Nov 2026 09:45:03 +0800, Yaxiong Tian wrote:
> The comment above this code says it updates the ASPM and CLKREQ bits of
> LNKCTL in the snapshot, and explains that CCC cannot change after
> enumeration.  The code did not do that: it rebuilt the whole word from
> the value read back from hardware, so every bit of cap[1] was replaced,
> and the result of pcie_capability_read_word() was ignored.

Checking PCI_POSSIBLE_ERROR(lnkctl) here makes sense per PCIe r7.0,
sec 7.5.3.7 (LNKCTL Bit 5, Retrain Link, always reads 0b, so 0xffff
cannot come from a compliant device).

Two observations:

1) For an endpoint, CCC won't change after pci_bus_add_device() captures
   save_state, so preserving cap[1]'s other bits works there.  For a
   Root Port or Switch Downstream Port (parent), however,
   pcie_portdrv_probe() and pci_bus_add_device() call pci_save_state()
   during initial probe.  If the downstream device is later hot-removed
   (pcie_aspm_exit_link_state() frees parent->link_state) and a new
   device with a different PCI_EXP_LNKSTA_SLC is hot-added,
   pcie_aspm_cap_init() -> pcie_aspm_configure_common_clock() updates
   PCI_EXP_LNKCTL_CCC on parent without updating saved state.

   Previously, overwriting all of cap[1] happened to refresh parent's
   saved CCC.  By masking only ASPMC and CLKREQ_EN, parent's saved CCC
   would remain stale, so pcie_portdrv_slot_reset() -> pci_restore_state()
   could revert CCC on parent after a hotplug swap.  Updating saved CCC
   in pcie_aspm_configure_common_clock() (or including PCI_EXP_LNKCTL_CCC
   if appropriate) would avoid that.

2) In the D3cold policy-change case mentioned above, pcie_config_aspm_link()
   also calls pci_save_aspm_l1ss_state(link->downstream) right alongside
   pci_update_aspm_saved_state().  pci_save_aspm_l1ss_state() still
   reads PCI_L1SS_CTL1/CTL2 directly into save_state->cap.data without
   checking the return value or PCI_POSSIBLE_ERROR(), so an unreachable
   device can overwrite the L1SS save buffer with ~0.  Also, simply
   returning early here when in D3cold means link->aspm_enabled updates
   to the new policy while cap[1] keeps the old ASPMC/CLKREQ_EN, which
   resume will later write back to hardware.

Thanks,
Priyank

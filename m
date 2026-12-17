Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529380;
	b=J8YXI5B3mPNDp9YtmhoSIU1ypv8j+oYzRdHihmRtvUf+tKepf7Fywshku/IeXbjHtbS1
	 /fEeujbYvm+3rEnG1L1K20yoJ1cGmgFt0PvPj63/W/ecNChEYnfzKvLsY1/nGX9TgK6cV
	 cRNZA8u8BRFK39gzS+uebhWPaDZRNkdteYxFUNAFTwwJa1/NEOz/SYTbsnN7kdboo6QSQ
	 chCk+VhManBH6GLelOP9M8x+B0S6w9wWfFQ8mXtzKYgMpQ/4fGWH+KiB+nyfdIiK15hgB
	 4F6vujrCmpCw+SMtNB/No12cwvJTY08mNavktZf/POgZC/9T0IlBGCcHB2owkFyhP1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=66NoEHs3NR9e2XqqKKyGTWH3UKBYKtcW/OPqWwkZN3Q=;
	b=zscilDU12cLuvWZ4c9RnlIqGE00OPZ0Cp9x0t5JUACGRVZTaORfe6nKjiokUltF4a7/g
	 n4yOaiy7wt8bfHogag3SvRyaKnh+WF5aybru/HgrJZI83ih/wx4UUyO+BgNKa67kocArz
	 5KtpoSmmztT/wmPdzxPUZulVN4+0lijEiX6MpBot1uESoNpZkbgsFJwzeBge4F7viPjJo
	 FZzUhgHbtF1duQ0+Dv1S2gXdFQCoynuLRttYiE6ZQZfHp1BE3SDcCCNlAskheBA8CtAVx
	 Sf3WvcLDB8CowbgD0jdXpH27+cro6MTKckYGH+EcVG1TdmZRtdy7UYG4flH/IYLJsNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MMiLWpqh;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C02606A32D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 17:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MMiLWpqh
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so1021263a91.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 09:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529379; x=1798134179; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=66NoEHs3NR9e2XqqKKyGTWH3UKBYKtcW/OPqWwkZN3Q=;
        b=MMiLWpqh5Z05yJIJx+CpNtyph5aRv70ZuxDnWFPQntGj3jBF3NlhC4EdtRfr/ZqTLd
         YC8DXFCDYPJZS+4YsNx/0F6asbwq85WjZz44voZCxCHTmelOefB17qUQQzQOQPRDNnFY
         BmZEXADwO77LFwWSDB55f7mEei9bazDtaBX9qEheaBnVRy/kcFD5sZmK+86lvMY2C2V1
         c+EC2RjNtYH+KOCTz6GUn+/21fbIitm4k3qbr/BaJrg1w2K4oAxetHnwrNJT4w5laP84
         L30BZ6t3HQWbUad7xyzuQ0Z0dV9UfLWE3VUVRRdPHXk0KZPBE13lpIwjl0Fw3r3SAG5C
         L5mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529379; x=1798134179;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66NoEHs3NR9e2XqqKKyGTWH3UKBYKtcW/OPqWwkZN3Q=;
        b=yR2PVtaJdRtqVh7D5/bskA5V5enV9+gqxBjzaEPMFtPFBPYIpkLljYAzccYqJCSPQb
         s8yJnSR60m+XdGavU5Uk+6Ntpnj6taN9XLRYJtO0VAYP6E7cGdT2/KcaH2zzlchzW4u7
         3kmA+DjeDzhuVr2oSf7ntSAaL4D8bgUB1MsfuDARb0mwO8gxZtmInSaOi0ObawNJgeVy
         nN7urZoOe1t3jXm/jlbpn0xBeN6VMpZLMSh9H53YO1skso7aPjjXqUt3bBsBYRRitG86
         RxlzJsexlNRtSf4Ayq1EPpgwLdeb2hAZy/lYEX6ujVVSkcxQCtRD+D4hUMk+cROJKTqi
         On+g==
X-Forwarded-Encrypted: i=1; AL+hErHNrcGNr1+NVQDU2ISttFCd196ulRNmhFLeXD/nQE3jFgqd4bK5fwIt3fFVOVWLQcbybgt9HeNcz6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU8bgiMfiij5ypXjaMDnJdt7Dm/b5lABbyAgbQkDYMNIJxlDq6
	C13JKuMTOwXOPthZGsRqiOQMAlbCvH/jDAfY9KQ0t0ptrmBQ+p42M7TqEq16wfr6lBBzlSfFfph
	4c5CLbmFvA+dOr4RUbZpJetKgqLqeKNE+0Q==
X-Received: from pgfy30.prod.google.com ([2002:a05:6a02:851e:b0:ce1:cd5c:2b87])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4d87:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b970239019mr2120773a91.36.1797529378775;
 Thu, 17 Dec 2026 09:42:58 -0800 (PST)
Date: Thu, 17 Dec 2026 17:42:58 +0000
In-Reply-To: <CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217174258.1011479-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: dwc: do not treat all-ones read as enabled outbound iATU
From: Priyank Rathod <rathodpriyank@google.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: jingoohan1@gmail.com, mani@kernel.org, lpieralisi@kernel.org, 
	kwilczynski@kernel.org, bhelgaas@google.com, robh@kernel.org, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Tianyou,

On Thu, 17 Dec 2026 11:24:53 -0500, Jiang Tianyou wrote:
> dw_pcie_prog_outbound_atu() polls ATU_REGION_CTRL2 and returns success as
> soon as (val & ATU_ENABLE) is non-zero.

Good catch on 0xffffffff matching ATU_ENABLE. dw_pcie_prog_inbound_atu()
and dw_pcie_prog_ep_inbound_atu() have the exact same (val &
ATU_ENABLE) polling loop, so factoring out a shared wait helper would
cover inbound paths too.

I'd also ratelimit the new dev_err() since dw_pcie_other_conf_map_bus()
hits this on every downstream config cycle without the 45 ms timeout
delay, and add a Fixes: tag (looks like e9be4d78618a for the outbound
check).

Thanks,
Priyank

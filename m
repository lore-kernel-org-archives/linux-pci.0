Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641441;
	b=1EyT0gYduLDgGU81bF7YffwFTHZhHsNzD9GzvRsp/wZ40ZYovcpf75to9s8ncFnWFFS4
	 2Cb6iSOwAmIs2RGvPA86/qNeFyS2PsU83RSRkA0h66/88LM3xtZgivG/k/vpdyFIZPQrb
	 X5CwR+kh+cxQgWSnHiuPP+JPDGDY9H9/BBcst5WpNqa+UPnTqqeolWT7wV72QJCsrYFUt
	 UnghhXfvU/9i2m0zfVNptUHEGUL1J8T/GVLMM4JMiMDWfOqspvBJ1L03B3vX2F/aIFfxA
	 UnExBQHxJuHnqNhX+E2c714R6QBJx+kJuo2h/w6Ha6z5TKGGPCeSYaIe9nTepcErctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641441;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=cRf7Te/4O/qjOUXxjGPZ4bAkRGk+s13ctlpkBVe/7kg=;
	b=m9xGwWGPVJ7IZjDd9n0JbH3gpcS7ma+b834FaiXnZqcDgeGne3U97ja3xQ0DPo7i6NrF
	 w31VOIR2D19i/Ya8UXZpsY89ViMHwz1FStHPOVUbyZPaa57RCVNhIEd2M+Pb9V+W3UUD3
	 FNgW+O+z6erv+f1xKoSEA3JcszOT8pNU22OcSNLjdTR7f+F5koNU9EzkNJMCI7TU1LwpH
	 D/XRt/K0P+aA6yrmxNYWFaIh37QI0qUWpj5fTkkearDyYpxyokYExHPFAfE5Y4n5uqVAY
	 31H6V7Mm5Q/W5zhXA3qTInwqSnHGjwQhxVQjqFucT7CF8a9hJEklVL9Q7lmlY7AiEqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=MLMvrwbQ;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265E7606A335
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 11:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265E7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=MLMvrwbQ
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jjfMG3PCzz8B7B;
	Mon,  7 Dec 2026 12:02:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796641354;
	bh=qeEi1Dkz53cFWXDobz+lB7e3+BETiSngdUop4qm60Qg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MLMvrwbQU4s2Vr2NIlJqNfr5lIJZGBLqyZgyLuwcJL8XsMSRXhYawP6y5FZU4kB0K
	 pc5wbuMhTT7NvR1fiLLY9Cw65PWrSH+t8tGIAI5sA2ie+GEQH0FVka+xM9yGmeP+e8
	 Y4K5nH2O+rmxWeue8UEqj1bEOXsK9igw8rWq4X6Yx93cQImYNR8w1gDf9HBOeA5Q7v
	 N++5mnsov1WfVi8G4TuST/jN6E/eI86qud4sR+ZSB2Jvt27of21MWeQr21cyTFLCgx
	 BqfLu+jfB4vrCqkD6zB4Wtd40lPrAYWrhknTMbG7qXeu2eN0ESAwiib/OxeQnHGkZU
	 ZXAHCTl5VvC2w==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jjfMG2gyJz4y5s;
	Mon,  7 Dec 2026 12:02:34 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jjfMF5j2vz8svh;
	Mon,  7 Dec 2026 12:02:33 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id ECFA15F9E6;
	Mon,  7 Dec 2026 12:02:20 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <af9f6c53-51e1-43a3-8f6b-6cb989477fcf@leemhuis.info>
Date: Mon, 7 Dec 2026 12:02:11 +0100
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?Q?Re=3A_=5BREGRESSION=5D_PCIe_ASPM_L1_disabled_on_AMD_root_?=
 =?UTF-8?Q?port_/_Intel_switch_=E2=80=93_Intel_Arc_A580_idle_power_increase?=
To: Seylon <seylon@gmail.com>, linux-pci@vger.kernel.org
Cc: regressions@lists.linux.dev
References: 
 <CAP-Sd9_iAujzVgXyGV1bW1nzU8T0LjNnpDSMmSb0Xmk8jUdc3w@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CAP-Sd9_iAujzVgXyGV1bW1nzU8T0LjNnpDSMmSb0Xmk8jUdc3w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179664134120.1717273.8990250680323697032@mxe9fb.netcup.net>
X-NC-CID: HOcE5zMy3KnpHA6J8icmUADarHn8o4/K/yMSIIBy+6j5BpR2RWs=

On 11/25/26 09:54, Seylon wrote:
> 
> I would like to report a PCIe ASPM regression affecting an Intel Arc
> A580 connected through an Intel PCIe switch on an AMD Ryzen 5 9600X
> system.
> [...]
> The last known working kernel:
> 7.0.14-16-pve: ASPM L1 enabled by default; GPU idle power approximately 5–6 W.
> 
> The first known affected kernel:
> 7.0.14-17-pve: ASPM L1 disabled by default; GPU idle power
> approximately 40–45 W.
Unless I'm missing something (which is quite possible) that sounds like
both kernels are based on 7.0.14 and it's something Proxmox changed
between -16 and -17. So you have to talk to them.

Ciao, Thorsten

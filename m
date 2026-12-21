Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833243;
	b=FjaIU9a/Pl79/ESPcJ9FMzRJpohcGlTpI6LAvGPfTleqOXT4Fm5rqHsFhP/mFJPeFyG+
	 yJMrNVD5QSfZmPvYXG2IK+3akCuxUsOto/Uri0qTPFt7nRvbS56CAt6Em2gz6PmIzNSSq
	 Oe8M9Xdw+r1/qUpkEe4+otlWCuj+HFObCJ4W8sexIbimLutuKHmeCZV08i9dn8oahglRu
	 iSssCLU54OYQZARJbBP/93fBRpGk7YH+q2LDo3jYs6E8EcL8kh+tmlmitoprdAywHjDtM
	 KJqqLeIObdla4U9FV1mw6wqOXVGcE9bqVSILCTB+MNL3FqyM+Bfl0mz5ry7OW19RYqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fdSJcf0hsFNF0yw9jcAtOCpA8yNGbzPlqDgiurC+k0c=;
	b=UWhU6m50jegMO9pOImi+PzdWFqLWxTidd6bjuFK9ARlHFM9l8/5GpDuviwQsuGmZ4gKo
	 NwAIaVPH5/RJQpFsSe4rKw5CJOV+rN7QbIASpSqiZ7mUZGSj8qIsTa03sGjTqN+Jdmi/E
	 qLAKMdua7qz7rvl1MBOq/fAQtscnv/gujcVOYRH63LQEO2vwsXlp8lKTsFUB7FDQzuDm4
	 8a5Ot1cb3lxcTdbYI86p6wy6IBGjHMqMbKPaK06H8gg6xeZtJwXyIexVPkxDsh1z7jTas
	 B9FJ/i3i+yMFxAk3Qxz0A8rzjmTV8slsiSWrc1STXvdgG2lb3ltYmsr6eNGTXnKZfpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJL7hy3e;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F018606A333
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 06:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F018606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJL7hy3e
Received: by mail-oo2-f7.google.com with SMTP id 006d021491bc7-71df0a40c97so541639eaf.1
        for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 22:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833242; x=1798438042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdSJcf0hsFNF0yw9jcAtOCpA8yNGbzPlqDgiurC+k0c=;
        b=kJL7hy3eiquiUY2W+q4ZKutCdQLSMXbf6Gs8lYWKZkzjJOkMQbQ5/XuaiIw3bj3i0K
         Y+gOechQ3g0igAe0kC9Z6mBBUYMZZAFL4qgqCDGy4a9PmG0ybe0Mm1112wCr4PNCtU0S
         5OcZ/Bx5lgPQ+/n2f/ONMdB8x6SKeLwak/BqXsAtUGfC8lO2lh6G7JdxWP590xOXAJzw
         pnekB2dr2K6kJqLLXTCMXdCxs1AKH3COXdPQ/sWQUVtV556Kv62twg+7wojh7vHz4xVp
         MytwgZ0UZD93RoGWw4+93FSB975kFBQhvo9/STUDY4bcg3Vzr916TBOWdjshJQx0x2Wt
         6XsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833242; x=1798438042;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdSJcf0hsFNF0yw9jcAtOCpA8yNGbzPlqDgiurC+k0c=;
        b=B8UqrkwDjGZeitzli9uotqBiULNYssX7D+duGHtbAhZRIp92QgnVmPIHCzyQDYbVaz
         Pp4yczDaFUjHZrdL72/Qp03PunimTGyPp7SXhHM+mik3jb6Oui7EaKYLYI2DKkJ4d7ql
         20IuFJZKe/FPs08Izy+7PQa53SQQnONtwvgHkNUNU4mUu0ZR4N79ynT9VQ3L8o5BCRrt
         Lrh0U9xaBw1gE2xmyP9Vpn4ZHnMfeNTFIhGcrr3VYQMLj3M/KKpWDl5mjzojzOGyzCn0
         0LLfZQ5E5k37MTo/+ZItFXMYTa52uXTYcLyGURAEVe1yCqmt21ylq0HZ3RjRHLk8YsVf
         G/rA==
X-Gm-Message-State: AB4q+uF6GLKdBoxbWWpWOC/RG4x0slgyMR8xsnymxByrmi47wyCd39xS
	aiueZEshpgLvz/AHg4gE44wLD06N/O2Y5Jw+x7lwx4Ed5B4225L/Kcqp
X-Gm-Gg: AZFdTZeQAZ/4s/iL9KnpHmf2iaZNao8wgiP+PLZb/HQ2o2UGxbNAIavjxGLJBAssglR
	QaftHQpvXpQlDYwBP7nWQKqK+6YWL8Uv5KrmBaYXW62moBIxs42dMkV4saYl0WwP+B9PftfArYZ
	5mq1SIHiqPZzxCS60fh17LEzYRepvr2E/UsusQJxWFind5VwyWZLz0u90chMqMKzoNOjnmOk2p4
	HfnpRskIoi303EoIN15vUskARyN/zU+IKMgT4cMbFNiLTdD55hFQzPBVcktFWINYCcqzIyE9t3a
	8oogAo6kFoAaI0yIJ0NrXR1H3Ey10AlZxJWalPdUUuxsagRU+Skv0lg0HwPHNHwNHbPj4KyTX9j
	oPxWlPd5DxDLoP97ZWmAltNHT6isqosKRaH4gikCfHU0PKaUvFYwT4dqdrviuRrHP6Svf2LgIe0
	LWa4oeCfWgnS5BTje8b7PuLYnh+V2BmqEzgNxgBIgk1UEp3FhIkb59/mAWTtCrQG31LmX8wjGI6
	V2dm29g0b6yZaqJO1QBA+X3y6liyKMhuZ+Pe6zILK7Z6MtjP9VirJ0BT82iQVBT1cKhmnDFVwBr
	JdncV9hv7ItN/XKAs3dWYlnWsuae00LrpPEFpBCZ+iH/LC4b/cB61h26pQ==
X-Received: by 2002:a05:6820:c746:b0:71b:87e7:4f61 with SMTP id 006d021491bc7-72ec7f9d0f4mr3655639eaf.44.1797833242468;
        Sun, 20 Dec 2026 22:07:22 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm2301395eaf.8.2026.12.20.22.07.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:07:22 -0800 (PST)
Message-ID: <58dc189a-b26c-4963-b6e8-3870c093f5f4@gmail.com>
Date: Mon, 21 Dec 2026 00:07:20 -0600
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
Subject: Re: [PATCH v3] PCI: Clear stale PME Status on AMD Phoenix Root Ports
 on resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261220-clear-root-pme-d3cold-v3-1-33c1e56f44af@gmail.com>
 <sashiko-outbox-280994@kernel.org>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <sashiko-outbox-280994@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

These are the trade-offs from the cover letter.

 > [Severity: Medium]
 > As reported by Priyank Rathod on v2 [1], does returning here on a 
non-port
 > Requester ID or breaking out after STALE_ROOT_PME_TRIES leave
 > PCI_EXP_RTSTA_PME stuck asserted?

Without this patch, a PME behind the stale one isn't serviced either, so 
this isn't a regression. In testing the promoted PME always had the 
port's Requester ID, and the retry limit was never hit. Handing other 
PMEs to the PME driver would need data->lock, i.e. a PME driver change.

 > [Severity: Medium]
 > Can clearing PCI_EXP_RTSTA_PME when the Requester ID matches the Root 
Port
 > silently drop wakeups from downstream conventional PCI devices?

00:01.1 only has a PCIe link to the GPU, so there are no conventional 
PCI devices directly below it, and the quirk only applies to [1022:14ed].

 > [Severity: Medium]
 > As reported by Priyank Rathod on v2 [1], can pcie_clear_root_pme_status()
 > here race with pcie_pme_work_fn() and wipe out a newly promoted 
downstream
 > PME?

This needs a real PME to arrive during the port's resume while a stale 
one is queued; at worst it's delayed until the device resends it.

Let me know if I'm wrong about any of this. Feels like I can't ever 
fully satisfy Sashiko ;D

Best Regards,
Ryan Brue

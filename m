Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325105;
	b=X5nMAqykMruVkG7egZ08kz8K+7UomSmWPS3PCDaJ/+tO+hL/XYwGQI1CARiE8oepCCq1
	 shaMuoaEk7yqj021Sxv4fpomFGrFko/dxcuqW5Ps1tOoOgh5XQtP/46IKz8EAapNfeMyy
	 qILtq2iEcLtO8xlF4qQi6Lec6zoL3Zmyiajq8di+7kyR/Ttn7a9mHVX4ho/M/KH+JkJmR
	 y5AOhp+GwRz8fGm/6Z9SwZ//6yy9S1KDLZEBB2AyZ3FLtotQrjNRbWWGv6tykKoUgDuM7
	 zhrvrQoVRZ/9SfXidG7FAzlmqS2sWgGpvjko87m2psIkUCJEr6KM1qnl2n6e57AAeCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=15tcmhEVivq1h8Us8KMCJXKXwE8rpChYxnIMPxYH/8A=;
	b=DHIAY+NzNPYxa8i3qvjVJfafLaC0On3ES8ugGgdSrh031NN/nd+GWPKVnfdX0CkjlFKo
	 f8gmULgB83HLmwCBI6G0pcNKJZkX/ZFqzvCFclZ3UGZQqH5Ulzxj5YOp0Ru5qF9bVbDdV
	 bk5Zv2g1ijhIUZxKcalpyEX1dO64hLh04MIjqVW9hjIgujWztpcPN5/Mcqj0pSKUl0QML
	 yC3y4ekHFFZ65dMCdjuyIyWNv0BSSDMcJseAEzySPqGTyiGuwMugXU4vlCJSKaTIWQz1w
	 u/IRU0tWrLl6Kx8uemDhetJVxV6oORbY1T6mXtjT0HgaFRre4ad+KHPW/CAuyEA+nGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bvu4bkXL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC6860A2604
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 19:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC6860A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bvu4bkXL
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-679a2b5fe87so103410d50.3
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 11:11:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325104; cv=none;
        d=google.com; s=arc-20260327;
        b=UsoMYXr8A/ZKCFcJ25UqHk55ZpORTEAhm4C3zn+UFg83B3vRLO/BG/YtS7f/v3Lmmu
         4wUZo6/PojuUj2wIAniCiqzQyr5PKHXDb4Roms73Z29Y1+j6CMo7LUuVYjXsdoYiUFrt
         iU4esKEOjlKfvANHhX5zPTkth0CW3oaU+iL5kD4G+57kRNdIiYrO6GM/LX6/lt9Amnxp
         VkkOhECvh5RFKzfRj+OHAFhHQgmRGIpO2LpRBtViEm4UeD93p+ONxmHbvV1g8oeX0SD4
         0jaNjQ1gZ/NeMseeFIAYIf5ffJQrdOWxfZ1wAL1X8Z7uMuD3sfvWYKXOiG3pRG0VDet7
         xWVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=15tcmhEVivq1h8Us8KMCJXKXwE8rpChYxnIMPxYH/8A=;
        fh=7WItakJA6c917hoOEKsQMbAF20jGqNDlP99RLw9qZpk=;
        b=gadmpXAja39ojBpuaCFiVJfZrrek/vgcs0u11TFGk5SFSaj0UNaFheXYsQK74ctmzJ
         H22KwScr9FidT2J/gq2sscISZvYh9L6IiwU8ILPgOGMRIWjU9wIFwrLo6OwYeDZETDJ4
         DvsxvHUh0AtxQAGwIHvpCHO/Y3vKRwtw0qPbRR9phpFXEcfw36c5+57AGQPbxL4hPQQu
         2cxYlg+zjMuQzJ9Favs2S8GkdscfWIxIbSdpNAJRwraSG1WknmubMCrclh+RPWW24U3B
         2R8g6R9H4O9R2Bm32vn81CNxIYdTRSCz1CaLYMvqynKzCYI4gd+VhatAdom6BMHPOeHh
         /LkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796325104; x=1796929904; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15tcmhEVivq1h8Us8KMCJXKXwE8rpChYxnIMPxYH/8A=;
        b=Bvu4bkXLfS+qz3JaE9DsEcjlAPHIq7ax6XCZteJqnDjyIdPOEYNQh4r75yvYm40tKf
         yf4uVjGOFSRUln6wKnoXXUUJwhtz9AsYZE10X81GJuHXqpx+IlqmKSV2fN4CTYr4VTSo
         oYJpXGLZK0jA2LACGgJC0/ntWNP4fmLcPWIl1ZDyCnDZgdpF2JJYYDpg6/yussSdyiAT
         eij1czk1POww+bX64PYCBkrLfH+ydlWivm3vHPNeOXqpNnh+gMfOB5DEx6SOKqVSdUAG
         mFtrMYKHGIUCp39zVn2R9BKzrumVNkkxeGpFPu79jVkoBW2We4vggjnt5l1ipmkL7TWh
         0hDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325104; x=1796929904;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=15tcmhEVivq1h8Us8KMCJXKXwE8rpChYxnIMPxYH/8A=;
        b=BIwTNvt/Mvk5MfrlBw45BEfn8xFobBwb6etLiS54Om5u/H112JjqDt7eAwxW4twN7B
         7UOKHUfPQFMZPj+A7ujBrYrtOw8JsYRvD9UJ6UGVDv3e4tdrn4RzB2JxdLqHTleQG4fC
         bwXLcKorZjP1cIeY/jFPdVWfiwvQWgEwY6p2w65B45KvqU2ofID2eNAA/7lPnWaKi/nV
         qDfE1PTENKcgKMfcyMYeZsmY2oaCtGSifQYZ9UeGy/F5WUBE7cpv1Jy/KKkQJtu7X0M3
         XKbwAZkbywmDsQXpmVokshhCTP6Cvsvv6CNQhmNqvpT9pk2UVW2S9hMV13WcQqG8yIWJ
         4mRA==
X-Gm-Message-State: APuU4Z+bH0XdRIewuzOm+3TKnrngEuQEq559r2WOh/OPyjPdgf9SeYTO
	L0+Z27myj0rSYhduxDLGap4If/NRP1kcX2BTlt51yAq0Idhmp8Cx8j3np73DeXmEFUVz/8J1Bxs
	J2E8l8aQ2zFAcZ/xAiYBi1Po1EBaFx4s=
X-Gm-Gg: AZFdTZfqgvfJKoUhfCY2wZFTOBUI+FUqo6I/o9uFRaC8BSzwNRrK6AmvGI3mKmAtROv
	7yzKSIu0gnxAGFsOA5ro2+cvuWUdGhTqB57Y3aUSENnZVJ7uiS+cH2fGWZnbs93KKB5gbAq7epm
	dwjAdir176tCUkVIynUWlzIGuU7y0gVdG8OsHkLKBszw5F6OyyiN8IjoHWDDwbX1JXbve2BRLvV
	LYE5Id7ZgK5eXsPrSjWMAsSJgto+9ErH26V6HLCkUQntwVB5DReObWW49x0t6vuhpRa+wJbxSZz
	jAI5Oyy3QgO0U8nKZ43ZbQrOn8Jr4Sql1tK5wmtqnBhzcOhq8oVbpwoaBgz1x8gpnj6r4Q8EdYt
	0I7RplJ7xhmAgIAr0lmjIVDzaKO4AGANFHGOFUW6nSKVOy5XTuITfmNAQPzX54T0ze6u2
X-Received: by 2002:a05:690e:440e:b0:679:9ad9:b103 with SMTP id
 956f58d0204a3-67df4505236mr10598309d50.136.1796325103986; Thu, 03 Dec 2026
 11:11:43 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <bug-222253-41252@https.bugzilla.kernel.org/> <CABhMZUVJjeNUwp_yT3kkyk1U+0MNw0_qF=RU39keKnypd9T2YQ@mail.gmail.com>
 <CACpBZmVWnoRCRmvLBTQ2T94NG5Vbyw6wkg5g3crbg1MgpSS6dA@mail.gmail.com>
In-Reply-To: <CACpBZmVWnoRCRmvLBTQ2T94NG5Vbyw6wkg5g3crbg1MgpSS6dA@mail.gmail.com>
From: Kameron Markham <kameron.markham@gmail.com>
Date: Thu, 3 Dec 2026 11:11:32 -0800
X-Gm-Features: Aa3M54qxxGYn5zWfYoMk-8vmJ6yKbLO2MgkrH9bZ-3qswXNDHYjHfWk2raZ8CMY
Message-ID: <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com>
Subject: Re: [Bug 222253] New: Dell PowerEdge R730 resets at boot since v6.15:
 failed disabled ROM BARs trigger PCI realloc, I350 moved
To: regressions@leemhuis.info
Cc: Linux PCI <linux-pci@vger.kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	regressions@lists.linux.dev, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Mario Limonciello <superm1@kernel.org>, bjorn@helgaas.com
Content-Type: text/plain; charset="UTF-8"

Hi Thorsten,

I'm following up on Bug 222253, the Dell R730 boot regression
between v6.14 and v6.15. Reserving the conflicting 4 KiB range
let stock v6.17 boot on my R730, but the address varies with
the firmware layout. I withdrew my original ROM BAR patch.

There are similar boot-reset reports on two other Dell 13G
models: an XC730xd that resets when igb probes the I350 [1],
and an R630 that logs a machine check on 6.17 [2]. I haven't
verified the same underlying conflict on those machines.

Could you confirm whether this is still being tracked and
point me to whoever should review a platform-specific fix
for the suspected hidden thermal BAR conflict?

https://bugzilla.kernel.org/show_bug.cgi?id=222253

[1] https://forum.proxmox.com/threads/186063/
[2] https://forum.proxmox.com/threads/177201/

Thanks,
Kameron

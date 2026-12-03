Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796336906;
	b=V3UgRewQNEwMUzxianJgW1/Bg3OjtNGDXkBROF8o+7pf/JBgfwrt2OppYs8RPve/I1FE
	 gM934S9SfsCCt1h5RKncPOvcvbVWiMZdjXu0u4VYOJIQVj8DvzFovIAM399iab8Mbx54X
	 2Nur72cU/0ky8HgT4cNL4nx4M1gp56iAPeQ+JQynZPg9PKPdCydsUuOOIGdI66EgX8GXj
	 M1aQ7wnpXj26HH7hmN6iEKsFnCeoWb6iLsFnZKTElMfO6Pwm+zJtRpOteFg5nJMZDQLZk
	 vZaL+J84RC4WP9bKZNuGdpCJWkhXLb4SCIEFvU4OomGkVddFHtffYG0gYjaWrnCi2MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bgg4aLuAQhN9FXDEUz0uOiFQypCKihBcVp+/PLiXPfs=;
	b=dB+r+uIg1Qo8LkJMTjShHbS0vtFyB4m8IOwpzozyDUtGhvfV9jkJAUU6GoJ9HbheP21p
	 uXbDPx/9DO7RojB5WTbtvukDrK4UqSOdtszMl0wxS4F4KC6bd1jDp5lt7273vJM+ri+VD
	 e8yUEFuyqcam0dsuZF8GZQZqhcM31XVG0IyRBMr/zeCDkAMJPzCDpQFNFyLHqf+xP4WdH
	 1w5a9xUErL69N1AbKRyCRLNAtPlw8JBQn4H7I3X43x5IsRwZWVfC1a3a+zxNghyOVG1+J
	 7j7rWzJeKxjdGkf39ECnbiECvU9UXSUXBZbxX1B/vmiDZHh43u5aOhQpHh02j9m19eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmpymezU;
	arc=fail smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0F4606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 22:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmpymezU
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67583c777abso395889d50.1
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 14:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336905; cv=none;
        d=google.com; s=arc-20260327;
        b=GGGhkd2z7Vm6zMLCRuMDnm2jNe93tKlchHlmEnd1zZCyWcpqvoZi9r/BdJ3Jn0bk/j
         GcTHGqmud9VOl0Mhe3m924HE12Mjm0drcc4TwPBYgVSPUW3YvmCcuJMiZI/kAXzp/7ZA
         SPL8kYCk0jL8iG4WsVQ2kxU5SShd1LObQwteh98Qr65icmHcCQ3ys/xEz8efFfDwtoUf
         YWGcWAmMyJbdSiurJB/U3paSpiihIvJUziiQNJC5DtuKODXCB1Di+/5f4kb7aLTwmO+h
         Jhi74kgQmkC0X/9WuUXv9PcTezbSBMueiMbZoISdTSDzzNFqOvHTMjZqD8SHoMX1/OWg
         mWdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bgg4aLuAQhN9FXDEUz0uOiFQypCKihBcVp+/PLiXPfs=;
        fh=LkGx/2TiG/HRKO0po7qkLzx4v0AF1JQMhdd1pj8kr+w=;
        b=pBmBVHO450Ai8t4y5BvbnjeUuvPm0qbsCtiZIxGuXKdukVoTphrNvBNu7KYl5CAafv
         /umb2mdK7/xoZGEG1xpgIPJVk6xBe7pob3Dp45Ip++CXmq7HoprSwqzNTl7xdS1hcRa8
         /EUERZVOcgg7nYHir3YGntjE/1dBg2LY3qVegJJ2fjtm2vhWByqtdHkKfQhzCVQCWil9
         QALRN7sjk/+nGBrFIr+DPkLPzat1ovGUuA+gCSVGoNysbRozEp1LQOQjYyhwGBj4wO9V
         IysqV3tS3/ROQUSz3ZJ3K5+4hoJFk1qT6I+zVUGpcYcRL4H81yjZRfK69fU8xMQL+tnG
         VtaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336905; x=1796941705; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bgg4aLuAQhN9FXDEUz0uOiFQypCKihBcVp+/PLiXPfs=;
        b=AmpymezU4KNr9np8SNaBm9aY8c59ZH+eHMKkgBEF95yMr/liSFZUJExwj+QpY7UYke
         evi6Jk8+4e8gg2YT4yAWeXLwvGoHqMKt/LCkx3HS67IL7dnCvC612hMQPF3z0y6sKeSX
         jBMqLke3zaKKFE42mWZGB81VO1kgKRi8nOa3zMCjEN8h+tTeJIN9qRdMWLkBNB0IAksF
         1/G+yCeYLT5Y24vo043j56DWM25sPBtQzAj+xcPEv9f+pK/IZXErTEwyxTpK846v30pR
         UzLdHrdqOI93A5KR2YfFmVq3JHkFrAhpwVbaqRnDAZq3YL2DdldcrGhf9pAWMlwHFYQz
         WGdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336905; x=1796941705;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bgg4aLuAQhN9FXDEUz0uOiFQypCKihBcVp+/PLiXPfs=;
        b=XgFj7YDH7/wWHaWvGWHXdyHUOTzAB7TH+V0tuUgQi2IpbEYZzQkn6pmg0rSP1VLLFz
         QCrUKPR6WsVHeMs7iRk8Zma1vspWWB4LVQEbDgKWQRAJ5Lr+w4Gp92ML7VbIJelITtFo
         gPn9hUcszOOhFQVugC6smIzxLuKhAuwnteC3zNFL3jzV8VLPAds9C5iXT/t/r5ARx0G4
         a5JKOfP41PcGQnpZg2m/TV76HrVAbLYweFw+WW0Y37RJ0zoSK6JdeLdriN8g4yZlpIca
         8TLyFAoBcDQl+9QrTBF455nYu7iN3qP4hGYEPiVTyM3LaZvB9rfDDKqvgg35edsNbopU
         szJg==
X-Forwarded-Encrypted: i=1; AL+hErFQBFZnDNVesfwuDt5ih7v9Ng+3d+rRw1ahPjGw0PoxT0tVeJTzlrhYegFWw7Zw5N6gm2LTfcb/etk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cmfQeBnmIPe3LW9z/faYzZpG5aeUQplwrMo/GlGpuW+qC4wg4
	CKMBo64pXtsEeG1ZWP0GCLdUHYzp0CbjhgmTXVzTwsAdUWUo20PINAV8EElzFD7lrkutZgMLCst
	JHYARs4UxcvW3rzhJ+alHijZt1JI6KBFHBMYYtd8=
X-Gm-Gg: AZFdTZdZED1b5jK+mqtXMz+lhFOHkcml3KiYF49MQnayFMD7wPGva3ehx0EcCSYZEhn
	AOsT0wtHkKdaF+tnOL2/xDkF6kvTFU8B9ygb2CcJ6U5GDhzMksEHCb1wyiSKvhxJjIBwX257EUv
	Be8cfZEci9I3WLRg23qt15fbbqK0VUD560xRZLjc34Sj7atsVjevUM5Yzv0csPRaSharI2pbrf/
	XNw9750a+pVcrvoKIsc3wK6MzavywyNK7JX05cboz6haBwN7zXgo0ZTHtmOOEKkxli0CTHWz9Ts
	Je2vazSHvuMa2u+klaPUZq7WzlsnjE6rJ3/MOaxofQ2Q7dmRu2NVJnviFVmM78w3OswitREpyUb
	Cf2QL0a3u9dxLZ/2nwHC2u7xmxvCWhNJWonVTYayVWFgC47FczdiakqlGipjiQBTaUO4l
X-Received: by 2002:a05:690e:bc5:b0:67d:c34e:fe48 with SMTP id
 956f58d0204a3-67ecdeae5e5mr1776979d50.1.1796336905305; Thu, 03 Dec 2026
 14:28:25 -0800 (PST)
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
 <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com>
 <0ec60b70-1140-4028-82fa-664463efa6d8@kernel.org> <CACpBZmVZOZ8aP8GXTGbk2mNqPaL37wgviUHQ9n8WX5RRiGRasg@mail.gmail.com>
 <723687f0-969a-45b0-83fc-fbfceca4e451@kernel.org>
In-Reply-To: <723687f0-969a-45b0-83fc-fbfceca4e451@kernel.org>
From: Kameron Markham <kameron.markham@gmail.com>
Date: Thu, 3 Dec 2026 14:28:13 -0800
X-Gm-Features: Aa3M54pieBvh7mfLSsiYxIjDqRWVV3TJ1KZwTDWT4TqxvipCIR_bx0JoPsYsb8s
Message-ID: <CACpBZmUnb_ZV0WxnwwWhfkkv+JcSfNuz8=OGcrcANHPkA4cOng@mail.gmail.com>
Subject: Re: [Bug 222253] New: Dell PowerEdge R730 resets at boot since v6.15:
 failed disabled ROM BARs trigger PCI realloc, I350 moved
To: Mario Limonciello <superm1@kernel.org>
Cc: regressions@leemhuis.info, Linux PCI <linux-pci@vger.kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	regressions@lists.linux.dev, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, bjorn@helgaas.com
Content-Type: text/plain; charset="UTF-8"

On 12/3/26, Mario Limonciello wrote:
> Another one to add to the list that Ilpo's patch series fixes. I still
> do feel that Ilpo's series + the revert is the right direction.

Hi Mario,

I don't think the series fixes this one; it moves the window away from
the hidden range by a tie-break that happens to go the right way on this
box. With a different alignment the same branch still lands on it and
the platform resets. Details below, all on the same R730, SR-IOV Global
Enable disabled, legacy BIOS boot, superm1/genoa-mess (35c9c60ea8c1).

The free space for the I350 root port window is
[mem 0x92103000-0xc7fdffff]. Its first 1 MB-aligned address,
0x92200000, is the BIOS-hidden PCH thermal BAR (D31:F6 TBARB), which
nothing reserves. The new placement compares the two edges:

  pci 0000:00:1c.4: [mem 0x92200000-0x924fffff]: candidate 0 free
space size=35ae0000 natural_size=20000000 max_align=20000000
left_align=100000
  pci 0000:00:1c.4: [mem 0xc7c00000-0xc7efffff]: candidate 2 free
space size=35afd000 natural_size=20000000 max_align=20000000
left_align=1000
  pci 0000:00:1c.4: [mem 0xc7c00000-0xc7efffff]: candidate 2 selected
(free space [mem 0x92103000-0xc7fdffff]), size: 300000 + 0, align:
100000

The right edge wins only because it wastes 0xe0000 of alignment slack
against 0xfd000 at the left edge, a 0x1d000 difference. A 2 MB-aligned
window wastes 0x1e0000 at the right edge, so the left edge should win.
I tested that with an alignment override that the series explicitly
honors ("PCI: Honor alignment overrides"):

  pci=resource_alignment=21@pci:8086:1521

and the branch puts the window and the I350 BAR on the hidden range:

  pci 0000:00:1c.4: [mem 0x92200000-0x92dfffff]: candidate 0 selected
(free space [mem 0x92103000-0xc7fdffff]), size: c00000 + 0, align:
200000
  pci 0000:00:1c.4: bridge window [mem 0x92200000-0x92dfffff]: assigned
  pci 0000:07:00.0: BAR 0 [mem 0x92200000-0x923fffff]: assigned

With igb blocked, /proc/iomem shows 0000:07:00.0 at 92200000-923fffff
on top of the TBAR. With igb enabled, the platform resets when igb
probes, the same failure as v7.4-rc2.

The same command line on the branch plus a quirk that reserves the
hidden TBAR boots normally:

  pci 0000:00:1f.0: reserved PCH thermal TBARB (BIOS-hidden) [mem
0x92200000-0x92200fff]
  pci 0000:00:1c.4: [mem 0xc7200000-0xc7dfffff]: candidate 2 selected
(free space [mem 0x92201000-0xc7ffbfff]), size: c00000 + 0, align:
200000
  igb 0000:07:00.0: eth0: (PCIe:5.0Gb/s:Width x2) 24:6e:96:04:04:dc

Without the override the branch did not land on the TBAR in any of the
other cases I tried (SR-IOV on and off; plain, pci=realloc,
pci=hpmemsize=64M; and removing and rescanning the root port and the
I350 at runtime). But in every one of them the TBAR is the first
aligned address of the free space, so whether it gets used depends on
the alignment slack at the two edges, i.e. on the window's alignment
and on where the firmware's last allocation happens to end.

So I think the series is fine for what it addresses, but this machine
also needs the hidden range reserved. The quirk is about 200 lines in
arch/x86/pci/fixup.c: on the Wellsburg LPC it briefly clears FD.TTD,
reads TBARB from D31:F6, restores FD and reserves that range. I can
post it as an RFC on top of the series if you and Ilpo agree that this
is the right place for it.

Thanks,
Kameron

---
Note on tools: I used an AI assistant to help build the kernels, run the
boots and summarize the serial logs. I reviewed the logs quoted above
myself. Full serial logs are available on request or can be attached to
bug 222253.

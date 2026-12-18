Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558366;
	b=bqoDgqJg9mQBBU6rVqOoBNyGF1GinQjC4m8zL5vbHqkja/5YFgGdg9BpgVAai3uovQyY
	 jBATPu9PJB6AzfPydAmg7B0VlWuB/l3ZoJXTjxxFvA0o4fGo1n7rAbuEJwQAMEspifOMZ
	 t9LoixAnxX9fxgykWedHdXEs+Mc0Eyirykrbcz4YtP7VDDG7YUl33K3UldIukCIiQYCKH
	 IcLITfZGOeeVWhazqhbTB4V9vpoVyProjKZjrVdGtGOMHb/b/Z0i9+Gt1Zw0oL76pvf5Q
	 IB3N7sacgPHkhSklzs15ewtUIpYb0QnCywxKQKGhfZqkO1e47jhMC33DH5g3o+5a0GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
	b=NsfkhI+92RQygtT1RU6QxbRIqowhFgpVjBiGuq6B2gza3W8kSBPLZHBhG8qehqMXH6gs
	 QR95lah410BTWOpQTmN/E44AOjkuaRaPB85asR7PPOH4bzLEB/hZCTNp8TlLJkSKHs8AW
	 vdOlH56F294zsx/qBC38sUNxfU5u3oB0qqzwF8JRPYyX1eQxqu9wVPKIxsVihJHwGnfaB
	 Dn9UBlptsGy9V7kwLqA9rAPRkh9+iMIkGrkTdydnzTSpkdSjngxR65epAv6tbZK3WbDwH
	 sG9ipodRkbIE4yNzkrBSLavgW/SVvCJMWc3NqBj6uFAorcd8tlyc6wnXAHMK42IyZHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwN9ZqXW;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D170A606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 01:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D170A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwN9ZqXW
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a456f1491so3953382eec.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 17:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797558365; x=1798163165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
        b=IwN9ZqXWbN/FacXBbwdOsdeJBiloJIJN1qDlkfw+Lk/Gz1oUa6Qhe0PDDYdWo69QTc
         dg1oAxaDX2KsPU1t4TLOsJ/N/+Abhi5aj9WhflhZw+I0LGec8HAKLNhMDsQunhwy2P0g
         wfQACZfBoGZ9umzABf1vVen8JA3dLvZFhxZ2UyHyrGNPJq4xRUywBrauXPTeOhPavXCg
         smao5pfIjzLcyeQpAsgUj9SWgkOlu+flpLURUJ6rUH7WgAjLY7MGcLRmYds5DbtHYK8R
         ij+haZgxLzRrxZWxKlwJrJsvCnxRI2p8EslG7eyxfovB+/IsR01/VeGdOqw/dwbOg3Vi
         gYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797558365; x=1798163165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
        b=ODqdcEJHKHsAEI+73LongYKVG6m19GXApnkVvQfsccLAESsLoJaR/IGaQzDmXzWQdO
         nh5jwEwbqtkY+MNo43YfeYdu0YnyTS0lzt3X25olj0+2gy3okfcr4sT/TyxoWYg26hkN
         H7C4Bj7WxzezHWLcKTtLc4Kzj9HmInRPBcTYf/w+JLoupUGACxRJmr+xortC43ZV5i53
         mOc7jjh1w2MROa5vnftB1+Rk4VvYK7ireiEvY+Ztib4XxKil9AsEo1NfU3HlxBzSaApa
         AoFN/XxHrDWDj2OMkWsdyEKX7c5iavzRDJJD3a/WQysjuG/MEAJlMknBGkqLLcUk02Ev
         2PJQ==
X-Forwarded-Encrypted: i=1; AL+hErFslwTfAU2lbBFbypjoa5rhr1FXfaqQ5xH3T+pnDiBf0nfuWhdC1p5orDOhc2TvCL0lu9CCV2uA2og=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFRUXF5JM8Ytkg9B3bNPTI6cBV5ITNgR0n3lyU6s3scYe4N2ki
	cU+jwQ+l8l7LchGBW87QaHaHpEM50BXGEvtp3U3dFZNDfZbksTMbXP0T
X-Gm-Gg: AZFdTZfUWoaJTDpfaC/D5U1omELikjdh6j4KHHLXYj7oqiBDpNFFpaRUGsmuPZ31i2a
	WL8BY3CbHfylE8TY4m21meWGy6yPovYUjMv7YXlMu8Bz3QndONzKuu3qfJnlABrVVmJIt5RYqyj
	BsfQ17vHcPzgoGFP6qHpAQPPexVAVHtVfDzjN9k/kYD7PZWdBn1TBS+339jDu643JNvoXBfTHOA
	58NktB2T2BGW8bUQWeSyXc5V94PCbUuv3xZxj5ghaR+cLy72U0tKIbuSFCTpVDadlRg6+Oz4czp
	Kj6WjjnQsF1rkjuqhaOcu3goy1z+wvxGg1pX+Zy7db5dodatgXOcRVCaX9Dmx92h32Y4Rx9p1Tw
	Qpf/DL7LQ7JF4xf7Dh399q+TmzrAJito9uxIC6wo6NenhuWHkAUJW18+3UqphTh3aBA9cB8w0vJ
	dzz4G8hhJcQ210O6t9zKc7beuRt6uZSF5R95xdqLIHOZQJqVxjkvMWqNhHdG53WUHpR/qnhkmHv
	qt+JjxVOtMAgSFr22j/T8W9K/K20xb/ququR4vvxykEq+aSk2ofl+CIL1iEFdB6wro5ziadWzkC
	U4QmrH5zbthaZOs9zy+AddHUqxHS3TH4W3dltr1zm3ui0RcBL9z1lp+KfpqLoBz+j0aWwDYoBjL
	BGvCZnvejdQSy17f5JirQyj8Wyz63uwdYkzLI4VJsuck=
X-Received: by 2002:a05:7301:5f05:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38a72669091mr5235559eec.31.1797558364751;
        Thu, 17 Dec 2026 17:46:04 -0800 (PST)
Received: from glass.grouse-hue.ts.net (c-24-6-210-195.hsd1.ca.comcast.net. [24.6.210.195])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm11986322eec.23.2026.12.17.17.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:46:04 -0800 (PST)
From: Colin Miller <jearil@gmail.com>
To: superm1@kernel.org
Cc: acaringi@redhat.com,
	bhelgaas@google.com,
	gregkh@linuxfoundation.org,
	linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mathias.nyman@linux.intel.com,
	michal.pecio@gmail.com,
	niklas.neronin@linux.intel.com,
	philipp.plocke@delta4.net,
	rishabh.jain1198@gmail.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne since "usb: pci-quirks: always assert xHCI OS ownership"
Date: Thu, 17 Dec 2026 17:45:19 -0800
Message-ID: <20261218014519.33726-1-jearil@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/17/26 16:38, Mario Limonciello wrote:
> OK so we still have a refcounting problem then.  But this is basically
> the direction I think we need to be looking to take this patch back in.
>
> We need devices in D3 at shutdown *somehow*.

Before this comes back, here is a problem with it that isn't about
shutdown: on AMD 800 Series chipset xHCI [1022:43fd], UVC webcams
stop receiving any frames while the system is running. Reverting
5550405351199 on top of 7.3.9 fixes it, so a fix that only changes
the shutdown path would leave this broken.

The camera enumerates and VIDIOC_STREAMON succeeds, but VIDIOC_DQBUF
keeps returning EAGAIN and no frame ever completes. With uvcvideo
trace=0xc98, the driver selects alt setting 8, allocates 5 URBs of
32x9216 bytes, and then logs nothing else. dmesg fills with about
1000 lines per attempt (stock 7.3.9, Razer Kiyo Pro on 0e:00.0):

  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068670 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068680 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe0686a0 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660

The same happens with a Logitech BRIO on the second chipset
controller, 10:00.0. Kiyo Pro: directly on a root port, 5000M.
BRIO: behind two hubs, 5000M.

Reproducer:

  ffmpeg -f v4l2 -input_format mjpeg -video_size 1920x1080 \
         -framerate 30 -i /dev/videoN -t 5 -f null -

Fedora 45 kernels, both cameras:

  7.3.6-300.fc45                        good: 140/144 frames, no errors
  7.3.8-300.fc45                        bad:  0 frames, error flood
  7.3.9-300.fc45                        bad:  0 frames, error flood
  7.3.9-300.fc45 + revert of 2d181665cb good: 140/144 frames, no errors
    (2d181665cb is the 7.3.7 backport of 5550405351199; my revert
    makes the same change as Mario's revert patch)

Fedora went from 7.3.6 straight to 7.3.8, and the backport is in
7.3.7. The revert kernel is Fedora's 7.3.9 source package rebuilt with
only that revert added, using the same config. On the revert kernel I
also ran 3 captures and 30 seconds of 1080p30 with no errors.

No boot logged "xHCI BIOS handoff failed", so HC BIOS Owned is
presumably already clear at handoff here, as on Philipp's machine. I
can't read USBLEGSUP/USBLEGCTLSTS from user space (lockdown under
Secure Boot), but I can run a debug patch that prints them.

I haven't tested whether it's the bit staying set, or the write at
handoff, that breaks streaming. Michal's set-then-restore variant, or
setting it only across suspend, would tell those apart. I'm happy to
test either for streaming.

One more observation, which I can't attribute: on the revert kernel,
the first Kiyo Pro capture after boot timed out on SET_CUR probe
control (-110). About 30 seconds later 0e:00.0 died ("xHCI host
controller not responding, assume dead"). After a PCI remove/rescan
and re-plugging the camera, it worked as above and hasn't happened
again. This camera is known for firmware hangs, so it may be
unrelated.

During all of these runs the kernel was
tainted (P, O) by the NVIDIA 620.85.02 module. I can retest untainted,
or with a vanilla or mainline build, if that would help.

Hardware: ASUS ROG STRIX X870E-E GAMING WIFI, BIOS 2004 (01/28/2026),
Ryzen 9 7950X.

  0e:00.0 USB controller [0c03]: AMD 800 Series Chipset USB 3.x XHCI Controller [1022:43fd] (rev 01)
  10:00.0 USB controller [0c03]: AMD 800 Series Chipset USB 3.x XHCI Controller [1022:43fd] (rev 01)

  $ cat /proc/version
  Linux version 7.3.9-300.camrevert.fc45.x86_64 (gcc (GCC) 16.2.1 20261029 (Red Hat 16.2.1-3), GNU ld version 2.47.20260726) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 16:58:35 PST 2026
  $ hostnamectl | grep "Operating System"
  Operating System: Fedora Linux 45 (KDE Plasma Desktop Edition)
  $ uname -mi
  x86_64 unknown

I used an AI assistant (Claude) to help analyse the logs and draft
this mail. I ran every test above on my own machine, and the numbers
and log lines come from those runs.

Thanks,
~Colin

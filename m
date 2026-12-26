Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256585;
	b=lyl/zWM5eCP0Rs96WUi56ISDDE7mFJeShtAWlXUDtXnZeTGxjupk5IQfg7sYX4jYln/+
	 5YM2j75Q34I7spuyIeSPezvj7hKC6Ck1+sfi7jGqdEX1iaW6qCTQzipeIKYk/bk7EFcuP
	 H8uZ+7GaLPLhq3UOIU0QH9YTEdQxUHK+AZYDuIP4opyPIWUY2u8hbw54ydpvnqufvJy5C
	 mYxUN4Ksa73NCeGqmxMlgwibcAOINl1ZqKBiVJC2RnAhljnndwXVYbOrv/KQfBBe8358p
	 VQ+amx+lSYJcQ/OAy1RnJUti8ApeDdqB7r8AfZ2zdEhJZXQPoJ32x65orL765pj4Fvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=87L1xjZ//PI612AXLpIZwKqWM+z0rheBTWKHAQdqK+k=;
	b=vP/jzvrEKO7FvbCOIg43QEqpN0BzjNkaBUXrsNi9Jfqwoz5t3UZwaj1qqr+/qQCXHh+W
	 y7ajfUjM10JheLGNIQotDcA/+oRvU3Dzo0a6Jhk8FZHtlgHX5Jqdi9uJhJCryar5eFnfC
	 /NeaJiCgSMc9LRIs2bptnPNMlyEEBVDDRj/KPwJ6ZYjIYHSPnPUr/kl4F9y4V3CDgCAZN
	 NB3WbMPXUmiRzvfKviozZflIFCL49u0UQsW5cyP9hsf1611wuEut1v42jlK8K8GqoEndq
	 MC/GOA5Bb7og5aGqEXLCGlNEb1x+FkgzTtdWUxhUsURSGGaM8AB790XRzAdC+dtApag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrbpVHJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64964606A321
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 03:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64964606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrbpVHJz
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86667bee4d4so2239046a34.2
        for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 19:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798256584; cv=none;
        d=google.com; s=arc-20260327;
        b=A3nis8uqZSUiyHoCHwBuaBoZfvHoUgOsrpoqxzfrexyMztDF545M5I9eYrHnLFAvme
         L3B6OhFcRLnUTkPPYUHI/pQ/KPCGIl59Sfdja3Cmx+Zkx0IkMRU0XFMt3znd6e6wEpDf
         V2I29XxDf0AdQP1Rt9jn5l82ELcSKhs9EY0x/bGLMiV9nHSuR1+L9nvKVKZwvEzyR7Jq
         sKDvCcBXA54EkOBqE8bTiLsqgc483vnZ0RjCX9BHMBz8Lcp5+2C08DI4fz+X96wH0kUb
         wVEB9qv0sUc29wLlnmxCJm4kJ201vfNAtGsjQT2t4FF8BwltEvg5LgtuC5OURl4WEed9
         +xUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=87L1xjZ//PI612AXLpIZwKqWM+z0rheBTWKHAQdqK+k=;
        fh=udUnqe30gshGfK7lpc/aTVxh8Ib01Awo5+ydjbrHQ3M=;
        b=YrETpbcPkwaZNdEcFmcLHOlshwgACQLnyfUovUz+zBiZFOguitw4zDv5ftjeAmf5a+
         ciLpyWxOUF3BRyWOqx5fjPeWBxgO/Z4yaykBxW5KXkuB+9/ofMvui+KhxFqlAiP+2FkO
         NTu7vjxtILi/q4rWXn11Xyk1LsRB80rjiAd5DwV+aVv4i3cK2o5MvRB6uRyV2OvzfVU3
         N8bKtMuMgLsaEqR9YAyaBu1D09AdFwpSD4I+vVMx2FcnErdAXIfrn/KNpC2bB+SXwOnE
         Xewd+oFtFAl6mqwS4evfMsiO4RaAL6NFdHSiZQ++FIZdl1K8qsw1i9JFW5u25T7NWfRW
         mlUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798256584; x=1798861384; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=87L1xjZ//PI612AXLpIZwKqWM+z0rheBTWKHAQdqK+k=;
        b=CrbpVHJzc9GLoMOhzfSFKjVmsEEByL/Pd4jMyM+0BtFkG3qjfGWqJxWuegZyzcB7va
         UxpAbnjQoX2PaJ1p8gRNl4KwM9Mn2mulBabJjxMoRABneu6ZXMMItZ3kWnEU9Fh/6vE6
         VXj5pO2hZAv3cGeyLmUvwUR6dDOy0P3ljzeiyospswixb4zXxigeaCSJty1q0ujpuPdy
         tlPys/Fh8HC1gWypRR9tfrjgdYravlK7pWMoo3SLL9HinkFA2QJyFrrpAoM0ARDeb+mD
         e50tLe/GTXlpnE/jcytmDZGJ19vhVs+x4DmUEAAjWHflERBYtJmz+rAjIQAYbGCrUs/P
         EjrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256584; x=1798861384;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=87L1xjZ//PI612AXLpIZwKqWM+z0rheBTWKHAQdqK+k=;
        b=Z4S2/+BK5UuYIYpaTp+fNI20OPHo5gFLc+A/iJI+PK5CI12G6HRo70H2hOynB1wUgr
         lpyCx0n/uFkB0MruEYs5vNpSiljzhjnhJnbk47Hf/mRNd/icRFrFeO9WD9+UCvZ/FSbI
         nlhtJhGFXLe0/9ROmp3yMkWrVwGdgL8qtaq1Kzq86EHAB+nnYKkA359i4qoHiFJXkoiU
         mqxYQCap42Iq+0cwJ201Cdcfv2N+qvnQGtXZ5g2Wa37cKxmM95B6/N6d53y+VHQXFZNL
         gwZSmme7M6BHB107rfEgwdIwiUDDQ3Ae/wiPLNc4BHHsZdpj4rJuVRZPzNcGx0xIzNcl
         rTQg==
X-Forwarded-Encrypted: i=1; AL+hErEzNeU36yvE5GqPUTWGbq82EjHyW/EKM5ZFq70UUehQF6FFaQEwcTg/Dv3Pm44Dbuh+Ju+gz9zlU8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1s254D7nLobpZ7TiMVZwrRVpYF3teDazmmK5sgOO2EUi6zlcM
	el1Z2Exp1J65BHTPh7/LODaojmcCnQFRJ5wli7lNaC4rp1TUuP4O+2NpYQp/4AC3LsA/Ql1g6Pg
	RAC1vn1cCdjudBNKoCdlPccBwim2RkrE=
X-Gm-Gg: AZFdTZfgBbiByEF8Tuz1cU36TOb1Y8Q3tKj6Sp4NNQ8RLWhGZH5sYDEjkhM9gm3mI+j
	/P7Z5zbzHVb2ImfY97Oqf3pb6LWoxZohfGOjizG8NMputVrVpgiz8vRp2J1LFl+IVyLGWVziXIp
	iMMIsJoAoYSaPhUrEpDKJavQDNBRmZOQdTXWHqE1NX2R4uWKEDDHfX6v+/zPbdwOijcavnn6hN3
	UwwvfQmHclOInkq09fYZj5U84SLFl13ENhLl3oN24i/8wbHpeqET4k3xFMucUqKuiGX4LGMgh+u
	HwIXJ13dxcevRsd7UqFNlgQwe4sd3ef8VdptE9jvhqkolm7HZhSCN6KQXKNHTlh/+25Dao54G+C
	YKsje/4+8JGr+rM6i28u/zn3/lU+Ow/TwzWbilJ2CZquUFI38XnzdpXufRfXUofrAq9EjgqMelA
	7ywANCjVivH09iJvJn75HAKN+TFnAYknn7KK+CJRvYFyI=
X-Received: by 2002:a05:6808:c2d1:b0:4d6:92d4:c804 with SMTP id
 5614622812f47-5899ebcd5bfmr11367472b6e.60.1798256584413; Fri, 25 Dec 2026
 19:43:04 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Destin Moss <destinj101@gmail.com>
Date: Fri, 25 Dec 2026 20:42:28 -0700
X-Gm-Features: Aa3M54pem99Ba8JY70jY__4Yh-KKvH2DmY1bH2XdaaFlWdzzSbkK_pPmGAU7RAo
Message-ID: <CAM=ia07A1QZLyZ36v2RB8M-_-MZGPAOS8S8trxx2nb_1e2rMzQ@mail.gmail.com>
Subject: Re: [BUG] AMD Strix Halo: PCIe tunnel link-up too slow while USB4
 Root Port is runtime suspended, ASM2464PD enclosure falls back to USB in a loop
To: Aico <igotmysoul@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, Mario Limonciello <mario.limonciello@amd.com>, 
	Andreas Noever <andreas.noever@gmail.com>, Yehezkel Bernat <YehezkelShB@gmail.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, linux-usb@vger.kernel.org, 
	linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Sorry for duplicate message, had to switch to plaintext lmao.

I see what looks like the same problem on another Flow Z13 variant with a
different drive, and power/control=on on both Root Ports helps here too.

  ASUS ROG Flow Z13 GZ302EAC, BIOS GZ302EAC.304
  SanDisk Extreme Pro V3 USB4 SSD (thunderbolt 0x781:0x55f1)
  Root Ports 00:01.1, 00:01.2 [1022:150a] rev 02
  USB4 host routers c6:00.5 [1022:158d], c6:00.6 [1022:158e]
  Kernel 7.3.8-1-cachyos (ryzen_smu out-of-tree module loaded)
  FADT PCI_EXPRESS_WAKE (bit 14) = 0

One difference: here a failed attempt did not recover by waiting. The
drive stayed in USB4 with no PCIe device for minutes.

With power/control=auto, Root Port 00:01.1. The drive sat for 4.5 minutes,
then I wrote "on" to both ports (at about 01:29:22) without replugging:

  01:24:45.365 thunderbolt 0-2: new device found, vendor=0x781 device=0x55f1
  01:24:47.210 thunderbolt 0-2:1.1: new retimer found
               (nothing from pcieport/pciehp)
  01:29:22.186 pcieport 0000:00:01.1: pciehp: Slot(0): Card present
  01:29:22.186 pcieport 0000:00:01.1: pciehp: Slot(0): Link Up
  01:29:22.318 nvme nvme3: pci function 0000:01:00.0

With "auto" it can also succeed, late (Root Port 00:01.2, after two failed
attempts on the other port):

  20:52:38.254 thunderbolt 1-2: new device found, vendor=0x781 device=0x55f1
  20:52:46.564 pcieport 0000:00:01.2: pciehp: Slot(0-1): Link Up

With "on", six replugs in a row, using both ports, all reached Link Up 2.1 s
after "new device found".

These logs were taken without thunderbolt/pciehp/PME dynamic debug. I can
collect debug logs if useful.

Thanks,
Destin

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797094854;
	b=VzJYBxeafRlp2PrsUi5K8Bub/zPDw1AUWbiOu3QONYghnWndZ2n7FWpaSQQbE9/d6vy2
	 7WEU8qgIf2o3nRJEm5m3MPi7O4oVVzmMW28+kW5St+pnzWs0OGmq8FCsKaYVUAw1l4LkS
	 qlttI28a8TySsFphP27lxwW5IwFCc5YmY9AiZJGvl+2FWL3zcAVP7vGspdUPL9AODGWO+
	 Xlp/SSeAcEymZQe60v3E+ZEKs4J1oEJTrmPB7TPGwl3smfrGsjjZgGvHqelY0ACmiFb6v
	 SN9d0K0SeI5fYPM9kK0tfaDFI5sT+AZbwecXkoBjmd0xTnj47of9YjBYl2fMHaeEYeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=CIrBWVRR/iXNZCK3odYoLuiPFPxNpv++ysYOt9efWrA=;
	b=PcaKNBzsEjEzrVj62yO4PH2VP8O/3cghYHtw5Y7lWM3f95P7GQUpqHLjtAEblIGpacJ6
	 7ovD48269WT8RkT1ZJUIUHrOqEfiVzP1WZygBs5mVhQ4l9dzEZsrQSAlsarvzlMhwRY9K
	 yyV48c6HQMQaQ7hRcDe3vzow8HY8xH1hmnpDLFF4mmvzlQQ1JeNNX6rVI820wDJFNzWzT
	 1mFPY6pHWmKvhjFHutHSOQZoQpKBQjdnCWzWU1lUqIwHVnMDhbpQV2bB6biIaJVGpp0Zd
	 fFU+mt6a+1G1Mk0940CsT6dmtLouyjUiCrnwtnqJPe0OlwFs7jRXz26L1GY08JdIapg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6irSUz6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF95606A32C
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 17:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF95606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6irSUz6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so14449685e9.3
        for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 09:00:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797094852; cv=none;
        d=google.com; s=arc-20260327;
        b=B2zDWrQpk3BiWuSVKdjYmW4PnlMvMJ66aTcNhEzyzsXpJHnD+ilrvp6/TWgsqpHahf
         BvAjwTyssZ9URH1QINucjc9rLydEhRq4EnutxV3hjZ5rIQPfhp3E2yxluDDSdf8DtPkY
         DYO+9xfusApQL1H2OSPyBiiU1Qh/5nzHQi9SegaYtwmkkbb0ZQn20YOawYmUp+xemzf3
         pV8FC64arSCZVjbX7vCOk1k/S9Nv3z5cghzKovQ3dnOHxBnWlORuyuRSA0Q1L0oToQGN
         mrzIRG7j5hKEZL81MLWUrVRcGZtoyj5b5kAoqPg8o0ET7lwzIakMwGn/NOBHE/XKMCBw
         RcpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=CIrBWVRR/iXNZCK3odYoLuiPFPxNpv++ysYOt9efWrA=;
        fh=lAVr0A7jmn4pU6BRzH4LBoqBZySDs2a+KdO7t01jfis=;
        b=n8ryhbtae8Ihs8Td46xQJyMhZ8+h+Eyd4DbTbcbXcptW2e55puzalFQM0qAGfLDzEs
         eU0F/W7CIs9JDnq9jVl9JRPokYWpRmWu7KGymcrTZxPgNplv5+E4qFqUaMboZjNCi+s5
         ub9ziejgpI8jdS/YwVgOloVt+HtYR44Ks8L7RKpcgTpAt7LPF7aAXabh9waHN7t7c30m
         FelVedHjiW3M+yqUuHwhYR2TpyfZvwMTBKFdGQ1A2D1jLwrGdI2IdFsyeBxR4oSp9W72
         trDwD6/VK8MzjCYZHL6UfDapvW0In+CNX0f532b06ndbYFpvUC4xFl4svy5nR+4JQSzk
         I5Gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797094852; x=1797699652; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CIrBWVRR/iXNZCK3odYoLuiPFPxNpv++ysYOt9efWrA=;
        b=S6irSUz6TvJWCBXDfxKaRYuS/lHbgM1lOjKpC6D+44uQd0kmo1TvdkHYzqisMX9Dox
         Mb27pOEb1FK230934XqVkx+tVFEh7f57FMzoBCOxm972iyFeOKkl2PSiQwtvwOHEtAx4
         fHUeaf1cJJ6heKbaZDix456ZhV1j26If02lhZr4NMVi4XfEzEGoIOqbMS9coZtW/Zth9
         eFxCd4a2OYQoP8uD08MJ4wtPEEazJzFUHPRJXFFuwh0JUrZA0T/44ZCY5asb/KeauYM0
         UHHrKsfoyJKm+KKexldaA1fsMcpyVwYWRchGUQyfp50woPGPOenk5zZZmBL9XGx3zKzL
         YVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094852; x=1797699652;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CIrBWVRR/iXNZCK3odYoLuiPFPxNpv++ysYOt9efWrA=;
        b=Sfs2jRXE2RgAitZHfBnnug7icMuNF++GZ0dNeH6vrbvKgri3PIuIbAfwVspzUBO0SD
         Z7MpoDvUVOatvqnuz3HMceRU2HNcEcr4rCrmZ/pWzXLeQDInT4DVP/h4XTW1lyv9dqMA
         eqU1LcnLXCQYNgusVy/B2klgYevZSfXOOFeoS+KkcmixdrDDtkcIm7TXur3rm+qSG0SA
         UbZpD7wyZdkMIxqOBTFinpw/TrTT7pHPO+Ym3GdLJjnTlVhxnx37/lgqPz3T2Vd8l6sv
         0mO3YVDliEjfFfdEhjY1bjzyUZzhD7wl/DCpdKErdf1irVF8q+MphbO708StRxvP+6Dj
         ibzQ==
X-Gm-Message-State: APuU4Z8itw3JRDi97I7kGgbsWPYlebIptkvqE05yZyPIZkTJGXWS3GyF
	DAb/v9qqLSIL5QuFktEvEjUOuAhMg9bEpQ1FXXgIuKtm+vulzng4u24+fnNf9WzT6PFMy5jH2yz
	lxCv49ZUmNokKC5CJJLNKgRbZyOyYEvc5iSdMQXRznA==
X-Gm-Gg: AZFdTZf1Gd1LYkbg/gWaKg9Rz9QkHVD6foYhYIsDMnrnouknNSj1rUl9BLE5pChhP4L
	uc07sJNYCE8TMc7gshFJiintHVaqHvg5guaaOMV/HYjYMuU/05ECzwP6SW5Sgk+jEg/A4X1Oxqf
	O4VrQW7GWB/aU6f8gfHAeD4MgyIT1ZfXSPzl9IB/c+Udbp3aF/OslYOHKvP6bJuL/drOeEt4I7p
	Y7DTiERfYYrvCEWBGcKQY41L4SzzncnKbMWRRGL9M/bpmwZr2jMGlCeZp3W84mEt2lX8H9s+tNk
	F90dkSS5K+eM64s/f2cKYcDJtny34rcCaAhPDsNWqM8PtrGgxhe2nJJJ6cwJHfX6xDCN3hAU0yB
	hiw2VAK4P7SinfFoJPgYgaIzFSAgFE8NpfCOWP98b192pbJ/c11GTe7xPWA==
X-Received: by 2002:a05:600c:4e14:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bc368cbd74mr27157775e9.31.1797094852042; Sat, 12 Dec 2026
 09:00:52 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Stanislav Kobolev <anonaboba@gmail.com>
Date: Sat, 12 Dec 2026 19:00:41 +0200
X-Gm-Features: Aa3M54qIAyc_rW9OmKO8PaIMa023-2WJnz9JIqOa1Z2qREDgl30vuW_iijr7wqY
Message-ID: <CAB96pQX2Fg6ApchYBz4q1ePDaafCCjsWdDKZyZL7ApgqDczC0Q@mail.gmail.com>
Subject: [BUG] Repeated PCIe AER recovery failures on NVIDIA HDA (10de:22eb)
To: linux-pci@vger.kernel.org, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I recorded a burst of PCIe AER errors on the NVIDIA display-audio
function of an ASUS TUF Gaming F16 FX608JPR. AER reported that recovery
failed. I'm reporting the PCIe errors; I haven't confirmed an audio
outage or a GPU failure.

System:
- Kernel: 7.3.7-3-cachyos-eac
- Endpoint: 0000:01:00.1, NVIDIA GB206 HDA [10de:22eb], snd_hda_intel
- Upstream PCIe root port: 0000:00:01.0

On 2026-12-08, from 12:03:43 to 12:09:24 (UTC+02:00), the kernel
logged 1,323 "AER: can't recover (no error_detected callback)" lines
for this endpoint. They were all part of one burst in one boot, not
separate incidents. Here is an excerpt from the start of the burst
(wrapped for mail):

pcieport 0000:00:01.0: AER: Multiple Uncorrectable (Non-Fatal) Error
    messages received, first one from 0000:01:00.1
snd_hda_intel 0000:01:00.1: PCIe Bus Error: severity=Uncorrectable
    (Non-Fatal)
snd_hda_intel 0000:01:00.1:   device [10de:22eb]
    error status/mask=00100000/00400000
snd_hda_intel 0000:01:00.1: AER: can't recover
    (no error_detected callback)
pcieport 0000:00:01.0: AER: device recovery failed

The uncorrectable status bit indicates Unsupported Request. I don't
know what triggered the burst. I did not capture a power-state change
at the time, and I haven't reproduced it on a stock Arch kernel.

If it happens again, what PCIe or HDA logs or tracepoints would be most
useful to capture before rebooting? I can follow up with those and
lspci -nnvv output for both devices.

Thanks,
V9EQ

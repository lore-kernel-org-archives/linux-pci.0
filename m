Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798830133;
	b=fuSc+HLWFfdSGxHNZZPmSY3n5kA0wx/hJa1sle92fprtTYW2a4gmi4LUqu7CIdOAPzfb
	 Fz/TCknUoo780rDP+bJP05Jt8NrovVlZHC3U2hEEXwz2ieyNNWKZJ/t5/5PJo62+nsfC9
	 IV3NgLrccFxIiRnfFkGVvr544qAviY9Bbv/zKAcY+vp7VgUdkMlD+xMO7byQnNV6vQKxa
	 C7rOf5TsXulZBYW0fusZ4rptH5Y0ENQpfysOEz2ykclP9+rx7xTgfH4omLHQMsEcgJSga
	 K0LamQmLHuWlWlF26QVpHNUrIpm9Cc0zpR3EPDd/CjABdhrurS4euVYFWmIpc65SQkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
	b=aJ3dBEOeNuoMfNcW0bcesMV3M2dkADH1967V41QtrUrh6JpJMP4hWOrxx0kOoj5f8b0F
	 roRaZ+rJzbPwltQqpeRUbSa8XzH1py4jC6Gyy1VH28Bz1QxcUc7jGxMq8DccHwd84rgmm
	 rFY3g5KS2MHv8T/h9Xv0uyu4g3F+qXg5UhFVXol6RoNYdCaU9L5TO6nu1GpT4vBeK2OBl
	 wHSJO05t4vuyS2lhcrHoo3WQqqsb0UT8o+J/hva9lQ59Z5E2yYWAoHzmdbD/dRM4TVuoy
	 03naebpL9v6xLQZZhu80vFieUh36TFiZk0DA1hLVoDCPmZPN2i2rM7lMrwmTuouUHyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbgBny3s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF3E606A685
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 19:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF3E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbgBny3s
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56b64846dbso1576616166b.1
        for <linux-pci@vger.kernel.org>; Fri, 01 Jan 2027 11:02:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798830131; cv=none;
        d=google.com; s=arc-20260327;
        b=FHmsqPecY19iQEW2LXo3P9Mlpp+0fOlFpDchPiH2aRFTBXjDsXwRGisxSI0lHSdY3y
         baFUITQu1HQr6sWN8f1gVGjLSkkKtKMkycigxtsCqEbCukSakou3xlFDKIe/QlCoaIQU
         9YJ6JGpC5uW2gy1U0PyAh4eC/VPib/hmS7H9S2SilM42NZSGPqI/La18/LtJROUvdxq3
         pGL0TQF/lJy/gDEUC4dVgXUCZtUF0fZ5h9YMqFaXGFstehjyBFDpkq8XI7XCMniK81df
         Nel9L/V3PQN4tEIaTV3p7qEuajdlxzIFh7kZ2tJWsQ8Aoevw8niglG4CUPlQFRMXlLOu
         usHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
        fh=FdSawfeDBRDBm0h2BhItybvdwU2YvfeeINz6svpGeqQ=;
        b=Gs/3FTvUJX2+QLb2D0PU/Ath/ulr868tlcN5QW/YMJOGa59Ai1vpORlkL64++5+iZZ
         qOKvUxOmFwR4YoMMfoL1DRRNeMesv0UFkqYv8wgvIou+onRuYto/xxfX7mHnsszO+meM
         gkoCrylvqJZY4dBXYGz82RwHxYC8aMFu19J7coaMkTjkos3wUqP+KCC3ITIOHw0k5SIR
         ES4QjU2GH7mE9alrk3l/aaHmrNSpJ/XeMckDw9m2JVxbUzTNhh+lG420J5dgg7lAAQLr
         Y0VodBYP2mWJfb5my1/Cq4Rb2wZcxqBwnJ21BXxYEaS6bHQV4IohcyQSRTsSSTbHwPJ3
         XhBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798830131; x=1799434931; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
        b=SbgBny3sPGpI2dK1ur7csSD4yBY0tOJzFiE3urm0Z3m94k4HL9K5rYw7qJ5abrwR7G
         O5kcRK0aEa730QbrC243zBfuWvkmBN/VQa2NCAGKjlEqSCJ1y9LC6BZNwWh08GUFo5DS
         1AyK0j2p6oMATudIPT2Om+7dn3McRAF022qUJ+Xgn4sswTVbvlklGz6c/XZUTnwE62uI
         nMoNjg0wyqeqOR6s2U07muT97DwMFr3bPRysvtaPExwNFAbsm5uBfvndTm2R8OWhWTx0
         eoSTVa1+GamNNb2ud5eEb1eR1xS71t1eQLm93tHFFSSd+zvEh/BWqlXM0uaKc4z5wtRx
         23sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830131; x=1799434931;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
        b=mpF/KJWdApg+H1glkpAtZCg0NWR3uee4lJqpKFHWeYnrTg5lJeQ8bBX9bI7V2XsqZ2
         UFKeFrSRIAY6KzHvmG2ep5erPvHYDGNVMlvvfNjiB5NeCBOYjvO+E4Jc0avPDUQ1iF8x
         fjVcA/GWavWd62X5/fEi7X2vdq6qIv9IgZwv2FcwIgplBktPGueYrfDFcQkoq9pO459r
         uEHEmMQ/K31LUx2F/Ahwh70upY8Kn5bKO0DPKMM2dcOP2+nqpMbDUmI0qPiAOv5ecb0S
         ptRZdd6152qgR4MXb4IXLnvnTxbK/lWD7UrhOzDwDNdmbf+0MfZ3rowjvu75I38YqJxX
         rezg==
X-Forwarded-Encrypted: i=1; AL+hErFeuGgk5edl8dguzdSdOCgCS8cEXYKvEeNynBBxLhcpugHjUTSRTIiyq9Y9tJjJAoXXWD8yv9kTXts=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV05rU/MqJ2YCdp2r63+g+7pqWMfZn2tKO/iDbbhuZR7hGZRMV
	UD5I2PSWN4rgGxzSjypspN4qPFKaNgz0g65w+eIg2/5HFSd6nOKdroGyTuo29dXGu84plOXYd0i
	kz7ilLETm7cPgAih8ACgOkiiU0OTvQn4=
X-Gm-Gg: AZFdTZeRtGlr72CVvrz74ysy83j0W5UlOs0WAICi7GQduLjHxZcdMjJbJ1TmIing9Jl
	jOhnXMWUrKj8SQiVjjY5WQMf1LGjj1GxnfGh9gmGQGHxpKb+alH9S413V+AruaVnI2lkODazPU0
	UjfuMh+IU59YvwBwWMnK25rAdGm/3z4avqxwZIFNGk8L8f6L73S89BFg2EdeSN5ERToAHyVSxsf
	mv/oG70xzQD11WMwr+qSdzNkYkBIUhV4/+BV0Dxbcip19SsQY3R5eITlcvy2u6C4DdXDGW4/BZk
	bPdsqzYfh0WLx+lPlZEjr8NXTMdsIg7jalhMFOnXp3klMWkXttisGmWFUrVX/dgX+KZGNme6CrD
	sdvhuieL3EZtfpSGgJU8oaArTQ5vF23abbpTetIPylgfp4Sj/awMN4sa1AgmSPTG/OrLjKubDcc
	7hvehFMcV3W8eu3g==
X-Received: by 2002:a17:907:178c:b0:c5a:5f05:2ba4 with SMTP id
 a640c23a62f3a-c5a5f053ac9mr1017674066b.1.1798830130972; Fri, 01 Jan 2027
 11:02:10 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 14:02:10 -0500
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261230110234.GA2914@qnap.lan>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
 <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
 <CAHRsBfb6MPfK8kYPnf3f+m4HvHdir33W5TPHb_StxkdEF2sWZg@mail.gmail.com> <20261230110234.GA2914@qnap.lan>
Date: Fri, 1 Jan 2027 14:02:10 -0500
X-Gm-Features: Aa3M54ouJa5bPKDZuS_mSqlG3O2kcuuL7Mcso5nhCQKn8HZjxxVKl6xNaVO6dhQ
Message-ID: <CAHRsBfYWeE-xGXt+rN9ULtjAYsB9+RitSJm_Y1BBLHPOdP_X+Q@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
To: westeri@kernel.org
Cc: superm1@kernel.org, lukas@wunner.de, bhelgaas@google.com, 
	jcurzone@gmail.com, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	x86@kernel.org, SHD-ISAC@outlook.com, igotmysoul@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Mika, Mario, all,

I understand keeping drivers/thunderbolt out of native PCIe PM. To
test your hypothesis (ACPI GPE only, no native PME), I ran a minimal
test patch on v7.3.6-arch1 that omits OSC_PCI_EXPRESS_PME_CONTROL in
drivers/acpi/pci_root.c:calculate_control() when FADT PCIEXP_WAK=0,
on my ASUS Zenbook S 16 (UM5606WA, Strix Point, BIOS UM5606WA.321,
0000:00:01.1 [1022:150a]) with the HP Thunderbolt Dock G4 and the
local usb4-dock-pre-enum workaround disabled.

Boot confirmed pure ACPI-GPE-only mode:

  [    1.748663] acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug
PCIeCapability]
  [    1.749348] acpi PNP0A08:00: OS native features: SHPCHotplug-
PCIeHotplug+ PME- AER- DPC- LTR-

IRQ 33 was registered to pciehp only (no PCIe PME service loaded on
0000:00:01.1, 0000:00:01.2, or 0000:00:08.3), and pciehp left
SltCtl.HPIrq+ LinkChg+ enabled because pme_is_native() was false.

Result: even with native PME completely disabled, ACPI GPE 0x1A still
never fires to wake GPP0 (0000:00:01.1) from D3cold.

- After the PCIe tunnel activated (10.754-10.757 s), 0000:00:01.1
  stayed stuck in D3cold with 0000:01:00.0 and enp96s0 absent.
- gpe1A stayed at 1 (only the boot XHC3 wake at 9.701 s).
- IRQ 33 stayed at 1.
- Register proof right as lspci -vvnn -s 00:01.1 woke the port:

    RootCtl: ErrCorrectable- ErrNon-Fatal- ErrFatal- PMEIntEna- CRSVisible+
    RootSta: PME ReqID 0009, PMEStatus+ PMEPending+
    SltCtl:  Enable: AttnBtn- PwrFlt- MRL- PresDet+ CmdCplt- HPIrq+ LinkChg+
    DevSta:  CorrErr- NonFatalErr- FatalErr- UnsupReq-
    UESta:   ... UnsupReq- ... (First Error Pointer: 00)

- The instant lspci woke 0000:00:01.1 to D0, 0000:01:00.0 and enp96s0
  (1000 Mbps) enumerated immediately (IRQ 33 jumped 1 -> 60).

Also, checking the UM5606WA BIOS 321 DSDT/SSDT: PNP0A08._OSC only
masks CTRL and writes no hardware registers, and GPP0 has no SDSW
implementation behind _DSW.

So on this machine (and likely Joe's Strix Halo ProArt PX13 with
FADT PCIEXP_WAK=0), neither native PME MSI nor ACPI GPE 0x1A wakes
GPP0 out of D3cold. Mario, do you know how Windows avoids this on
Strix Point/Halo (for example, keeping 00:01.1/00:01.2 out of runtime
D3cold only while still allowing D3cold in s2idle, or something in
ALIB/SMU)?

Separately, I tested Hugo Sales's patch ("[PATCH] PCI: pciehp: Don't
add devices while the port is being suspended") and it did prevent
the secondary s2idle hard hang cleanly, though cold boot and awake
hotplug still leave GPP0 stuck in D3cold until a root-cause fix lands.

Thanks,
Marco

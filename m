Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798910778;
	b=YCGabH7UiYh+ayw1ly3cMpEdTe/d/uDMRaCQD2lGqqYgdFgWzKVuYa5ydb01VEb3aTsq
	 eWt77OMrp0iJZdlYAYaZZs/jZyjQ+avSg0m+yygxDo0V6QRgW0A5dzG7Bq00GiS/Vyom6
	 ZfgoCkr+JS4zJN9vt1FB/lYCGDrXGe5HeXHM+Td1cKndFktSUoy81cTM9DECqoiT8CA3y
	 fmChBYEqQTF730mQhZtMEdhql2UF4kLF3S0LwMo/rxt2FX1ffE7uHBW94yDrR4B0WYH05
	 WJDOj6uAI7XYV7J3mXfiFHyWboSbowu0DOfc8ztQfzc1iOYLWLF3f7rXcqtchH5GOvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/KKVi8fsxqMj5tCyQ7QjTR7wyR0BucSoW927Oi1+ANs=;
	b=2OpICBpt44p+B8cmfQ7YpRkfZ05VXcDd223sgsKqYzY8Jjy7S3BroFXqdw9wx+iWpTnu
	 TGsKHCWMRhWgLwW1NqmCLw8cyGu9bllEo2SpS/1FE+FOifW5K4fcrkTRtj6ntGn+KBoNG
	 PdLjcd1aY3/Ss8joEm+YrIz1x1Lvtq3/5M883VweZY0MIiqXEBvlQ7IOOkbMqK4Slh0v3
	 hN9jQ8D1mS2Yc4gkXBOUKAVCGdPHcC1Fy+dJrfLXn20aAym4ntWNzeq4Z23VAiVAXj7gb
	 Nt00aMUtnjxJbw6TSuj16zHNlmraqfuogHLNvrkQeE4pOcegFfDpsjpNj1N+ZnH0O/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PO8XM64J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C0E606A31F
	for <linux-pci@vger.kernel.org>; Sat,  2 Jan 2027 17:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PO8XM64J
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so12996610a12.2
        for <linux-pci@vger.kernel.org>; Sat, 02 Jan 2027 09:26:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798910777; cv=none;
        d=google.com; s=arc-20260327;
        b=WjeWiM9TF8zt9oK+AWN63dUDvHOnYEr+p8aOkYPTW4btvekmzgT8mGRRxtPt45+qM2
         9iuOidKRnSFonIsxwgWJrlcQk1NhokcZe01aps934p1N/x17JkypJuB2MRQmQ2K+JyPO
         InBEfHpWM+LYKiTfdo7Exc0Zpjw2cK2rIOsDXSwglyLQfku1uyD0dZl1E6DWOkGbbCar
         kl68fCuVVJJS/SA57aNle1Nx0KGO1biTaxcCFrGSDxcRZH/FcL6vhME8NCu/5BU5Sbu7
         y75d5cmwEaH5V3xEyvwANxegVo1h8N5AUBmi/nBCQS87GeudV1ywHpeKb9LmYS3Ghdmi
         08Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=/KKVi8fsxqMj5tCyQ7QjTR7wyR0BucSoW927Oi1+ANs=;
        fh=P58QgQibYJARjKjJjwbFQsJ00KbaJszDtzCaTJS6ccQ=;
        b=NiGUY60NVhUtXt5pd4pqSbNocLPQSWzIPy26Miw25DWCJxX5fqYlQ8AErFTH46tARu
         Dei/JsdxED+Ntghc3gNErqTBHXZJo1fMcxD7Mu0Ayxwf9d6tywEyN35PoavK5xDIwHyl
         AxEBFrW2z6TOS43aSUmvGMJdwON3eSj48VRVgRbNCK/TvnPLgge6MJinb2kjlQSkoRzA
         nJ475Nhi2hSLWdXZAz6FURWrFRVNS07+n5OKcGoNX4zoE3SBfVEm1LAySbSyqt40CRcW
         a4qHmmVUUNXBRqk8R9ebgKTHUhe+RO5D/J8G+FNMZ54A7OB7SsqDAEw+JSgoWUhBnXYY
         9u2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798910777; x=1799515577; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/KKVi8fsxqMj5tCyQ7QjTR7wyR0BucSoW927Oi1+ANs=;
        b=PO8XM64J/QfTxqrs+Zdfpid6GHv1aW8QNLnMe+ouHjQXaRX/N3dP/7IkW+c8UFG0IZ
         Xs0l2TF4c4DCGxbTZWMCGpXZdrAgjVVFS6v8YbJwfIxMzD9De+JFyC69D9Y971SRS5Da
         696G5OwnZJHOK/pH3uZ0sSPCpYV9yRSBnTa9D64na3fbtOyYq0P14+y93CGPy/Qo9y9A
         Yo/wveWmzHtuMSH3EveTPVtGQ8BTBfwNTVW/PYKTfdEmlICAURLkIwF/yfD/VxhpJASG
         0/Vt/Ez27CLZif296UzL8GO1XTObxHo0f6E6i+PzevqFJfGiLFvh0w1jbbyHlOuYyXOY
         CaRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798910777; x=1799515577;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/KKVi8fsxqMj5tCyQ7QjTR7wyR0BucSoW927Oi1+ANs=;
        b=PpuPt1EVjMRI4hXittqKz5UneFD/KU1xad3wfglJdpvDiKNkH3rD7EV8jQaDuzTN8Q
         7J9oW5SDUurHpCUl5U+ZVkwyZFsT+GKX9Ga1F6hL6H/KZ2iKe6HW2ih+yS901PiYFXIy
         q57+/DvaauFOwxqXB9NAmdxhicRid57lIiHIUIvlu9qiWfeC+AP1MfYLXObeKa9WKLsb
         s7sacFrNVqd0ULVkHWDlaaZcicQ6IqOLZUWgXvHbT83+skNke7HUpPDJDNEUVtXOevjU
         dOGaCmZf8+btzDaq06+5ocY7FW6oDOiBA56DtcTWDatavZzFYCYx/EJp9LI+N88nf8wA
         9jBQ==
X-Forwarded-Encrypted: i=1; AL+hErGTK61+FQs0LhxMGjIOdBsECrg2YOas7xFDs52Yw44vUm++KOWZbQMKYLsq+Gm4oa3NbiKuVVc0m6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGURv9zcJGqTKpGe0+iZ1uB3u+VFGjN9igradRfljBTL90WUSCm
	2+8eoEeQ05kVUU1QTnrs+n3LXGp64N6e12rVA7bfcNSJ+0B1hHLGquJIMuCFxXQOvMVsxLX4pXa
	Xxvit1MqR8t/BQ6GcuXcIAgiejdq/Y48QkknUTcM=
X-Gm-Gg: AZFdTZcyxwDrlXWIDQB01s4ah/5UTKOLUz5KvE5sbXrBhwttCIeeboPFTmeLmPZK08c
	FP86R2IOsTHegKgNTSyLFqR9INey0lmK4v/6kINeZkX1JsRhGd+B8qkDSt9TX4MKm7+UIIf0569
	nFelaHdWR/BqzEoQVJtB3vZyJ4RH/mHeZxJoZZqUXtgqlLQ3VC1QTicpPjABlsEuTkiphT8baeC
	HqQW8qbgoNDqWX5EN6KuqYi3acfRR5/eK3N92mBZfuOQUo7Lvh4qBH2PsdXpxOrzO9rddmJPJcG
	H+DP1owMI294BuBZGt78DmPdzrURFLYFQel9SHrLiRTqPxxehQ+f4QKPR39p2KaZqAVI7SIearM
	Kptbk22n4qAg3M4Ea10/XFDpkt1zw+hDa9DxZbpqqVHWX2xOJSX07b+93XL9eu5xxhx3vCZqZW/
	4sSpj6dx1DhE/fBQ==
X-Received: by 2002:a05:6402:c51f:20b0:6e3:6e8d:7bd1 with SMTP id
 4fb4d7f45d1cf-6e36e9cc233mr1775728a12.33.1798910776672; Sat, 02 Jan 2027
 09:26:16 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 2 Jan 2027 12:26:16 -0500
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
In-Reply-To: <20270102-pciehp-no-hotadd-in-suspend-v2-1-33be6b7d35c5@hsal.es>
References: <20270102-pciehp-no-hotadd-in-suspend-v2-1-33be6b7d35c5@hsal.es>
Date: Sat, 2 Jan 2027 12:26:16 -0500
X-Gm-Features: Aa3M54qQtgs_O_8oq4wxEaw2Lfw7FJYyDKDEXtsIEgtmIo_ycUA4lPiKv5ytpdE
Message-ID: <CAHRsBfYANtY-MUrPR-m3VhX5dXK2tQNnKPGhC5+Wx9DEKm7RJw@mail.gmail.com>
Subject: Re: [PATCH v2] PCI: pciehp: Don't add devices while the port is being suspended
To: hugo@hsal.es
Cc: bhelgaas@google.com, lukas@wunner.de, rafael@kernel.org, 
	westeri@kernel.org, superm1@kernel.org, linux-pci@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hugo, Lukas, all,

I tested [PATCH v2] (applied cleanly onto v7.3.6-arch1, exact 5 files
changed, 93 insertions(+), local usb4-dock-pre-enum workaround
disabled, pciehp.dyndbg=+p) on my ASUS Zenbook S 16 (UM5606WA, AMD
Ryzen AI 9 HX 370 / Strix Point, BIOS UM5606WA.321, 0000:00:01.1
[1022:150a]) with an HP Thunderbolt Dock G4 (8086:0b26 + igc
8086:5502).

From the exact failing precondition (0000:00:01.1 stuck in D3cold,
PCIe tunnel 0:5 <-> 2:9 active, 0000:01:00.0 and enp96s0 absent),
real s2idle (rtcwake 15 s) succeeded cleanly with no hang:

  [   68.182812] pcieport 0000:00:01.1: PM: calling pci_pm_suspend
  [   68.185150] pcieport 0000:00:01.1: power state changed by ACPI to D0
  [   68.188298] pcieport 0000:00:01.1: PM: pci_pm_suspend returned 0
after 20757 usecs
  [   68.188580] pcieport 0000:00:01.1: pciehp: Slot(0): Ignoring card
until resume
  [   68.218228] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  ... (Last S0i3 Status: Success, Time in S0i3: 10969116 us,
pm_wakeup_irq: 9) ...
  [   68.255368] pcieport 0000:00:01.1: PM: calling pci_pm_resume
  [   68.255811] pcieport 0000:00:01.1: pciehp: Slot(0): Ignoring card
until resume
  [   68.279890] PM: suspend exit
  [   68.280527] pcieport 0000:00:01.1: pciehp: Slot(0): Card present
  [   68.280582] pcieport 0000:00:01.1: pciehp: Slot(0): Link Up
  [   68.318345] pci 0000:01:00.0: [8086:0b26] type 01 class 0x060400
PCIe Switch Upstream Port

Results:
- 0000:01:00.0 and 0000:60:00.0 (igc / enp96s0) came up cleanly at
  1000 Mbps right after PM: suspend exit.
- Empty port 0000:00:01.2 and NHI1 (0000:c6:00.6) returned cleanly
  to D3cold.
- Zero "parent 0000:00:01.1 should not be sleeping" errors.
- The "Suspicious device_wakeup_enable() during system transition!"
  message seen on v1 is now completely gone.

Tested-by: Marco Sousa <marcomsousa@gmail.com>

Thanks,
Marco

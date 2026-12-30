Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798613841;
	b=HVreNZPJSX88odgdWGTFFNNIqGXlMCAkGtEzY0G2iQLUO2+2T0X6gUt9ibTWssaHmezF
	 iTQR+p5t4zdWOWYlWM5/iVdH2V5NXY0aSNwUP32+MiecK2vDryvs4qjRO3FWsKN1AaFqe
	 dyBBpZdvv9rrMhkuRAfEZMiahe5JAT846LxzRtL+26nI0swJrGR/5H8sV/vOrJqztr0KG
	 cuOvmJxlIbahnMQ6HH0ePNL8zMAdIsEJptvxg8KBVP97+M+XswFqFaELTnvwcapzIuI6m
	 /PtxZ7Xm+EuEVsKZbVA9GIFeRY5U8lg/babpP6EpAELAz7n+IU4E/O8ALhi9wsAYfRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
	b=Jl2m5Z6cvKK9AqrK/jcj//LGwnM47VxsttOt9arDg4T52rmnntm+Q5Gm/xpyxALeLmOM
	 LUuK1FDz2M/KEooQYHX/U1IZkjk56IUUA5Yw0AgRSZtSwm+lPRo5gXrUp20V/Gd5sjW1Y
	 Mx9mmf4n+FkhoJVtkGp7ssPlipGc0qANR9E96KlG6Xyrj8m6ryZFSIzXdP/lcjdt1cW9b
	 EHQtx5yPQBC1RjxYGJI7/J/Sdir1X3Ytxeya2/nE2nip0heq0eK9pn2Xr+/UkTdVXVSdA
	 qTudu9BiUjzxXIeiX7emJ0m/IDaTXLbwVNLtkPhG9+uG4qqj7qzfFVGgDB0PR90S/1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bENKN/z/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B227D606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 06:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B227D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bENKN/z/
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so7304369a12.0
        for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 22:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798613839; cv=none;
        d=google.com; s=arc-20260327;
        b=LmGcZal2XkC/MDbTvrT2BZzGGaG/oXOvYsYdSPiPU0evZIwDHoV3gY4RmVrWh4vY6/
         ltLro32wIVAUCKpeRuUZrTiYqn6UhDV49P3w2TyqD0etXnyw+Cw4Zl7jCKDlmDTUdhX8
         /bv1geS90JlFXMfm0jIRpyhPCuZ91cUO0xItAxrvT+rJdIfili25JciWEKUeeI59BiK8
         3/mknfWm9o2/xMbv/Nm3B8eXK2aZJr/Wv5DFljsZatlL3Kk1K+dC27uKAwh9DWn2EWg2
         TZyoo6I9Q7aE195JqnWTprYeFikvpsjhpn6skGvfzW+v76G528RXWCVSQu8ywYvAZZGf
         BL9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
        fh=Y8kVLLcIwYdDh7XvXT37xHgmfF6TnIDetJnpXAvlcLk=;
        b=RUNQEJ3XoMF4l+FDjE+dxVRPTKqgi6d9XQ0djbiHSObsU4YusTruqMNSY/qFbq6I/P
         fC4TuBAVgXM9OO0oIbJlA2UsOBw8oxy9WGzc20qWrX5HKAv1lTWAhdSxsAoZbGRh4nej
         3w4uIx33uEYV+zX66I9mN7aIzg2gXJa5RL0ICr1l6NW8ebSHQLXnfCfTiVWIdSmVRd/B
         inr9Fv5NzItR6TT9ydjdnfvatWWsf0OdE+ZEc10Pinat+qZeu/MADnnMWnosgsCbrYz+
         MWpjT6so8/ske9UzOWFAJsgWoImhQktl8fbEBGxvcOBLR9eUKElwmVAT5A8k4nXz1Gvw
         jllg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613839; x=1799218639; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
        b=bENKN/z/iNc3SckURYFssIUQ/W7RAJr7HEHFR5SACArJVIeLvzcnIBpoN0HL3RPF3B
         BRBKcgP/vod3Y92OQI1BjW1A1uLk3hnFCnuMnXf2N/ka6uNRR7R3VImC1Mu3YvyLHEqJ
         RpYrfudWq8tyPr6YcmZHEGZEeCezA3IOWG0El+lHIY2Dh955tr2ZNMCNPytlrgdQsnKW
         VvdwdLBhpFxP+T0P0ajIc9eyB9blIOp8MmjRVNbhnoPU9UWwR/kIqrAk4796PVPpZDIO
         fpbg0WJ+Rybf1sOlf0e12FKBTmqtqXxaDPrrTqDuddg14mRxksPAZlywgfxA3Ry4I3c2
         ffRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613839; x=1799218639;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
        b=flwnNdaDW+2j9yHy+FKKm3z9trACWM8l1fH90cpfvIKwjjwP7nzd74Tw/xpPyoZ/Z1
         JcBXS1+btBmwCFfnhnz7KexzadRTHls+eh1YOt1kEZdDlJsPQyC++xhwXdjzFyU1tbnN
         TO5WfTZpyQn8H+H7puxOyWN463FjvngMHnof2e3C5kl6qnXdxKkoD+DwJdOg4YIIqKMW
         fHe/xkklBWC+Q7KNWWXBBDriuX0BkK4c1ciWzb548J59UReLMUqxLShLSgGANkAJLQkR
         XKV4LYMcaPxsE9IwdlWWWiLXcTbwdaMo2uyj/dsPmCcsjXJyc4rU/R+//BwrStz0xb/N
         x4Vw==
X-Forwarded-Encrypted: i=1; AL+hErHE0s93B75kkbi/gQDWbLzhn45/wczOfVXu7hBFwMDtQs5LD0XgEEi1r2IEE5jxiXw908p+ylV2np4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzCCY4oIgxv99kmkczzmIlcvJtrYAhYA1eB8bKJO+I1eBcLjte
	sb92YMcn20ztmk2Z3MaGMVIp6wz5jLcrcT67gzd2N2ri67DkKUgCBXd+nUDtHUxszLTFo5oYfzs
	NEemj06mxM+2biv5zTfesyTGRXMjPBxg=
X-Gm-Gg: AZFdTZfRzp7YIxBlKb4NQ9td1mILmLrwPolnDWtAjG+TF6l5tFA7h3GiXonD2tNtK8e
	zREkhrr29heSee4jAaL34O9y30lbJ5y/s9pbVp0uI/2H7A4TUCp0pKyosC13gMwzMD9Btc08StI
	jAu8cSjNGnDErGhcCVZEpu/7hfMWK4vm4QZhUc1zwj2LsC198V1cGl/mNUqGZDbsJIs9lS4qbWg
	EC1p7HH5O/9x5dnHk7iJ+HLNEKir9EUgohqZRVjDNbEdfur0fC8L2CmZSeKHJa7jz/elAQ22ITW
	Y4AQG/XKrd+0SsgDKP4j3uuX7wA6DS7h4UlQgVyfChFhDWf2PALQF5Qp1lt4obn8Zaid1HSizgc
	m2AivZ6nifuyWi+MJsfAASqUqFFMAkMg2nKoljYCL70vmkDIPBvS/UVAgjARm/EjWqsk2k4GBaN
	j0uNY38sGxUtcGZA==
X-Received: by 2002:a05:6402:13d5:b0:6d3:7a3:300a with SMTP id
 4fb4d7f45d1cf-6d307a330cbmr13681090a12.22.1798613838921; Tue, 29 Dec 2026
 22:57:18 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 00:57:17 -0600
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
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
Date: Wed, 30 Dec 2026 00:57:17 -0600
X-Gm-Features: Aa3M54qMfIztvUCi0wMzXYGRDBDvxgw_P8Cx78vQd2oAGpOPcI_YkrATqjtJcUg
Message-ID: <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
To: superm1@kernel.org
Cc: bhelgaas@google.com, westeri@kernel.org, lukas@wunner.de, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	x86@kernel.org, linux-pci@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, SHD-ISAC@outlook.com, igotmysoul@gmail.com, 
	jcurzone@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Mario,

I tested [PATCH v3 0/3] (applied cleanly onto v7.3.6-arch1, exact
diffstat match, local pre-enum workaround disabled, with
pci_acpi.dyndbg=+p and thunderbolt.dyndbg=+p) on my ASUS Zenbook S 16
(UM5606WA, AMD Ryzen AI 9 HX 370 / Strix Point, BIOS UM5606WA.321,
0000:00:01.1 [1022:150a], FADT PCIEXP_WAK=0) with an HP Thunderbolt Dock
G4 (Goshen Ridge 8086:0b26 + igc 8086:5502).

Short result: the series DOES eliminate the D3 PME MSI Unsupported
Request error and stale RootSta.PMEStatus, but it does NOT fix
Bugzilla #222327 on this machine. 0000:00:01.1 still remains stuck in
D3cold on both cold boot and awake hotplug because ACPI GPE 0x1A never
fires when the USB4 PCIe tunnel activates. Please drop my Closes: tag
from Patch 3/3 (or keep Bug 222327 open).

1. Quirk active and DPC not granted by _OSC:

  [    1.729275] acpi PNP0A08:00: _OSC: platform does not support
[SHPCHotplug AER LTR DPC]
  [    1.729733] acpi PNP0A08:00: OS native features: SHPCHotplug-
PCIeHotplug+ PME+ AER- DPC- LTR-
  [    1.746056] pci 0000:00:01.1: Disabling PME IRQ in D3 for USB4
tunneled root port
  [    1.746100] pci 0000:00:01.2: Disabling PME IRQ in D3 for USB4
tunneled root port

2. Cold boot (dock connected, workaround disabled):

  [    6.324557] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  [    9.615009] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
  [    9.616023] pcieport 0000:00:01.1: power state changed by ACPI to D0
  [    9.766017] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  [   10.683739] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
  [   10.684382] thunderbolt 0000:c6:00.5: PCIe Down path activation complete
  [   10.685034] thunderbolt 0000:c6:00.5: PCIe Up path activation complete

  State afterward (before touching lspci):
  - 0000:00:01.1: D3cold (suspended), wakeup_active_count=1
  - gpe1A: 1 (only the XHC3 wake at 9.615 s)
  - IRQ 33 (0000:00:01.1 PCIe PME, pciehp): 1
  - 0000:01:00.0 and enp96s0: ABSENT

3. Awake hotplug (unplug ~35 s, replug):

  [  168.395760] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): deactivating
  [  168.720124] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D3cold
  [  187.111061] thunderbolt 0000:c6:00.5: power state changed by ACPI to D3cold
  -- replug --
  [  221.574081] thunderbolt 0000:c6:00.5: power state changed by ACPI to D0
  [  223.466095] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
  [  224.732725] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
  [  224.734106] thunderbolt 0000:c6:00.5: PCIe Up path activation complete

  State afterward (before touching lspci):
  - 0000:00:01.1: STILL D3cold (suspended), wakeup_active_count=1
  - gpe1A: STILL 1 (did not fire at all)
  - IRQ 33: STILL 1
  - IRQ 40 (0000:00:08.3 above NHI0/XHC3, stays in D0): 2 -> 4
  - 0000:01:00.0 and enp96s0: ABSENT

4. Register proof right after hotplug (`sudo lspci -vvnn -s 00:01.1`):

  Compared to unpatched 7.3.6 (which showed DevSta: NonFatalErr+
  UnsupReq+, UESta: UnsupReq+, and RootSta: PME ReqID 0009, PMEStatus+
  PMEPending+), [PATCH v3 0/3] clearly cleaned up those status bits:

    DevSta: CorrErr- NonFatalErr- FatalErr- UnsupReq-
    UESta: ... UnsupReq- ... (First Error Pointer: 00)
    RootCtl: ErrCorrectable- ErrNon-Fatal- ErrFatal- PMEIntEna+ CRSVisible+
    RootSta: PME ReqID 0009, PMEStatus- PMEPending-
    DpcCtl: Trigger:0 Cmpl- INT- ErrCor- PoisonedTLP- SwTrigger- DL_ActiveErr-
    DpcSta: Trigger- Reason:00 INT- RPBusy- TriggerExt:00 RP PIO ErrPtr:1f

  And the instant lspci woke 0000:00:01.1 from D3cold, pciehp
  immediately enumerated 0000:01:00.0 and 0000:60:00.0 (igc / enp96s0
  NIC Link is Up 1000 Mbps). So the link was healthy (not disabled by
  DPC) and disabling PMEIE in D3 prevented the UR error, yet ACPI GPE
  0x1A still never signals GPP0 wake out of D3cold on UM5606WA BIOS
  321 (FADT PCIEXP_WAK=0).

5. Side effect to note in Patch 3/3:

  Because quirk_amd_usb4_rp_no_d3_pme_irq() clears pme_poll = false
  whenever acpi_pm_device_can_wakeup() is true, even the
  d3cold_allowed=0 (D3hot) polling fallback is disabled on systems
  where _PRW lists GPE 0x1A but firmware never fires it for GPP0.

(I did not run an s2idle test in this state because it would trigger
the same mid-suspend pciehp D3cold->D0 race and hard hang.)

Given that Joe Curzone's Strix Halo (ProArt PX13, BIOS HN7306EAC.314)
also has FADT PCIEXP_WAK=0 and exhibited the same stuck-in-D3hot/D3cold
behavior, what is the right path forward for AMD systems where GPE 0x1A
never wakes GPP0 from D3cold? Should Linux keep these Root Ports out
of D3 when FADT PCIEXP_WAK is clear (or via another AMD wake check), in
addition to preventing pciehp hot-add during pci_pm_suspend()?

Happy to test a v4 or any additional diagnostic patch on this machine.

Thanks,
Marco

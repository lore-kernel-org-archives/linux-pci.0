Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715049;
	b=n7Mm2xaCirENaS2Hp1rL2w7OiksJxd664rGWayHsoqH13sanS2CpRMOvRNQqQHKbFf6M
	 7I6KYZ97WD7QXUyY2eevC0Rb1firND+dN5P0zJVBRTNk+UarJSkEUPbxQessy/hj7VPhG
	 FVMcUBR4/rC9jT0FASDQQsdo/E/CkXGFkZRdshTJovV7FD5vKVfbFG2puur92SDtkgsdv
	 KnH2ncwMp7zuId7qvlToCiO/rDUMcSzcyAjvVOdAKgg9kv2VegnZUVCRnNUhGzTsimU6m
	 9QlRZHXji/tlxUBei0nEfdQOZxpz5wkNLMhYo3TauKCFEptc1GN2xm7lSsPBEGO6kIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dAfPjXO0OlsQ62h0c5eHGKUCTEplsX9JFMI3S5YfCVg=;
	b=vzzcOjoAu+J7dsFPLIzJ356YSkxsXZzNCDejBR38eQzUGg6US7dHX6QXnWcRWBTwsgrv
	 MQVO11nSe2GoVLJS8dsnd9ugzXzaIY6jhP+oONqf7n5XsgZctUTU6t8hRTDFW+VBu0wbH
	 bVLwNpLrcqlzsd5g3piklSE15nHcbzVGP+NU4gT1j6/JaXYjhqyljVTiMEff2JvpvSv87
	 75lLeAWCviWNSlJdKVpXOUPO+ipf85fGWdAUzL/nmygM3Jl84JiQW/SNAJ6326+8Dxiuv
	 zODZa17r4PeqpxBpzwpm/rZkXZyb7DRYOvPv+FuHwx927qoWBGgPcLBdhG8iPpW7u6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpDMaM7T;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0D7606A333
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 21:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F0D7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpDMaM7T
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso14825685e9.0
        for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 13:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715048; x=1798319848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dAfPjXO0OlsQ62h0c5eHGKUCTEplsX9JFMI3S5YfCVg=;
        b=mpDMaM7Tz22pvNlmkL15eXBZKJR2FQBFbzuqIoXCxVe36PHctu8qVqbGkf76tBH+yU
         +ODbitf0yIZ9QnoIa9//j6nujlgg3Q+PXuSalArZO7kLF8tEMXDXR8VJEb2pBoBP3GxS
         J/g0yHN+R5gPHN0bmS1ErVJxNynVAf4F3kqzBdaRBAJlXWnRnlELXRb8CNuorR6EWjkO
         fK/tVs+9rdgwJYb6GgrW7D7oHRn9xjI42O0/2S+K8RvJmdkvhkS06G7WUMGWCzucekax
         qaiibfcbFhJofN8ufVdmEx28RFR1T3tE9PvFnUjKRlx5262qGOiWcJ7LKOJ66wd0LK5c
         TqHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715048; x=1798319848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dAfPjXO0OlsQ62h0c5eHGKUCTEplsX9JFMI3S5YfCVg=;
        b=r1Hrmzv855Rswqt0D7R+7CPaHoL2wOzoMeg8UPi8fXz4lIFmsIgtLIF6flvvb2uU0B
         if8TPlNKy3lDVgXTE71kAeb9Ta+IfvmlIJID80DZbCFzWWr7v5EAcI63u2C7mSwYNyY9
         Q+eFS1W9cAi4ESdQCgJMUl2DJSXT33b7/e24nZMOkybs82Bw+CvId7V8a8SxprUHKd4z
         5/m6+KRcKqotqUSSisXFvKX2q3WPM5xn9XVWXSKz0vD7DjGc+WT354dnUkAZIYaNg/1K
         PGno3HWnykOfpTVJABzihdSd4krOWEBSbAWBdj5847PLlKjuIKBJrLdmfrsDT4c0CrYe
         tZbg==
X-Forwarded-Encrypted: i=1; AL+hErE/3y4DTAYeoDLWEAITH8LRuuOfu6NL031e8A62GAnO2pvTNCLewuGviF3bmrTScQ7SlcQbz5OF79M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVEu61uVqtCr4h+L0pg5JWydupqXgkG5IC1xriEl/23Pne95rG
	974WUmUled846JtvcQAiOhxQ1D6Y76oVr/P4mCyNz2BlY9rkvmEcU7Jk
X-Gm-Gg: AZFdTZcNnWMvtGaUHttyN6SjMU1n90ehxFcqMywK9ahJi97sOcnjNmY6FzsQxPbUjal
	5OpfchLtBJsFVGc6USrCD8365EmxBpHtb6Y23o8nkH3G1Ovic42zhsP3uvYx39yVN5pjQbI+jmx
	M5tzbakTP2xFi7KWSxdNN+cT3H+XpyNHWh50Dgaew/ZZeymq6MDmHDnF4DhVtQG5PKW+fSakHXV
	R+iDxBepYPJfJHLVkbHvCCYyM1N7ohWiaBrOttnj2zmTDyjMNdSHEluDZXF8A+c+Wm0ZmVVeJje
	fDAnJvjGA1Hz6+tH9k31otn3UuY5bI34yFYk0erVnRNAaqNVBQ622XOHxZBip1SqznsW6Mtg08v
	65ZnNWoSXeL1chURpRdmNT6yEp+mfZibSkLOydW1RXyh4wDhNPK+20E3RZeQ05m2+EcEy7TSA51
	0zMT3IMjEdb3C7+yvLoBfljqS16nTNpTP2BkZr3mGxsIPQbiHzA8T48V0deHz8JqoNma9gdn8mN
	CWksQbhPRZbEDYwrxR18hHeoLsUxiE9yDPJb2lBzNU/BWOA3vkcSXxQolXjJkg9bl0n3zit4rNJ
	IaAjqxxw2/EvB1hlnQybL9DOMvhV3WCO/DNDEatjum0bVufyXyIuzTRwvudWz+Tiqmxq05Oplxj
	tqUNG/wPBpzSs
X-Received: by 2002:a05:600c:8b22:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdb258fff2mr46104085e9.17.1797715047395;
        Sat, 19 Dec 2026 13:17:27 -0800 (PST)
Received: from cachyos-x8664.local ([188.127.103.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm91622035e9.14.2026.12.19.13.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:17:26 -0800 (PST)
From: Aico <igotmysoul@gmail.com>
To: Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mario Limonciello <mario.limonciello@amd.com>,
	linux-usb@vger.kernel.org,
	linux-pci@vger.kernel.org
Subject: [BUG] AMD Strix Halo: PCIe tunnel link-up too slow while USB4 Root Port is runtime suspended, ASM2464PD enclosure falls back to USB in a loop
Date: Sat, 19 Dec 2026 22:17:16 +0100
Message-ID: <20261219211716.211218-1-igotmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

A UGREEN USB4 NVMe enclosure (ASMedia ASM2464PD) never gets a working
PCIe tunnel on an ASUS ROG Flow Z13 (Strix Halo). The software CM
activates the tunnel, but the Root Port above it does not report Link
Up within the ~10 s the enclosure waits. The enclosure then drops USB4,
enumerates as a USB mass storage device, and retries USB4 a few seconds
later. This repeats until it happens to win the race.

Keeping the Root Ports in D0 fixes it. Link Up then follows tunnel
activation within the same second:

  echo on > /sys/bus/pci/devices/0000:00:01.1/power/control
  echo on > /sys/bus/pci/devices/0000:00:01.2/power/control

Hardware:
  ASUS ROG Flow Z13 GZ302EA, BIOS GZ302EA.314 (latest listed by ASUS)
  Root Ports 00:01.1, 00:01.2  [1022:150a] (ACPI GPP0, GPP1)
  USB4 host routers c6:00.5 [1022:158d], c6:00.6 [1022:158e]
  Retimers 1da0:8833 on both ends
  Enclosure: thunderbolt vendor 0xb8 device 0x2463, USB 174c:2463,
  bridge ASM2464PD [174c:2463 PCI], NVMe Micron 2500

Kernels: 7.3.9 and 7.4-rc7 (CachyOS builds). Both ports behave the same.

State of the Root Ports with nothing attached and power/control=auto:
  power_state=D3cold, runtime_status=suspended, d3cold_allowed=1,
  power/wakeup=enabled, GPP0/GPP1 enabled in /proc/acpi/wakeup.
  Device links c6:00.5 -> 00:01.1 and c6:00.6 -> 00:01.2 exist.
  pciehp: Slot #0 ... HotPlug+ Surprise+ ... NoCompl+ LLActRep+

One failing cycle with thunderbolt dyndbg on (power/control=auto):

  19:39:50 thunderbolt 0000:c6:00.6: 0:2: is connected, link is up (state: 2)
  19:39:50 thunderbolt 0000:c6:00.6: 2: link width set to symmetric, dual lanes
  19:39:51 thunderbolt 0000:c6:00.6: 0:5 <-> 2:3 (PCI): activating
  19:39:51 thunderbolt 0000:c6:00.6: PCIe Up path activation complete
           (no pciehp or pcieport messages for 00:01.2)
  19:40:01 thunderbolt 0000:c6:00.6: acking hot unplug event on 0:2
  19:40:01 thunderbolt 0000:c6:00.6: 0:2: switch unplugged
  19:40:02 usb 7-1: new high-speed USB device number 10 using xhci_hcd

The first eleven plug cycles on this boot failed the same way. The
twelfth got Link Up 8 s after activation, just inside the window:

  19:40:44 thunderbolt 0000:c6:00.6: 0:5 <-> 2:3 (PCI): activating
  19:40:52 pcieport 0000:00:01.2: pciehp: Slot(0-1): Link Up
  19:40:52 nvme nvme1: pci function 0000:63:00.0

With power/control=on:

  19:57:26 thunderbolt 0000:c6:00.6: 0:5 <-> 2:3 (PCI): activating
  19:57:26 pcieport 0000:00:01.2: pciehp: Slot(0-1): Link Up

I also saw these on the same boot, but not on every failed cycle:

  19:38:17 pcieport 0000:00:08.3: PME: Spurious native interrupt!
  19:56:05 pcieport 0000:00:01.2: PME: Spurious native interrupt!

The second one came at unplug. It may be the same kind of erratum as
commit 86ac6bb68 ("PCI/PME: Resume Catlow Lake Root Ports on PME with
PME Status clear") in pci/next, where the Root Port signals PME for its
own hotplug event without the status the PME service needs to resume
it. I have not confirmed that.

The tunnel setup in tb_tunnel_pci() does not resume the PCIe down
port's Root Port. It depends on that port waking itself through PME or
ACPI wake. On this machine the wake does not arrive or arrives too late.

I'm happy to test patches or collect more data (pme/pciehp dyndbg,
/proc/interrupts and GPE counters across a plug event). The full
thunderbolt debug log is available on request.

Thanks,
Aico

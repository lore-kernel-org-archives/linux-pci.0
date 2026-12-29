Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798559792;
	b=1azcOHFg4+8XT48xBX3k9Plv8VXNXUb+jUo8EmoKkL9jcKBXVmu2k+ykcqr6oN2arnlV
	 Ua7KFgbeFqY/D0EMgG9R8hz2Jr8jkIk949knGBsms+gBSUCOIXj6cTZwY7VIrAu3yf7Zk
	 vmy+rJ7t283GC7CCEaYKCwnSJV6PErSFq/BnTD2XCiaYBd+wKWuQri8sbHS+MLENcFGxl
	 beAJQ8m2GZ9UOJtjqn7AYrF8H1VGEnDDAsIma8NSqwxM8LHRwuzKQs3FbCKCK71gOOfIB
	 WeN3iBDd0OK+f9yu0Afvw6H12021+HotGILI2F+3kXlufwVbwJC7R3dIRL4oaTrIgWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=D3d8kCFgbSn7U1wE6tcviVNyVdIfKSnw3pLuVtDYotw=;
	b=Urecl7tk8aVn0f0Nby39qCgLexoB20Pmdbe0sdimat24o4+x4rtQRZEoMzdGtJsAaKMt
	 ti5tfm8X9t6UXz+ps9BAbDhKDNeamiMj5AjdZmCsXkfzPjHvS3SFtcBx+Fm2DjeLsQHEO
	 8RuHIGeRcDPoDY5+ej46IGqnd9aKB56a7HJwkY12G/J++qs7W+biZ8oOW/oTCVb5sinuC
	 ZvnVUi/VhIs+ii2F5bghoDSWEZk2f/WOvt+ksn/MH73SBON1RV7DH0UrH36E8YdfVsL17
	 ji3iwe5zUyLgaixYYITeC9vEJ0oIN6oxLHmRiaYTQhs53mbHBoVM1tqTYnHXCELhY6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYaHcKGs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70072606A682
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 15:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70072606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYaHcKGs
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4e4a4d77e5bso3716383b6e.0
        for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 07:56:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798559791; cv=none;
        d=google.com; s=arc-20260327;
        b=SgPO/y4CKnpuB0RkhaMPKRXRS9BuaNpgCbllnjnzAslnBtmDHUPbWw8tfB4+WOANhi
         sKlfq431HyyXEjxpWhcoYE6qMW1yWT4tvrrjxmvVvwspGwrSg1Ve/NWHizBTCupX5y3g
         d8OMqfO+VEZxlznFmMnk0iQSS6lWM6b6VOc5sNCPjAgj2TZH6Abaj3jJnwssnbRKejdj
         SN7pLjlg+EiEC3z6oMAU/ZYUNNCtIheT7oVe5wPONhMtGwGtnFGqPDTfDxrXrZzlO6dt
         t2vO8OGdcyQOCK/Y6EzJgybLMoQ9Wo8a0E8wYSrG53pVFUlGVgVyjgv6hYLsHCh8oWvG
         B2Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=D3d8kCFgbSn7U1wE6tcviVNyVdIfKSnw3pLuVtDYotw=;
        fh=1vpwUHqaLAHNILCEL3ImGdSjNv2fgSQYYClyxgBvmCw=;
        b=aEFY7JQpegYVtr7EJbnDiJlbhT/j4Km0EVpD1ueaXQPq+97t407tvTwyFM4wsgmhid
         vH91Yuci6fJZ86ezvBveNvIzKJJzwNI5sbIbqQak9Q+plew0bkeM5qQ95va3CLmMOAc3
         aOh3zwVbY9mlWphRSK/UURqTEK893cCBxI3mJC1ALv9NACSXJksHSPgges8r+3zTBE2b
         UwXriT2tqddia0pcOesX7gDH86BSbRAy8Zjh0/2uwWnjqMUdw2Y2KcMfvJAmvdKmbbHR
         J9CY2sya2puXwC8Bb5hjn90r14dalhJXE9ooyrqpXNr9VJVf60MDsXeDkzTJ6YS48Kco
         x0Qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559791; x=1799164591; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D3d8kCFgbSn7U1wE6tcviVNyVdIfKSnw3pLuVtDYotw=;
        b=yYaHcKGs8hc7HEFTu5fzx++COG0qjIVybThxBJ2OHEecn6R4nglvahiVhS9UCIpN8R
         6Jt+gYiB9uVIz1413GADYwUwVArd0vW7Shso1GQ7EwnymTJJpwYDUZtHyQwDhgzR4xUn
         XTiJdQ08BqeJJVBfOm2QVAaZYZikjA/PyxfDOqyKkqLD5VXa77eHamcYsHXGy6Xyd7K+
         9lAThbbuh8O8DeRcK3Li811vQc/sQAdGIsPHq9zedvSEf8nJO/H9EMj+qYT38cSGQKdD
         PYbN7YHCzWIipXOO3j8650/QQjZA6s3RhI1Bkp7R+WmAWZAQODTQjtQNft8maTFTvUJj
         vGsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559791; x=1799164591;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D3d8kCFgbSn7U1wE6tcviVNyVdIfKSnw3pLuVtDYotw=;
        b=h/LKZkQ5elG6I9NCs14F3RdZ1h1cHOtLd0x8VTmk7AUVXK34dhurHs17jeWjuibIdZ
         Ugocfd9cML2YekQYnju61CAWPxSr78q49czxDl7y6OHGj9TSvQzoY+vJ+HGfbM5QCNRf
         IlEVe/iYYOV1bmofxDGBPc4xwWg7i7Xz+Vgzkc+sh6AND9fXsiyYBi1X3I+LFFMoFYvB
         P4fEgPxMKcbP0SIQG5J0fUps5s8wwVB9Vz/XB4z6DU+fqJodmBCHp2JcT0wo9YehIwEN
         6BwoPL1mGuLUdV3cJXQ2v1+fqpFF3u38Lap0ffNwAw90ASR8thRC2FyWNzocrFq3pR0A
         QNOA==
X-Gm-Message-State: AB4q+uFb5EZD8bsFpuU4LSx9JK3NUqodIrx8K7sfqdlVMQxZTBdj0/Bo
	h/hP+SQk/JFfjqCnMXHkB3s4ZDhvX0YX4atIMiWyhgz0WnpNWclWEtZtcetdC7XyHnyGUO+Y+36
	PcueZ6uQDmVAias/CwTBLUxshAS1j0W+gSyfMJF4=
X-Gm-Gg: AZFdTZfIYdfbVecoSVjlDX3VGADl+a3SxC+Ju6DUNUZnyCa17kcEGh+bb0EIB0nMTnl
	qfEmleZLLo+hvWGj3XPToKvzZ/NnSioOS09MW6d68gRyGSJY6tEYXVXrwNFzwU2Hc+PzMC1+EQ9
	dEwq6P1nM0NECrBL6xQJ+PshBfSdFSvci7QEk3tfyL08sf3eC9wIl2DOmxQxIfzwx5QN/jze1+0
	tNpEFIYAmkzZR13KMQJytcOJWTFFAWwfIaQE4VM/GMJ13DiZL+1nJVSc5LpYWSAflT5B/lFeIDe
	ObprnOUNiZWuK8IiTravLJMeye5b7qJiocZZUaCVR7uMRDdeYyEs71Dzfi9uunEM++lhmKQnSrT
	KWHsbNafiMjFKPjFLqn8dX372VgPkWmh0v2DROcmFAfF8M2ab4CKOBHA7qC+iCJkKTa5N1v2Mwk
	+HVcL+ovPVNc3wYdE=
X-Received: by 2002:a05:6808:309e:b0:586:8037:b947 with SMTP id
 5614622812f47-5892e28e361mr15856607b6e.49.1798559791295; Tue, 29 Dec 2026
 07:56:31 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Leonardo Rezende <06rezendel@gmail.com>
Date: Tue, 29 Dec 2026 12:56:20 -0300
X-Gm-Features: Aa3M54oDwQz2gYYDs2Nlbi6A6edik4zJi25c6GVn0AM5irFdwHntjXTGMd0-JK0
Message-ID: <CAES=Ezo4gerfV59N+B+KjY4RzfTOnC8CPebSG+P+9Sv3S1bUag@mail.gmail.com>
Subject: [BUG] acpiphp hot-removes soldered RTX 3050 on Lenovo LOQ 15IAX9E (83ME)
To: linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

I filed a Bugzilla report two weeks ago for a reproducible acpiphp
hot-removal bug on this laptop and am forwarding a summary here:

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222417

Hardware and software:
- Sys Vendor: LENOVO | Product Name: 83ME | Product Version: LOQ 15IAX9E
- Board: LNVNB161216 | BIOS: Q8CN22WW (04/17/2026)
- CPU: Intel Core i5-12450HX (Alder Lake-HX)
- Root Port: 0000:00:01.0 [8086:460d] rev 02 [17aa:380a], \_SB_.PC00.PEG1
- dGPU: 0000:01:00.0 NVIDIA RTX 3050 6GB [10de:25ac] rev a1 [17aa:3da0],
  \_SB_.PC00.PEG1.PEGP
- dGPU Audio: 0000:01:00.1 [10de:2291] rev a1 [17aa:3da0],
  \_SB_.PC00.PEG1.NHDA
- Kernel: 7.3.6-17-omarchy through 7.3.11-1-omarchy (custom Arch kernel)
- GPU driver: nvidia-open 620.85.02 (out-of-tree, TAINT_OOT_MODULE)

Problem:
The discrete RTX 3050 is soldered to the motherboard, but firmware
exposes both native PCIe surprise hotplug on 0000:00:01.0 and an ACPI
_EJ0 method on \_SB_.PC00.PEG1.PEGP.

During runtime PM D0 -> D3cold transitions (~25 s after waking the GPU
with nvidia-smi) and during S3 suspend/resume, acpiphp triggers removal
of both GPU PCI functions with no acpiphp messages at default loglevel:

  [drm] [nvidia-drm] [GPU ID 0x00000100] Removing device
  [drm] [nvidia-drm] [GPU ID 0x00000100] Unloading driver
  NVRM: Attempting to remove device 0000:01:00.0 with non-zero usage count!

After this occurs:
- 0000:01:00.1 disappears from /sys/bus/pci/devices/
- /dev/dri/card1 disappears and nvidia-smi reports no devices
- 0000:01:00.0 stays stuck in D0 (+9.8 W idle: 14.6 W -> 24.4 W)
- Reboot hangs on a black screen during shutdown

Isolation:
- Unbinding pciehp from 0000:00:01.0:pcie004 removes /sys/bus/pci/slots/1,
  but the same removal still happens 25 s after waking the GPU.
- Booting with acpiphp.disable=1 (leaving pciehp at default) prevents
  the removal across repeated runtime PM D0 <-> D3cold cycles, S3
  suspend/resume, and reboots.

Full acpidump and lspci -vvvnn outputs are attached to Bugzilla #222417.

Note: this has not yet been tested on unpatched mainline or with
nouveau/unbound GPU, and I have not captured a boot with
dyndbg="file drivers/pci/hotplug/acpiphp* +p" yet.

Would a DMI quirk or an ACPI _EJ0 check make sense for this machine, or
would you prefer a dyndbg trace / mainline test first? Happy to test
patches or collect additional logs on this hardware.

Best regards,
Leonardo Rezende

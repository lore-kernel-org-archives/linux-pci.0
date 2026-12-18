Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623795;
	b=YiFY1h0I2nAYX84adQLukbtbTcL1rtxIZNGzn6oo4Hy0IRVeSMt3z6AWOg0IuaSkZE23
	 aX7feoGFNeDrAN29A9VlQa8lnryR/XdYVfz4oiQExotooK8kYV2E6+2iQCQYwP2iLTMR1
	 hQUzJgn7tw+d5BAAE92rjEA+IaMJNqvOQvsmkJIywVfmipPD8aofBF/P/xqzct+TSXGPw
	 bQ4Fvo+Bx0b3GHP/ha88V+HaJMDa50/kulFaYpIPByYcFoAqKUcQxrnIEDjQiqrSaDrpo
	 MuQQNHIHINRY9GQiOtaNWUwC9Koo9h6EBmNpWZCJOAkE0Auw5GHG5754sQQt3pDUT5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+qkMgGWdqyH8btZ1+aMp4kObpE/U/GGnvWGV3yzeZXg=;
	b=vqCT1qdT3v4nXvgNClFgZSnbA+bchoS11Z1al0+3wXEDTNQcqAzAb8yf1BSIA4TFo/jb
	 okt1VyUxvs9PDw54vGYRk5kcaWhHlNJVeJ+ptscsuoa8hMXRRSDLUAjWoj7ZpFo91gLYu
	 QRJ62ebVCIrSUIBSk4OvX5g6OBfZ2eAgR41grfs96vsnDiNL9sihYzumzfzLqWFFoO5KV
	 JjB5XTHDdAdvct53uXUoZ/REr50b5ma1B39CYpZnZO4kESmxs+OHJT8fx9YTCSc79nGM9
	 6hHuJ0NYdZvc4MtYmCPEJoz9vuPZb2Yo7IDeTOCVP2tnsNY5n1I3tn7mqpzkSaarNsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0WyLczX;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56703606A331
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 19:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56703606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0WyLczX
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso3195993eec.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 11:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623794; x=1798228594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qkMgGWdqyH8btZ1+aMp4kObpE/U/GGnvWGV3yzeZXg=;
        b=h0WyLczXtXdAMgjG/9c3rtFuPdlr1aQiOqX78olsipCmyRNLvCbiL9BLDzvcbAb1DE
         W67XrWjTtEwouJUqMue7mhOUe45da4pib+fauw9xnMazT84IITLVASu/eluoeJK0uVub
         aIZrRvtIJ+qStd5XMX3zknCZcDEhf3ZeMdQNrFJoWIxD1ZeGT2+zj1i3RNrV//xOYONA
         IMrhhswt37NC7RCGQJ6JGkbHHBmExKSfg9UMX3FeuUfrKm73bx9H0OVtwmRXHZj54f9q
         lcb6uNr03MpJe/rp5o1fbnT5S8K35qcILzGJmt3w1BtUpRAZTar+hM28uIyJrq5ubWB4
         c+wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623794; x=1798228594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+qkMgGWdqyH8btZ1+aMp4kObpE/U/GGnvWGV3yzeZXg=;
        b=T6nllqVAbdvSAtLsJSOsi/Cc93inKOhIiR1zIbtbXTEDzkDAl+tuxakdUEmj7tw7S7
         ZsW9gA26UgMRmR+dGcm/oULDjxJieXBG3DHMzhJJrkFHNO7yd/3DDGSOWgs/8CVR4+fz
         a4MbtnhJCT/eidmUIS30SkDL67rs0NmZBMdTQ1291MztsYcP8m0g48HHzuqbbpqdn2tJ
         CwY+3nOLZ52JpxlSP/MyPRiIsBO0CWniG8DkBm/7Sdo47z2rB0DX5IaBr39M8iDaKZ1p
         Gr5TyhHyclTmuPgfKih8FPP6lFJmLVyfZP6jIt6It3QVwjT0P6WyADxumNTGWgaxirVI
         RQKQ==
X-Forwarded-Encrypted: i=1; AL+hErHIBYNNk2KC5/8N2u5piciZNgiRu3WlInKnU1kX5JgvFIi67pnqK4dvZnNo7V5RHA4OgOfrfziRj/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP2ey9FEB0WIeipHrruyY3PjCyxnzirvh8vAzGwpYSGN9XI4oR
	hn57Gpnw6anDWfD2PQd4G09eCUXG96ojVuz4MV8RHeaOjRss74JFFi/0
X-Gm-Gg: AZFdTZdhLaDG4nh+MLcb/SSCuQLUhBeyiC4QmYMDLUBVE39XnHigVRoSy0FG8GyQ4ts
	/bxgJu7IzKyvIuJn34oPtnYcn2fRoUSTVaxZPbftdVccCBXf2oEpLnSvxnFii+PIT86Nxra/IvP
	0S06HYMGMh3l+Hc6xYgap8vtl7g34vZPfqIwAID9AN3PJy8356hPGD9S3QTeX4SxEiZmIhKyrS2
	M4te9pCs/ots2kTRtN/WD6GQEbdaDJWg/rGK7kZ96d+Nks3XDC8msC7UzrNs02qOns+zUr9NZzB
	7nIiPtWjcgoLdj+o5+aBHXo+ulRsZ+julCX1aHBNvowndtBpF54fbUyEsIW3OCNzc9v9n3nmltZ
	t6jrr5dxPuXy6BcChDJStdNSZtQzjnkp5A7jE2CI6oeRKpkD42QkVxhMwiqxKxR9xuBgQs/RDAd
	o0JILOtHIvJx8aKpPNQYrNSwOWnJbkYkT0hxwCdzxD/BShRUjC2ckSjxkMXzVm2P9hZAaIlOhKM
	nBcJfq0DilFC/xfRpNebfzpxuSTLeA6wNVj4AT43XYeHiUmqxnlz2u8fctzqwKN1aYt53+uTcaH
	6d7aG/udHy7gMFdT1r6MIFzpAc8F8Orr6VEUsZbpfIlTsw2YTvLnlSbhosgLgOcBSrSf6X3imGA
	SIiy3XJqPZ1UX8v2+3TH7Bw==
X-Received: by 2002:a05:7301:4181:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38a7222313amr9489118eec.3.1797623794017;
        Fri, 18 Dec 2026 11:56:34 -0800 (PST)
Received: from glass.grouse-hue.ts.net (c-24-6-210-195.hsd1.ca.comcast.net. [24.6.210.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm29655788c88.11.2026.12.18.11.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:56:33 -0800 (PST)
From: Colin Miller <jearil@gmail.com>
To: michal.pecio@gmail.com
Cc: superm1@kernel.org,
	philipp.plocke@delta4.net,
	acaringi@redhat.com,
	bhelgaas@google.com,
	gregkh@linuxfoundation.org,
	linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mathias.nyman@linux.intel.com,
	niklas.neronin@linux.intel.com,
	rishabh.jain1198@gmail.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne since "usb: pci-quirks: always assert xHCI OS ownership"
Date: Fri, 18 Dec 2026 11:56:29 -0800
Message-ID: <20261218195629.18104-1-jearil@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218193937.0d289b7b.michal.pecio@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org> <20261218014519.33726-1-jearil@gmail.com> <20261218153922.7c9ce73c.michal.pecio@gmail.com> <20261218193937.0d289b7b.michal.pecio@gmail.com>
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

On Fri, 18 Dec 2026 19:39:37 +0100, Michal Pecio wrote:
> [    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
> [    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000
[...]
> I have utterly no idea why 800 chipsets don't display this symptom,
> until OS-owned is set and then they do.

My 800 chipset controllers read exactly the same values as your
ASMedia chips. I tested your set-on-suspend/clear-on-resume patch,
and it looks like the bit does not have to stay set. Having it set
across one S3 cycle is enough, and clearing it on resume does not
undo the damage. Details below.

Setup: 7.3.9 (Fedora config) + revert of 2d181665cb + your patch from
<20261217181101.62faeb4e.michal.pecio@gmail.com>, which applied with
small offsets. I also added two dev_info() lines in
quirk_usb_handoff_xhci(): one right after the first USBLEGSUP read,
and one after the SMI-disable write.

Handoff at boot, same on every boot:

  pci 0000:0e:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
  pci 0000:0e:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
  pci 0000:10:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
  pci 0000:10:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
  pci 0000:78:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
  pci 0000:78:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
  pci 0000:7a:00.3: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0000000
  pci 0000:7a:00.3: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000
  pci 0000:7a:00.4: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0000000
  pci 0000:7a:00.4: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000
  pci 0000:7b:00.0: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0000000
  pci 0000:7b:00.0: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000

0e/10 are the 800 chipset [1022:43fd], 78 is an ASM4242, and
7a.3/7a.4/7b are the CPU's xHCIs. HC BIOS Owned and HC OS Owned are
both clear, and none of the SMI enable bits are set, so the BIOS has
not enabled any SMIs here either.

With your patch, both cameras stream normally after a fresh boot,
with no "not part of TD" errors.

S3 cycles, each from a cold power-off, with the same ffmpeg command
as before (5 s of 1080p30 MJPEG, two captures per camera after
resume). "OK" means both captures delivered frames for the full 5 s
with no xHCI errors.

                              Kiyo Pro (0e)       BRIO (10)
  your patch, run 1           OK                  0 frames, flood
  your patch, run 2           0 frames, flood     0 frames, flood
  revert only, no bit writes  OK                  OK

Before run 2 and the revert-only run, both cameras streamed normally
on the same boot. Before run 1 I didn't capture on that boot, only on
the previous boot of the same kernel. In the revert-only run, 0e:00.0
had died once (see below) and been PCI removed/rescanned, and the Kiyo
Pro replugged, before the pre-suspend captures.

"Flood" means the original symptom: "Event dma ... for ep 2 status
13 not part of TD" (299 lines on 10:00.0 in run 1; 434 on 0e:00.0 and
306 on 10:00.0 in run 2), and ffmpeg blocked until it was killed.

Your patch's prints show the bit set during suspend and clear again
after resume, so the bit was clear while the cameras were failing
(run 2):

  xhci_hcd 0000:0e:00.0: suspend USBLEGSUP 00000801
  xhci_hcd 0000:0e:00.0: suspend USBLEGSUP 01000801
  xhci_hcd 0000:10:00.0: suspend USBLEGSUP 00000801
  xhci_hcd 0000:10:00.0: suspend USBLEGSUP 01000801
  ACPI: PM: Preparing to enter system sleep state S3
  ACPI: PM: Waking up from system sleep state S3
  xhci_hcd 0000:10:00.0: resume USBLEGSUP 01000801
  xhci_hcd 0000:10:00.0: resume USBLEGSUP 00000801
  xhci_hcd 0000:0e:00.0: resume USBLEGSUP 01000801
  xhci_hcd 0000:0e:00.0: resume USBLEGSUP 00000801

So on these controllers, setting OS Owned seems to latch something
that clearing the bit does not undo. I haven't tested whether a PCI
remove/rescan of the controller clears it again. I can try that if it
would help.

A side note on the patch: xhci_suspend() also runs for runtime
suspend. The CPU xHCIs here have power/control=auto, so they set and
clear the bit every time they idle, including during boot. The
chipset controllers have power/control=on, so only system suspend
reaches them.

Your other questions:

> Are these controllers functioning normally except for USB 3.0
> cameras?

Yes. Keyboards, hubs, USB audio, storage, Bluetooth and a printer on
both controllers show no xHCI errors on the bad kernels. The flood is
only ever on the cameras' isochronous endpoint (ep 2).

> Did you see logs about quirk_usb_early_handoff taking long time?

No, not on any boot.

> ASMedia controllers are flakey like that, probably unrelated. But if
> you still have a log of that glitch, please post it.

It happened again today, on the revert-only kernel after a cold
power-off. It was the first Kiyo Pro capture after boot again, and
again about 55 s between the probe timeout and the controller dying:

  [  155.254023] uvcvideo 2-5:1.1: Failed to set UVC probe control : -110 (exp. 26).
  [  209.880709] xhci_hcd 0000:0e:00.0: Abort failed to stop command ring: -110
  [  209.881277] xhci_hcd 0000:0e:00.0: xHCI host controller not responding, assume dead
  [  209.881581] xhci_hcd 0000:0e:00.0: HC died; cleaning up
  [  209.881745] xhci_hcd 0000:0e:00.0: Timeout while waiting for setup device command

The first time (yesterday) it was 167.5 s -> 199.7 s, with the same
messages. Both times the controller came back after a PCI
remove/rescan, but the Kiyo Pro had to be replugged. It has happened
twice in two cold boots on the revert-only kernel. It did not happen
in two cold boots with your patch, where the first Kiyo capture was
either slow (9 frames in 14 s) or fine. That may just be chance. I
have full logs of both if you want them.

I used an AI assistant (Claude) to help analyse the logs and draft
this mail. I ran every test above on my own machine, and the numbers
and log lines come from those runs.

Thanks,
~Colin

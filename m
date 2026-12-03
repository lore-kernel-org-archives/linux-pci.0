Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331315;
	b=fF+NoN5MPS2C/i1M650AFpJE+b7im8L77/zImUFTvMONB70GMZwmU79OP4ZoOAU2s2hN
	 bJJTkVJasnGTBejCbuxnmwDzCK1NoAXsS8ohLvAetJkv+75Lub80UPwjBwa5SOoXnnBiZ
	 WU1ntN2uzAmAeRgnYN8vx7uhDr7ucQkvdcWmOWrSD57UTg1wzbzjo8ppN83Yt4AXZ3gy6
	 jabcpAlFkkSamcmTbFwNVHHlGvhZ1+D7sL9jD8ORhT5PvwM+P0hTu13AuE+tzXeqvRG8W
	 cB4ktQu5A1BXzTqjNrhDvEK4ZDjvjcrMRevSkYB/eVuMnOml5FBIQJH4W5zue/5Ttmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TjZRoejktZ9VUsRsCAgioLNA+941WmpbIx3Wyz0MAPU=;
	b=Oz/qClKpggToBPQNYVv6uANDJHHgSTfNzNmC9NBlOJC4E195ryFJgckZ8SzEZL5dF1dz
	 d6G+cjNubqSnv4FpvZeatdGTDk/lbkbONRa7Wf8n4WX0JSMYsKPHL9Rys7Ped44EhB0k8
	 gXSfZNJpyVJS5g0Y5kCZA3jqBpCArwAzmEQUcG9ANMNTWSsZrQKNE6amyA6j8MIba97wA
	 yUfyQry8NQWdLch1z3V97pAftbVtjf+mzndZpOXk5U8rxdbY0GRhDcgqIJTME/5g84qoz
	 6zdCbU99bgstPLBLeFxg+K4EIopKgvMDTi1asA+/bd+91CxwsoPyd0UHVeHefalR0jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QwznahFv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD77606A686
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 20:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD77606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QwznahFv
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db6d4054eso278912d50.1
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 12:55:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796331313; cv=none;
        d=google.com; s=arc-20260327;
        b=Lq9OEzVuzc+d90/VlseOR6Z2sHXXPmlACNO6GmeHU+5j9sUOE1cObT3iwh1PLMrNmO
         3si1NMQLJ3gd2BpX5t5geE4emOl0FuVIbY4zEiECxwx/lC/HnFQkn7gWFWQkTRX+/fru
         Ztben6D6aqPyqVNEjQOwCaF9Xz3x477L8qJ6yjIcKtJ+GM7kFcGCmTDSyL4H9Cn3kfhA
         Waj9LJox3t9oih+wAXVdguLhvxniIlUyoDkXbJlYWKn26++VrTlMoJ5nBygJWl1XnZ8M
         ASHVta+JAKrGJQMgt2v0hkMYCYxxfYPL7Fs07bPitEYLATpS5OE9sN738aypdDqakr02
         KRUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TjZRoejktZ9VUsRsCAgioLNA+941WmpbIx3Wyz0MAPU=;
        fh=1CnQ45LCLrC/p5nKR3o/7gvO3oWoctKVQMNMn863TGs=;
        b=FgLdDwQ5Mk+px8nygnkjPr2IKtdKOhhsTRvUuUr4Kc/X8xFEpg6y0SAhJUzn6hVYXy
         OYcdakwIHbVjP3cbQStahuF/zX/XPUaOfS06uxdZAO5wqocHaRRNnUlpYx2q4FXycqe8
         wwV8WIQYSRPx46q+E5gHLBvShZznmI4m95Jzky+r6MBoL85fdUEsj9QwU1YRECHl4/bB
         9k64F80dg2IgN3DHExQhZHYnwRVb4Jp4kF0b8g52ScQDcNCxDXxWcLgAGOI+ixWjZIAF
         u2mq/H6qOOM9y1UkTUjq/grwJkZXdgX8a520aOZ4DxEjRPaSTjH8yMTVzEoMcwotzEVB
         9egA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796331313; x=1796936113; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TjZRoejktZ9VUsRsCAgioLNA+941WmpbIx3Wyz0MAPU=;
        b=QwznahFvVFYEJ6cdQUT6XtKHBxT3BsD/5NX48gIHcNTONK5LN4juO6DYGB/aM3q+HI
         +FI/HR1cGiPIyb+3sKj6eQGjTs4rtlnhK7O/NHv/d1Z9aeCjCgIWz56PxIQVUmCcBJjU
         pBbbC/pVvqttqKBYWlqxashYEP0fqRvoGRtdzO3jxx3QvNOnMtFvpBTn983jKlIot8v/
         PEObYBdQwzI3UNhB2IEzj+pQaks5Eh/z8sqE8jxK/JqYxcbqY6tud06RsE6NYEtS/58T
         fbDlIY5G0glkonPh3Kzwug66ONEp/xCVzoJIjm2BG/TbiYmOqP+rWgndCpc83JDrTHNJ
         FaCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796331313; x=1796936113;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TjZRoejktZ9VUsRsCAgioLNA+941WmpbIx3Wyz0MAPU=;
        b=SaV2hhuvCqaoTAsWb3guwDdyXlx1IIfgVE7TeQsa26Upxc6soue1Qw3u3MwDfb+qLH
         pkn4VktyLkzLgns2EXZdcbWiJCU7hog9PLC1H3aXyXa7zs4BMp2tyggpVjP5rn1e0r18
         pdynklzQV++nbaLwIPMoXJbZJl5+E2zmO680UsVI0KMWmIFMkc1AifQ0yXepSBlIrjyk
         hFUUFgArAB2Lsx4ORVVYGMJz5gpOZgmSUMYi/0jimmjHo2PofEpSRJOPkIcoRQtzmQIv
         MN+nSrBDldNJWuNb/YN2mzUZ8CQnXMd/sswafHkw7xtt+WD9eh6laxlQrsNFPzH3yqwA
         yQ+w==
X-Forwarded-Encrypted: i=1; AL+hErEdNxPagwQBL/cSy81ghFQXMEhjmTLPnNmrZZbQrnetT0RqFgoC7l2rA2lkvPRzD/0+OAm92PGDjjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zviUX7+HxgaDt+9PcQniN2QY6iBnT9f3vMxkBQyeopD51fBN/
	pIDFeznbuZRCaSHANnqs1nU8H1fULYJx5UfSrvTSBNtVNWWI0j5r4H+6zAjpZbXeXkpBwHnNfm8
	Azg2Za4ok/rY+AeZ1W6RRiqcunE+tpWQ=
X-Gm-Gg: AZFdTZf0jLGCumxXJPen4xKlA5hWUnDcCbYkhjSt/OfvV0c0FC5Fw7EDsvNge0Wpyyr
	3p+hK0N6GC6zYbRNkledZ7DBNekkjWr0nu8ugm2ARmTIwESZ9OIrYU2oSRGbcHz9OyneXM/8YGW
	yaKt9HcKFn1T7omIVXkTvd3Joa1820SpEPX2PMdjoOj1AtIc2ldt+YfGThM8nVfulHLWD4+yaCK
	cskTFz9WKtd/uI3E2hZoLX8Bo2nIe2wIsytAOvU2AD9L4sBUMgD3tkGCB9vN3A6iNymv+Q5Wdpk
	9WXUjvJiO8ew5eYyy01bfcjbWpRP50OUwfVkzseC/tSnMTq5jq1oMtF4rB7pNFrHqTLwxDsUMtw
	lT+7Y/srPQv+i7FqOEsLnFfZPg1vjzBHT4LuldBFfZuFnh/z10cjDZx3zJSdpgw+fb3Oy
X-Received: by 2002:a05:690e:190d:b0:67d:b120:2ced with SMTP id
 956f58d0204a3-67df44590bemr23293955d50.84.1796331313401; Thu, 03 Dec 2026
 12:55:13 -0800 (PST)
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
 <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com> <0ec60b70-1140-4028-82fa-664463efa6d8@kernel.org>
In-Reply-To: <0ec60b70-1140-4028-82fa-664463efa6d8@kernel.org>
From: Kameron Markham <kameron.markham@gmail.com>
Date: Thu, 3 Dec 2026 12:54:59 -0800
X-Gm-Features: Aa3M54qcBqnZMnm7aeJX20Wymc3HLni_qsRbAtKZYZbgVc24cXKDsWYRjvpt-dQ
Message-ID: <CACpBZmVZOZ8aP8GXTGbk2mNqPaL37wgviUHQ9n8WX5RRiGRasg@mail.gmail.com>
Subject: Re: [Bug 222253] New: Dell PowerEdge R730 resets at boot since v6.15:
 failed disabled ROM BARs trigger PCI realloc, I350 moved
To: Mario Limonciello <superm1@kernel.org>
Cc: regressions@leemhuis.info, Linux PCI <linux-pci@vger.kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	regressions@lists.linux.dev, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, bjorn@helgaas.com
Content-Type: text/plain; charset="UTF-8"

On 12/3/26 11:22, Mario Limonciello wrote:
> Can you please test this branch?
>
> https://git.kernel.org/pub/scm/linux/kernel/git/superm1/linux.git/log/?h=superm1/genoa-mess

Hi Mario,

Thanks. I tested it on the Dell R730 from bug 222253, with SR-IOV Global
Enable disabled in BIOS (the failing configuration). The machine boots in
legacy BIOS mode, so the E820/EFI part of the branch does not apply here.
All kernels were built from the same config and booted from PXE with the
serial console captured.

1. v7.4-rc2: the original issue exists. The second assignment pass moves
   the I350's root port window onto the hidden PCH thermal BAR, and the
   platform resets when igb probes:

  PCI: No. 2 try to assign unassigned res
  pci 0000:00:1c.4: bridge window [mem 0x91a00000-0x91bfffff]: releasing
  pci 0000:00:1c.4: bridge window [mem 0x92200000-0x924fffff]: assigned
  pci 0000:07:00.0: BAR 0 [mem 0x92200000-0x9227ffff]: assigned

2. superm1/genoa-mess (35c9c60ea8c1): it boots, igb comes up and the link
   is up. The second pass still runs, but the new edge placement puts the
   window at the other end of the free range:

  PCI: No. 2 try to assign unassigned res
  pci 0000:00:1c.4: bridge window [mem 0x91a00000-0x91bfffff]: releasing
  pci 0000:00:1c.4: bridge window [mem 0xc7c00000-0xc7efffff]: assigned
  pci 0000:07:00.0: BAR 0 [mem 0xc7e80000-0xc7efffff]: assigned

3. Not needed, since the branch boots.

One caveat: the branch avoids the conflict by placement, not by knowing
about the hidden range. Its debug output still evaluates 0x92200000 as
the first candidate for that window:

  pci 0000:00:1c.4: [mem 0x92200000-0x924fffff]: candidate 0 free
space size=35ae0000 natural_size=20000000 max_align=20000000
left_align=100000

The 4 KiB at 0x92200000 is decoded by the BIOS-hidden PCH thermal
function (D31:F6, TBARB at config 0x40), and nothing reserves it, so a
different layout could still put a BAR there. A small early PCI quirk
that unhides D31:F6 on Wellsburg, reads TBARB, hides it again and
reserves that range also boots on top of this branch:

  pci 0000:00:1f.0: reserved PCH thermal TBARB (BIOS-hidden) [mem
0x92200000-0x92200fff]

I can post it as an RFC if that would be useful.

Tested-by: Kameron Markham <kameron.markham@gmail.com>

Thanks,
Kameron

---
Note on tools: I used an AI assistant to help build the kernels, run the
boots and summarize the serial logs. I reviewed the logs quoted above
myself. Full logs are available on request or can be attached to bug 222253.

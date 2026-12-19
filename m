Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667103;
	b=3fY0C7p0fukSbo6xwrglTTOjbpQn4tBpSsBuxAGWq03I2TDrCHhd6A4w4A8iNTHai2IN
	 7jwzAnNM3MeUBcyCxQvJYMThflINHtHbazyzK7A4KZPMeke9cNP+RPhdi/kQ7OkxD0/Sy
	 UjP8w3gezqfQ5IelJQDwRJqytJIEl0GyRuhycuBUEWlHYBPuapMT/v5xddTBY0pVxFqTt
	 utgFRNo17BnZgFT+sXZibgEl3C6GAlDERxV8sDnjWYvbvkZwl/5vlZOI007vqaRz1QvPx
	 tTePus8jlghSZnoE211zD8iOJV1k8mBdpXXBIKjCMlNsturV5Y+g/kWaNVc9EvjhADA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
	b=EaUqSQnVF04mZBvsB65afNM5wMTMSlGAthEsyN1Exsu+qoSbEHj8HWUCsWByaAUB1nah
	 E7Kp24lNMoEqkDkpeYEJ0+GLGLFoPIWPGrexWs2FxkAGWqAoZGiEj+rr+uFhd5OyG0xlV
	 In0zJOKX5YA5RTdDO1UQQ7C/JnMA0R17moLbS69B+ytBnLbOFE9HiWZnFiA1LHBWIsESC
	 zmHsboZ7b7RdQAyFfVJewvq1Tc3wfijclXCkS8FxNynGohmh2us9I5H+otqmJxzbwTjSE
	 Jdgu/b2kZ6ccplesYy3SZdbx9z09XloZ1G439ZzRxWTk/fwO136xr6fN1TVp8hP6pkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRQzWJCw;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CECB606A331
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 07:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CECB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRQzWJCw
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo1877847f8f.3
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 23:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667102; x=1798271902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
        b=ZRQzWJCwcRa5Bj0wjIL0FrZAFNmJQU8PJOqv8UE4iawEu8IIY5hzD2V/3pmxapnsg2
         wl87TLDvR6oWg6uWQl6zq2+DsRuBihEsG3N1H5FuY2N9xHg1fFnZrmgI5dn1MRPyTOkp
         J7kJ86ujfAmz4ru6T/d6V7TZxYE7sfSrPe5ERn0AJRcw/6s4D65sAHmAkCZXdvMVJfQQ
         eBCFEKSWRrOaWkGwrvrVa/ZRFGhOy/SOD8hgsYTacZAiFJQZiwDyr7oZjhEOQkZmuOZW
         TL9rDdZFJ5FStfyYa2vNhJm8R6S3WfvWQTZ36Bfk1Kvifdy2vhVfc3uYHEDmhCN6z+z5
         bL3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667102; x=1798271902;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
        b=vDmHai0qse62p589KWCxST29fEaXHuHrka8Ez3TNxQvsKgI29MOc7yROxrvGOPeyzW
         hUc10rNHvGINqGuB1Ha1DWNO9XAEpuRGFizLS5OWs/EDf0df6qw5w1R1gxlRkbXPjrG9
         GGdFLbKHz80+SLVwlUtQ63vDcDNoZK3+KRjnj4Zka++srG6ASVPEVzdweHhfAPZuS1gI
         o/NQZcIipQZzOcLMkp5SJvqogAdVCmRJ8D1yCNPCIW/ph+Awe99phcozjPY4X2P2AlTl
         GarizbRQ0BLN48hGhxFEkauxkZwJ3sFhFVaI93o7zeBVEiDXHZE0AHO+0feH/JFh/vhY
         cDYA==
X-Forwarded-Encrypted: i=1; AL+hErGhZBdL5cI6JW0t31H+LQ+F3J5SVk446ZLT8NpdGCZ4ImSN8suhUAMPbuOOtfMf3ME1l5UVGv2y4Gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBVCAaT6TjlOHlwgUtqKzdZr2hCr1jjTCH3eBHNpLveyn8G3ZA
	DVj0bqIYyQfsSNipwiDF+R6OrvZa/1zTZSIVXJE5HVP+XGRbc/EIhQcu
X-Gm-Gg: AZFdTZeDRmUDoQchJ4E0LFsJVFbXExUTbpQT7z6HETrtfjYsT+ccsW7PP7qQMIC4jhD
	5xwloWB4crZO3k1dgCVpcqn5XyJ0ndukcxJsjyM0/5j36UVElbZBR7D85shI/HkJQXAxVtKIpwi
	fmohX8ZNKtm8Qax7mMfy217Yw0ANFH46AHjiQcL6nzPDmXvuMjl+Ja4P0DXQN+wv/AAFp+83Bda
	BMFIQHYcmUYnUC30awq4i1/0ufwTBR4zsTWX4ws0IpU5ltrC9FPN4U0/hMKSKq9QRDvOVd+Wjwx
	YJRDemPavRZUK1h4VeXwzM+gQoOdCB345kl97G2RiyE50aRq/wd2w+xWe507+VJtt27OSapraFb
	jAq35OAdTyoGS0GhQ2EWcbr1sRf9kgNTz3kPCdq5jaFGspxw6TQ/rHtNMOow/dxfuxKzrqsSEJP
	RBPF3jkMtgeRUoNEP/0UkeBWD+ANLIQnmzyZwSQZUSLspflM+h4pMqvdWv4rh0gPg9pL7jtfmkN
	NwviSRgJp1yyWxeICptTAQXW18vWbQVk/YDkdW29WBkaKK8Pan0nGWFDJ6Msu+P5yVFK42HKStk
	BU/XHpKqp7eWuf9C95FXn88D0SGl+Vqy6+61H04CsvtD+NUucQuAazbmh5RqQg==
X-Received: by 2002:a05:6000:26c1:b0:4ed:3542:562c with SMTP id ffacd0b85a97d-4eef34a0905mr1191112f8f.3.1797667101512;
        Fri, 18 Dec 2026 23:58:21 -0800 (PST)
Received: from foxbook (bez169.neoplus.adsl.tpnet.pl. [83.28.37.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm212258f8f.21.2026.12.18.23.58.19
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 23:58:21 -0800 (PST)
Date: Sat, 19 Dec 2026 08:58:27 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>
Cc: superm1@kernel.org, philipp.plocke@delta4.net, acaringi@redhat.com,
 bhelgaas@google.com, gregkh@linuxfoundation.org, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, mathias.nyman@linux.intel.com,
 niklas.neronin@linux.intel.com, rishabh.jain1198@gmail.com,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261219085827.17a9423f.michal.pecio@gmail.com>
In-Reply-To: <20261218195629.18104-1-jearil@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
	<20261218153922.7c9ce73c.michal.pecio@gmail.com>
	<20261218193937.0d289b7b.michal.pecio@gmail.com>
	<20261218195629.18104-1-jearil@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 11:56:29 -0800, Colin Miller wrote:
> On Fri, 18 Dec 2026 19:39:37 +0100, Michal Pecio wrote:
> > [    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
> > [    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000  
> [...]
> > I have utterly no idea why 800 chipsets don't display this symptom,
> > until OS-owned is set and then they do.  
> 
> My 800 chipset controllers read exactly the same values as your
> ASMedia chips. I tested your set-on-suspend/clear-on-resume patch,
> and it looks like the bit does not have to stay set. Having it set
> across one S3 cycle is enough, and clearing it on resume does not
> undo the damage. Details below.

Hmm, OK, thanks for all the testing.

And by the way, are your webcams usable on ASM4242, does ASM4242
break if OS-owned is set?

And do you have the original problem which caused "always assert
xHCI OS ownership" to be written, namely failure to resume cleanly
and "xHC error in resume, USBSTS 0x411, Reinit" message when this
commit is reverted (or on old kernels that didn't have it)?

It would be genuinely unhappy if there are motherboards where no
OS-owned breaks resume and OS-owned breaks UVC. If it's the same UVC
bug that affects older ASMedia and Promontory chips, we could work
around it with something like:

https://lore.kernel.org/linux-usb/179750761244.7.16958346693573846025.1869202912@yasunobu.dev/

But I don't feel good about it, because OS-owned clearly has a side
effect of "breaking", "downgrading" or "reconfiguring" those chipsets
in some manner and full extent of damage isn't known.


Mario, any chance somebody at AMD could look what's going on here?

And if there is any simple tweak we could apply to older Promontory
chips like B350 (which has always had similar UVC symptoms unless
patched as above) that would be nice too.

Regards,
Michal

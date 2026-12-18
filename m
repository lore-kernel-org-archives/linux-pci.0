Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604757;
	b=0Uk+0QhFHATyhg8+mcQh4toia51M8+2KFRMMZun0NngwI/7Q95Y+rueGeXsRIJeOemp5
	 QLj1qjdy80c22AFytXslV6cbxE3OyaUnHlr9XWPKLoe82efnLlbQL77k3xndDf6v6vBjg
	 6DmcOlZy9gfJU2WiU1KVydv4p8cwVkjmfg8ZEURBp++3z9oPBBIAvg2yqRAJPI2u5xsZ2
	 nIwMmQlud3vkfm1pFbosCk1bb/ecdmJ1HPxTxraBVRKGxMmOigYZ/c3kL7Xw/SjnvzDxy
	 b99PwM5sF5GBBS03wKbl2v9qtxiql3BMHks6i8opbMkfQY+XBhMgx4ejTtNSp0SB36Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c7r4CP90tn0an55WsQUEyCCHSfhdJ1X4MT6brk5PWrM=;
	b=agSSyeG4ew4+V6jA/z2OsN1KZC5nzKth/ioamQz6GF/JL+/6TZ+3Xq7elYbdr6hvvQJA
	 betm/2ADaffxMkkPnNY63udwQfBVEhgkz6XKzhufwLQO6GBmfsDqONzWtJmAXvTMsiFE2
	 PpFum2QckbXYrJzy/Iq58plKTbP+I3eYgSkkrgey7Hh2FurDtVk2XKxYCfGZUUFjN81qb
	 4fXaIInWmn+Xpg3yqBqe+OcrAKwzq2t+tLeoV5kc1OKcZol1uCIN+zZLAUWI6gmdpC+YJ
	 ZjzXRAmU6aO4S+enwqFUEa6RUJJPO3i4FohYx6IT3lVCFAxDtyoK60XnTSe4lQTuPVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGZkhbdf;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFECA606A32F
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 14:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFECA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGZkhbdf
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so10562825e9.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 06:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604755; x=1798209555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7r4CP90tn0an55WsQUEyCCHSfhdJ1X4MT6brk5PWrM=;
        b=GGZkhbdfXsnuTNBIWDkKXY1erb+M7q6TyITWALQl+Q0pUV/vSNqCWAMb6iPkoj4Uca
         rUz5FbCQU2J1OGxOyopW1RfBdR+AxsxYqnJh9PCcm+9jNw4u9/dpAn/2EbggeQxsPu4Y
         9jnNBGAzpF3TT8kzDzYaVlVluD0+Gut3oTkDfFrgRVqzKGxMS2v5/ChCIduvoc87VIAD
         tlDTbDzXySVuFOwJZ3bg2PJX/Pho6J87DyluJzmek20n3y1lN84S8CFAT2QAWEFlmHC8
         b4zSlO6v+/QM9Y2PrRXQfl3nhXbLdym2GklYJ9xM2nsfn+Twjy9UbSYEtUbOqySu5sNd
         mKCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604755; x=1798209555;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7r4CP90tn0an55WsQUEyCCHSfhdJ1X4MT6brk5PWrM=;
        b=pxKEb2g2eOFcwYw0cbnYvCy4rv0CuHFUvQDOnDdHAmnv+2XpqcUZSA7CyXrp/KqA86
         pvg8y+Q3h+limKhKiFpGEU7S7d8CrJtJtFpyH4r5wSr7nM3cSWhqqI1wCoKVaNsLHZZp
         NOyNQadgaNGvfHJj3WBkVQAx6uThQ+r7E1U8Rg0Tg5NfN/3tKyYnYsfbMUpg/NmZL4V3
         XIR9GuE07XkfNviH4geDLTEKL6jna8P3fv/sZdgdMY+8cpeXAwQRElfJ/9E/qFW9nE4M
         o/f38Xmrm/qvCKE9btSLjMZRkae1B1eb/UuWpW/EqJOByVYZehct7UcNViSBO2vOPvF7
         BaqA==
X-Forwarded-Encrypted: i=1; AL+hErH6kD64ncIWvMxwjJk23dQnP1zxH15VeLZYLCKTOEhS8J2pO+vmeA/R0eWdsVZ7LE6ckoZhKyIfhSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7X8Z/QukDlcwzM1F7bjHFxqsCq5D/cRkvSXCykTnuccEGcyzj
	ygOwDZ1o935TmYlzSzwrspX5m3op1vfDYbmUKyeHXlIEIVJp4bMHiV7B
X-Gm-Gg: AZFdTZeNxwjVqG+Ib7y+OKh+YFISKFlsz8EpN/4X92Ab3e2yV6wF+JfSGr0BVfk+YO5
	pUd1h9hsEUqiTqCsUSl7iLpuHtszAYpXL4B7xSCJXNHpBugMRzWpX3A8VJ7IvFlDWEt+fg1ChdJ
	JvAZ7Jtjq/nG8Nvkcd2N7AKBGsgu/u9BiSoGMlBjYYdSgIiyxNKiBnl9W5d0+u7iyqhL8992hxG
	m8PDJofrq+F7kmkKpGRlaztUbmuNuauR2dnH4uKC3yOOT9zWI4v2ahN6mqZ7oTTyPN2MCHLk/6z
	F7dEF1wJaAMqPqGq5z+u/Xo1XtC9WTasV5mEXbFDfh5efJTHOroxDoPGsQnpGcvrvVUPiEbpQZ8
	XQ2ms72tuV6AcoePGixIVeyB0u7UO/lvd8ZOy773N6qDWGZ+mMaHtLdlqv7MvNQVn0GFYKTeVbm
	VIHnWI4nM8Hxycw8NDFCZdtaCAfdO/SARBF6e+EDYcOAQQarvu9vmrBJGRJ55GjpVuXf0a6sRYS
	jITiRgm4/4IMGDnUiZLz0bXWmf/oMCFNlBzdoZAlTYo+SR6/5t4q8Pw9Y1pLO1GCbu8lyKhHlQR
	7a6aDMNq3HanC+T/Y2N/Nfr7iVWFKgskDtquSw2xzilg2vY8Cqz26KXbCg==
X-Received: by 2002:a05:600c:8b32:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bda5f440f0mr41675125e9.7.1797604754770;
        Fri, 18 Dec 2026 06:39:14 -0800 (PST)
Received: from foxbook (bff8.neoplus.adsl.tpnet.pl. [83.28.43.8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm15139965e9.1.2026.12.18.06.39.13
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 06:39:14 -0800 (PST)
Date: Fri, 18 Dec 2026 15:39:22 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>
Cc: superm1@kernel.org, acaringi@redhat.com, bhelgaas@google.com,
 gregkh@linuxfoundation.org, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, mathias.nyman@linux.intel.com,
 niklas.neronin@linux.intel.com, philipp.plocke@delta4.net,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261218153922.7c9ce73c.michal.pecio@gmail.com>
In-Reply-To: <20261218014519.33726-1-jearil@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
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

On Thu, 17 Dec 2026 17:45:19 -0800, Colin Miller wrote:
> Before this comes back, here is a problem with it that isn't about
> shutdown: on AMD 800 Series chipset xHCI [1022:43fd], UVC webcams
> stop receiving any frames while the system is running. Reverting
> 5550405351199 on top of 7.3.9 fixes it, so a fix that only changes
> the shutdown path would leave this broken.

Hi,

This is absolutely bizarre, OS-owned bit was never supposed to have
any effect on transfers. Are these controllers functioning normally
except for USB 3.0 cameras?

If 5550405351199 has any effect on your system, it means that the bit
is initially clear and we set it. Could you check what happens if the
bit is cleared again after setting it during suspend? We want this bit
to be set *at least* during suspend on some AMD systems.

If possible, please try this alternative patch on top of the revert:
https://lore.kernel.org/linux-usb/20261217181101.62faeb4e.michal.pecio@gmail.com/

Will the cemare still work after a suspend cycle?

> The camera enumerates and VIDIOC_STREAMON succeeds, but VIDIOC_DQBUF
> keeps returning EAGAIN and no frame ever completes. With uvcvideo
> trace=0xc98, the driver selects alt setting 8, allocates 5 URBs of
> 32x9216 bytes, and then logs nothing else. dmesg fills with about
> 1000 lines per attempt (stock 7.3.9, Razer Kiyo Pro on 0e:00.0):
> 
>   xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068670 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
>   xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068680 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
>   xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe0686a0 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
> 
> The same happens with a Logitech BRIO on the second chipset
> controller, 10:00.0. Kiyo Pro: directly on a root port, 5000M.
> BRIO: behind two hubs, 5000M.

This looks like a known bug of ASMedia controllers, discussed here:
https://lore.kernel.org/linux-usb/179751008263.7.15277554674109182992.1869300770@yasunobu.dev/T/#m46b22cd10fd593d3389cac5536aaf18e15b45a53

I'm shocked that it would have anything to do with USBLEGSUP.

A quick test shows that clearing the bit on my ASM3142 and ASM3242
doesn't solve the problem (the bit is already set by BIOS). I will
later retest in an old machine whose BIOS lacks xHCI support.

> No boot logged "xHCI BIOS handoff failed", so HC BIOS Owned is
> presumably already clear at handoff here, as on Philipp's machine.
> I can't read USBLEGSUP/USBLEGCTLSTS from user space (lockdown under
> Secure Boot), but I can run a debug patch that prints them.

That could potentially be useful to know.

Has the BIOS enabled SMI on ownership request, or is it purely xHCI
chip firmware madness?

Did you see logs about quirk_usb_early_handoff taking long time?

> One more observation, which I can't attribute: on the revert kernel,
> the first Kiyo Pro capture after boot timed out on SET_CUR probe
> control (-110). About 30 seconds later 0e:00.0 died ("xHCI host
> controller not responding, assume dead"). After a PCI remove/rescan
> and re-plugging the camera, it worked as above and hasn't happened
> again. This camera is known for firmware hangs, so it may be
> unrelated.

ASMedia controllers are flakey like that, probably unrelated. But if
you still have a log of that glitch, please post it.

> During all of these runs the kernel was
> tainted (P, O) by the NVIDIA 620.85.02 module. I can retest untainted,
> or with a vanilla or mainline build, if that would help.

I sincerely *hope* that NVIDIA drivers would have no effect...

Regards,
Michal

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619172;
	b=SY6MZ5a9+Dcaowcb0LTPZo7kYmwO18nttdKo1IIYrjApxF94oSwzREdgnAjFwQfpRu/T
	 texJKP3lscDCG4BBJT8HobDRu/FTmgOCTFyypv1/cA0Pj79qM/396ZgeUG7N9MdNknbUE
	 /i1QyucWzk6Tn7xRFiJQNqEm9+k1YhTASUXa3cMlI7viq47PuscOnhqDB250Dj9Jmk3AX
	 YBYSgMhHgxKfti+kVnH24RheT6F4KI7LVTkai8UbnqHPzTpvAhoaGJq8dxrAjmh9nnWK3
	 MxMeT6k2MD9jR+TLNIZ8zlVNFCsCcuNgn2kHbLZ4tG2u3lCkNfdtnVpqwe3SCm2MxWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
	b=ej7wh7jv+SS9OGF0AuBpxWzMWUrOmtgxe+UJmljWiePhct3AkNfKBcBfFgM6pDM2rcmE
	 a+8SL+xEvBx0Ap1AwEd1v1mBan+n1Aq461N1z+m8hbQbRBVWeUisZpFaTwmbpeYX7wq0Z
	 cszgMHNeZ/x57QeR4I/t9+UKFXGGzXLsguc48a23ZfhFwmlHAtEqoXYTJd387xrRUUx+3
	 m+8skwS5vAcemb8RP+dlLsPlj6QVZeT/LeoXkqVydD2Kf1sxHo7o89P/NrSK3i8GntZk9
	 u9j5REvHExdpmBwMad1T1l/jAsORgjBybRmCD4YgboNYOJSdC5KAFfYNXRvN6btD3JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4QhDNBT;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB76606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 18:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB76606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4QhDNBT
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so19309075e9.2
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 10:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797619170; x=1798223970; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
        b=Y4QhDNBTCm3c/t6GTPPLiD/xi1Sk2ZsfnsQq5wj+Xk40yQ7TiFw9sd+PodWCZj2MH9
         NHCepRr3p33fv7WI2yUdUCv4C8bFF2fxG8C671/XvppBwBaun94otpCdMjujOHWGC6uX
         bE4+02UFuwRL9STZJF+uThMimeviJ929+1VSl6FYWMkiOzu2rs9baLLPB8D5p1aox50Y
         dg10N/kPBzsR3dPCOFeZzhznIGzVexueKhU6B7Ktm7XvffSu16xuFdU4iaGYVofAynwW
         6jg3pXOC+rAhqUQ/35nxEMGODbirVozuLLb2P2eI8Eeikv16KQc0VpKFWg5/qecylV+O
         oCkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619170; x=1798223970;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
        b=WZkQDBzQhanEoDXSIGAgrwAqoBrEclCH+WhxijAOS15acm6L+VeRfcCkXn6Zzpcnz2
         y9Cv5fuWxA3lEeiAINOZkIlxdaWut1p8QysgvlFPYnIlNbQZ9afMq5sN2SdiiEzltWm/
         K6dS5ZgA6rdCmejpQnSOOdZWi5X/xcMgDs5kiYG9OB3dK0HFCqKN8EySoSvqbKRIjBv1
         4XSjkb9PqLCUXZbDuKEsT4cBDwUl899MAc5leXAceCFHCHQ/AsNyQAa0U0g1pXemjha0
         umdXfc58zFMXWQCrajhomH7f0+2IHUVuio423pOcY1VOVCEg82xRni+s/x70Qwmupl1G
         84sg==
X-Forwarded-Encrypted: i=1; AL+hErH3+gHj9g/+rRXPII7ggYHL+nHXVDQlkEipX1Ug36H2yOb9LKEqoKXTySzOmYcYv1n0f81wJImeg3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl77TJGPj1+us/NbqqL0087Qd+a1J9H60xic/cpb5E2vchIIYR
	OeQ3R4C6ywKS4cKzBDM5LHt4/uplwuaCdiIU3gy/JYS2vCjkOBsU2VmO
X-Gm-Gg: AZFdTZfkbb9oubRqi44EDRo5QeorOI0HnuJK+5EmzI+lkAWLk4rW60YApZhhn2WLxKR
	Uj+4wjFJF2bhGDe2vYcnSCale1qijShB+AFMrPYvr9tI8sC6CftsYugIRvbXkRZYVZjtm/WZ4gB
	yrNW3CEzdSJA1pUTukNjcJ1CuP7m16XzjX1jWDvp2qQgYl3jCSxJPs5VA5AUrW19hhtk/XuAqyX
	iRAEFyLJMSp957wX2+KmEAj7NVfJEZtTsAxH0r+INy9c/TcxhIiPi/PVf2u8OFhCTVh/E0xaM8x
	QUZ50zPVPw9hchgXDynBSwO+DhPeDt9LFtFIBFdQcNkkPHtU+IY27y04tUBPxvobYkBTTypt7AK
	UNPxnXbLeeJkqtf0h7c+50XWW8n1aFYbvfmlznAIHp/bzWAWcg8UNf3Fy2BMLyYWN8AKN6oQvgx
	Z69XL5Q7kNONeDi7Ug598oyBzrppTqcSJXNfWVJlw72Xiz5+MKOD8u+9P4zbSESTDoI5QMF+wdJ
	vQYv8JEDt0CTZ3mtyJ+w7JXb3IMi9IumdbXtVpK/slB+ovW+RSU4RC4JTcE2SU8WdAyxMghWSgm
	wrnflN0EUhuleAZSrHd7YqL2xHVKLcpeGjdAgsDDOBgTeV+MKYs+goEGHoo1YX/cQrRKLswY2H3
	YRtuqWBNS
X-Received: by 2002:a05:600c:4e90:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bda5f671femr56014005e9.25.1797619169760;
        Fri, 18 Dec 2026 10:39:29 -0800 (PST)
Received: from foxbook (bfi219.neoplus.adsl.tpnet.pl. [83.28.46.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b75d5sm11124535e9.9.2026.12.18.10.39.28
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 10:39:29 -0800 (PST)
Date: Fri, 18 Dec 2026 19:39:37 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>, superm1@kernel.org,
 philipp.plocke@delta4.net
Cc: acaringi@redhat.com, bhelgaas@google.com, gregkh@linuxfoundation.org,
 linux-pci@vger.kernel.org, linux-usb@vger.kernel.org,
 mathias.nyman@linux.intel.com, niklas.neronin@linux.intel.com,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261218193937.0d289b7b.michal.pecio@gmail.com>
In-Reply-To: <20261218153922.7c9ce73c.michal.pecio@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
	<20261218153922.7c9ce73c.michal.pecio@gmail.com>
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

On Fri, 18 Dec 2026 15:39:22 +0100, Michal Pecio wrote:
> This looks like a known bug of ASMedia controllers, discussed here:
> https://lore.kernel.org/linux-usb/179751008263.7.15277554674109182992.1869300770@yasunobu.dev/T/#m46b22cd10fd593d3389cac5536aaf18e15b45a53
> 
> I'm shocked that it would have anything to do with USBLEGSUP.
> 
> A quick test shows that clearing the bit on my ASM3142 and ASM3242
> doesn't solve the problem (the bit is already set by BIOS). I will
> later retest in an old machine whose BIOS lacks xHCI support.

Done. Test patch and resulting dmesg:

diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index 6a40d3ab43b5..23b84176c631 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1194,6 +1194,11 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
                goto iounmap;
        }
        val = readl(base + ext_cap_offset);
+       dev_info(&pdev->dev, "USBLEGSUP %08x\n", val);
+       val = readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
+       dev_info(&pdev->dev, "USBLEGCTLSTS %08x\n", val);
+
+       goto hc_init;
 
        /* Auto handoff never worked for these devices. Force it and continue */
        if ((pdev->vendor == PCI_VENDOR_ID_TI &&

[    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
[    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000

Both ASM3142 and ASM3242 still fail, and obviously I couldn't test
the B350 chipset there, which also has this bug.

I have utterly no idea why 800 chipsets don't display this symptom,
until OS-owned is set and then they do.

Regards,
Michal

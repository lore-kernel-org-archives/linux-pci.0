Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527455;
	b=Vm62RtC+OWjq2LcfQ3sSmHjTwYlnekET4+42TR5ssyk4/y7Ebb6MgRHrWG/lfqb/iGY0
	 QTeoFLNiJb50h8erulN9/2ANi3wHozlL5HpUJgyLOJJYRkrg8EyORtaKCjivLeAhj7LqH
	 NG4SHZSXYwRkoOmYEytsVvZT5+xzsZmQHkaBm8Z4WD/yoWyZVULQ9S8x13LNwCZiG5s4Z
	 dKrlplczSED5RtxwrjRDRdmx9swSbnuP+6nLAIv8jj7WwuQUlMJ8X6R5+JryfWzvUHDow
	 2527qScRSSB0FBoSU0emcI5qyvJCA+g/q63fB0YojxQlF581Pi0tPv38rPLHFLmUr8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gRHX4AzwAiRE+McCG4SYaL+Tpz5nZxt3TpIJ8JCY92U=;
	b=QW8UtnGT/x2dXak7eFh1sYzMCSeXGldWnokrzp9iGHZts6RVME5iCCmOI2pUDcMhIyCN
	 IJZLQUTdFDfIneB4jrNfiKD4iXfWNOUn1oDClpkw64EWH7zfFcCz6UCgnar2JWLKxbzQx
	 2uDR4N9tFDK6wXqdiBCL5A/Xx2MCAOTPv9PXmKFHAda5jdTa5XUZhxKguF8GgX41R0K1V
	 1xrX5xps/DsvkaI/myUXuTkEYhxF47O4cXrxvY1nC6Nk7edxpZIlqYjz/kS12NlBI9kAh
	 pfZbP0E23OHN/MnYW1TYxO/u6R5qHadtDsMhHOi9ekznDu4bqAzKzGLH1aEhjvj2SiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmxsnk+m;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3D1606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 17:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A3D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmxsnk+m
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso585495f8f.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 09:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527454; x=1798132254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gRHX4AzwAiRE+McCG4SYaL+Tpz5nZxt3TpIJ8JCY92U=;
        b=hmxsnk+mxSxsO+3roYfTE7yJe4gZCtNAejZpRYqRjhbZYNzdf/DCo5VjExwVmE1thL
         KVoU48mIrRESKfdwWLNIPqFEH2hLUa/uKR7WO8lGmBlu9VVb5GQaswCvRmPpNsOWkwde
         4Cxhjkmv4VbRqO2KcBwDtbjiv9avKA/YiuGblrMG5UqPz746kyeNvCxjHQ7PC5tXrx85
         asZzzC2KrX7r/qaOLMcF83I7KKy3J8Z2kNtjX91XshGWx+YW15MAqj1KDvBDTv+lpK6k
         k4OfFQlFIROpuJ1eJQBidAgltPnlIX4JWTjZVAopQNxhsnFbQg2uXUXY4jdpwZeSx76p
         WOzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527454; x=1798132254;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRHX4AzwAiRE+McCG4SYaL+Tpz5nZxt3TpIJ8JCY92U=;
        b=ANd+ifoF5r39FHzgjZfV5wf+V2wssC06PTvAl1pSAeM51/kq/HBGz+QZMndGuWL7FT
         jcJp9uzsvATr2x6nvABbodk95IeNnZ0WbSEHE+CcV7hHGs/WCzSvs6Yd2Fn8xphpApXl
         /aTQDBKifBspE9oeol6wcZHdXQJgs9hgSwGqVILkebehwKkXyLOIvlSLfVp15G2apYEa
         N7oZ5TCWMxm9qSFbgLOl/pZ+MpC1XZ+UQCkn48XLLLzC9VieiIb/NfYKqQlNRyPP9pkf
         VAj6zugD3gTxvMk9X0mbaM7RYh/xbviYVw0133v+rylCCHcAUgFqqd4mnQxyNKelELyi
         fr1w==
X-Forwarded-Encrypted: i=1; AL+hErFYVS4TLF+RTThRwaGiIfg3dA27embV1eyY7byCSprxN8xoLZD6t5036r9bBcDJ+xL+ESXgUqak96k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0LTvKuGh/WEo5ep022y13NhqqnvKSh0+JypKXbaB6NgZ5wwu0
	HkXd251Qis5nBz1HW5hO/YDHYmrEXIwFICT1xKCLnwThcsm+Z/R99Y4s
X-Gm-Gg: AZFdTZfKcl4/KgkWKNN4rudBbgYbUqIJfabCcAMx1JkW2/QAZwkn6xZfKZslhZvTbqQ
	Vq5px5hRMu11odbbPK3zoNR3znbnauAm0FyrsAO9lZbAiNiy4X7ur6sRmtbp/WemLbdc1BAIuz2
	tBylx9jiwLN4R8P0EmDxIpebzX108AqXn2kYn350qxTBXxr/ilyUnkaGFmxrMYqbF8qRxR2Ehg2
	W0zTetZS0oIc+sUSO25PqUWC8skpzfmepG23PL5QxLAMNdbiiDqRhxQjsLMyJTIw5WrmCdz7y2l
	krk6la8cxy/sdROq19eNqwEzjd/q2EDXCXUko7sOia8vHRu46BYtHcvz3Pk+Zciv6WXGgg1eaN/
	7yz8PFQhxzBn+z0x/ZBOgbi7Jeb7TcC1E9rZzoYvLPJxH0+PNjHBLGAW7KTPAxIJGwtPNkX8TxB
	mT7wCdk6e87IZgbtLV1uQwgVd2DoZY/u3c3CGSqKXwHahmpXNvQqiq3yN7/X4AzRARJE24cm/1g
	D/55ssq3rivHYB9JW2jKugZtLXQWWnFJj55hImUz4kAAeDRS0XthoLzQcJ20XYa/33Uzq1SiLiO
	69m9JoMQbOOKQK5hqz9UItBVDrzsTOdVqOBlKqud+G/0/Etab/appBfOtVs8qQ==
X-Received: by 2002:a05:600c:3f0b:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd9e0efa5amr38280995e9.10.1797527453775;
        Thu, 17 Dec 2026 09:10:53 -0800 (PST)
Received: from foxbook (bgt136.neoplus.adsl.tpnet.pl. [83.28.83.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm2979835e9.5.2026.12.17.09.10.52
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 17 Dec 2026 09:10:53 -0800 (PST)
Date: Thu, 17 Dec 2026 18:11:01 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Philipp Plocke <philipp.plocke@delta4.net>
Cc: Mario Limonciello <superm1@kernel.org>, "Neronin, Niklas"
 <niklas.neronin@linux.intel.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Mathias Nyman <mathias.nyman@linux.intel.com>, Augusto Caringi
 <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, gregkh@linuxfoundation.org, "open list:PCI
 SUBSYSTEM" <linux-pci@vger.kernel.org>
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261217181101.62faeb4e.michal.pecio@gmail.com>
In-Reply-To: <62c4fc91-c104-4e30-9342-18ae4f9b916e@delta4.net>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
	<20261211194613.1558106-1-acaringi@redhat.com>
	<e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
	<4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
	<01d8b575-51d8-4783-b5bb-27a5e40422c8@kernel.org>
	<32b7eebd-df52-42d3-9edd-c01ced6ad5ea@delta4.net>
	<45971b55-6e2f-4f9c-9abd-d3911777fa76@kernel.org>
	<b423eeb5-c8c4-4c48-806f-29b5a2a5a76d@delta4.net>
	<83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
	<c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
	<5163ddbe-9578-410f-b187-a2a4e8ee8ff2@linux.intel.com>
	<eabf6d9b-4c77-4562-909a-86bba1cc41a3@delta4.net>
	<cb2bc04d-0536-4569-86d9-7b985e87c64b@linux.intel.com>
	<20261217122801.636af6bb.michal.pecio@gmail.com>
	<600c561f-74e9-45b6-a085-4a5e372b8fb0@kernel.org>
	<62c4fc91-c104-4e30-9342-18ae4f9b916e@delta4.net>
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

On Thu, 17 Dec 2026 16:42:38 +0100, Philipp Plocke wrote:
> - Michal's idea (set OS owned in the handoff, then immediately write
>    the original USBLEGSUP byte 3 back): 2 of 2 clean power-offs, the
>    machine stayed off until woken via WOL. Reboot is normal.

In such case we could try setting the bit on suspend and clearing it
on resume, so that it is set during suspend (the only time anyone ever
needed it to be set) and then definitely clear during shutdown.

At least that's the idea - we don't know how long before shutdown the
bit needs to be cleared to avoid this bug.

And since we are only setting the bit long after SMI handlers have
been disabled, perhaps this would also avoid those boot lockups. If
anyone would like to experiment, see patch below. Revert the original
xHCI ownership patch, apply the new patch, run a few suspend to RAM
cycles, see if anything "interesting" happens.

> - Debian 6.12.122, unbind 01:00.0 from xhci_hcd, rebind after 10 s,
>    wait more than 10 minutes, then poweroff: 2 of 2 warm reboots.

What's the runtime PM state of this controller when bound and unbound?
Maybe this is somehow related to runtime PM, as Mario suggests.

  cat /sys/bus/pci/devices/0000\:01\:00.0/power/control

> Niklas' patch, shutdown output for 06:00.4 and 06:00.3, the same in
> every run:
> 
>    Before: USBLEGSUP 01000401 USBLEGCTLSTS c0000000
>    After:  USBLEGSUP 00000401 USBLEGCTLSTS 00000000

The BIOS hasn't enabled any SMIs on these chips.

> The lines for 01:00.0 never reached netconsole, the network
> interface was already shut down by then. I'll try to capture them
> from the screen in the next round.

This is easier if you run this after printing the message:

  for (int i = 0; i < 1000; i++)
      udelay(1000);

(the loop is because very long udelays don't work IME)

Regards,
Michal

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 2bc9f71effb6..26b983625b35 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1069,6 +1069,21 @@ int xhci_suspend(struct xhci_hcd *xhci, bool do_wakeup)
 				__func__);
 	}
 
+	void __iomem *base = &xhci->cap_regs->hc_capbase;
+	int ext_cap_offset = xhci_find_next_ext_cap(base, 0, XHCI_EXT_CAPS_LEGACY);
+	if (ext_cap_offset) {
+		int val;
+
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "suspend USBLEGSUP %08x\n", val);
+		if (!(val & XHCI_HC_OS_OWNED)) {
+			writel(val | XHCI_HC_OS_OWNED, base + ext_cap_offset);
+			val = readl(base + ext_cap_offset);
+			xhci_info(xhci, "suspend USBLEGSUP %08x\n", val);
+			xhci->suspend_os_owned = 1;
+		}
+	}
+
 	return 0;
 
 handshake_error:
@@ -1099,6 +1114,18 @@ int xhci_resume(struct xhci_hcd *xhci, bool power_lost, bool is_auto_resume)
 	if (!hcd->state)
 		return 0;
 
+	void __iomem *base = &xhci->cap_regs->hc_capbase;
+	int ext_cap_offset = xhci_find_next_ext_cap(base, 0, XHCI_EXT_CAPS_LEGACY);
+	if (ext_cap_offset && xhci->suspend_os_owned) {
+		int val;
+
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "resume USBLEGSUP %08x\n", val);
+		writel(val & ~XHCI_HC_OS_OWNED, base + ext_cap_offset);
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "resume USBLEGSUP %08x\n", val);
+	}
+
 	/* Wait a bit if either of the roothubs need to settle from the
 	 * transition into bus suspend.
 	 */
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index cb5842536068..a1e6d3800089 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1673,6 +1673,7 @@ struct xhci_hcd {
 	struct timer_list	comp_mode_recovery_timer;
 	u32			port_status_u0;
 	u16			test_mode;
+	bool			suspend_os_owned;
 /* Compliance Mode Timer Triggered every 2 seconds */
 #define COMP_MODE_RCVRY_MSECS 2000
 

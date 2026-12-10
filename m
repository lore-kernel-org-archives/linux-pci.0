Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894824;
	b=0DeL1Fyj/3K9odcAEyGnwkBxy6XNNlIV8R1deZ4DT1AukDR3R7/Q9s0jkO49Eh0rvKiA
	 zgX5iDm6B8MgvfX3frwGxqQyVNzUkIDWF0QkHpRkZcE2Wc9OC76CPJWSOWv7IvhuiqzSZ
	 mgihuA04iGsNwKxCEmjx44MfMtiND3xyHcOW+/as2yPlW0SWgfi6bL0n6Ag7YxhOXkFNU
	 2TvJp/AVhy/iEgnKF8QL0QdoyHMs29DP1GdTNRAZ64pcUmc693mCkXZTRrjk52D1cuS4F
	 5biAYa8/l//TFzX5Ie+xFFxoA5aAudat7pE+Cy4eUntpMNIY5SKjtQOn9UINz5G7hvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WVuJC+goAwwLRDsPeJ31BGxe1ewW3vBc3dQtRgkQS5U=;
	b=5ck8kcB6ZCo6j5x7rmHayxraFkKN4UmjxLMzw3p8UQK8ukHRDpoIz824odHEQKq7QXJT
	 nEUcU8deqMYy92exrk3wgOo0mkp3l0j/sgCq/aw53Ugli1njU5BJT0wThbt6r6Ji4R5/y
	 Pbl4kBz4k+7O/bzr9SEGiRudVqgsHGKXLLHsCFm/Wzcc+kXfolVbhdWriepXSHktzRyxS
	 hfNJd7Q0SKzHAgdltps1qEknza3hNZ2Mn6hlP6L11H7NYwDSq7yWhcRdV87TEw1PVqZWQ
	 OkCHrlwRuqOMJON8WagwfrQv+TriUuOhqX+Sxw/8/K+yH8VYpyabEQKnsgPJ20hi3LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W29nUf0p;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F15F606A31D
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 09:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F15F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W29nUf0p
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so4225585e9.3
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 01:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894822; x=1797499622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WVuJC+goAwwLRDsPeJ31BGxe1ewW3vBc3dQtRgkQS5U=;
        b=W29nUf0piftlVLDO9F2ZBzxEDxgD/vLGyZdmyVX1EV4FY/LbE1A093WWuQb47mEpY3
         knFqG2oVrg5xKtfzgWjBHN4UZmvaKE03tZO22AcTUxM9gBglOA2+PlRsnxSp/4ieSi0Z
         Dbc2SNq1F8t4xZZxaX1i3/UYBrv5AzOSGVKjJVLG6bl5Ik+YYOTU+yyJRvW5BI2uQ9CE
         fE1OphgO9xkId610EwZkXkBZW6lZzefF5b93iBOjwUOJjETbAmzBup8dEJDKBXCden7d
         T/Key6ZG7VfPDIVhj8UEZutVbNt+EWzIyb0Pcb0P1cZCVZkBi2EQJsrYnIfO8e3OrEBZ
         6Dlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894822; x=1797499622;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WVuJC+goAwwLRDsPeJ31BGxe1ewW3vBc3dQtRgkQS5U=;
        b=nAUspOWJ8BGbrUn4uVo6o2tjY600TnVMnKyfxPzJ+q9dHoWH4X+TXd/VjXANiGI3Tn
         nqqEvKDq/QfQ8nfM4tygzMiQZUa00Qb+ywd/t14JE+F47Ecvv2HH3VJ+23PJtW18dZBa
         X13/T0PFjpycGrprSEzHbQSc9F1BSniaZr8oHK/vU/iXKU0wq/Q69Wb1GXzMA4D+Sq3h
         qhzxTbSt2OS6g+qqkyWhN2ZU3VOWYjCEPpGBKcRClSdKlM/IfdMlCtmKXcuud4dbPqIh
         kJ9ljoepXxcq7+WD0bmQKxqC0WgNkddP+JeABQ38K+XN4R/WEAkedYDDdtjSnBRjirID
         rFfA==
X-Forwarded-Encrypted: i=1; AL+hErFbe8yg1tNm49ycXjLUdM45sh7hqpF/R7myPrpz2UGRmC1kktWoXZel5vhK+lCyz4DM/lna+X8Kk9s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ps1P5Z/mwLC/9dMu+Y3j4hjNpy3C3X20aihPXMmqY+x7S/r+M
	mwLizoPTTcXGTS7tOGEfWJxeOxgnGCG6EhlFdX8xzqYU/RAdDM38fkkS
X-Gm-Gg: AZFdTZcqPA5Wm7yBisYuzMuHnDbftnkPGgx30VdFtqytoRFafIzw6u/XqaQ2PEHRl5K
	TwWRZxZou+vL8sG4kd6wA6Xglq3FaTOdNnYpXg0re/lo0n7hrf8Xutt1YRL0VFTInzMdC9XwvTn
	OewAseKEhAbX00FUCZS753THfcAQUmjT+hZm0+Wr4OJ+f/Omth0Kyjf6iRHYglU2877zFqiyCpn
	Iba71WgoqHTCxSV3XetZtnLPUL6kRFnQ3c0m5sK6kk3QbKyyaaCRt1GSRt8KVpaxektgaBRQVUP
	IcDfPhrLSRh+Kux0UkpzbpLQ8Fot0bHWNZSl0QHlQkPsDrtAh05dM9qYa+zL/8aEzJBLLIk4gyh
	+4uyBm2T3DtmdebqOD1Ugr5L10u9DC3qHWvPoy9ltpvPd87LLZF6rWJ+Ua6GmAoc4bBMa8inEca
	ePRgwgatoNAhkR04SK1VV4elbnkKF+fRHsHz6dNG4k42iLd/whAk+adbplktS421SBlNRV3hDZW
	Qw/aL/NK1Le/Uuqnyx680eH3FgpVYiwwtwE0iVVNA2joQtCJgiu9eCGxVQlP1x16/nqMNIqjb/X
	MVgcbWNiP98bOCh8ceS5ehCJCtjqR7aIoKiObBLjew==
X-Received: by 2002:a05:600c:e546:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc0ed409edmr73855515e9.19.1796894821838;
        Thu, 10 Dec 2026 01:27:01 -0800 (PST)
Received: from foxbook (bfk173.neoplus.adsl.tpnet.pl. [83.28.48.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1bcad1b3sm36280115e9.14.2026.12.10.01.27.00
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 10 Dec 2026 01:27:01 -0800 (PST)
Date: Thu, 10 Dec 2026 10:27:01 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mathias Nyman <mathias.nyman@linux.intel.com>
Cc: Mathias Nyman <mathias.nyman@intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Paul Menzel <pmenzel@molgen.mpg.de>, Wen
 Xiong <wenxiong@linux.ibm.com>, linux-usb@vger.kernel.org,
 linux-pci@vger.kernel.org
Subject: Re: [RFC PATCH] usb: pci-quirks: Reset stubborn xHCI controllers
Message-ID: <20261210102701.7dd84d47.michal.pecio@gmail.com>
In-Reply-To: <ac1dba6a-c321-43c7-8610-9153ee01a2ff@linux.intel.com>
References: <20261203194530.5d382b9e.michal.pecio@gmail.com>
	<ac1dba6a-c321-43c7-8610-9153ee01a2ff@linux.intel.com>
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

On Wed, 9 Dec 2026 14:31:00 +0200, Mathias Nyman wrote:
> Does a host controller reset (write xHC HCRST bit) work here instead
> of pci_reset_function(pdev)?

Interesting, this does work for me, even though it's out of spec.

It's also something that could be added to xhci_shutdown() without
worrying about device locking (I never managed to do PCI reset from
there without triggering some PCI warnings or hanging forever).

Any comments from those who reported kexec issues? Patch below should
work, altough it acts after kexec, not before.

> pci_reset_function() feels like a big sledgehammer. It may undo xHC
> firmware loading done by BIOS, or clear out any of the previous xHC
> quirks done here in pci-quirks.c

That's true, though on the other hand leaving the chip running out of
control isn't productive anyway.

> If nothing else helps then I guess pci_reset_function() is the way
> to go, but it should be limited to the TUSB7340 host only.
> 
> There is already a quirk for PCI_DEVICE_ID_TI_TUSB73X0 in this
> function as it has issues with the BIOS->OS handover bits, so
> something is off with this host.

My first thought was that the patch author's BIOS was broken and timed
out with *every* chip (the patch added two IDs at once). Another
possibility is that the BIOS waited too long for TUSB7340 to halt and
that's why the handoff timed out, but then I still can't explain why
uPD720201 has been quirked at the same time. Nobody else seems to have
complained about NEC or Renesas chips and they are quite popular.

And AFAIK PCIe cards can't raise SMIs, so not sure how this stuff is
supposed to work at all. My BIOS marks all HCs as OS-owned (but leaves
them running), except for the one integrated in the CPU, where handoff
works properly.

Regards,
Michal

---
 drivers/usb/host/pci-quirks.c    | 12 ++++++++++--
 drivers/usb/host/xhci-ext-caps.h |  2 ++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index 1dbfd697a582..e197d8744e7f 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1253,10 +1253,18 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
 	timeout = handshake(op_reg_base + XHCI_STS_OFFSET, XHCI_STS_HALT, 1,
 			XHCI_MAX_HALT_USEC, 125);
 	if (timeout) {
-		val = readl(op_reg_base + XHCI_STS_OFFSET);
 		dev_warn(&pdev->dev,
 			 "xHCI HW did not halt within %d usec status = 0x%x\n",
-			 XHCI_MAX_HALT_USEC, val);
+			 XHCI_MAX_HALT_USEC, readl(op_reg_base + XHCI_STS_OFFSET));
+
+		/* Try harder; some HCs respond to reset even if not halted */
+		val |= XHCI_CMD_HCRST;
+		writel(val, op_reg_base + XHCI_CMD_OFFSET);
+
+		timeout = handshake(op_reg_base + XHCI_STS_OFFSET, XHCI_STS_HALT, 1,
+				XHCI_MAX_HALT_USEC, 125);
+
+		dev_warn(&pdev->dev, "xHCI reset, status %d\n", timeout);
 	}
 
 iounmap:
diff --git a/drivers/usb/host/xhci-ext-caps.h b/drivers/usb/host/xhci-ext-caps.h
index 67ecf7320c62..6340dc622cb5 100644
--- a/drivers/usb/host/xhci-ext-caps.h
+++ b/drivers/usb/host/xhci-ext-caps.h
@@ -72,6 +72,8 @@
 /* command register values to disable interrupts and halt the HC */
 /* start/stop HC execution - do not write unless HC is halted*/
 #define XHCI_CMD_RUN		(1 << 0)
+/* xHCI state reset, HC should be hatled first */
+#define XHCI_CMD_HCRST		(1 << 1)
 /* Event Interrupt Enable - get irq when EINT bit is set in USBSTS register */
 #define XHCI_CMD_EIE		(1 << 2)
 /* Host System Error Interrupt Enable - get irq when HSEIE bit set in USBSTS */
-- 
2.48.1

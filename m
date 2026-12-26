Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245151;
	b=CFB77dKJmGH/S9wM540hYp7NLXiTC47868kK2SpfRunGJ40bbR/hN8GvuNEgqGZv6iM7
	 C9O764Sl6qvFkVgirSmew8l3x/jQx4LWoDLEx3oR3c6FjN73h7pXFn2IBoS9ZUsSs0kvh
	 2VOy/772hHr2jHbVzpAgwNboJWA1Z6uvPnKt7St1NI1+SopAWDVawBU3p0iv5bacx0s/G
	 /QkqozrkOm2TOuFZ/ocbB36bZlqyOn5TsezhsShRCl/wg4qm+BPSVXUgbdyzAMaQ6Xq/+
	 ON/D5N5bMWihCjaoy1d2kKeoSRr7mrg2SYdsLq3LMNmErqUIaHKlTnemmN/Ngf0MaNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gj6SeFKbSAaoTZ+I/0d+nMPsG1Jib210mvFA2LlaqMA=;
	b=hPZJORn1Pg8XU+rSluqbCAhpSFKLGpgLJLisp+g9+qlYBN6+0AG1BJywqY8QwsyE2Hw+
	 TcM/UUclCcmwVd8iK6jsMy1vXSNxcrGF1stlGswisTPAV3V64RRNOs+X2MEyHFjbPvhHx
	 CwvsrqeNmn/JXWSja2BcjnbCNH0NZg2N/qZCmMssRjE/qcBg9aCddqVSqbI9nCiYhHLJr
	 OSwPA9xyOzH2bnisOKwnCuVhaGHauE6ksPYs1zOF1oPomFRDR8QCgswYbUKZfXfZDLDsP
	 tLdADB5SRGSvG104MZhJ69Z7NfiYN0DIBzPZpwZzrgTV04oXWEG21Awt5NoCIeU/UAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjYoYNWi;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AA8606A31A
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 00:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2AA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjYoYNWi
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56c8410f28so718014866b.0
        for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 16:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245149; x=1798849949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gj6SeFKbSAaoTZ+I/0d+nMPsG1Jib210mvFA2LlaqMA=;
        b=VjYoYNWiWWNYxzcIaSM2ZkvVGZSsK4CvVOVJEOFdYg+i736hJUAnAWg04HJavFJbmC
         aK/+7jKmhW2E2+34sYRkXI6a2qGYESoiqw3x/aSA8va6VgRfm+pssGY0Wl0pmqld4FKU
         +zCF3HDFSiMuleO4rz6rJraHRiA/zHKz8ZAu1j0ZitFdkJ3/B0vyXPa/9EfK3rd1IbVZ
         3NEqk1CMojR/LGZYFMHEBfAAsMMESxlZBtCLZYecygAfG1259vrIjitKJIxdniB2AU54
         nnDgDrgIzvvzGjzXmFZ30mcz2jTzcD8Ql3At9/fJSEN9JQVNTrh/ppc3AcLCV7GfXK4k
         iHMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245149; x=1798849949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gj6SeFKbSAaoTZ+I/0d+nMPsG1Jib210mvFA2LlaqMA=;
        b=LREhlb849p3tGEKUmjWJVWZGGboOTFxYaYNd7HrFrK8i3qpwDHtz8IXkB9ukF+vR8y
         xr6tmyUVrHM3q3SyRtQoxCeWB3c1pHRKj3X6KBAqtXgWEFDEsY1w5e1TFZD9GJ71MXSa
         CZ4gT1HVwehJw+SNdCJxqzUoe5ciquCtGLfNIyffRNFFvT80iSUITSQWgqdxOKrBNEzN
         y1QTgL2waYbCGpeGYTYq+DJKA2HBOOe6XVeGrpzM8xvQwRhN4Q1DrMd2wiU3/DztNkBU
         Kj3ynBr3dD44Nn1Ypt4E4pGU0UqGMgmnz/F2YFVg0e6//cnVaeyD+wJ6MuvF7hO743H9
         Nkvw==
X-Forwarded-Encrypted: i=1; AL+hErGL5gS+IQF18uV5DZR4Bkj/9sskQjksFBVqP1k9Yzv6p0WC2MEuXrnUD14ZaoVSujdCigkmW4dpLmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm9qK+FY8KavdQ5HNhVxkhiUPISHLekw/SWjNl9ttljMozy8Kb
	u6njcuFonoEgK+wHaJlqT1hAGDHcWTQQ010ZWYdaKLw6vvhU+C4PEDH3
X-Gm-Gg: AZFdTZcth2DtV9b2W01ErbcluGg3knshIkD7Z1sQlm3c1wYhdNPtgb5/uW7BrRuDaYJ
	TFAt4ZILAO0zsostfzxi0KHTUjfW2WhuMGLWniTVXoAxMz2IS2fGBr+SGPcseaW2YE1Fm4Cbn3M
	um5O7nGxQ6C2+BijKb2j+2Q1tQLVXHkFQ6FddPyEe0HpOVczHaMKj0Ky52Nzc02GHgW333SU/jc
	1MKK8vMOAlqDsPBogpMHILKRidSkBrN1WvCxSyChLFLQp0aRInBarA9vyxjx8fQppWoBqdguw0d
	NOMsm+e2izIACkzxFry55/2T8nlRLrznDFMqxJDYeT6//n2SfDzLlk0yZlrvQnNIgZOVZhdUzVL
	zlpg6LUTVXpAazxPRaMIMguFpPpWDIhA/LkRj+zorLxRccHRGomZfHHzyoU7pMKNhb5rfY8dhbk
	HJeL738XHlZ1FWFftfRX97bYuROBSpygxl03NmeGdE/3oxX6UdgwwsYvXoSYr2/xiStbujGUZGI
	SC+CLMzIv47Y3kpIV9jYN6r9s2HEbi1bgz8sa/ZfRiffqWBjWab0fwS3ZCOojOVyTSD+tfdLqDs
	/baxRUHEqS9ccJiAw0KgqECHIquLK7oLjUKzI3E5kaMJmOV3LgASLkezxunqS6/jFg50sYjrEdM
	K
X-Received: by 2002:a17:907:d0b:b0:c56:387:ad01 with SMTP id a640c23a62f3a-c59e12bf5e1mr834379066b.12.1798245149024;
        Fri, 25 Dec 2026 16:32:29 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm3414853a12.10.2026.12.25.16.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:32:28 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Jim Quinlan <jim2101024@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Anatoliy Shulika <shulikaa@icloud.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-pci@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 0/2] PCI: brcmstb: Make DMA and MSIs work on BCM4908
Date: Sat, 26 Dec 2026 01:32:24 +0100
Message-ID: <20261226003226.2560732-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The driver has supported BCM4908 since commit 0cdfaceb9889 ("PCI: brcmstb:
support BCM4908 with external PERST# signal controller"). The link comes
up and the card behind it is found, but the card cannot use DMA and its
MSIs do not reach the CPU. Each of the two patches fixes one of these.

Jim, patch 1 changes the same condition as patch 13 of your series [1].
Your patch writes the UBUS remap registers only for the SoCs that use
brcm_pcie_get_ib_wins(). BCM4908 does not use it there, so it would have
to be added. I can rebase on your next version.

Tested on a TP-Link Archer AX6000 v1, which has a BCM43684 Wi-Fi card on
two of its three PCIe cores:

- Without the patches, the firmware of the cards does not answer the
  driver. The MSI of each card is latched in the MSI block and pending in
  CPU_INTR1, where it is masked.
- With patch 1 only, there is still no interrupt.
- With patch 2 only, the interrupts arrive, but the firmware reads
  0xdeaddead instead of the messages of the driver. Of three such runs,
  two ended in a reboot. The console of one of them shows a synchronous
  external abort when brcmfmac reads the memory of the card after the
  failed start.
- With both patches, both cards start within a second, a scan on the
  2.4 GHz card works and the interrupt counters go up. Unloading and
  loading the PCIe driver works, too.

These runs used the current MAX_BURST_SIZE of 2, which patch 11 of the
same series calls illegal on this chip. With 0, as in that patch, both
cards start and the scan works, too.

The test kernel was OpenWrt's 6.18.67 with my PCIe nodes, with the
pcie-brcmstb.c of pci/next and with brcmfmac from my BCM43684 RFC [2]. It
also has a change to bcm-pmb that I have not sent yet. On 6.12 without
that change, 1 of 23 boots died at the first register read of a PCIe
controller. On pci/next itself, the two patches are only build-tested.

There are no PCIe nodes in bcm4908.dtsi yet, so nothing changes for the
boards in the tree, and I have not added Fixes tags. I am going to send
the nodes separately, with a reg of 0xa000 bytes: CPU_INTR1 is at 0x9400,
and the example in the binding ends at 0x9310.

An OpenWrt pull request for the TP-Link Archer C2300 v1, which has the
smaller BCM4906, does the same two things and unmasks INTx, too [3]. We
found them independently of each other. I have added its author, Anatoliy
Shulika, to Cc.

One question about patch 2: CPU_INTR1 has the register layout that
irq-brcmstb-l2 knows as brcm,bcm7271-l2-intc, so it could also be an
interrupt controller of its own in the device tree. Then INTx could work,
too, and the interrupt-map that the binding requires would have a target.
I have put the one write into the PCIe driver because CPU_INTR1 is part of
the PCIe core and is reset together with it. Please tell me if you prefer
the other way.

[1] https://lore.kernel.org/linux-pci/20260911233541.1650895-1-james.quinlan@broadcom.com/
[2] https://lore.kernel.org/linux-wireless/20261222160816.946121-1-kudzo51@gmail.com/
[3] https://github.com/openwrt/openwrt/pull/24902

Kordian Chmielewski (2):
  PCI: brcmstb: Enable the inbound windows on BCM4908
  PCI: brcmstb: Unmask the MSIs in CPU_INTR1 on BCM4908

 drivers/pci/controller/pcie-brcmstb.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0


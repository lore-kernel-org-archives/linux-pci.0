Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973587;
	b=i0L8/wSHo4sdQ19PaAVjYd2VGhnwuLkiEi7JE+yrM19CsM4ePJZ17FyjNNvepNK6F3+W
	 ELIjx9UOAcyNAibXj1/Qa2mkvQScavHC/4LCyEcxiQASl5DWeybgqsQifFLwsaKvPuhzI
	 AtzBotsAR4sDUeDPMzeMSu9Raw0/KMB/eMQi9rfrO9TES3FSntMXLBLa+c5rllNPw7WyN
	 C8V7KXwY2tZ3wLEpbqskvckU660B4t//RoMIp6DmFAToFe/0sj6uFg/xA0S/ZupcP+20K
	 wtpoJoRD3keFW4yICRS4uMGD/JHp5erb4dzDMbuwNs6gWPyyAPRCMbN25HvOWNKTPJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nvLN5dcTVTUaAauWmT3WkkmwY/NHDpGMaXgkJDIJhtw=;
	b=tEzjLZlyqJynOBtPASrsvOXHHb67Z57O2v2eudvNwHlnFcfd6/AfUKBJ1KDEVIgwWjNN
	 RfAmtLGt0muJxDve1ITXL7b5wuyc1guRksoJjxlpG+HyT74bCS8PHLfzpNKn3SxfndfJC
	 lkLOSxGb3r50W/hlJF9K5ozjyEw33RDhg0oVdnWfSLURRIDJ2Di0nYDmIpLj7vwa/giJo
	 0++iyOs2KDXbDgQPi0Ij5mbdxukPWil5EYqrJxcI4t5a9riS0Fflzb7Z817zV6bph+OfU
	 8QC2ScTVPjkQaAFUE7uVgXLLRym6UBGN+Wqr73tRz2xjMJu+bDyOV5rJaugfCKlfAWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mKx5kkm;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEFB606A338
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 21:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DEFB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mKx5kkm
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso977217f8f.1
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 13:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973585; x=1798578385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nvLN5dcTVTUaAauWmT3WkkmwY/NHDpGMaXgkJDIJhtw=;
        b=0mKx5kkmsE9Ndtfkxf2PGJvw28cJClnt9aUVWkBeNbc8wV5e38AEK2WVxUoWYqs+ai
         oo4ThshjuYarzbnwrF1txL4jtqHGukHmoxlMOyWso8bCziwoscttuEEHRMZ8A3m3SGJZ
         KAcEmgJR0FF1ZdC1rHHSYCzbUGjkhsxVmVh5j3/Z2Ym9zrX1VYhsPB+1LhzuIIuXjIS8
         fCryS9hzBDTQPdiKkS36D0dPWlX2H650BJYt4Pg9aH5R8w6ylhzk+8mEh1X9R+qB/p5n
         L+rNezztiOihrwKGOVZJqYm5IxR0OHZOkAlGjy9xr66MUyc3NHoxLhiMOPc7iUaEat+J
         x/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973585; x=1798578385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvLN5dcTVTUaAauWmT3WkkmwY/NHDpGMaXgkJDIJhtw=;
        b=f4xBkq2+Qlj1vqVpLofLF5zcwQovPEcDE/Zrb0Wy5rw1wSuNBmt/cBCq5hPqzinHco
         cUxMSkv2foX0ARs1L3MJmiKC1EXfyaE599HCstUBPaoBDPfaKRdcjSwdmbWG0qSFO0TV
         lAFyindv8WoCiC4ygKgxn0jGwhqSq78Ur5yWPDslklWrHBoqIlkjb8NJicdW0eDOpQxS
         8+YhJqXFs3dVRLkd9RvorpKNEP+mEY4TUA5PxP09pFYjL2Wv9ZnvSoZVXPofQS/bm+O1
         OJXrlnnC/aV4OjBN91etSX5mSCVOBgb63bnyl/41RXohL7sWNQOJjPHpGWEZsGGKOQZH
         r1yA==
X-Forwarded-Encrypted: i=1; AL+hErGE/H0gRuYSgXFp/K4HddgjXKQcuvRsqKhFact7Felbof4T0AezfnrO2eg95Gv4715aeE/qZxGDBsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz2JeNEok1/T1w17O9LAPDDiXn8mCihCk+uo42FxQhVFz0X+sA
	ZcwDtHpXHtQCmTJffVlLL0eFc2bRhe7HO31mB6NwnHnaziZu6koe3o8=
X-Gm-Gg: AZFdTZf0te5sT3d3/hadPK4tzCdpqbIsRAxOnJqbB1jSjGB1KAn5CVHxuynXOOZ/S0x
	NVPxHtXQi2qWLjAXhJRMPyR5XK69z/iXF3UmABquaPmFDFjOx30uBwVnF8PYe3Sh3MDNq+yMUrw
	5pgmyIpRI6XyrzcfOAP54d2z73fBpxztSuFNBPnUTofTZ8epfBQgtUnWgdf7hHIFuykJmVA5YiD
	2pKTsYCdRBqC0ewiSkh3hWnxV+O0sQrR1+8BcUQh0ySzG3B1u1wraTO7WWAqZ3gCSQ/Wm/NbPfg
	dWgvlhVH8Fk+YcWZd4hm2qFYm493aL40s6LEm9v0bSZKuVfAh5/I6ZhSBFaOjLw2XjgxUTDMHpB
	qdcJpPOpA19imHbqbwhJhSmAuZ7uZbYqFih4YW0IslFJF2G36H5Ds0T1n1674oe2x9c/FiIMb4b
	Mw0AgxUxhTRHtYvfgP9SX4Aw+Zksqkmvu7THFrKL35zqo7ix4FSf47qFvHgSK1fZAilv7eii74C
	u1jQmy/oIvSCu894NsrcvW84qwwc6U6wWzyNNaQVqlgpVbGf9/IFu2lsOQTkRznRWjzQuFAUWvC
	OG4Xygqpx34N9v0Z8d+DdlYVhNIJqcZIZ9r0C8n3arcF1csexbEuvEmp5FZUzIuMs5zz9S4RSXT
	zj9djWFwNteBmOeMlgq2FKe3AU2yjV467ZoMWDFHpgTQMjBeSDoeEuciViqigGFu7pyPb+EsqBT
	tXISlMIWJfYJgeiiROLZLPXslbwHhuPg==
X-Received: by 2002:a5d:64cf:0:b0:4f1:37a2:cc9 with SMTP id ffacd0b85a97d-4f137a20f24mr4692858f8f.36.1797973585277;
        Tue, 22 Dec 2026 13:06:25 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:c7b0:efc6:e7b2:75aa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13251171f8f.31.2026.12.22.13.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:06:24 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Lukas Wunner <lukas@wunner.de>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	linux-pm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] PCI: Have Apple firmware power off the BCM43602 Wi-Fi in D3
Date: Tue, 22 Dec 2026 22:03:06 +0100
Message-ID: <20261222210502.1191624-1-dnlbtz@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On Apple machines the _PS3 and _PS0 methods of the Wi-Fi's root port
take one of two paths, chosen by an ACPI variable that the Wi-Fi
device's method PDEN sets. Linux never calls PDEN, so the variable
stays 0: _PS3 then only asserts PERST#, and _PS0 releases it and
returns after 100 ms without waiting for the link. PERST# alone
resets the PCIe core of the BCM43602 while the rest of the chip runs
on, and the chip does not always come back from S3 or s2idle. Either
its config space reads all ones, or config space answers and every
memory read ends in a Completer Abort, and brcmfmac's commands time
out. The PCI core then saves the all-ones config space at the next
suspend and restores it, so the Wi-Fi stays gone until a restart:

  brcmfmac 0000:03:00.0: Unable to change power state from D3cold to D0, device inaccessible
  brcmfmac: brcmf_chip_recognition: MMIO read failed: 0xffffffff
  brcmfmac: brcmf_pcie_probe: failed 14e4:43ba

With the variable 1, _PS3 disables the link, waits for it to go down,
asserts PERST# and cuts the chip's power; _PS0 restores the power and
waits up to 1 s for the link and the vendor ID, trying five times.
macOS sets it each time its Wi-Fi driver starts
(AirPort_BrcmNIC::enableTruePowerOffIfSupported()), and the BCM43602
is not on that function's list of exceptions.

Call PDEN(1) from a final fixup. The variable is part of the ACPI
namespace, which the kernel keeps over S3, s2idle and hibernation,
and only PDEN writes it, so once per enumeration is enough. PDEN only
chooses what the root port's _PS3 and _PS0 do, and the PCI core calls
both in s2idle as in S3. So unlike the methods of the Thunderbolt
quirk, which commit 4694ae373dc2 ("PCI: Leave Apple Thunderbolt
controllers on for s2idle or standby") limits to suspend via the
firmware, PDEN(1) needs no check for pm_suspend_via_firmware().
The fixup runs only on Apple machines, for a device with Apple's
subsystem vendor ID whose ACPI node has a PDEN method.

Tested on a MacBookPro14,3 with CachyOS's 7.4.0 and this patch,
charger in, brcmfmac loaded: the chip came back from 20 of 20 S3
cycles and 20 of 20 s2idle cycles (amdgpu not loaded for the s2idle
cycles). In each the root port reported the link going down, and
brcmfmac loaded the chip's firmware again at the resume. With
brcmfmac unloaded and runtime PM allowed for the chip, the root port
went to D3hot at runtime and the link went down, and the chip came
back with brcmfmac loaded again in 5 of 5 rounds. Without PDEN(1)
the same machine on 7.3.7 lost the chip in 5 of over 100 S3 cycles
with brcmfmac loaded, and in 3 of 3 s2idle cycles with brcmfmac
unloaded.

Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
 arch/x86/pci/fixup.c | 45 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
index eb3703e..1a5a582 100644
--- a/arch/x86/pci/fixup.c
+++ b/arch/x86/pci/fixup.c
@@ -3,10 +3,12 @@
  * Exceptions for specific devices. Usually work-arounds for fatal design flaws.
  */
 
+#include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/dmi.h>
 #include <linux/pci.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/suspend.h>
 #include <linux/vgaarb.h>
 #include <asm/amd/node.h>
@@ -678,6 +680,49 @@ static void quirk_apple_mbp_poweroff(struct pci_dev *pdev)
 }
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x8c10, quirk_apple_mbp_poweroff);
 
+#ifdef CONFIG_ACPI
+/*
+ * Apple: let the firmware cut the power of the BCM43602 Wi-Fi in D3.
+ *
+ * The _PS3 and _PS0 methods of the Wi-Fi's root port act on an ACPI
+ * variable that the Wi-Fi device's method PDEN sets. With it 0, the
+ * default, _PS3 only asserts PERST#, which resets the PCIe core of the
+ * BCM43602 while the rest of the chip runs on, and _PS0 releases PERST#
+ * without waiting for the link. The chip then does not always come back
+ * from S3 or s2idle. With it 1, _PS3 takes the link down and cuts the
+ * chip's power, and _PS0 restores the power and waits for the link and
+ * the vendor ID. macOS calls PDEN(1) each time its Wi-Fi driver starts.
+ *
+ * The variable lives in the ACPI namespace, which the kernel keeps over
+ * S3, s2idle and hibernation, so setting it once at enumeration is
+ * enough. Only Apple's own BCM43602 has a PDEN method.
+ */
+static void quirk_apple_wifi_power_off(struct pci_dev *dev)
+{
+	acpi_handle handle;
+	acpi_status status;
+
+	if (!x86_apple_machine)
+		return;
+	if (dev->subsystem_vendor != PCI_VENDOR_ID_APPLE)
+		return;
+
+	handle = ACPI_HANDLE(&dev->dev);
+	if (!handle || !acpi_has_method(handle, "PDEN"))
+		return;
+
+	status = acpi_execute_simple_method(handle, "PDEN", 1);
+	if (ACPI_FAILURE(status)) {
+		pci_warn(dev, "PDEN(1) failed: %s\n",
+			 acpi_format_exception(status));
+		return;
+	}
+	pci_info(dev, "quirk: power cut in D3 enabled\n");
+}
+DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_BROADCOM, 0x43ba,	/* BCM43602 */
+			quirk_apple_wifi_power_off);
+#endif
+
 /*
  * VMD-enabled root ports will change the source ID for all messages
  * to the VMD device. Rather than doing device matching with the source
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158201;
	b=nE4dBatdLYiXG6IOsVodE5nVPrcQZhxcXDmHaL5/QrEIomNNEGfSANzP53bQ59dNemoE
	 EUrLG6e/5Hj2BLJDAaESXT9f201UzqZs0bFOJQguM91yQdxNSwP7OzMhkFLter0ZSsizZ
	 Hx2m+/P7UhbXvndAS8pXO47CfTC0wUy3Rm5yduofNWEw3adrP1oqDEkgYiNiffyvEzOof
	 xDZgEQl7aS+3qW9GX3Gm03XYLdyy0MOfU/2H7XnF1KaIrBwTalW3nGfZc2j/4jXuGcNUe
	 NLHN+JZL+ewuQBiQGEBhA1tglvmKpMse6Rj/aQQe5oYTZ8Cvhg8r3gKn3HgGhR5lJfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158201;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=GOQxjAiKaAXnRTqI8tlVm1deGlLqUsatfpGuwlFgmxo=;
	b=Opftg0aEz3507ihrmM3PaQmfCik2Iy5iWDipJ8yta6Dg9tGJM+L9Hpfxk669p+HpWTnW
	 15AFfq9L4y6ixzEZeJ8s+jyNqaJ8sFl1RawfmF7C4lnXSsDu5kHTMx63/bn3zXEv8sM7R
	 YrP3rYyrGOFavPM1DKpcimYEfvWTV+o8Ps5WoPYG/8FIJ1ZQ3lHtBA9sxj4xKDua3/iu1
	 SWr13sKPpoHO0rpMwR4gVkOVK+amUDUjGGjAVT7XKPW3GQrjIXbqh3l0+Kxb/pnH8HMyE
	 hHrwv8FJWoQWVLdfBbOMSTRlhDEjhBjjk3WzHRJ+a3V52pyOqs6flt9qkcm7nr6LVIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KvtvcXp8;
	arc=none smtp.remote-ip=209.85.222.226
Received: from mail-qk1-f226.google.com (mail-qk1-f226.google.com [209.85.222.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB8D606A31A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 20:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KvtvcXp8
Received: by mail-qk1-f226.google.com with SMTP id af79cd13be357-94961bfe1a0so773423985a.3
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 12:50:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158200; x=1796763000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GOQxjAiKaAXnRTqI8tlVm1deGlLqUsatfpGuwlFgmxo=;
        b=sqEUGQXOT50dzuUjy0hDPzGQDUvZNC3FsaGW6BLQVg3/6fZrLw+TKTaXjNxTUBSjla
         n2lUPe5YBfscwL8Ite4lhvFeWPEkQ8juVkxnakiYUMv9dQ0yuxH+G1eMLDbbW7yuEzCe
         5xsPU0EgcD+XTR+nrYyT76gE0oHewQ4OvhHi6xQMWcfIuzeMzAWSWMbcZEqNlchr/GuP
         DEGfgdFYNwgU/rgrdPMlGr1u0Q3UWTWsul+qAY/HqLWgulCy88eRXEubk6VzKyXuYjxR
         YhAzDcMnk8fGtVIO+G2l7ubHT1GukrZJx7oZ0n04T4bvApzk4+qfYUmClujReykgiluS
         h5kg==
X-Gm-Message-State: APuU4Z8PyPOb62HM8rMbyl8sF+ckCVGWyAHeefAlzFP+IIii1BqX5B93
	brPIh8MgGFEEHBsiUMBNLaeavESt02xxLWYJrF78kwgbnjsqXFdiKdM2pLKNg7ccRK0vHCU1ITF
	/EKcb31sTrrYv10uqBRJ0TbDwaRPgNiQ2YYiVCahyXHX5tTrA+1x2sgOku2wVw+nrmOBbre+hNR
	LDNJr11u69HzNO0xhFnsLt9Quwoc9i8E+PtmUHHR8zth+u9azRK2wNOSC7IC8uIAsW5qi5lrOzi
	nG3mW+xUuZhlPX3sDlV
X-Gm-Gg: AZFdTZeA4ucrdDIlmVkLc0VuDyXIX3CRCf5nf/QNeZEyppfVOXpe7y3WShktqC8FnBn
	jErPyQvneka4aDhugZBNQyQto3/P51emfE9CA5BVCmjlBrDyRGIUiGcTs//F4rlP9cpm3mwRRNF
	hnZODdDB5fTTSQc2JdAraPXEonz3tYobGhBP76pu4YqmxXlOoEyu/gwSIZ/sCsbFigJqVXQrNNI
	7p6tIvWF3TZnf/S8Q09CeXfopuuzt85qYF+58CtiULFfKPc99Fgk81RFlL5uhZFR288RAadBh1L
	a7KWxtRIGyniiTYDdehWfN+oUzn5iyTGIZRmSp6vzJ0gWtUMpYwQCYA6Zbs7rHg0fHhE7G9ORej
	LPLUJxRFDW/zWAaNpg0JMiFrEQx85rmvzETzYhQGmIxJVmX6EsLJ/O/m5tiznj6lJl72c9H+Q3t
	LffXehmMJDWFisCz98gFN1r91K8Y52gZ26bgmzNnrCLfo=
X-Received: by 2002:a05:620a:6c8b:b0:949:6193:acc2 with SMTP id af79cd13be357-949bab68a83mr6464234185a.69.1796158199656;
        Tue, 01 Dec 2026 12:49:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb379222sm328661585a.11.2026.12.01.12.49.59
        for <linux-pci@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:49:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd4dafdcf3so5830287a12.2
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 12:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796158198; x=1796762998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GOQxjAiKaAXnRTqI8tlVm1deGlLqUsatfpGuwlFgmxo=;
        b=KvtvcXp8i5FaA2jZ/b9w1z9aJ89wTdGVRbCfm4wzx4PNgm+/BOGYQlaPi82X/SHmdY
         ASIzipfiEs66fOPlmFYv39tgKv7FPCwJvuLiGwZvuXNhuz1kF9ySiExIct1emKc9gweg
         l1zxM6YPehMFK6mnmWmvUPvQRhs/DDcY7Ghh4=
X-Received: by 2002:a17:90b:35c3:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b41c959689mr38536593a91.42.1796158198331;
        Tue, 01 Dec 2026 12:49:58 -0800 (PST)
X-Received: by 2002:a17:90b:35c3:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b41c959689mr38536573a91.42.1796158197747;
        Tue, 01 Dec 2026 12:49:57 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm27738721a91.2.2026.12.01.12.49.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:49:57 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-pci@vger.kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	Samyon Furman <samyon.furman@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] PCI: Add hotplug bridge quirk for PLX PEX 8616/8617
Date: Tue,  1 Dec 2026 12:48:44 -0800
Message-Id: <20261201204844.477863-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Samyon Furman <samyon.furman@broadcom.com>

Treat the downstream ports of the PLX PEX 8616 and PEX 8617 switches as
hotplug bridges so that the PCI core reserves resources for devices
hot-added behind them, the same way quirk_hotplug_bridge() does for the
HINT HB6 bridge.

Only downstream ports are flagged. The size of the reservation is left to
the existing pci=hpmemsize=, pci=hpmmiosize= and pci=hpiosize= command
line options rather than being hard-coded in the quirk.

Signed-off-by: Samyon Furman <samyon.furman@broadcom.com>
[florian: Commit message, avoid hard coding hpmmiosize]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/pci/quirks.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 3d568e217c15..e4b04299b01a 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -3285,6 +3285,19 @@ static void quirk_hotplug_bridge(struct pci_dev *dev)
 }
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_HINT, 0x0020, quirk_hotplug_bridge);
 
+/*
+ * Treat the PLX PEX 8616/8617 downstream ports as hotplug bridges so that
+ * resources are reserved for devices hot-added behind them. The size of the
+ * reservation can be set with pci=hpmemsize=nnM and pci=hpiosize=nn.
+ */
+static void quirk_plx_hotplug_downstream(struct pci_dev *dev)
+{
+	if (pci_pcie_type(dev) == PCI_EXP_TYPE_DOWNSTREAM)
+		quirk_hotplug_bridge(dev);
+}
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_PLX, 0x8616, quirk_plx_hotplug_downstream);
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_PLX, 0x8617, quirk_plx_hotplug_downstream);
+
 /*
  * This is a quirk for the Ricoh MMC controller found as a part of some
  * multifunction chips.
-- 
2.34.1


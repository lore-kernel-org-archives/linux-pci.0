Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914673;
	b=1HLmfX7k+Qeua9n5tqEHthLwr+82+sbyAVBrAFGLEDsN2XlhKHZKxH2z8uEIvY4nM363
	 M410QlViuzUehYDfrUhnnkxFK1z0dOjbR1kF60xmxHkveaxEa6v84MIXgJ+jkr254JDSv
	 yFtKGUs4CjyCofhiFNp6J4K5vPwyOifCLiDlOHcJi4s5B6cjOsSL5ydwyNPJXSVwmOYkm
	 E6NaxU5MTwtqSqgxfITUMdRUT82kTJ2TKmi6SlTqIpZowFOGCp2bDHniVfKDkPSSmghPQ
	 S2AFCwVfwt+FxoMFCF/Ay6nWY+Nrxe49CeVN2qiwFpozV6f9rd/6velgKD9QCMPfeJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hu1mmsS/Xzl/iUcZuq+Mx8iUsg9/C/vrg9i5x317FXc=;
	b=eDIGMIVfCBsxNRFPG9H8ZR7ZWASZA90SV9OtxxxDfPRUoQIkrVm705qNp+7XBRirYpm4
	 V7itUt/ATg3YWqsO9YayFAxuZTYQNZCaUjTxCFym7UwWlZepjdCrxllpXWzc/K4RM+TWQ
	 bN7XtgtcZDXEbm+3VM3uJqNSoRVSzH2/2cbB6qdSRcudwfzJVLzGBlbBAri5Mz1sB9ng1
	 TJDn/cyEMnwz/eDuG9otwS2jPW5dA/ZBpEF/yKU75UhDLK1tKzgNfg+vysptQwILCh2Cu
	 CFp1xlwy4vcYe+zRB+bBQ2Q+qQ49w0BFyHpZ4Ew95XWgU1fTfhDOsFjKaUzorkCkUrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rl7yGBjF;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93753606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 14:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93753606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rl7yGBjF
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94961d90b79so212952485a.3
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 06:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914671; x=1797519471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hu1mmsS/Xzl/iUcZuq+Mx8iUsg9/C/vrg9i5x317FXc=;
        b=rl7yGBjFBS778ostbXkr0R7E/Wo7vVEfcmvuiRmHeBw8C1tP6q2wF8xV5jgc1MpIwu
         0HffUNFCoNwqROiNoFX3GjewhNEqiy+HiTRfhKY/5MJsk9mMTjNpMpFo/+7hk4PiKfYE
         cfpjfhwUoM9TPdmSWlMnB9pVl4IIeWS8IdInhf02jvGZVyPFZipMjmSsi20UPmE/7JVG
         vkWq5HwM9S9LbgWflGyN66AZMCWTKjB1o8ImIHOhJEzoiECN0LQzW8O5gDbNZlHM7+xn
         ik2OXaEtxkaZG6DG2tICky0cV6aXFhwCNpYTYsZgoreSzI7DB8ejTXRUKeDTSmrVkphj
         L1Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914671; x=1797519471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hu1mmsS/Xzl/iUcZuq+Mx8iUsg9/C/vrg9i5x317FXc=;
        b=zX4V9IZ+NMl7x1TocQ2D7xBUmI7PIv/fFCmdQjacNAThIOLXdhpvFt4wX2w9GV0yoX
         6yQfNKHeiPqX8nkzCS2SpJK9b9qPPkU4yDLPP34wgEEhRFTU8BrzDvUU3Hs9DV/iE7bt
         9hjq0ZDe5U7OMh+lWf3B4DKaeoxbmP5LyS/r1mnIqWd6Le8j1qvZih4ULv4+QmRxw2je
         sTbwD1bRjFz69FjMCNJGugPYBNewI4wie9BvGuP5xef0Tqjm40+vfcKW62+PaRXpb4zX
         veR6AEaSzn+E+XxswyYyedT3dKXyMbUDhhbtf/k21lx8T/xAxaAbTcaJGKhLIMsYG+Er
         FHYQ==
X-Forwarded-Encrypted: i=1; AL+hErHxuencJ9qtm1j6g167UL25zJluskTHs7hhP73qQ3D8Fjg2hqeG/4aeXG4eKeW5PNMu1iWIV+eNVxM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rwvCiql5VFuiBmqjYoYhzsBtc6Wi53TLlVp82Yi2dkChoYwEg
	nF/q4ygGCg2jBLLw3G5o2+85ZbpHamunwTIWZOk5vfxs0ovAX9W6Pxz+
X-Gm-Gg: AZFdTZfaZRcbTVqEbncKFc/2TDZz8MJX9U7spsIIpqrYbuJwf9TDqC5nKc6hHijooqd
	oKsHAyHN0fteGeO5zMMYGnY6V5BPwvWNy7BFZoJhoFtlNiaRR3GXJPiwrb8UlRbcHpFkRrRbtk4
	rFZY9P5S0Ogcrfo3UFoo2YNpgjFJ1Kqk3KXWQ7ZlbFeG77bT80IIRRiqjUSjckQ6hTXvmPlQ6Fe
	Bfo9o9Ohn/yxW4sNbw+emt69oQvq7Hd5tFMKJh7K5CfPBGSnkiVho3utmEaTQXF7dARKNjpfEbN
	GC8S50sU83Tby1V96/hiCyZezFHUUT357opFxigy8RB+N6IV9LHDBMY/tzghWDM6rOaCoQIJUXM
	28GT1U1pIZrKifrBQtyKw6WVXrs3SxJhO5UKRLfGHjNQYzBKnSOyiRelOlRE8Q1vI+46fp2krMe
	tojLumc/oFpEH4xsJ34lyegQW+60LD6qtfNFDZocGw8RV2neJbWTPurzQJ7Biy7GoVcQdETUhjs
	ahXx3hFjCzrKHNJxJRRgvob1WjW/dIIAXzUeqG7ezbCnubNarfLPdgVgwoO9X1fHL/lwwdOUSZ8
	8kHA0+VbRYff9RnS/tyg6wVui2azANOocWgnMWwnZ+BeDXNn3hrsTOwe4CyYjY9d34A8f1RBrKB
	rPtHzz4QG9INFccyuHzDz5ETErfrpslsCLA0HOBcIXkXfke+9+lmuI66jLNW7Gca3ETkasab9Ad
	m6wQ4oOA==
X-Received: by 2002:a05:620a:690d:b0:945:f099:8776 with SMTP id af79cd13be357-94ad3111d64mr519522585a.4.1796914671480;
        Thu, 10 Dec 2026 06:57:51 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3189686sm43151876d6.37.2026.12.10.06.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:57:50 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	kwilczynski@kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] PCI: dwc: Skip the empty CFG1 window for a two-bus ECAM range
Date: Thu, 10 Dec 2026 09:57:48 -0500
Message-ID: <20261210145748.321976-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With the iATU-based ECAM mechanism and a host bus resource of [bus 00-01]
(bus-range = <0 1> in a device tree), dw_pcie_config_ecam_iatu() programs
the CFG0 window for bus 1 and then requests a CFG1 window of zero bytes:

  atu.size = (SZ_1M * bus_range_max) - SZ_2M;

dw_pcie_prog_outbound_atu() rejects a zero-size window with -EINVAL, the
error propagates through dw_pcie_host_init() and the host bridge is never
registered.

resource_size() counts both ends of the range, so [bus 00-01] holds two
buses. Bus 0 uses the DBI registers and bus 1 uses the CFG0 window. A
CFG1 window is needed only from bus 2 on, that is for three buses or
more. The early return tests "bus_range_max < 2", which lets the two-bus
case through.

Return early for two buses as well.

Tested by replaying dw_pcie_config_ecam_iatu() and
dw_pcie_prog_outbound_atu() in user space against memory-backed
registers, for every bus count from 2 to 256 at two ECAM bases. Without
the change the two-bus case fails with -EINVAL; with it all 510 cases
pass and the CFG1 window for three or more buses is unchanged. Not
tested on hardware with a two-bus range.

Fixes: f6fd357f7afb ("PCI: dwc: Prepare the driver for enabling ECAM mechanism using iATU 'CFG Shift Feature'")
Signed-off-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
---

Notes:
    Changes in v3:
    - Sent inline with git send-email; v1 and v2 went out as attachments
      (Mani).
    - Dropped the Assisted-by tags (Mani).
    - Rebased on next-20261209. No change to the code.
    
    Changes in v2:
    - Resent with an empty mail body. No change to the patch.

 drivers/pci/controller/dwc/pcie-designware-host.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 4983cb458..fc407a828 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -462,7 +462,7 @@ static int dw_pcie_config_ecam_iatu(struct dw_pcie_rp *pp)
 
 	bus_range_max = resource_size(bus->res);
 
-	if (bus_range_max < 2)
+	if (bus_range_max <= 2)
 		return 0;
 
 	/* Configure remaining buses in type 1 iATU configuration */

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.56.1


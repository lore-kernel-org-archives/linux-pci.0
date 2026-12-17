Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524697;
	b=KEU4R07dFCPJQzjOESnl48rZpJlrfC8cBzhApHWQK7+DOhZ/yAubXr28Ln3it+vBQe8V
	 +hWZGjyS+mjh6VrkUnb3xDIxR/R4zzh26sLNeU7RMGL3J7eO5QswqZEqCJw+p/uOB8wdS
	 sw+qYgOigF9I7gid2EZU2Ple4jTUSUfPkbKoQu6FO1l8XrZhYxJgJCe87rnc7D2Xlugr0
	 kMnvNnWxKL9JdcisCoFIzdITawEHCZX4hDX0MsMcv+089LMbagbBTlgA1p66oZFf/Tu1L
	 XUjXWWD9aPAG64+1nn+vpZT7H2qkxbm850av7Pdch4u3qh3Mocn4YFn+VU8icBSNu5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=V0BdSgL9Us/XplUs3zBtIH/kwBbEKfXnAD5qmymR3Yg=;
	b=jO1FIIyOIll3VsqF/5Ik8uawYxVIPVK5kHkwVUFsOyZEJrkH42O2Fu4t5pFST9I3aysL
	 FFko6vOBJTCcyCx7Qm9QGh7MAeh0HVJBZEk83nEDmAYvMUqvzGVSq1Y9YXGZM4X48NjUB
	 QSaBamdcDGfp0oKBPxhWNjTYiyQytYtudy1lo4TiGOVZyVMn+HbdQds94MUohK+ntnWPE
	 wK89UpYSH2irdPI4c+g5A+J2Es9k4qgkqMT0dIJ/wq9r+DhRwCY2H56MNZU/sjOi2iOy3
	 kmCHLZLFNwfYVPE1joaFybw/d6JcEK/oKnFXtFFYWLzvBA5plMaHC/VQnZzEbAkOGWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUEshpA5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.66
Received: from mail-ed1-f66.google.com (mail-ed1-f66.google.com [209.85.208.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91982606A338
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 16:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91982606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUEshpA5
Received: by mail-ed1-f66.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso1167424a12.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 08:24:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524695; cv=none;
        d=google.com; s=arc-20260327;
        b=I7FK97yX0xUaYSgcPf2WwKLBw3x1vVcaG196W1Ffvf4ABlYZ+sMQaHcxPbeSeqRBgp
         R5sk21v0yqQ57iBAaER2fwqhG/jNik47kUHjUkODFuNIw4rbh8mkSf6Kc9kMtw57/u4/
         P4rFLUiU9S30srTlXRZpXwOt8tRdUQmKhEJoEMz+jKUm59VIeBBIUSJiHh1TUK8gza+/
         DOiaYVnwrK1IrNtxnhdKx7EKszgVumQsbVrmU5H6CYmmX34XUB+36T5KtxZT1d4WURVT
         so81F4NqqNoGPUvZ045/qvG0DIeovwo1FDW/4SHqirwgatTFI3UuwQnE4UwTM/+hNpjk
         Da/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=V0BdSgL9Us/XplUs3zBtIH/kwBbEKfXnAD5qmymR3Yg=;
        fh=bVW1UDM9qXCk7JIUeXyhJteg2WGa44CKBmcwY17jIVE=;
        b=q2jIFOQldp+j5V1KUScB/kQlE5FosKg+XPPxz8fVuf1CGq6sQHbeL1zy5lVOd0lNxM
         EPjTjK+rsQjASJzsyuvJNbWG1v8rhVHmjxrS2tGuf7HNrq/bwC89A/S18XsNGJym+ihV
         CK57pioGaN+vMAaOdRLuNf/g8gQdLBddDVwDtAbjfz2idDnUh3O57uvo9PJO3nqjKZeg
         EfKxuhFPO+oP5dpH+82iSNM7mwxXlw+9Z7gFoNAVWFBclgrVa++Tdjb9tRrdzYUnnxsq
         DJmleVMNS1e1JHbbscoEmLsVJA9cw72f5esALNSnl1N/j7S3k1oxdTde4ozfBbSajy5T
         KeJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524695; x=1798129495; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V0BdSgL9Us/XplUs3zBtIH/kwBbEKfXnAD5qmymR3Yg=;
        b=VUEshpA5t+3qR0zFEvAoTUkS2FVpvEBH9RwGg1sqK4S6yAaw9Zwx7alUP+e+EtZgaC
         BEQi+1F7nYKbAgly0umVnjdeOg7kgMZsCCRLbgRA5AHjao+PyfSWQ8O1sqmcb0kkiLg4
         a/nGzlvVWxNI8GOlUQGGI/STXMWm1FlU67LBrEMoqODu1ht1Z/D85b4c7o5ql8O+NG48
         yjsmh7rHmau9UTq0psJ4J8enbQNZVCodnVLdNvCsK0hgWPUtddfC/TsjoF3yj+bvJSws
         4iZNkuLCsyv6K1XM/m2p9tPjcLmLmxhAgnhynbqsFBFTlpViZAgSb1WpTIPCz8rf6Ige
         P1Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524695; x=1798129495;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V0BdSgL9Us/XplUs3zBtIH/kwBbEKfXnAD5qmymR3Yg=;
        b=PhnYoNBB2kP/QGsgAoxcG6jeHM/oCEi/yp8gMjLv4Sxu+ovM/bR9pWvTgQha3HEVGl
         t98Ah3XrjQrP5YKINXcmHorJZLb9JNs9txJ8dcfr2Z9zOoCWWfHd0XQgf3XXKASrJs5e
         +uFJgcmza/+c3oFn/x7zY0m+qWMoJQ+U+rEixJfEgXIAky4W0e2AaTFkvlojdgqgOaPg
         B2aWwxNfYCZUJIoGfoVcdTKkKKGX77u9BIpnOHrYECUc1CYhpvhkLLK387FQk/0FiEw/
         b+vrfW5weDQd4JePX3JiagKaQNEzKMtV2GqIWQC2wA9PVhjol5kgZcg8OpUyz2tMz20p
         9AyA==
X-Forwarded-Encrypted: i=1; AL+hErEXpevosp6guMVVHF8VGtrdqZuxxD1bK79LjmsECxiJe+RMqT/denAFzXqZCs++Nkz3sjypY5SP49Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIPRBB32AihjOxnX7RLVz1gte3G5tFXF1s5jSI7GKNc4R0RuMm
	l2mimZmnNIfVzjwEJVNVAAeNseSYCWCdxipzJizbfOvIrDHERlb1HZT6yM/LCvU1OuUPSnzsiQ2
	Bii3fQtFruHgYHgMFow5cmSoMDKv0m7I=
X-Gm-Gg: AZFdTZdLt8RVPdimdzzmL/RoE94k74VjrvkxeMa+tNPHU7oICWrl+SvmKaO8jAoxhCO
	o+U21wovF/8LuLOzPNJXqH3ooLcwbZUhB2+luoyfaELT7poDzzHgb1UGAmeT+pFFr8l3n9zPWG4
	pD/9oXo0VqzoMy2mRk+azOT6GALaMtnBC/LOALLquql4RFN0We2Gl3AS83/gRh3plP+J8zRPAmp
	sUf+0kZ7+loJtUVqyYpj0f4LYwyMC1jU0vCBCUha3NCNWlLfwxFWe0R8O5NjPuNQyoduPRTuZ6S
	862GCsh+pssQJBQaStUlUsS0xWP9ak1N+Ayw68zyt8Vjsfm9gJKCyninzjBSgKxv31hF8pk2jjp
	tZ6s3Et64XDgWcGX7b05lVft3oJ3219HM9C1fO/8kgSkbOVFmbjVY8DfmMg==
X-Received: by 2002:a05:6402:1ec4:b0:6b7:8b02:726e with SMTP id
 4fb4d7f45d1cf-6ca959cbe55mr2426591a12.18.1797524693651; Thu, 17 Dec 2026
 08:24:53 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 11:24:53 -0500
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Thu, 17 Dec 2026 11:24:53 -0500
X-Gm-Features: Aa3M54rkJ6y1-HocY8V_G95XdGjOtCPGNHypI798swrrjY5FS8vjELVZo4PjA7M
Message-ID: <CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com>
Subject: [PATCH] PCI: dwc: do not treat all-ones read as enabled outbound iATU
To: jingoohan1@gmail.com, mani@kernel.org, lpieralisi@kernel.org, 
	kwilczynski@kernel.org, bhelgaas@google.com
Cc: robh@kernel.org, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dw_pcie_prog_outbound_atu() polls ATU_REGION_CTRL2 and returns success as
soon as (val & ATU_ENABLE) is non-zero.

If the DBI or iATU register space is inaccessible (for example when the
controller clock/power is gated or an aborted read returns 0xffffffff),
U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true.
dw_pcie_prog_outbound_atu() then returns 0 immediately, and callers
proceed with downstream accesses through an unconfigured ATU.

Detect an all-ones readback and fail with -EIO instead of reporting
success.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/pci/controller/dwc/pcie-designware.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c
b/drivers/pci/controller/dwc/pcie-designware.c
index 12f102f..fb2ded6 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -587,6 +587,10 @@ int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
 	 */
 	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
 		val = dw_pcie_readl_atu_ob(pci, atu->index, ATU_REGION_CTRL2);
+		if (val == U32_MAX) {
+			dev_err(pci->dev, "Failed to read outbound iATU control\n");
+			return -EIO;
+		}
 		if (val & ATU_ENABLE)
 			return 0;

-- 
2.56.1

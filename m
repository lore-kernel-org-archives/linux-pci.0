Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578939;
	b=ba1E/PvSEhGlYjWcCjqMqwba8nyCJt5jH/dIjUmPnImEoWsDFzZoxqCLtOJTy5svfMlz
	 tfrpxxYvi6rBbHrEon+scej24iP+xJHctRlUB+k9bOdQUl9az5DInNogguA3tPt1106rT
	 8Khi9jfFcPSwImeZol9+ISPJ73qbe/OgmFnBI0VQVZZGcEU2G4YKsnOrxMKjyhkPIHdrz
	 dGB7T/3Mfbcmc3Z7oNH155MAhf2F6kWH/qNNmM/Kfi5rjX5acsTiIUKqu6utPFzWWLSDa
	 lbB8+neKiFHSyQrjvVv0/GT1EsL3Bv1jDe3T7ebcvk61BKOTqjismnzxd8HUunQHOpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k4O3uY60TQFRCbRMYryT6TU4/N54sgPC9/+EPWAjObA=;
	b=47sfsOXZERpFWz66/E36XyM/+9QvRGfVkz5ify6T/eBpf5LoTdF3mfHeqkAVdtXAH9J7
	 hn7TyIPntMs1EFzjfu+/f1xM0QiQToj4aHdryJoAJQ9ZSnA9bzwBSaVcM/LVIPXLCvmQH
	 bNYdiGh+qAkn6fvqFL+o4554R0dWvCJP07fRxQ5ln7MOVc5RwN26XeRhUBUA8ScdjU99o
	 Gv79YM/EkaqDww6ANJjKvhjUOmjInq4BErNBUFLg3f40EIh5Zcjx3BdO3hMestqRQ/Eb+
	 MRR5AcPKIhkv6CxNxtH8pA+isjE2p3lCaPWsi5IMLGOHc0tcMJ1ula4as+c46g7YddA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LmL8kGGm;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F080A606A689
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F080A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LmL8kGGm
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f398eed127so26676395ad.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 23:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578938; x=1798183738; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k4O3uY60TQFRCbRMYryT6TU4/N54sgPC9/+EPWAjObA=;
        b=LmL8kGGmxeK5Mkp4OVrMlQd7B1dpWj0IbPPeQopQ975zuAtVJ7bA6A35+To99nRwg4
         A7w3ZDTdOgIaM/pKJzPBXGevi7s3szCnBb/ZogGOZJfkSTDQO0Ngml0/UsGtzSlHmwyo
         Z0CCX6HuswMhbG3WfLhS4F0HTY1zN/wbmgIake6hQukf7gm39IhbowjTyU/3iiIPPGp/
         t7zH1jR0f3OnlZh1BO+F0D0JCS3u9ym8vCrCff2oE6elp7IO8xAEROYuSNgM+SLGQTOY
         Dwt+6qr+5QICi0JpZhQ9PMfzsCpyxD2OXWv3keKKyhYgawAue+ppdpVZsHISbjiQqBWS
         iPPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578938; x=1798183738;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4O3uY60TQFRCbRMYryT6TU4/N54sgPC9/+EPWAjObA=;
        b=tl8zYHLfry3MW4qJ2Ujl+6jczIIHVPBAUd9m6J5govvYO7cW4OFqBbcnqTEVNuuQPL
         T4Gmvk1q+a5g8/1KD4wDJabCGm2fF8qADPuUtfEN4TqJQywfH717t71qYDBGDOetpwdF
         wDEOZl+MPHT+D89xSHUT955W+Nql54vCKVgfwQEa+h530yUCZIznsDfMi4BES637Fe2x
         rjfngemYch3tUwKfYTeLyNakimAXxMaGo2g1iRxb9RcfFP8zCm6bUdgtpcnMs4hHHS/7
         LXMT2TSB4O1Ti9ko0Y//jDAVBAr7WKGDNFwr2xn8dXpdyj1653VOE3paee9vU+DNznW3
         lumg==
X-Forwarded-Encrypted: i=1; AL+hErG7Q3CkpsO8fCkgY4rPAP/M8p2U0zGcp6Xaaaaa1UslyQPpdXgiHtdn+Vyb4Slk72C1Ar4IZDVecT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGZkmJWZPZ/bqqPlvebIwO8V+MhNIRD9s8a5AeKMbUOfWOtCEI
	46SOuyuqNB+Gvd0Ij5aq0YQQ2y/ewmHyyPh7V/wdkAwOyCOvjJ99XHsPVhGohOfZdvjiQkccV9A
	NkPUHPIJncpkSYpWVtxy9hA==
X-Received: from plkz3.prod.google.com ([2002:a17:902:7083:b0:2f4:7b17:a491])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ea08:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f549024ff3mr40981735ad.49.1797578937903;
 Thu, 17 Dec 2026 23:28:57 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:30 +0000
In-Reply-To: <20261218072840.122022-1-cchihchien@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072840.122022-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218072840.122022-4-cchihchien@google.com>
Subject: [PATCH 3/9] PCI: Add 10-Bit Tag register definitions
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	Christoph Hellwig <hch@lst.de>, "Chih-Chien(CC) Chien" <cchihchien@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Dongdong Liu <liudongdong3@huawei.com>

Add 10-Bit Tag register definitions for use in subsequent patches.
See PCIe r7.0, sec 7.5.3.15, 7.5.3.16, and 9.3.3.2.

Signed-off-by: Dongdong Liu <liudongdong3@huawei.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
[cchihchien: resolved context conflict next to PCI_EXP_DEVCAP2_TPH_COMP_MASK
 and updated spec citation to PCIe r7.0]
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 include/uapi/linux/pci_regs.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/uapi/linux/pci_regs.h b/include/uapi/linux/pci_regs.h
index facaa324bd86..3c86213d3f50 100644
--- a/include/uapi/linux/pci_regs.h
+++ b/include/uapi/linux/pci_regs.h
@@ -671,6 +671,8 @@
 #define  PCI_EXP_DEVCAP2_ATOMIC_COMP128	0x00000200 /* 128b AtomicOp completion */
 #define  PCI_EXP_DEVCAP2_LTR		0x00000800 /* Latency tolerance reporting */
 #define  PCI_EXP_DEVCAP2_TPH_COMP_MASK	0x00003000 /* TPH completer support */
+#define  PCI_EXP_DEVCAP2_10BIT_TAG_COMP 0x00010000 /* 10-Bit Tag Completer Supported */
+#define  PCI_EXP_DEVCAP2_10BIT_TAG_REQ  0x00020000 /* 10-Bit Tag Requester Supported */
 #define  PCI_EXP_DEVCAP2_OBFF_MASK	0x000c0000 /* OBFF support mechanism */
 #define  PCI_EXP_DEVCAP2_OBFF_MSG	0x00040000 /* New message signaling */
 #define  PCI_EXP_DEVCAP2_OBFF_WAKE	0x00080000 /* Re-use WAKE# for OBFF */
@@ -685,6 +687,7 @@
 #define  PCI_EXP_DEVCTL2_IDO_REQ_EN	0x0100	/* Allow IDO for requests */
 #define  PCI_EXP_DEVCTL2_IDO_CMP_EN	0x0200	/* Allow IDO for completions */
 #define  PCI_EXP_DEVCTL2_LTR_EN		0x0400	/* Enable LTR mechanism */
+#define  PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN 0x1000 /* 10-Bit Tag Requester Enable */
 #define  PCI_EXP_DEVCTL2_OBFF_MSGA_EN	0x2000	/* Enable OBFF Message type A */
 #define  PCI_EXP_DEVCTL2_OBFF_MSGB_EN	0x4000	/* Enable OBFF Message type B */
 #define  PCI_EXP_DEVCTL2_OBFF_WAKE_EN	0x6000	/* OBFF using WAKE# signaling */
@@ -976,6 +979,7 @@
 /* Single Root I/O Virtualization */
 #define PCI_SRIOV_CAP		0x04	/* SR-IOV Capabilities */
 #define  PCI_SRIOV_CAP_VFM	0x00000001  /* VF Migration Capable */
+#define  PCI_SRIOV_CAP_VF_10BIT_TAG_REQ	0x00000004 /* VF 10-Bit Tag Requester Supported */
 #define  PCI_SRIOV_CAP_INTR(x)	((x) >> 21) /* Interrupt Message Number */
 #define PCI_SRIOV_CTRL		0x08	/* SR-IOV Control */
 #define  PCI_SRIOV_CTRL_VFE	0x0001	/* VF Enable */
@@ -983,6 +987,7 @@
 #define  PCI_SRIOV_CTRL_INTR	0x0004	/* VF Migration Interrupt Enable */
 #define  PCI_SRIOV_CTRL_MSE	0x0008	/* VF Memory Space Enable */
 #define  PCI_SRIOV_CTRL_ARI	0x0010	/* ARI Capable Hierarchy */
+#define  PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN 0x0020 /* VF 10-Bit Tag Requester Enable */
 #define PCI_SRIOV_STATUS	0x0a	/* SR-IOV Status */
 #define  PCI_SRIOV_STATUS_VFM	0x0001	/* VF Migration Status */
 #define PCI_SRIOV_INITIAL_VF	0x0c	/* Initial VFs */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


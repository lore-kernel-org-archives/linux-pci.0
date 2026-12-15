Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343048;
	b=T98Y7tgeFVKQL/rJ/JIhByVl0FXBXORcOU2XAFSlXzhZoS0xEY7YPDtI9XPNGf0/P5S+
	 HywjJ/L+dwl8pgllOJseG5cdHMtjBkKkONINZJWscu7RLMJXFA2jk58UFBzs1x+6QuvEY
	 k1v18820OxsPzi+f8Hm+q1WcEdnWF5+MIbiFx09tPQcLpYKJtWzur4zYbRXB5gUfwAfjK
	 6y/gvYEzPtfEswNVH8GNx8HUAZlfXXypM5lc1RmBKFaTq+o3Ae6/ohom1riOWKqu4SI9m
	 DfnEzLbuT1Bzc6ovrZ5nYYhk3+9I41nszzkavhnAStDCcHQ02o7BrK00+2ezyVqKW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kHaMQNN3NSsTcc6m/vdsw2p7VjMruxw32aR9Z/MyFCM=;
	b=E0+o9Azb3dDr4hBKaHMaKDbiWs1uKypc8mJXNTC4Wm60VUqrnql1cBtHW/GNjyuJmnGE
	 R46Ke5M9WetGpBVuOilW53rExgBDu5QcJeHLSUkuqFRJ5X5Pdhyo3ZWm3JF5gzNm1v3DW
	 pLYock1BPAeC7C6aqhs26ohJjU8ZjsssDeJmYqMmdK+UaJTHmM+KDEqkjeNia67cBe+Jd
	 edlX/oRuvN7oqEvPiF40CGfxRt/rdMl0Sygw4m7dfsIPAoAgn8w9I9czn5O9O+STAdpEn
	 hxUBFtdcKMUQiMUgmbm4tySKqWxA3hauhT/CD+briNXnxuL6PBp3wzVL5fn2Mj21X1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo5z9qg6;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098EE606A324
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 13:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098EE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo5z9qg6
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f052ae3c86so4261215ad.1
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 05:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343047; x=1797947847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kHaMQNN3NSsTcc6m/vdsw2p7VjMruxw32aR9Z/MyFCM=;
        b=uo5z9qg6+/PuFm+ZiEx+itq+lp+yErDcZ+ayAsjn5QKRcge/588v1CmwGvL6WRxAkp
         wCH57zJ0wQtiOcjFhoi49MqSvoMD6kwYYuFbsRXfmbGdQSKbskYQe29knLS0UpZ5JZed
         Q5bb0oPTUt9q2ejVtlZqCVQ1+sEO4m4YsU3aIIfD3phKYkcvKmswl0/KAQ7SRS1jvzWh
         DjYoYYeCYC/nT7Aq4+4EYW3dlU1ErETJnhcfALU1JbJkPTBhzmQyy9W63a4v5kpWxOe3
         FnwVBg2lRRAIj1fjsPZgITy6xyx4Z3wl0l1Jkxyd2x7nWw7juRXqkUyg6BY7zpg8t06d
         EtBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343047; x=1797947847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kHaMQNN3NSsTcc6m/vdsw2p7VjMruxw32aR9Z/MyFCM=;
        b=FOTVO0qp2lpFh+vzWwHt3zlroUjTA/3Dz1iUI+mYYEXN89vwCFyjg9wvrktdA+rElH
         b9d+ErznNN8qzwUB4sEROmTIBQmosu5mvL4EqIHgVuZ5A3Y8AI7sOCHObLmR10DRjHKc
         L1O3FMs+CqvO9OLfSLdyXirt7ok0qvS6u9lwpeeuV5X3LuRVh5VpHFUw/M8SkzyRoIFW
         z8FhLCprkgW4aIOfy5oOb0YEn5G0c92x1ACOJPjoLVznm+ocRPfkmfT0/kNQvcpcnTpA
         LQb/3Hvs6UVOV8/qbL80Jj2tgOZbMRgSis4o5vESMOGLcKgi1SvPqWY33uYLQYbtYYQo
         unkQ==
X-Forwarded-Encrypted: i=1; AL+hErG6LnVFt+12qDOvx96J1eJPGgeK7bjY8I3X2cK1J+6fIwbGx23biQihAnu3xINq2hQ6CaHZcny02RY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaV3ZeIm60NHP1R7NwWaTmF77jXa3FBZmfCOjijyflvP1pcdMt
	9rdfoo4Ujk1KQJQLE4/LYXihTQQX5TXZVA7GOb8jThDfS4m0REdk0ZlV
X-Gm-Gg: AZFdTZerSEmdL050502U6tMv3amELJzN9btpOwjBmEfxE6aC6cVo9zdpYUuq+PTKz4i
	QGTmrs3motRZC3tUIcepRYTdzSjtJxSjvbYwMW0FyPtmvk3Zhxcb/XlzZa1nKoJ4kZFmnFTQaYd
	xm0SwgIAn71A/Jzk+bTP56B6wXLD87lBXwlyL/uOwDKLMpWwY8iUdYA2Y4kVtVRIkJ6VAEc1uW0
	BeekC69pBqQRNTETOhbOCwDEnebkxMi2IsZ+DwefcHhkdImv0EkVBFgyiUt61GMYRc1GUO8eQh9
	cEfrvp7X/H1X41YhV+NcYEyL3iabMu+JRNvyzq0FSNi2Rmb4zs43lM+4+mzu6U5d5ZHEjtdGUxA
	a2LjAKIqOpPJU452UpMvZolmDJ8D97T2mUgqrR8bQKwsH0GQSwV02TgrJqtLOMFdRg5ETjqPnqM
	1pwF72bjJS1AdqAGK+zlbBA7vTqy02MyAIceDh40m3IfPvucCW1pqlFhrU2rur5rrfijEi7o8cr
	L/sP4BIjj2vqCBhA6V4kmIwsZ2Z3sIedfWVQ3/wg0Tnd70LQW8NDCRWQPsSk5MFVFE+4gN1FtRC
	zEbU0XZ2z49iIoIoJcilKCS6I9WbbYnTo1CrH3KYau5+8AfTQ5GsgsBmg6B9Xu7yQMY2eKpjPJM
	d/clKag==
X-Received: by 2002:a17:902:da86:b0:2f0:943:118c with SMTP id d9443c01a7336-2f4a92cb9a6mr84066185ad.25.1797343047217;
        Tue, 15 Dec 2026 05:57:27 -0800 (PST)
Received: from machine ([182.69.180.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm20168165ad.70.2026.12.15.05.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:57:26 -0800 (PST)
From: Kartik Panesar <kartikpanesar@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Logan Odell <loganodell@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kartik Panesar <kartikpanesar@gmail.com>
Subject: [PATCH] PCI: Fix unused variable warning in pci_class() with CONFIG_PCI_IOV=n
Date: Tue, 15 Dec 2026 19:26:26 +0530
Message-ID: <20261215135626.83592-1-kartikpanesar@gmail.com>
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

Commit <ae43799529c4> ("PCI/IOV: Read VF config values that need not
match PF") added a 'rev' variable in function scope in pci_class(), but
it is only used inside the CONFIG_PCI_IOV block. Witch CONFIG_PCI_IOV
disabled, this triggers -Wunused-variable, which fails the build when
CONFIG_WERROR=y.

Move the decleration into the block that uses it.

Fixes: ae43799529c4 ("PCI/IOV: Read VF config values that need not match PF")
Signed-off-by: Kartik Panesar <kartikpanesar@gmail.com>
---
 drivers/pci/probe.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 833ce364f880..ee35d83bba6f 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -1899,10 +1899,11 @@ int pci_cfg_space_size(struct pci_dev *dev)
 static u32 pci_class(struct pci_dev *dev)
 {
 	u32 class;
-	u8 rev;
 
 #ifdef CONFIG_PCI_IOV
 	if (dev->is_virtfn) {
+		u8 rev;
+
 		if (pci_read_config_byte(dev, PCI_REVISION_ID, &rev))
 			rev = 0;
 		return (dev->physfn->class << 8) | rev;
-- 
2.56.1


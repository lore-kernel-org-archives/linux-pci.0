Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068667;
	b=bXq2gsurO3Q3KjmFC+Mu5Chyw75gmSYkxGYq5ghJBwbepcTKaaNhflfnuTQGY4gSppaY
	 txCDLDllH7hBsigoPeGjhHJ42HE1+hpsEl/djBZWM3Y4AlSwXe99qx6rR0Kl+n8wMiip0
	 FcJKouM9RHN5K1itEfcC1lrKldKS2us2Y2QmhZ+qYaq7bnhHm8iasvvxB8wtLXSKhsu2u
	 hxic1h1suuN9cQaLyTegNIL2DY3Owj3sl3BbpMnv95sEZ7pJoHPAP+ziwqJwiUhbGwu+M
	 ISG9So+9RGMUeQh8P/Jd4xsHWY6DpnVobKwu3ZaRgAjdjBrGQvW4+liZ1czkI+JioPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
	b=eFXnmaqJzyjc5+bpTrXFVtHuXks2/iOaZxoYydsq3tRED5bejmqCWPVKtqImEN7azHG5
	 AL7+A94Qybrt5dPzt16slfHQkpa2FakPMXH0tcC3FmSFhwTpR1O+junh2rUtKAe+ebfeh
	 Gt204Ab+00B0d/FKiroB75QRjkpWqqBaKdeXVVeUdHxtSbK3g/yL6KRMgmDKop9rqv0Sq
	 DFf6Hy9kDCCJs1c5ZMfh7BiKIf92efewcOxRWtazWKhiIFtFTPeZlONwFjF/pvVjpN1Px
	 gvy9ahLWb4rA+lv7/uGJtt56srnI7QAN1n0TF7waEp3vnb9bR/ccPrzjIuGX4pRha/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=soleen.com;
	spf=pass smtp.mailfrom=soleen.com;
	dkim=pass header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=X4PG164r;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB32606A32D
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 19:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB32606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=soleen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=soleen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=X4PG164r
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4b9ba815bso65869357b3.3
        for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 11:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=soleen.com; s=google; t=1796068666; x=1796673466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
        b=X4PG164rqTwtyxjTibdF1tteyELJCUokAhycYIH5AVGwLBQINPAjV/CIPtWDcAiRrx
         wlogcBReQafCq80MhWKC/AWNDhTf44M2KYw95s286M3oXp+S962V8l64dbWc/egP9/1/
         e8yn86v8M+YS3s707wxWjH/CzI800N180nBMNVZWJw1YnPYXDwFTHL2ce5hzEjAUhat4
         fRejZqKu7bWHylkkrgKCuBAfmC5tCfYnF1m/u4KUVxRMS0Ozp1snPSpZBC1JIhJwYC7L
         SnCfyiggYcU3ha3k7w5CgL5BRy4unZ1QRmJE4BWhgNIpLtu8nmatfj0L+ygTmh9JABke
         18Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068666; x=1796673466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
        b=VfGPU3QZ0BnHUFOABNy8TYfWXVq97il1Nuyg3JNljQ057PCBTIykDegN3zIKP0yJCl
         dl4LA/EaQRUFjoDxO4TFzNPppwS8wWhGQFduRV8tj/bmNaGTqNTnD1DhfGtP6yTx2L+A
         5qoj2wj43HjRAaee694V2xXI8pEXmHB+bTl9SHjukbduC29lyThQpQyXIJi7JipowL//
         5iXUvfSbBjwkiHBAhAbItjErlSVZsm3BbhliEagQxqgOdH2MZFl8gyUJClJxh5Rzu/zh
         Fr6ozMaZgDb1oOOAZyBr3ChrwLn7nYDdmm2MvVERcr3YQI4h+JZ61LvyLFlimuho+cqB
         w7WA==
X-Forwarded-Encrypted: i=1; AL+hErEdCJBd0GABAFpHUItZjAAqE+SlPmQyhBDPA2K9co+v4yOBjUXuQXPFoaUTNWmODvI+MViMcd6OufQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+25aQYFLs9Z5kqpwd7bus4YLP9QUDE/T5hxs8zb//3Uu9luRyc
	RWYld+GwmMBib5dNg3KBJIn6w6JgYK/BKuVwKuMEp7rabzGwPBM6wjezsbnV35dByO8=
X-Gm-Gg: AZFdTZfTUtMHRNdFySnlGE9li2xrhl4RXnsnUUPkmKyuppQ6eMWm4Vbk86q9xmCKPiH
	1hAAHR6/U3iwq8BeIKTElc7aacWTnofxThPEJNLr0TFQZhtT7NvSj/bucvQ239WrGAvzmBsh5qD
	aXT46whK8WWQm4qacSI8be2b+8SyvCDckqW59IW7RrZdCtzaHbu0DyzZotEORq+8u3X+YKGVh/j
	gsDzSxMbV/6xgjUiUli2QsQRPNDThL+bfTfMROPqWlEmtZiJ46R8VHrjDZdJCAl7o3At7bxunzO
	gabt/bIJ5IV0TxChRSvoSR0xnOCGfqIKBLMwPPjH6+PuWAqpsgnFBrhtIAmr6WVf8LfSOzkJKKz
	/i1hy60R5IH0/f5DEMKyLi2NOrZ9oD0xXLJhyhlsthqvJpz9ldsemPbps1+/eqfsLfvg42WgJuj
	J2lzI0KcbW1HuGs3J4Gr74OlvrUd0krM0VUVLaU52IkMFjyS/ZJiMlM3M1IenDhos0q8e2UXvP2
	RmX2BmA208PxgvsTqzkudXXBQN2xwDEvo6uTbA1PmQrMapWEomKbz7wIiBX+tpnsZ+lLRmuppBO
	6J2OqRmhMbPwdf6q69bSd4S158BnHqm8BO+CGGTVrYGLX6Qnf2io2rd9raPuCKwfjsVGLLu9cYB
	X4wfDxTFXBzH8B5Njpapjvixuj1dzPuszrPbK2yNXrC9p1OfDOvTi
X-Received: by 2002:a05:690e:134a:b0:67e:64ae:90be with SMTP id 956f58d0204a3-67e64ae970dmr7566059d50.66.1796068666018;
        Mon, 30 Nov 2026 11:57:46 -0800 (PST)
Received: from soleen.c.googlers.com.com (57.233.150.34.bc.googleusercontent.com. [34.150.233.57])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm15766501d50.2.2026.11.30.11.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:57:45 -0800 (PST)
From: Pasha Tatashin <pasha.tatashin@soleen.com>
To: rppt@kernel.org,
	linux-pci@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	pasha.tatashin@soleen.com,
	dmatlack@google.com,
	kexec@lists.infradead.org,
	pratyush@kernel.org
Subject: [PATCH] MAINTAINERS: add irc channel for live update and kexec
Date: Mon, 30 Nov 2026 14:57:43 -0500
Message-ID: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Add the #liveupdate irc channel (irc://irc.oftc.net/liveupdate) to the
MAINTAINERS entries for KDUMP, KEXEC, KHO, LIVE UPDATE, and PCI LIVE
UPDATE.

This came out of a discussion at the Live Update upstream meeting to
help sync the Live Update roadmap.

Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>
---
 MAINTAINERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1572f6c905aa..61d85c2a7831 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14418,6 +14418,7 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Dave Young <ruirui.yang@linux.dev>
 L:	kexec@lists.infradead.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/admin-guide/kdump/
 F:	fs/proc/vmcore.c
@@ -14764,6 +14765,7 @@ M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 W:	http://kernel.org/pub/linux/utils/kernel/kexec/
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	include/linux/kexec.h
 F:	include/uapi/linux/kexec.h
@@ -14777,6 +14779,7 @@ R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
@@ -15522,6 +15525,7 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/core-api/liveupdate.rst
 F:	Documentation/mm/memfd_preservation.rst
@@ -21553,6 +21557,7 @@ R:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 L:	linux-pci@vger.kernel.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/PCI/liveupdate.rst
 F:	drivers/pci/liveupdate.c
-- 
2.56.1.839.g22a8290db9-goog


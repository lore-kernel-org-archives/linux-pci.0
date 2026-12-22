Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909803;
	b=JC31GhU5CHUdBJmooXcSKBk7stOuwFuyl7McKkFWzkwK4WyP8fUX0iZDJYiRWJ18uYW1
	 HXebExiSAWamM81kRanqaw3uPpR/wTs8GwiIHbiaSh5q6+rgpFbYtFFtlexoFBtLJ0uNf
	 cM98wi8xQfXzXpeA70Mmy+Sns1UbjCMb6dCllqb3DVV2uvphRwmVbTfSHmJhDHH8pR6VU
	 4vmXWwlv3IFWJ/oR2mMd3nIKSi+nwQbntxjRD7NlEP5um2n0EVL18gI2Cu7a6sOV8hRCg
	 EtG/juHnQVKp+cbupXSeIsMudysYxNXayu8SR1pjKOFIo7zum3gPBkDwAR9l394B9Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8YgiFtbpZQU/be8+hcrQd/NpDo5nP2GexA6aiHf1Zbw=;
	b=Ux6cJkMCbmWDDEHbdzCsScUs5AlcSAfD0Y+OG0nc3FUu6naanoD4pCCueY/SMBQmGgnC
	 A+SYizrEQ3W1UBxe3uIn64JEJVGfjtvL8/FV6S9BtQ2tSbZ6VqNbWiv/0zmRe3kIJesGi
	 I+PyrgH29/kWjyroskW7ghmIlQyHAC58eQV98KI77vmFutO8wJcQDL20WH4w7Uz4rlF5z
	 +sWhouz9M8JvW4Rndb8QIIpOCsOnLJHAOArd7umxbAerMCfEq1Lcv5syS5BkclDG/0DK3
	 m1ZA+4I9cQP/LVcyf5BcRahQXFjRQM3dnwdt2RTkiXfyG7r+a7Lr0cDLCZoVpkRXaSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrFTvqTN;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9D7606A338
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 03:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC9D7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrFTvqTN
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-91c847584b8so3021076d6.0
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797909801; x=1798514601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YgiFtbpZQU/be8+hcrQd/NpDo5nP2GexA6aiHf1Zbw=;
        b=xrFTvqTNAp5qMaSeXCo3Pc4am8bV8AKPPBxweoEb4DmtieoUHORkD0HYdB8dFLZ4cO
         H81SlQI87xErkyHnqQYhd3rD51Woi2c4ZtqPpnV8uczK/+SFN4+qgzFjdTfiwGNz9qCE
         Kj3EF0+4nKTou36IR8wYQoUnK+k2hFsRyiRc0QyX8DqFBbxMV000nggxnN0Ea33Zcy7J
         Il3CoeM1pYoGt9+4VA5tuSKnVLx0nfhhe+L/FtDLLARAOnJWepcn+k5tacwzvia2xi68
         LV1bxP4KptFktEHl9gXZLiOmmr64MQEhjgY9Hz/L7khjWzXEcYGP/YF3ItRKizp28iD0
         VBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797909801; x=1798514601;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YgiFtbpZQU/be8+hcrQd/NpDo5nP2GexA6aiHf1Zbw=;
        b=0U19ioZqyOUuxQClbIu5EHhFEIc7OtJu9aNRvz3iBapRaP34fHBw1OYS8zPGlVeXqA
         KYr7GT5dsrnKzhPFRY61+at3pTEuTMAHQb3QWwmAfAz+trloMCJPUXqXwPiD/zRtUE0f
         c3DS/hd+G9iGeiaWrQniZMECXvnKo8SoFwRcyu47wmp3du3R9LftsMorKJyBtUaURI1J
         5OplKTMT3O4kcQRiulhu3b4wQoEH/HKjLaWE2zMJKbjLOCpOUrz0aFeQgHsawmOmHCvT
         U1nkl+M8hFSAs2hVc5Jxm1doVQVFQ+W1zMQt0CgmxXf0/pB1KDM8XcZinV4R/RCLNId4
         McMQ==
X-Forwarded-Encrypted: i=1; AL+hErHpyxCdo+SpY8WexglsNrGmcpWim+gzBd0tqCDyYmGkQGUmKbQK8xYUig5VHxv8GdODK9ul67v6s3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpGRTd0+CLtbXSrpF0BuVm7jr9s3ysGw77OTxPlyTbSIzu6UNP
	dYMMtDZmXg2Kd5b004BZ+FK1A7mbww8QgZ1vY+sqVx8B2R3UafD0pjT8
X-Gm-Gg: AZFdTZc5PRjlJYIVZi6HmoqzSKpkNxAMnR6ryOaclZ4/PbD+cTr8J2vWOr2oo0XLXKp
	W/99uz7GWgct68azVlL5lwItuM5iivQpTeT+vXpo9GnYFsi6HtHOegMu1KAR4hsZnFN/0DhpBu/
	8hSEQNfB9wJuMQLtHn2TXUHlluws3UBJ5ulBfCTvWXJ31w4l1Z5b3yE59A995CVmeemvxQZJ5PF
	hHAn/r2fUL1ir/lAQOahR9p+1TGyKbZekxbcDJiuY+jt18Sgk3UM45F5ODW3g9cncd7qabTREtv
	oVu+ySvYrNko/a1jFytg+5SWP2BPVDtf7sV1hvJHVAJGMwKwMmwOh8dzbEFODGtwysVxzO68Efs
	2jZ6TwkqBUnZR8Q7gh/1vmH1z33xpYqhbqrRNp5tFf1MBe/QEoeY9q0/ySVSuxXunggG/IKY6IZ
	8JfsIgWC6qFLPITXcJ6Cjn1HlM4+kvHEB+4mNxhpHURCKVOEy2jZEHUaoHqLKgVio/Oqp7FAgLA
	MOugF6YPlMfWjrbgD++Sb/ZFebpvRHUC0YdvBmA2i4nQjaBj62/Dg49CvlowCJqtDWqruRPjr0A
	/72I/7XKFIj5o4loCj2Eki2totW/EgujSanPZyrlFnkjcpYiiUqyfvirUrmRsrZNomVvBIc=
X-Received: by 2002:a05:6214:1d2b:b0:923:cdb0:d6c8 with SMTP id 6a1803df08f44-9249d049ef8mr37871026d6.33.1797909800835;
        Mon, 21 Dec 2026 19:23:20 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm63833626d6.9.2026.12.21.19.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:23:20 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org,
	ojeda@kernel.org
Cc: bhelgaas@google.com,
	kwilczynski@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	andrewjballance@gmail.com,
	linux-pci@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: pci: reject non-MMIO BAR mappings
Date: Mon, 21 Dec 2026 22:23:16 -0500
Message-ID: <20261222032316.2324296-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

pci_iomap() can return a port I/O cookie rather than a memory-mapped
I/O address. Bar::new() unconditionally wraps the returned value in
MmioRaw, violating its invariant for port I/O BARs.

This issue was previously identified in the proposed port I/O support
series and remains unresolved. On x86, accessing such a BAR through
safe Rust can cause a kernel page fault in rust_helper_readl().

Reject non-MMIO BARs before requesting and mapping them.

Verified using QEMU's pci-testdev on 7.4 (c912c0c963de). With this
change, MMIO accesses continue to succeed while mapping a port I/O
BAR returns EINVAL.

Fixes: bf9651f84b4e ("rust: pci: implement I/O mappable `pci::Bar`")
Reported-by: Andrew Ballance <andrewjballance@gmail.com>
Link: https://lore.kernel.org/rust-for-linux/20250509031524.2604087-1-andrewjballance@gmail.com/
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/pci/io.rs | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/pci/io.rs b/rust/kernel/pci/io.rs
index 953e16735c6e..a87e4f474709 100644
--- a/rust/kernel/pci/io.rs
+++ b/rust/kernel/pci/io.rs
@@ -8,6 +8,7 @@
     device,
     devres::DevresLt,
     io::{
+        resource::Flags,
         IoBackend,
         IoBase,
         IoCapable,
@@ -197,6 +198,10 @@ pub(super) fn new(
             return Err(ENOMEM);
         }
 
+        if !pdev.resource_flags(num)?.contains(Flags::IORESOURCE_MEM) {
+            return Err(EINVAL);
+        }
+
         // Convert to `i32`, since that's what all the C bindings use.
         let num = i32::try_from(num)?;
 
@@ -294,8 +299,9 @@ fn as_view(self) -> Mmio<'a, Self::Target> {
 }
 
 impl Device<device::Bound> {
-    /// Maps an entire PCI BAR after performing a region-request on it. I/O operation bound checks
-    /// can be performed on compile time for offsets (plus the requested type size) < SIZE.
+    /// Maps an entire memory-mapped PCI BAR after performing a region-request on it.
+    /// I/O operation bound checks can be performed at compile time for offsets
+    /// (plus the requested type size) < SIZE.
     pub fn iomap_region_sized<'a, const SIZE: usize>(
         &'a self,
         bar: u32,
@@ -304,7 +310,7 @@ pub fn iomap_region_sized<'a, const SIZE: usize>(
         Bar::new(self, bar, name)
     }
 
-    /// Maps an entire PCI BAR after performing a region-request on it.
+    /// Maps an entire memory-mapped PCI BAR after performing a region-request on it.
     pub fn iomap_region<'a>(&'a self, bar: u32, name: &'static CStr) -> Result<Bar<'a>> {
         self.iomap_region_sized::<0>(bar, name)
     }
-- 
2.47.3


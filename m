Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956283;
	b=dD0lCBORAzKFP/A5R0DznPmCws8Da/z1OcGZRzMjcGDFHqYxXTtFSoz6raJ6YV8zg6NC
	 9yCRJ6AIW/lhosS8bXzkjZCh2qRqW7T8ZMm2/O7YRDv3QNxINzAnyWdtC31SthXpBm7lB
	 L0jfk8rVLLP6ZBfY2jMppEMZTcprPmYOepz6dfK8PxTLx8iBt75KVqowWteZMok5I9f0c
	 Sr3a8W0yxts/wB0uOXNb7ysz9OEJUzROQv6IcVaxwdOKdTl7R7O/d3XHyhooTHjn73Lkr
	 0Yz3vE9nFziab1p6LOaFFc6JPTW+C1KPuCZe3RDoU16xQHskzTKPQ79QCc+fqRKelZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=knlm1rvE4cgx92h3y0SZ292EW/VhB46LtN+3sDwcr0k=;
	b=iYmSn1tgMcVVjWZSq7st/e7KSkIw/dxhm79BAC7l9ZZCB8fy03C/9+OvPe5GvvgZsHwK
	 XgzyVlTZqbyEi9hotPn5v/RqZ1CcLTPzV2WuaMJsUgSPpHjleaAiG7GKY+n3XGVtS9Ob9
	 +oQjueQwnNmKXu3zaa54CD56cujUX3VM8aztwI+WUJwZbAxjrRFlRLOkBC/Fe82+42FAL
	 pFcZxUIGTjA1xmc95YfcHbfA5y/w+5RHaYTWix1Gm1eO4FvqWF+BuWLctRm26ztEczfXH
	 lhTlN+UqbdLveXDqkr5JsPNor0J68CsNPDtLscCJJSflkZbBO99uiOnHKMTUI/IHRmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipYsuGIf;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE98606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 16:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipYsuGIf
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9264bb8f4d1so4335796d6.2
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 08:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956281; x=1798561081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=knlm1rvE4cgx92h3y0SZ292EW/VhB46LtN+3sDwcr0k=;
        b=ipYsuGIfk5thTgNaGWo2YLH2TFekYDEz8xgh/0QNO8t1kKErqMGsHf0EKMVulX9I6g
         ZFTQXcCfWHTvutJHKZd8/9RpHsJNrKaUJbkLVi6nxniDSRgpvH0Vy0BqHgJuYUDWkjEI
         mPTVRi7vWkKsBD1V/sg0jVeuGcJWNTh1OORuSIlyMDQIA9cp+shFEr5YjFbathjqIMFa
         8ev6dZGDp0wPt4B1jjOBRxTZ/tkWXvDlgfMF/sDDkftM+G0R+hXqihn4Vopdxihn5UpQ
         WBsuKyTeb0YMqfa6hfqHWxipKwPYX2pZn2hW9FSFyKPl9wZeYiEIct2QI0TxLTnobtLo
         ry+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956281; x=1798561081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=knlm1rvE4cgx92h3y0SZ292EW/VhB46LtN+3sDwcr0k=;
        b=jw3xcFAk3FCSROh3xxcW9mSeKWZubitJFeJbzvr4g77Y3JJ/IT5mYlY4gt+b8+AJ4n
         f3D20VmokZnm74eNBKJHHo6TKH1McyVX18ZC60IV1bNHE/3MZ9bNf9Vco9IcIvbLTAGd
         vlxtBZ/6NOZQziuiJiHDiWQSuCT8fzVBdpB7CxJymAVykwc5toif+/Nb3pXawqOLtNnS
         UrJIDV9vZjRBh5upNVFdO1NAEBnNkZDGrItV/j9dsDWBwg41IxPPRuKxN0Wnzby+4bqH
         Chcm8lpBVgKFVXRR+lfOEpg+nPAtnpq3O6oBBAJgYdpNOrqcL9tVw6BAq5o4o/icTPDK
         t+DA==
X-Forwarded-Encrypted: i=1; AL+hErHepmeCXmz0JfoTVJRLyfTM2LX5B74rSYvza1jICEO/tKG9uKZ6yvoBzokVNKTWY04Ubr8k40nvDK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDrquEh4tuZu2bH4ullq9mdzPb7qRll3AMt39qHcuM2yqq37CS
	/6kIH5UFFCzgGkAHgZttcRVM6UKQvQRAzY2A0xvpYxRB3Px+OzFKbfgY
X-Gm-Gg: AZFdTZde/DGSnSHIVZgIKR+2wZchXm9R2lEnafz36g7srqRZCAQX/lE2L8uGhEGpgbL
	+76SC3JbEqKrAwaGZhv0tk0Tqis2RREdPZLymbFpX7viN7JdHqf45Q8l6V1rCURYR3lGv5uJYqb
	7LgOOX5mQ4Cc39lcsdyVuAEoB8xIfDXCrj1i1B5nPOPNQAKsilOSWFJZFLgVOLDU2feAww7nP6b
	O42RA2wkMwaBaGm505gCTUG4kycJn+WEkR6glU1XJ9HR4kBZAa+MuZ8fcsaQr8gGoWCyYFaeBPw
	oCH6IEKqPJ3eiL7PUXdRIphDbdDnJs3Wcbij7dGIH8VxHY7HJ8+954TC0YyeZSWmEuBNWUbP+89
	CsXtNLwXZZ+K+5ekshYa9pt5+ceXf6QquGkeuPvs+ccffkyov+OVlh3+tA9xyioouPROcLXYxe0
	5exTy9pbgyYdyXTGsGn/a5EoKHx0PdwByq9qi8tyz2AgNSjhpgX8DgGD8R06oCnu61Cn8BN1sXx
	WGVPXBE80KKf+JL+Lmlj8pRrYzUQrB5r16anGh6YbcSuL0ubf+SMJ4x/6+nbx9bN+lInuC8VBew
	N9ZLe5szVyoCTgO5aa1OWBxj0hd47ltC5aE9i8eRwab50/ZsXmnR6MIi83k+jZehWn6SPd4=
X-Received: by 2002:ad4:5745:0:b0:924:80f5:6958 with SMTP id 6a1803df08f44-9249fbf0b70mr51681206d6.8.1797956280978;
        Tue, 22 Dec 2026 08:18:00 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm42006626d6.26.2026.12.22.08.17.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:00 -0800 (PST)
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
Subject: [PATCH v2] rust: pci: reject non-MMIO BAR mappings
Date: Tue, 22 Dec 2026 11:17:52 -0500
Message-ID: <20261222161752.2552094-1-georgeandrout13@gmail.com>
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
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v2:
- Drop the unnecessary documentation changes, following feedback
  from Alexandre Courbot.
- Link to v1: https://lore.kernel.org/r/20261222032316.2324296-1-georgeandrout13@gmail.com
---
 rust/kernel/pci/io.rs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/rust/kernel/pci/io.rs b/rust/kernel/pci/io.rs
index 953e16735c6e..0c08281f82fe 100644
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
 
-- 
2.47.3


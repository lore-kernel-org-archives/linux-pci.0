Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497855;
	b=OYEb8D7Htqt1zAhYH7HsMYjJsetCn2QzT3q5bjSAZQ/fMJ8p3hb+bJJ/4kyV6U4PBuO6
	 /iTj8jtK8Ri23Hbat+muBw+h+V+PDgPf4tQjivoC+bWIAFYWiVwvI6Kprl6xFtoXss18N
	 XLRw8y/klvuw+/QIxg7KU85hRoR683ZXJDNLCS8jRMlLIH9WuBgXqNtexmFSKtG5We8QE
	 gJOOd40GqZYCPooncfkJ1fNHl1qm8sPIT72++ggwNS6PByDYM6AczTHbRrl6KljE1OltP
	 RV8O92y8Kg8+tnmYvMvlSu8MZozO3udRVs6jzdY3qdAJ4j+fwMv3/rGh4k8DtLq3ZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497855;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=vhxgbHOoEK7LjEHKajAqLoe611PSAPZUZJcLY/ymP4o=;
	b=JZurwuQiwtTR7Ozhb8PjkbUJ6Hs4bhRC6vG9ElazzJCGAexqjJAuhQ5QFsowQSvWncrR
	 faE/lXLGDtcJtnFlgkkuLtBUUgEO5CEFqLrbuN32r175TLTBPtAwVZqdGYfHUUK8U9Y1H
	 4w6vy5t9cmtxnJo9xU9jN6tzs13c4MSi4nbC2BYhEgbu7uIQwzbCtdhqnH+sY/D2h1C3p
	 ZbpCF9+MnDnAIoP9Y0+UMUbbpq1RxeS0GnANjS3+2MCocAsujwXRS6K3IgTBag9haZUq1
	 HbqHmhVFMCRRApRXULA108Z9QtHtDblzmsKA7LoqXeGfhaKti+yrU7nfae4j1Zlll7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jEYtdUhu;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495FD606A68F;
	Mon, 28 Dec 2026 22:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495FD606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jEYtdUhu
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jyrx72ntHzMlnL;
	Mon, 28 Dec 2026 23:44:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798497851;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vhxgbHOoEK7LjEHKajAqLoe611PSAPZUZJcLY/ymP4o=;
	b=jEYtdUhuGDGKQo5/wDx+hMOlkPCGcqv/8mIi9tDlUCP20Wzh6K0jnd4W3Qu/q24g+vW21j
	HlpX0RRHEizf8dvp3ha0IiuGu67JwFklwRgj9gZMsYWDQ3xvZx+qOLJG7Zh/nkWFXYhSsZ
	rn/r7CBEebJUn8HR/oLa4Pl9BZON6UatoWq++mQprcc8DNtOVQvR0J+FX/XKJQ3p4SdlYP
	w5LZ6mA7Vksb9y5ieSNJ0thjquwKhoXhA7gIyAVBLzwxsRtHhgNVf2l331lb0Dds2aodZV
	5mb0VOvmcDpRiiuzfnJlVAB6GwSL2aJUoTfQ/h2ODFGTuyIXyJoQmIIyqRD6rA==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Mon, 28 Dec 2026 23:44:01 +0100
Subject: [PATCH v6 3/7] rust: pci: require an enable guard for
 `set_master()`
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-rust-pci-edu-driver-v6-3-b865661fb8b2@mailbox.org>
References: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
In-Reply-To: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
To: Danilo Krummrich <dakr@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Lyude Paul <lyude.paul@maintainer.cc>, 
 Lyude Paul <lyude.paul@maintainer.cc>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Lucas Costa <2000.costalucas@gmail.com>, linux-pci@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798497844; l=3253;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=XMD+08usEgxBlc97LfLliioFiNtINyf0R8SZyBdGP1I=;
 b=vR1/ivPgUQq1fzBqMaAcJ2NQbCzAXIt+b2KbriuZiFUv9Yw+AYib6gm47MU4UxN9OJpL/Am+N
 /Y60A3MpLiBAojIqQsCtj3Krs4GkqAdrv+weT89ucIWaOGfFWY5jv+Z
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-META: e8f3fxhyhfhxkjytpakfzwdhhgw7aqmr
X-MBO-RS-ID: 511c5692c31ebb77cf0

Require a borrowed `DeviceEnableGuard` for the same device before enabling
bus-mastering. Check device identity so a guard for another device cannot
satisfy this requirement.

Keep `set_master()` on `Device<Core>` to retain callback synchronization:
the guard is shareable, while `pci_set_master()` modifies device state
without locking. Convert nova-core and the SR-IOV
samples to pass their enable guard.

Link: https://lore.kernel.org/rust-for-linux/DLNQ5C9BTIAJ.1XEWLZ13TU1VF@kernel.org
Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
 drivers/gpu/nova-core/driver.rs      |  2 +-
 rust/kernel/pci.rs                   | 12 ++++++++++--
 samples/rust/rust_driver_sriov/pf.rs |  2 +-
 samples/rust/rust_driver_sriov/vf.rs |  2 +-
 4 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index e8c6a6d7be32..52871d80f721 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -114,7 +114,7 @@ fn probe<'bound>(
 
             _enable: {
                 let enable = pdev.enable_device()?;
-                pdev.set_master();
+                pdev.set_master(&enable)?;
                 enable
             },
 
diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 6ba92609a88e..7b98a85d46f4 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -875,10 +875,18 @@ pub fn enable_device(&self) -> Result<DeviceEnableGuard<'_>> {
     }
 
     /// Enable bus-mastering for this device.
+    ///
+    /// Returns `EINVAL` if `enable` belongs to another device.
     #[inline]
-    pub fn set_master(&self) {
-        // SAFETY: `self.as_raw` is guaranteed to be a pointer to a valid `struct pci_dev`.
+    pub fn set_master(&self, enable: &DeviceEnableGuard<'_>) -> Result {
+        if self.as_raw() != enable.dev.as_raw() {
+            return Err(EINVAL);
+        }
+
+        // SAFETY: `self` is a valid device in core context, and `enable`
+        // keeps this device enabled for the duration of the call.
         unsafe { bindings::pci_set_master(self.as_raw()) };
+        Ok(())
     }
 }
 
diff --git a/samples/rust/rust_driver_sriov/pf.rs b/samples/rust/rust_driver_sriov/pf.rs
index 7c7f57d77932..92257cde26d3 100644
--- a/samples/rust/rust_driver_sriov/pf.rs
+++ b/samples/rust/rust_driver_sriov/pf.rs
@@ -94,7 +94,7 @@ fn probe<'bound>(
             },
             _enable: {
                 let enable = pdev.enable_device()?;
-                pdev.set_master();
+                pdev.set_master(&enable)?;
                 enable
             },
             pdev,
diff --git a/samples/rust/rust_driver_sriov/vf.rs b/samples/rust/rust_driver_sriov/vf.rs
index 6e4c863cab42..381c305be06c 100644
--- a/samples/rust/rust_driver_sriov/vf.rs
+++ b/samples/rust/rust_driver_sriov/vf.rs
@@ -48,7 +48,7 @@ fn probe<'bound>(
         dev_info!(pdev, "Submitted request {} through PF data.\n", request);
 
         let enable = pdev.enable_device()?;
-        pdev.set_master();
+        pdev.set_master(&enable)?;
 
         Ok(VfDriverData { _enable: enable })
     }

-- 
2.56.1


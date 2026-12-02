Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236650;
	b=y0XBghqgkRzCftTMvr35ZKbfnb9/A+hWfCvVcdGOZ8yBYyYMnZfsg8cRnbawr+Bi3YQq
	 6fU2ebQ+V4oBHZZA7b8IVHicxDU7sDDbpCTzp6wCXAGkmg4rb4mNIlbV2BEbFZnQ7vMWT
	 l993IhTms/MdK9338cOEBCgQRa4WfUUXPapEcOy4zJiJGav3ie7uTVE4phvcUsA42pkYT
	 f6gLr+yCCXbucRXgVa2gUZ0lQW7VjpwiZFOs3KGasEFldC/UdA3SCtIMNkHH+0Cm9fMVY
	 8vc26fc6wnABxjowTSLD8fyvnRE4K5PsvsCwvjio4T6O0YNAYg8ODbOD0KHoX63bHdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236650;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=JVwxFl3i87ACzzY01jF8iJtpR7V56BeeEyd69JLDfds=;
	b=Qs/WNrn15859hQAFUC3f0Wgxro9GqhCflhmVKU6K8PcM1Ok6JpaLbusyjChGhE2GpHEd
	 z1aauHIHXQrsL2xDWVtfhaXnHn1cv2Ik4SHvjMh1YzRo//8b3HG6hcWjk79Pw0VDwkdxc
	 lYVuU9jLZ6E4GEmly5OXvqbY5HDL0HIr52c1WeTlB3Y03qTOGCcyv1mzJJxACw0SF8y/k
	 u/c3mu0i4jVlLb8jL7zTLqBXYDagJpDjZ5N09Jm0wOimlr81YMvb3+UPtyiiDaz9yje1I
	 WIah+gcjcsO5Uj1QFWSYWayHKlJp6rcqWGWtO7uUnn6JM744nQFRFtN7beUgDfv5DHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="h//Pb6Pj";
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DB3606A680;
	Wed,  2 Dec 2026 18:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DB3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=h//Pb6Pj
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jfmh96ZvbzMlmh;
	Wed, 02 Dec 2026 19:37:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796236633;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JVwxFl3i87ACzzY01jF8iJtpR7V56BeeEyd69JLDfds=;
	b=h//Pb6Pj1kdoNl9HKFAJ814yoSve9/+1lp9bH7K+j7mbikuLVSB9cq/M0RSsHomwXPdaJz
	MdRND4At2CgV4EGceSzXFg+ZSScUbS1QsJY2wxhQyruznxnhQqnk1L8T9wuEQchhjsYeFF
	JY5whQvPnGT+1HdvzOkRS1bnwgVexuWoD01Cu8zGgeiP4EQyZv4mmnne/xhcoDgzEbFhtA
	tiBtdqwbpViXWmzl4k+NwHVC4nSrV+vPf2hpVbOREfS+Zq8C2nbTj5lT460btTewNvoWZY
	nIKL+PmngLTQ16QfDD6aVQAtwt4+wBL6JpDAaxpV1kEHNTab+WTa090oyTetYA==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Wed, 02 Dec 2026 19:37:03 +0100
Subject: [PATCH v5 3/7] rust: pci: require an enable guard for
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
Message-Id: <20261202-b4-rust-pci-edu-driver-v5-3-f7d23d6dbe20@mailbox.org>
References: <20261202-b4-rust-pci-edu-driver-v5-0-f7d23d6dbe20@mailbox.org>
In-Reply-To: <20261202-b4-rust-pci-edu-driver-v5-0-f7d23d6dbe20@mailbox.org>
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
 Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Lucas Costa <2000.costalucas@gmail.com>, linux-pci@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796236624; l=2151;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=DcCDk8OolS6c4i/drxuX/6x0LnX3geRMpJS4FypfjeU=;
 b=v0u6DEjQMEfOwvzpkSzeBDO2+aTDzMOx4XXfHn+VBtzdWCLByLdKLF/vxJRqAYj1Uo4g7IVyc
 IeTbEhixlmoCxnSQtcbMcaW9Ctj+E1mfoTx0WGrbU6pGomjfVMT025C
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-ID: eadeb0c0c7804d850fa
X-MBO-RS-META: hquzz1bx9ijy1r4y5jg7iddo5kprmopo

Require a borrowed `DeviceEnableGuard` for the same device before enabling
bus-mastering. Check device identity so a guard for another device cannot
satisfy this requirement.

Keep `set_master()` on `Device<Core>` to retain callback synchronization:
the guard is shareable, while `pci_set_master()` modifies device state
without locking. Convert nova-core to pass its enable guard.

Link: https://lore.kernel.org/rust-for-linux/DLNQ5C9BTIAJ.1XEWLZ13TU1VF@kernel.org
Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
 drivers/gpu/nova-core/driver.rs |  2 +-
 rust/kernel/pci.rs              | 12 ++++++++++--
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index f0aebfe705ba..94f207c6078d 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -107,7 +107,7 @@ fn probe<'bound>(
         try_pin_init!(NovaCore {
             _enable: {
                 let enable = pdev.enable_device()?;
-                pdev.set_master();
+                pdev.set_master(&enable)?;
                 enable
             },
 
diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 984ee21fe3bc..35a36b4a946e 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -517,10 +517,18 @@ pub fn enable_device(&self) -> Result<DeviceEnableGuard<'_>> {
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
 

-- 
2.54.0


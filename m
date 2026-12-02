Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236648;
	b=xRxCvLZzI0rX/AK0RtMBAoOBdwyOjX78KalJMysyHuWdf9TkpZjBlV1yG0s5W+xUIFLr
	 /vwHGpDRG/AyxYlSErR3Uot3eudK1tyALhWGUNG3T/XGwVqdkwOVvLWmsxYDRn5EmNClm
	 b41FwblvVg5hA0wBzdaUzI0DvPUU8YLUnjVuQTkfq7NSXya9UCwf+Kq2GY04sgy6bj4x7
	 xYYxi8Zaye4dbl0kAhIlz9Oo5rosAlrjVgaHmSD/Y+iTalz0Pr62HjIn3knBpg1l/s05a
	 qhy04S5wSvIGyd2Rvtu08FECfMmVw5lYGYu+WG6OtcWzlPS9ejzq8a243Vl8ican+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236648;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=JYLA0Ke+3sJbrc3iCXNlYk5gEYQZ5rzbc6XZp7sWvhk=;
	b=LTG2X07T8oZ2EvavbIuZfQLEHY6HW/xIxYu1ZxnvmXPIUglfkqUSlazAKMUga4boI/0q
	 WcwQsepJBk5GkuUDPMCcX38kUuYGa9UOghUqG/ThkqwORsASoCLZ4eYDv3LcBFVYdDjSH
	 oj++b1vUUbZXxuy6rSW4fAMrItp6bVdSDdb1Q+7mxUO2f6IUTexirvXtnkfycdp+q1t2d
	 4op2OpfsIzp6Cog5GbSOC5N0jPG/EAgLfbfOxAwKf5XHbukVnwmufZvE27p8c3RW8nF2X
	 +pT06a6oQUbe3q2amtK7GISdcdLD/vbncYXuKbnFI7DctXcNo9sK4tYK16K9E9s+Uqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=gMjQzDSi;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1D9606A69C;
	Wed,  2 Dec 2026 18:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1D9606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=gMjQzDSi
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jfmhJ0Fj6zKnyr;
	Wed, 02 Dec 2026 19:37:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796236640;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JYLA0Ke+3sJbrc3iCXNlYk5gEYQZ5rzbc6XZp7sWvhk=;
	b=gMjQzDSiCxDJPYYoNF9595PlLY0h1H3yL63IIkv46xoj3/0O0nrnm2NR4n0DNcYzvI7zcp
	YW8PVJPUuhk+4WsnFKIO07/cwt6EFnzbwzqXHDMCVrO5420Dohtcngb7P3M9dTwwpUmzMx
	fibAfwUaAmb+6oTH9BFlGmoKyQdSyHcC8w0MXX1UQzbhHXufpGicdX5xUY0difwwICdOVL
	Uj+0Dj7U4/nzFEFluD1F8ZVdKr1CuXZ2FluE4AYlj177mq1i2wykhP3W4Ht29NdF3/QKX3
	zoc8aeYdy3kjP8nD+13X96sctG2cvhXhtLw3DbchX1AMtoFsXZPKeiCS1KKOHw==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Wed, 02 Dec 2026 19:37:06 +0100
Subject: [PATCH v5 6/7] rust: completion: add complete()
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
Message-Id: <20261202-b4-rust-pci-edu-driver-v5-6-f7d23d6dbe20@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796236624; l=2193;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=MmZZ4ucMvHvyA1WZaAxJGpnj2dLJzfqKfaM3nwSeBm8=;
 b=KmCiywcd4mBe5iB7W3cCrBCBlZzI246Hzsb9cMyBCcy8f5HyHyHYT+FsdxApZBTBRJw9BwN5v
 aiXophXkAczDQ1Gf2MB96y2hBP2Bx+1ce1NQbvLlnFajUKq5TbhUGUj
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-META: 5oyxner753jjn6xjaao59ygrntzzhq3t
X-MBO-RS-ID: 5616536fb33e0742007

The initial completion abstraction only added `complete_all()` and
`wait_for_completion()`. `complete_all()` marks the completion permanently
done, which makes a single `Completion` unsuitable for signalling the same
event repeatedly: once `complete_all()` has run, every subsequent
`wait_for_completion()` returns immediately without waiting.

Add `complete()`, which wakes a single waiter and increments the internal
counter by one. Paired one-to-one with `wait_for_completion()`, it allows
the same completion to be reused across multiple cycles, e.g. to wait for
consecutive DMA transfers to finish.

Acked-by: Gary Guo <gary@garyguo.net>
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
 rust/kernel/sync/completion.rs | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/sync/completion.rs b/rust/kernel/sync/completion.rs
index 1771bfc0ade2..d8150b7b0acb 100644
--- a/rust/kernel/sync/completion.rs
+++ b/rust/kernel/sync/completion.rs
@@ -90,6 +90,17 @@ fn as_raw(&self) -> *mut bindings::completion {
         self.inner.get()
     }
 
+    /// Signal a single task waiting on this completion.
+    ///
+    /// This method wakes up a single task waiting on this completion.
+    /// If no task is currently waiting, the next
+    /// [`Completion::wait_for_completion`] returns immediately.
+    #[inline]
+    pub fn complete(&self) {
+        // SAFETY: `self.as_raw()` is a pointer to a valid `struct completion`.
+        unsafe { bindings::complete(self.as_raw()) };
+    }
+
     /// Signal all tasks waiting on this completion.
     ///
     /// This method wakes up all tasks waiting on this completion; after this operation the
@@ -105,7 +116,7 @@ pub fn complete_all(&self) {
     /// This method waits for the completion of a task; it is not interruptible and there is no
     /// timeout.
     ///
-    /// See also [`Completion::complete_all`].
+    /// See also [`Completion::complete`] and [`Completion::complete_all`].
     #[inline]
     pub fn wait_for_completion(&self) {
         // SAFETY: `self.as_raw()` is a pointer to a valid `struct completion`.

-- 
2.54.0


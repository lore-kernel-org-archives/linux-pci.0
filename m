Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497858;
	b=Q5RIvlho9a9GKla6SrJI84im5WaxTOBupjjfH64BBMx4qvrV0fclYWk1mt7wyclYBcQB
	 7WqWZvUDjIJvttiuNeTIW0fdges/KcN91lZnG8mbI62++B6peniAua1+DsoYofD+QsMA/
	 eV+x9VBDzDMAhcZRvUHwE4mqV2R9gCG2BGHm0KWREJwXfteK5ODEvXByaXr8Xu3fUAvAE
	 15j+iFeRx5rzsyb6iktKr/R0XIfC1Ypp2e5gaz/DexTe/DdIMr+zN4bIXoZWJlvJpWfpV
	 8dXpmSX7ACy1KamlEukotBeiWD/NngiTPuCYn6FYzvHbAZTTwtu41u2RWY82VhiWkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497858;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=Aooi5ZGfhXO3JwIFS1ogqyf3kydvJ/J5mB/petQUGZU=;
	b=qbnep8qDrF3/geLMNlYF+L77TGzXHjSCSPDmeR5KKUAy7JYhP93Sy6Fjod8EwraAA3DE
	 fI5TjTLEkrMy8AQA2W/DAHe8GhMAj8q3zzUci8e3oJqK4UwLVGKkD9IvtWuL8ueKpg4om
	 Mh11hET36vKDuUczcOdnR0/KQHBXdYefDR44E71dYv86uPKxiBovL2h301yCeYDOUt0tH
	 56S6ElO/YEcdVjbYk4QdgYF915zgIZ+c65EadBW8TL+a/GdxdmbOtCaPCbOjZrkH/JVPC
	 i2Ho3jRCjGUA74NgZANjyjyVWZnH5A006n667vQVWVf+zVCDk/giHen+bA+ePu8driA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=niyPjmcN;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B0860A260D;
	Mon, 28 Dec 2026 22:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B0860A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=niyPjmcN
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jyrxB36SvzKqHm;
	Mon, 28 Dec 2026 23:44:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798497854;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Aooi5ZGfhXO3JwIFS1ogqyf3kydvJ/J5mB/petQUGZU=;
	b=niyPjmcN4FcOes5Cc1tMoEZOwfugAIt0gvaxBIRNDQRRFhlTWr43ZrPrKZ39EM58aEgscC
	hoy0LvdeXogWhYNNm6YXikOetXq3tF8gyxpLHM92Fnei68yJWXzor74qtBXtZRmPisvJCN
	bmIEGgmto020//vLCwpNaDaZZfWNQb3JmKkE5VR1539/WSkwA7UmJp8IVd/C+P8b7OYJ6A
	hR9dOKL2x6k+7CXMhXp7wqnhlS7cduC7XBPLW6AXnWskC6XzYw4hl9JlTChVVcWX4fCwN8
	GleAm2EUMeRTx1Ju+l/G2NOFKQVOGVWOD3Iyg64R0fQJTDI4+byKN8aKoj8rLg==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Mon, 28 Dec 2026 23:44:03 +0100
Subject: [PATCH v6 5/7] rust: pci: add Vendor::QEMU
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
Message-Id: <20261228-b4-rust-pci-edu-driver-v6-5-b865661fb8b2@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798497844; l=1273;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=vRm3cRVlvj6SS2VDenZ1Ts0nAVKp2lBa3+mjz1KKMrA=;
 b=xs7S1diUA9XtXxMXyJDUYGg+SlyMnvrWQXct4VMh76spOZMRiw7EKndjXrqTyxfyd9au8Dl4e
 g6+WlHl7wzoCuFC05TOnXVZ1fUJIqQQXL2KPeArS4C9SdKQEVI8RjH9
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-ID: 48f070b98b24f15cd72
X-MBO-RS-META: it9fma4x3cpncks96cw8udgx9opkjfji

Expose `PCI_VENDOR_ID_QEMU` as `Vendor::QEMU`, so Rust drivers can match
QEMU's 0x1234 devices without constructing a `Vendor` from a raw ID.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Suggested-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
 rust/kernel/pci/id.rs | 1 +
 1 file changed, 1 insertion(+)

diff --git a/rust/kernel/pci/id.rs b/rust/kernel/pci/id.rs
index dbaf301666e7..d17706485402 100644
--- a/rust/kernel/pci/id.rs
+++ b/rust/kernel/pci/id.rs
@@ -418,6 +418,7 @@ fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
     CYCLADES                 = bindings::PCI_VENDOR_ID_CYCLADES,                 // 0x120e
     O2                       = bindings::PCI_VENDOR_ID_O2,                       // 0x1217
     THREEDX                  = bindings::PCI_VENDOR_ID_3DFX,                     // 0x121a
+    QEMU                     = bindings::PCI_VENDOR_ID_QEMU,                     // 0x1234
     AVM                      = bindings::PCI_VENDOR_ID_AVM,                      // 0x1244
     STALLION                 = bindings::PCI_VENDOR_ID_STALLION,                 // 0x124d
     AT                       = bindings::PCI_VENDOR_ID_AT,                       // 0x1259

-- 
2.56.1


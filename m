Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236648;
	b=bI9nQBaciEmo+UvI2N+rS07KJ/flaczQ8UC0pypHjjQBrHxckDjxNB08IPZrf/ZhA8ro
	 x5L17lRPFUvL5e18Jl2CanbnJTLXs0kd0mGtCq7ShJMxxP4ULvVFXZfMlDv6vcZPTe7pe
	 ++sTEghK9ssVVMfkoeo1vo2FYahWJey0Q+9HLxIN38g4VzTOkrfjkyfR+8ANCr7Uiam97
	 a4q4egvj6Koxy6qTbgneJ9ZFujncwTTFfQepTc4NybGLKJX+L/dRT8JOrw4UhZGxs6wG9
	 vgpBSJCqs493I+1MSooCx/DdsY/wv0NWlJ15r19mI6BQ9qCxl/tD5TWrGmypvLr2wNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236648;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=zk4WUdGtMBpXxFlU2gsTKHL5X57Q6FlmfAkxcOewlgA=;
	b=eROX82paRUlj87eFFxeuityZIFFhnaTk01EI3lt+4JVi9gwtpGcfYVbx/VZsySr0syrQ
	 nEH6AUz2nn8Smv/S0v+5J36b5rBFUMmOEt8H1h1w0XNZ+nuEM8xUPMGzwux3csJvx69Uw
	 8Byi2xpg8ISufbhDSBoYS/r5k0SwqGdkPtqzvDXrEtVt0MfNyXnTKGVH48KKEenqheOuN
	 JMRTpjavuTsxzFOG/7tLCU0Np1VpPpVd7zkdQNDUezr+vMOqN1dLOV75eaKxzJkP8O02q
	 LyKJ+bBgkqHtaSfX+VnSEP8wvSd+jW14MVhIoWbtvm3vaXKNssGXDT3m3u7ZkibMppw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=H3s15mGI;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE0B606A698;
	Wed,  2 Dec 2026 18:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE0B606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=H3s15mGI
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jfmhG00VzzKvms;
	Wed, 02 Dec 2026 19:37:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796236638;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zk4WUdGtMBpXxFlU2gsTKHL5X57Q6FlmfAkxcOewlgA=;
	b=H3s15mGIw+8KRiFD3wITl1kDtsYL0PrIImysRZDt8uIN1MbVSWGPffiF/u45t01DhR9g0N
	tTdUC0Ds4DgcOmQ5Q5CCx9nY8qY5Snlu0x7zPq6/wyt72pjU7+/kz9Q5CfRmT2Xnv/qYWF
	+rIXjPQXrklItm5wrMwAKs8c7hu7Up+inRjjt5yRVu3CyPr++AaEPMryTAoPheziiTxlGW
	Ns5/NP3TSpcziypVsAM+t7umu1EDgsd9TK8fbeQ8JalWw8C+bwTn6cGd4ZVBLHMv4KCR05
	UARSHksJf0hKsTp84XubbnmfvV3ToQUuQth1psl5t5lS4xy2pLgDF3F0KxLk7Q==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Wed, 02 Dec 2026 19:37:05 +0100
Subject: [PATCH v5 5/7] rust: pci: add Vendor::QEMU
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
Message-Id: <20261202-b4-rust-pci-edu-driver-v5-5-f7d23d6dbe20@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796236624; l=1273;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=HRhAsT9Seny6GaddcwsH5oWJkF9JcIp3UyvO8eRc4IA=;
 b=gJoH/3rhSCA5iwdiKlf1rSluRp0jT7rNzoS/8PHLepVzsqlcKoDqqLmn2VH55Z7CooJkoiad3
 3sBc6VG6iwqD9fAOn35T6TjqSlxSQPrw3tbZWw2Ie99vKLmZs3uGfiy
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-META: 8j8u4z4ek8m9m1djym1wb9eoo78tubdk
X-MBO-RS-ID: b6d7fdf05f42d975b23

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
2.54.0


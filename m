Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469167;
	b=WtRTKZIOV0FsdgVAVVXQl5qWASqCcBGxR8Ud59enHnkXpvf6h7buQq5haYbZ+XVcSwBF
	 qyp3gY6z3KK1pl67YvhIeIa7zau33dWEimvGFK1sg1X2+dJg3B0xzwhy0bd2JuGvPRF6m
	 snsopJBI4JX0OT4srBNXpTisBPVjRb8CCE+VU35tj9hZK+MmhUvMJszw6xHna1AbCeq1W
	 sNfGn7UeJOlUBqIUTFk/ix6asr6vMKrZNS+G5iehiSPdTFwJHJVd+jr3ZlrnsVDENkCHW
	 c0zu60BvRC7fX27heRlAYEoVEohLPC3CON9T/vNqMElxy8cD2vhZEmDLdK0WlIskmYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WWTE+j3opnOjLX/Z3YvLbg7yrIT/b2bGhk1GyZ7+YNc=;
	b=X/0zKLaQvkIz8atFsfQ49fLVVwGejmP6WfHiB8h9EdKKIphuDn3F3c6fnCmo/rBzKwUl
	 rPEXsJ1yB7/lzTDuLBJxO0E/S6JP6Okv80X5XjjhTuAcwCTCyXFNHyNSfU0Up9ws0W5q6
	 8JKYFzBR+v8gbfmzF1Xj02ABMQ1ZjFJobUMdT1qZd0wWu4dvtgHVVnxSgl2D2ZeGvG37q
	 A4LqqGSaMyTEtWODPqdSClkX9fvMn/5AqOrxFYLS7ZWg4AlDnxIDiQHm0TrRo9wq5w6NK
	 8iswt0hR9g8HCCnUl3nEOnSnh0yP+INmjItadjkLqyxd2GJoDk2c4lzoA184gqM5IcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIOSf+Uf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E90606A31F;
	Mon, 28 Dec 2026 14:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIOSf+Uf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49291F000D9;
	Mon, 28 Dec 2026 14:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469167;
	bh=WWTE+j3opnOjLX/Z3YvLbg7yrIT/b2bGhk1GyZ7+YNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VIOSf+UfCGrBgk1nKUYbGKzhI2Trak0jdY01YMsIkc1TpxSeaaM2yqkWse5tW+Zq/
	 grw5jBeqciLNhbCCxe681l/9FNCRfPmzKByyVB3NT4Ofc5Lmqsyxr0EIRzwbP5Clig
	 LmqT+mKOKQkP5FGTUYe4hNI58+2M28Yf+SknMcmlVbJowoF6ze+7OzOOizW7RB1/L3
	 +iOsDZZ85XnrIpXHeVpk4+p3nCRhTrylXEl6UijZsiO4+NLAzKBtc6ShLbXC/YpUJ5
	 UAOtwz982WtIQeMPqxPWZsZBAEg/ssf1X81bxOhVRvM97/Cs2paR7qMApCQACBLMld
	 2DANf7gFHbQxg==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: bhelgaas@google.com,
	kwilczynski@kernel.org,
	ojeda@kernel.org,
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
	linux-pci@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rust: pci: restore the adapter's remove callback
Date: Mon, 28 Dec 2026 15:46:01 +0100
Message-ID: <20261228144601.158286-1-dakr@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261220174130.1567383-1-dakr@kernel.org>
References: <20261220174130.1567383-1-dakr@kernel.org>
X-Patch-Reply: applied
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 20 Dec 2026 18:41:30 +0100, Danilo Krummrich wrote:
> [PATCH] rust: pci: restore the adapter's remove callback

Applied, thanks!

  Branch: driver-core-linus
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/1] rust: pci: restore the adapter's remove callback
      commit: 082af2ea4c3b

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.

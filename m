Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653768;
	b=C0sVzbpuTDzEIRg2RP3H8wzwgJHNa78Z5pdDgnyk08uJ7X87AhbGY7GbiP2+khPJqI3E
	 BzUqbHytrnqYOr/1cnYAxxatvrWN77B+JoLhf3pnLZuGxPQiTeDxUeWEm+wIIoq7jS/36
	 Yas1rEPyuMqBMyZE6+tGDRvVLrhQjukhIqFXTy2/DzbKHafgIR9TqwcsJNAZSipTxyBnL
	 aFAew/QSewRYCPiMEQ4qqw88hVeUKUlxQiAX56Bue0TNhez69qRLb2SugCb6IvI3E3S4W
	 0rQeX4tp7VE5X18BzvyGjcP9j0qGXl+H4MWmqoDjHK3Ts2ghFli8FZhKKKclMZis4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653768;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Cdr+A1n4djkdcSNxXQaDI/cSka0URaRMT8N7bDMB2Bw=;
	b=dXNRHqOsmolBZzCLSD7FtQWhKXT7HnED2SnYurv4MfNPwbuLi0+YUekyXhkqAYwnaZNm
	 534Tj7FuR8PoUAoeqMxVZgEqM9uMsO2er7K1RT9REZM9eH+UrIiWnu29EnkCXt0Fms+rz
	 3hhkxIIXnmNPiHyjEvr1BNuEtNhsdnG+K+i+rPmHemCaKg0QwI/FV3evdbHfCEAoCNCLS
	 YTE9ltG+eFw4ccbt6HtC/ZTN3j5gTX8AlYtvV47eKZ2mWVLcmnz8OEQjeHeT04WH/OLkF
	 wa6L/67hG6QD7x/cO5mW2g2KGqyLOrb3uWm5eBAxMETl5YEx06+S2OdB7KVbTO8QKIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/CahwpK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2190606A31F
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 14:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/CahwpK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544661F00A20;
	Mon,  7 Dec 2026 14:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653768;
	bh=Cdr+A1n4djkdcSNxXQaDI/cSka0URaRMT8N7bDMB2Bw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=i/CahwpKVvYAWJpEtr+eqJGSmfu3dDb3uiUibGuG2xgmF3J19LQX6+HsOBFwjw8TB
	 cvW+ZiQX3ORF/7ybzF6K786BhlNwBRTju4Ufx0KNJOcIB39Vx0VJdlSatNpglMU0QJ
	 0sQfa9Qa4Bd1RxSH2JvzqtpoSxo5W648wiii7kaDy3W78gypFAX5v69Qx8OIRTyAx1
	 glxAiR26BgeGI2gNxLfNyg2LA7sKTwDCrsxex0IOvrEcDqZiyIf8PpTDQN88ue0eGo
	 jJQ09k7PMehMhwH2lHVk2wW2xYGnTkKVg2u0UpVhVvKZVG9rSrt5Z+W9cK8PWoqpKJ
	 3c7xHxale25FQ==
Message-ID: <sashiko-outbox-254242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] x86/PCI: Keep ECAM out of the MMIO allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Siyuan" <hsyysy@163.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207115504.1682865-1-hsyysy@163.com>
References: <20261207115504.1682865-1-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:29:27 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 2, 3, and 6-8: no issues found.
- Patch 1 ("PCI: Avoid underflow when clipping a resource to a r..."): 2
  potential issues (2 Low)
- Patch 4 ("x86/PCI: Avoid ECAM when allocating MMIO"): 2 potential
  issues (2 Medium)
- Patch 5 ("x86/PCI: Warn when BARs overlap ECAM"): 5 potential issues
  (2 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 1, 4, and
5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115504.1682=
865-1-hsyysy@163.com

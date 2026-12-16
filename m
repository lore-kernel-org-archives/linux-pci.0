Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421799;
	b=0fA5COIA1dFBf94BLDO4RpBKOifRvCM5LiPPkiQSHn8vKKhefAIAaTyUM+uzaDVwJPe5
	 BTUgeg4g0Vl5FQjZvBx0SjL6zIt2Wyik2CBzT3kKABp1EU0iDBB0DMCdN+u7VSU0xM8ML
	 rBoFVBNwlB77uN8HECH7KXxHQXYRRico7A3Ok3JhsQ3GoTwmfo/4HkwFb1lm2OZFaFhUR
	 z7keeojUzj/i4/1JStnzGOCG3qX9T1tiJaDCum8jp44yA0/Bmf520JrJwGmVpTRP4kU27
	 /Tce45T3mmw4ft/felOfd4YoNjSku4jfkosT6rkB3KzRlRU6ecINTAw+o/gWAjtWPlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ekZZ2xjU3sHArnj2rdB1Zk1vuNnie2OQGfgcSi078x4=;
	b=0/ZmKypHkopQ1NKaM96Mnns0sMDXJ6jAzVfiUJFWPT+7ALZ5byDYUyz84WMczkq6kS6K
	 siwsFdKUoBGCIeGEqwPqmINtapHjjUtaiqVT4GzS/cASM53V4j9wPwDYp3mNLT17WoMd1
	 CwP7TJZsvtAaqm77CKLxkOfFnYk9gOXDNjVxO7Cp20aTx4CgN0oWBqn5E26Fd39YjOC58
	 RqGbfRox0gbQtOrvZSKxATRuoWa3aH1n7pRe2CD4oakyFqVCW1DcJ6YgdLcdqRwuDxugY
	 xgmDw+z09/FbtYJadDrwUlAr7i6VaBMzgeXa3P8br5jR/Sl7ze+B7ioC101pv52ZOoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAer8NVZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BFF606A326;
	Wed, 16 Dec 2026 11:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAer8NVZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B347C1F00936;
	Wed, 16 Dec 2026 11:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421799;
	bh=ekZZ2xjU3sHArnj2rdB1Zk1vuNnie2OQGfgcSi078x4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IAer8NVZeNeh6/ir/lzwPD5iTKAQGftIfSCuI9tNZM9XQ/BmT9jNjTnYtrTYwyD7A
	 UIFv8DreO+W2FuePlWtMMiY5gF9xG8RO7uKxhLis0p/1GGTn5aSt95YDer375BvI1I
	 HOkiVFlTG6M11V3jSFEaeO3PFx1SKzCQEmd4ToTA55JqfDicM3FljdxLkCVBDgnleX
	 0PPVKLxJacjzMeHnB0PaDevpSkfv8r5/0HwQrwVcU6mWGsu2OVAtMm7Y+1lX4Ug/0m
	 SoMY8iNoFDtd88IInruJYxAWyZEODwNWJT102yFtm9D3FS0rM6LrLCzrmUI88VJgkX
	 SIiE/KdLRLNkw==
Message-ID: <sashiko-outbox-272939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 0/5] rust: add `Ownable` trait and `Owned` type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Hindborg" <a.hindborg@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, linux-serial@vger.kernel.org
In-Reply-To: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:49:57 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 3-5: no issues found.
- Patch 1 ("rust: alloc: add `KBox::into_non_null`"): 1 potential issue
  (1 Low)
- Patch 2 ("rust: types: add Ownable/Owned types"): 1 potential issue (1
  Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-unique-ref=
-v24-0-ceae387e3f20@kernel.org

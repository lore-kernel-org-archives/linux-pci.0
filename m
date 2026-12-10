Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916747;
	b=fmuDvUYsxJoBUSF1bzGKwgy5zfVqm5Trl18taUy2cQow1z3itpmcFkIIqSG52Vit6dbi
	 S0QcYhXyvyzeKrZduY/7fruIn8heZu0aHuPgEsxb9v099R+lNVEgP4IOw5BlT83bCsLWl
	 YsTdqv3jAr0Bke2k5VSoq+HUlwg9cFriOmm5KUgkivnctvR/UmG6hLq9qRx1Wawho7lrw
	 IXsVKHSa0SRLILlMZZH+iuZw2pk7a7BadCXc65yO4YIOvbz4A73zjogbHXHWfu5Knx+QS
	 0czAXRHSDLuBlBQFYo9Jf7cABFaFBEFVxXGDYTZmYw0RUWjI1/MMjaGvBMmn4kxdP+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F4GpIU9GN/exGV3zQ1CzNn0TUDT0wY3JR5u9WfCgm5g=;
	b=uCESdgo3hihuTLBFTbf8bI+9QCXe3lYUE+kuYw8ziv8kvStSCp/j0pwWjNYkVOlqJOpX
	 9qhMA5vIDKvuFdKNaPd2nqfNW/S6VX0XMgTr2gb69eIxHjEGITS3JmLYAX5xrEsQX9bkj
	 K7oQjt1QVmcMlQditsB1YRW3ZuBGEAfL9v6XvS/SuLaSECNi+nHORwkwf/IG+TQ5Iz4f8
	 nLptML+Z52JZCQBeEHcvHtC6MxsPCg/v5wg63CMVofEJ9wG045LTiiaiHBkgcyDmzHree
	 cdPDdXArAAlDUazIoIt0MIiU2kj04QpLd8XFyFqsz7zeoayKmvBGekK7dD4wCYuKVuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSWKcJwd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C725F606A32D;
	Thu, 10 Dec 2026 15:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSWKcJwd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 668EE1F00A06;
	Thu, 10 Dec 2026 15:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916747;
	bh=F4GpIU9GN/exGV3zQ1CzNn0TUDT0wY3JR5u9WfCgm5g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JSWKcJwdMwJ/QuGOwta/avp5nrQQ8WEkZG4OaQIeTuyuW//kVEybGG27lilcChjgc
	 GCbvj8w3AiB09l17ag+gUKejRsCvCm2r60I5jcSodA5mmf96S4IzHEoygDZiusaeAT
	 +XRs/u7eDN/2mV03HE3PVFzFC1uSxawF0ilcrrqnQlBf1hXN5V5dXYDPcVuHGNgkA4
	 tR/swit3EQShVh9+xZZeVcUG7TejWzVWB8gEe94xARrAMbL2g4LejuUkju8TcrbyCV
	 Tkk6oBUxxvxxnAUiubLolwjuc3Yqk6UxiG6Ado/bCDNWTVozkYWd9ac6vl89XwpRPX
	 jkfGgWz2qtdRQ==
Message-ID: <sashiko-outbox-261465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 0/5] rust: add `Ownable` trait and `Owned` type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Hindborg" <a.hindborg@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, linux-serial@vger.kernel.org
In-Reply-To: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
References: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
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
Date: Thu, 10 Dec 2026 15:32:27 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 3, and 5: no issues found.
- Patch 2 ("rust: types: Add Ownable/Owned types"): 1 potential issue (1
  Low)
- Patch 4 ("rust: rename `AlwaysRefCounted` to `RefCounted`"): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-unique-ref=
-v23-0-e0aaf7edc1b5@kernel.org

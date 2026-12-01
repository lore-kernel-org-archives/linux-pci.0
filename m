Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124766;
	b=uhYlpfKw/7BhygS/+sNi7O6tZFZ0o7hNgshDT3KxpCt+n2CcEzAoCA1VgfN6xyf7zR+M
	 3WDw2Eefa9K9nvUG8udrZhlXQd/ptyt/DRpM4EBsyE2Jyys4q8jzVckr8YEQGu7d2sREn
	 8XiKY1z/v4avCMDOR1+QAjZ9UjBgaF8ctwDDC0al4fIWmAdQJhcULTZy6J9helhccz8v8
	 BWhdyPWz5cTvwe6SLXqIglF2DpEolW2i/MUkvLPhB99o0taqGgzBbPsV8G5sYWyFotgHm
	 MicmkrELQjAQv0xpYbb7rcrueRUZYkRRO4RV+NhrPRXweHnRlGScNuJwShOwxizELTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124766;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C1RyglsWzgtGgvdGV56JT3gV/XSUuDwtFkA4I+8AckE=;
	b=iUbV1XIyAzoBHZg0R+vXoUXtvHDt7D6u251v4GdiqOBaiIOoKBwWnqykK/H6LwadeW76
	 LnNuG/4yk+IUTSGd97bt88PWvAZcWgOmwVK4JvJ2gsH49lhuxJhtsQ5oDrOHmBwoXMu/i
	 OVIXP+qlZTa0pmGOrpiaOsp3LmcJsbk2LiLuXNp2/hq+4R9xRlyWk6LMb4QMJZ2+aV62i
	 veaNGBVQy5/hOqM2xry9VQWsv2rHH2TokG8gD+gq1qGmq69XwJJCpWd5RkQLc4pwlJWwr
	 Pj9BM3f6MzOx+2B5kHOXQT6XezU5x2IIO3MVJ5rXUYVUkfisnWdl2//kPv/a35gD9NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbTzZLNo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B9B606A329
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 11:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbTzZLNo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35D91F00924;
	Tue,  1 Dec 2026 11:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124765;
	bh=C1RyglsWzgtGgvdGV56JT3gV/XSUuDwtFkA4I+8AckE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mbTzZLNorkfSSqX33s8aiiqAoIOyXTr9mgXHUVk5RjKlRR2KLSDUDVFz9mXEPypA2
	 BbubF24ZVR+5xmk8MwRxWCGUMOKDdNceaQPKzgvYM2C54j/DvtB9B4cEcsAeIXuW9Y
	 4XSG3qW0tSwbJQSTIJ/EU9DKdwr8v0tk/9dVTaQ9jJYk5l7mPbhhnBXuw12moMfZ22
	 JvwC4SICYCHspivl+pfnefxbqdm788NfGqYHRMPaK43zVBD0Vx0UjLztEnXZB+Fm0d
	 EkllKhv/0lPts4xC1uela9Ipd5vvRgg0MUhsdDccVLDPw4EOW8/PK62q0+5WcZ9i5C
	 IP4fsKHknV8kQ==
Message-ID: <sashiko-outbox-243189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] PCI: j721e: Check the error of the ACSPCIE
 syscon lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261201113427.342670-1-a.s.protopopov@gmail.com>
References: <20261201113427.342670-1-a.s.protopopov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 11:32:45 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201113427.3426=
70-1-a.s.protopopov@gmail.com

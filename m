Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716856;
	b=F6RmWUS0dOhylakIc653n4U2I7psTU3JmS/t/XVdL1VF5RO0O5yNGEZG0jnC6l08BY95
	 kZcvCrQNRR2+pMb/c6JrJ8tutQJKNC1QDFN9B2FCae9jVSttDELyJTngS9dZzvN7l0yNh
	 18v2ZLQzTRqWse1uwL5Hze2DXubUc2f1yIbSkKTQz2dH7GGSmJr256Zb/Eoon29t0Ew+k
	 godwOXcGFgN3wZEGWmN4zG4dFsML24ug6zhcOoEyu4SIzZiURZzn3tox05pGGtKqROl+1
	 ZXaZx7Rr1+qfcDP2ozFQsqDEdF+JDKrUN7QKas9w4x6E12WabyjtyV+39W1EEQAvQ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jKNH4Kj/xxBo3hCr+3Yvl7fj2ZsG/toCd9WeQAAHZ78=;
	b=a0fHF0WtJVVhF+nunRxr5t9G2tw+bGlBw19tk8Cx8yx3JTH2gA8UEZazE645DhGsU3ly
	 DkBn8//tXwupiZCC1CU8bEDbay5aUM5PzQrLqD/Tdb57oIDGEy0eHaUYVW0nu9lqMsupm
	 Seo1Uu8FvZtSRnq1HEghCwODY/sFGiHO3+UJFnmf2x/b51Uym5nu404n2Y0CS4Ig+AC/f
	 TrrcGqF9rxwHF3jgZ4llhpp8Lrs1eGQW6NiRs7Z2TRaikQwAr+31Qk/dBmSw1kDZW6a+a
	 yxgQ7pNpvEz6KTEliEtDtPGgyuWHU1WlIE9yzZXhEzLoFDhmCg7WzpazkAx/BuBSbuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJOEaSqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57482606A337
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 21:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJOEaSqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F79D1F000D9;
	Sat, 19 Dec 2026 21:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716856;
	bh=jKNH4Kj/xxBo3hCr+3Yvl7fj2ZsG/toCd9WeQAAHZ78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YJOEaSqk9EmjDDTGj7v2f8FzEpygTdtdlu8VAbygGvtB0/WiGGNJGO3Oqfsdpzxgd
	 HdJvZie/+zWAWcqYUQtKsU+jJKguRmrQBjp2gfvqAPL3WC333+XJZK+6JmTCH6ldF4
	 ZBZQxlCj4tAWKlX2czcFwtBdJJcojo+mH5wKpeDi5jp2RAdklsuC32OHEyOp90j9bN
	 WIN02W8z1wBSF7zKLkP1vdTkd1OBuvQwT7eHbdHwbBPDKJy6GjC42DhsvsjVjOnU1o
	 wZQnLfDYpxIFsPbbkXmpFBiAfySgoqHtW0Vno17KNY3R/hzJfbgtMdS7zUJrRw/9J8
	 XkpEO0u4/TIzQ==
Message-ID: <sashiko-outbox-279843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] Work around 52-bit limitation in CRI media
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218214701.316110-6-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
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
Date: Sat, 19 Dec 2026 21:47:35 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("drm/xe: Work around media 52-bit limitation on CRI"): 3
  potential issues (1 Medium, 2 Low)
- Patch 4 ("PCI/P2PDMA: Reject bus addresses beyond the client D..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218214701.3161=
10-6-stuart.summers@intel.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455362;
	b=awQrpDyEHcPRmAFzU8rTkz4BOxSFaY/DoYYFpjCMcJFcB+CaVW1Y54TTv5WnzAcmJIZL
	 6KxyQiKCFFaSgI4Uto/e4VDIiPz+WsfOrIZuZO144L+7WG5zMUOX9KK1E/PXamS2US6//
	 B766c9F+eqv4/rK6/C8B8EF7IRR8KbOGCxuFnD1BXWMsjFCK3oArf43+wDamsBH1gbMaX
	 o/7Yt5H3FARQPYuge+tYj92dTXbt/9vpQCLpJEKwERtNV6ZAbcVgg37Bc31wwygeXvgPF
	 fV+Ci8p6jWYXswBaDWN/C8ZWVVeU+9xZXj3BIrrNNc+TvfCWZk7AeQvm/M1QU8URdbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Kpb+R3pVup1vlH0W/ytkvhg0p8Psh/186QLLychcGo=;
	b=asEhIvT5wEVbm2EXEHRCnFZndtSf52SmjIH9i6sC2sS3PiGWVI4dwWQym8HvNgyra1Bi
	 3txw6MyqBLGRugDf35noPuEmQLYECQalFZ9jBFdxgLY0N7fkntATQ9hj3FR3PZ0Ue56oj
	 9PBPWqNUnITMylsFai4Z1G860GnUpG20i7L2Mr2JN34ne+csXETS55OvDRRjBfg/gKuKJ
	 flv3kc8IZH+X5wcaEvsm6/jwnyqxlAZI96n1aghLrja9qivZWWl9XFculzmd2qn9ygoAg
	 mEvm6H4o7RALVgtU1iRiBE+rz2MAzfPJk28PU80Bfg95nbP9FozElpkAHrvbjNXnL2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dj4Oah7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5435606A6AF
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 21:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dj4Oah7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B00331F01573;
	Wed, 16 Dec 2026 21:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455361;
	bh=8Kpb+R3pVup1vlH0W/ytkvhg0p8Psh/186QLLychcGo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dj4Oah7yif09+92TvMeY5Fp54Pe6igneS7r+Hc6PMjVcPjA/45NmouZYCqy2ZqPJE
	 r2DJB0R9w7RP7nom0g/mGSvE9vV+J03Q1sipDN8+RXzx+zsj7pXMG35JX4RuaEingn
	 Hg2L0/7n4iDt3RrGQ2WKgBxQJxsu0L02UNkMo8g+DK/nWy19hdQsfo0ZnaYi4aFvkO
	 2tJKQtoceG/kiyeUOoz3Gca6+TQ4LVskjhB0rXwrhdPc4kEpcfzogqG1N3vtf4/QFG
	 JBxU9Vz+8rmf3B6ISTsHFDGv6oKV2yzcVFKpCjPYCizCsjENzZOkTOXSRcNlJgLN//
	 4TYs1vcDED9EQ==
Message-ID: <sashiko-outbox-273898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/2] PCI: of: update endpoint ranges dynamically
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216205544.2437831-1-elder@riscstar.com>
References: <20261216205544.2437831-1-elder@riscstar.com>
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
Date: Wed, 16 Dec 2026 21:09:21 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI: of: update PCI function ranges dynamically"): 3
  potential issues (3 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216205544.2437=
831-1-elder@riscstar.com

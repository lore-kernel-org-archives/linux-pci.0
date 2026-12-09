Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823577;
	b=SFN9Zubd3HJGhUCUZFgTT8iIH6dodJXOqXcRMtUIH/AiKiTgz8ijoZXeWCnmNhk2SgZS
	 aM83ee9sGvTDhFSg+3GkdNhq6jgp8dFhrVaD10vqIXyg6ZxFO42kJqFQ3SL6F6bj0sdzD
	 Qn6F2rTmkNCIDAZjDGRgkaXV7KpKHzrceyZ2Wjm8Xe+ApxVwYMm0edktIELUoYo2iaSWG
	 CmQ7kpqwBQTD7e3PSLZ8hA5FP6aGr1Mss3TnieFQ7h72WlEgkYNj0ardEby1L2x/PQj0F
	 JU17yFtx29hpk81Jbw+iOltNFPVdUMx068bClJuKA1Q5pt43WAs98N01231MBbBqYCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CGmqvtRcvkPpf0lgFo7YCm8bEl3pBMEWntNdYWew0uw=;
	b=zl9R5wUBu+PJGQfTKnf2po88NRpieyifkqM7Kazp1TX6pu5xCOTzE+bY9drhL1qhcugI
	 uxFi78A/s4nWb1TIV1UbMd7AO556xkVHUKnERwuiKINT4Nj1kk+1bPd13LmnHHiYV2A+G
	 ez+RR3UWnIHxcfdp0sPOfe0lOCjG6mqytNbPGvHBZscWaFrUPUFIldCqwA9/aQ40thBza
	 SfdJXTxUa2Cnme/DZZJCeQ4Ynv1pCQwDDSeIEnZEvXQDLeyoawFF2iRnNFnmwJkkURDTX
	 rMZ1cA0XRI1997NF2giGQilr+iS4/0/0JBcQumyz9wEhU8wN8yiqEeyve2xj3+cG7PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7rcT2PB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BB9606A32D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 13:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7rcT2PB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C393D1F00936;
	Wed,  9 Dec 2026 13:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823576;
	bh=CGmqvtRcvkPpf0lgFo7YCm8bEl3pBMEWntNdYWew0uw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b7rcT2PBVIjFuJdj4NLlVxeK5ID28coqzwtmSernvxpRhn4c+9upzJs2y9piIqaYO
	 81yB4WU+rPebzcxWRMpV1ZO8kpYTAk7N+W5zUZN7wgh97mBEDc016y/eCIPLdr6tpr
	 a8yWmro7Yw2E8D/yv9qWAGGLqr0XhVAeyIsYH8Z0yd/9KAjZI0Nvr4rxaCdj//ZvPP
	 TVTRxhslZHbb+OOEBRyglfAMUwRjsU53AmIuT3PsWzt5VMMB/x6dSY6uemJdQlsu2T
	 2tFZWCeGP4+WeVurPCvCdjRIfEbviCVrK1EFL8oZgfNKPrlUgCQ4G5JZiHQFGM4u8y
	 37V+zPKjDEfCA==
Message-ID: <sashiko-outbox-258817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: keembay: Fix potential stale MSI handler on probe
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261209132110.8016-1-liguangshuo@mail.sdu.edu.cn>
References: <20261209132110.8016-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Wed, 09 Dec 2026 13:39:36 +0000

> If probe fails after installing the chained MSI handler, the parent
> IRQ retains a pointer to the freed controller data.
>=20
> Keep the IRQ lookup early, but install the handler just before host
> initialization and clear it if that last step fails.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 0c87f90b4c13 ("PCI: keembay: Add support for Intel Keem Bay")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209132110.8016=
-1-liguangshuo@mail.sdu.edu.cn?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943032;
	b=e4AdYl5QJlBlZ9ePqvTgt5y06BTRc1e4cXCZPWLx1nSMaNFThej9cSMacuUMUwtTF4f5
	 IGLpQojDTQWsqZOKqhbpgX2+G4VCr/lMjGx4qpQmO2N4EbLOXNmWf0zhSrWMKu1NTyaMW
	 nksZMQORUT2jXPMARx3xqvz8Oo16P/NvCALKOZs+ydRgnc3rI8zrlsCM331+MX9+kN6Ly
	 6oxjT9zv3zY2XbbqnbF27WQ0jAz8WxPLX/wHAugf6V0Za5dDEGSuQZ/kNrwKLKtWH1mVT
	 W1acxH7QrzL1EqIG+5cydlKUPh3wzN+Hy13P87mQgr6cGp+gzbLuLFL5URr9aIGlSrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rarusQZl3M9E3xS0GrnDSUeyLBNPsqRmyybykBg7s4M=;
	b=VFcfFoufDKZtDpB/IbxvmVAFkWNb37PsqZMaMu0faoJ5Rl+dZfUheIfzipGkuqFxnLRb
	 79CG3IJgCOkP4BxqICRF4hPs5Og6XUMzwgOBBkD3GxHkj4iwGC7waLM1JVmRSXFPmhHou
	 1qqYnNxOQQ2uGUQCKy8T1BnjnIGP3dszhPi3LonsoxKPhxNzOGraeW8AhEgWT/12tGKWS
	 txWQRftdDNKohRUSPXe7zDCvruMoVtzmo60TXvg1NicG92Ys4P74bqphPQbGqKLs6spjW
	 SC4ngDFczFZmKY3XI5q+e8wwMKBXhWRDaJ6pdI32zEgARarAyYnETaTxmDgkpPpBcww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nidyb/HQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7A2606A338
	for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 09:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nidyb/HQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 640171F00896;
	Sun, 29 Nov 2026 09:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795943032;
	bh=rarusQZl3M9E3xS0GrnDSUeyLBNPsqRmyybykBg7s4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nidyb/HQzuPZDMtHqFbxctAKu/uv0Ogz2abh5EtRXDhWTnSXjanE9zj+Mgs3SyxXO
	 Z+0zkACQj8BWDMEHfdT2VhgHpqvGhf7qAm7n6ckcjPvQ6NxxwT15VLAnTb8vlhh1Ms
	 TL4BsIXJVagniAAeZq08GTg6lrADsMJNH7XQ/Zvt7paR9sjmbpH20NCRePBMREKgjd
	 Pts2o5a0udRjvUxfkopJ33fx2O52UBx64u4BP+UPe/cr55k+3Z943uBjT7xnoJEg2N
	 Ftoo//wuLiL4zxLa2PYpoJ1tZZ42NupUJw+I0kkvFnvsa7aZnOne/OKiT4fu7/h76D
	 vA1UKjsINgcag==
Message-ID: <sashiko-outbox-239427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] Preserve object size through PTR_ALIGN()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jack Wallner" <jackwallner@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261129085612.22266-1-jackwallner@gmail.com>
References: <20261129085612.22266-1-jackwallner@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 09:03:51 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 8-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129085612.2226=
6-1-jackwallner@gmail.com

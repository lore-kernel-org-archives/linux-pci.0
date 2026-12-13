Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192737;
	b=1RuKS57XDWA76qJ3nQrWFqeTmLgwoBlcIEnDGgS95d22oIZH703UqFCc0/LtK35JrDZ1
	 OxezI6vJjvhCVvR0Vd0MnDE/p7I+V2A8coF45xC8PB6d77PopwtzX/ivNC7xAG2pc6tKh
	 m64UIwoJMtXgKoipjSyugiASkzRmPxecUvbmqFYppHyCfax6g5M0T6nXgJiH3o0tAC6+p
	 QQ3Hy75aL22C6t2EvSnQYUqp/AMqXuWp+ZaUZH+DI2g4MHF+VETkR93MHq2fvaGAkMNMi
	 MRk9IZQpknWW8mELlaoCDCxEnOdBHW9lKSZ3uRul3WriwrB07D8f4izN26oqw1Z4xjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tt6eoagjz7tylA/YPsE28iC/rA6gV9VnyVd87Pkxhao=;
	b=Je3Cqm9fryVAklnGmOnBh8KArylOXSxlKsG5H+FanGYS680wa41GPnhMsiWa0uFXpWKi
	 0f/LUis6qq0HobwcGhANZTrwIdL5YjH2TbUVpGVtk14Eij1ygunAuFuP3Oo5BLdlKDAb7
	 5mXU6+FDmbh8fin1hfrVnml0WjtR22cP2zv5YgS3jxNucsC7Ub/FfYMGgKSDQDEU0X5iq
	 UDTu1OoaMnwTiLaMkGLR+jwWiUtYoLslNVIowxNwWct/EY7oh7oed9NQfgPBOfz4XWr1t
	 4As+O8L+tbzSTh7VruHwatJWl/AZmKFuAOYnKgDfwOYIn/z4aDERvP0hh6nzwsjgyqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlFmoeap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517EF606A31D
	for <linux-pci@vger.kernel.org>; Sun, 13 Dec 2026 20:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlFmoeap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEA891F00936;
	Sun, 13 Dec 2026 20:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192737;
	bh=tt6eoagjz7tylA/YPsE28iC/rA6gV9VnyVd87Pkxhao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JlFmoeapVbssSsrmXPtM4zXSaxMr91XMf+bqgZUhfYat0v6fn8ayJq8SZy2jZS/bo
	 R4KZOAEvEPTD+ThCpNfjsU1tsL/6GE7zlmG/H/ZIWs5HKh8JKAiRgzkmqhb5PCn85V
	 t9aNtazFYz/7wKqQ1TZsxmQywUvq9JKiFNYyrIgtgUs7hg0hrJzCgAF1DepZ3gQYID
	 KvLOdk3IsVYWsIxX9QxwxVVYaky0WZPO+6ZXNBzh8GID0RbRNxvSJeAw9YLRUGE5pb
	 UCpBi6EGBm34Oudq4+hxETTi1cbjxzQK/2kT3Mvq4s40VyRuTAOkA16+0kEkFWO3++
	 oglMh4fxhnMWA==
Message-ID: <sashiko-outbox-267212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] PCI: sg2042: Disable the Completion Timeout on
 Sophgo SG2042 Root Ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261214-b4-sg2042-pcie-cto-v1-0-2135fb251015@iscas.ac.cn>
References: <20261214-b4-sg2042-pcie-cto-v1-0-2135fb251015@iscas.ac.cn>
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
Date: Sun, 13 Dec 2026 20:12:15 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-sg2042-=
pcie-cto-v1-0-2135fb251015@iscas.ac.cn

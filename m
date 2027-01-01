Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763037;
	b=i18eRIIIaS6e1rfvmdEACFWIf8crD9qtDxMURqJSwfgmspWDV5PVAv3qouh77QoY4yQr
	 wEgewmBk51uBT1ytzqoyjWyMTvFQa1G983ZOSstk92YF/lOTrBYVVVWxoKfRVBbWarpZp
	 kQpuG9NIhRaEMnx3MTRk4jiWMbLj6v7cnmKqFhHIy40EG3iA4Pqm9a4uwlJoeapuZiVCh
	 dXkOAP/4l5UZUg3i2CizHNxsvsgkbhsSNIdhJCNIHfM4ZnpE9HpuyHrVwnGZSqaveh4aP
	 s28ns6Es/0z42BWlot45cTlTnFzkJGlsTAyiD9nynqH3NzMYRbmdvDE0AT0Muiw+BDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eZsfV6hCJnENINskJyTbYTPuSSCYr5ejc0cq5ah8DoU=;
	b=2NMdjhZz04fuJxvUpmbQXzAlbd0XSerHEmM+swLS0i4Ff2EUxX9RGGV5Pl44ywr1GVgs
	 DExr0GX75Z4Og+Bizn7wanxiCY/o3u30KhyyXi3IQkmjXJz7Uxq5BPtYUGfavIMzkPTDX
	 3mIB23FYnyJM/zPUTZqy0jxoIMThX51ALfzcpuvosmhZV1OBULBVv8GhlNbp7kG3DGA8G
	 enw4RVeo6kMo7OpJ9IWzeSjFgtNc9LjVHtcHH26k1v6MYWa3mL7J/LUePszcQ1ICEXDHO
	 wpFqQ0ewr/TgabYuv8ev4R00e7wAa1U98zV/lgS4T5xJXQQSWVTz0SLE0mUCbsa0IEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8mVTMpA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B5F606A687
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 00:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8mVTMpA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656211F000CA;
	Fri,  1 Jan 2027 00:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763037;
	bh=eZsfV6hCJnENINskJyTbYTPuSSCYr5ejc0cq5ah8DoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h8mVTMpAeInRocBN0drfggkUZFqtIbQHspFQUvixK37Pc5NZ8HOXul1l/EuSK6IFh
	 kmXh9YrAnnj7XCJftDoHIYHpno5EKEiqETcwwfic6tS5hmjUutJ4x2Q8UZK5ExqPwM
	 EKrV0JwcU59QxuoEvdCvmmI/UeUXm6l5tc+98rwtmllAlb1rU1czxR6ldETRrNMdVd
	 fqf0T5woKBC5febr47EviuS5zuV64eJibRIn/GI2wCZaKt+A+32c/Tv/Ai+Zer6G/w
	 BHaOQLVhLLKRUV55pCzh7+TiyS2hF4W9pqpsoVSM+VLt9KiS91zpgFXBRtXrK/31sA
	 KZybiMoH5BtoQ==
Message-ID: <sashiko-outbox-294373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] PCI/ASPM: fix the saved state when the
 configuration changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20270101001008.28142-1-rosenp@gmail.com>
References: <20270101001008.28142-1-rosenp@gmail.com>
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
Date: Fri, 01 Jan 2027 00:23:57 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI/ASPM: Don't save L1SS state read from a device i..."): 1
  potential issue (1 Medium)
- Patch 3 ("PCI/ASPM: Update saved state of all functions when c..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101001008.2814=
2-1-rosenp@gmail.com

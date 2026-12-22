Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911134;
	b=I+ksTav1AlnLAB6/XqObksb5GYiT2JcOKEvWOVNSbS4jrTBIlVtFURaJJ3aUY4xIGENC
	 UEW+iy7qIVO9vjd3Join5+Gn1p7MwrWzWFXZ2kzVF0o6oqASbnaKjOJpC5drLL/QOe2NW
	 o+fBtsxMOrUk6NvuZ30WEjs3hQSzaR3045D4an5jMHe4zYVfmYi/zU4/JqVubgmBYEZwM
	 yI0VuwmNEaMle6sk7TK9M9T3jmBBOXi9oqd65wWcSQPgQ5PgHcx2t5WJBQANGvFLCKEXi
	 eL+vIFDLSNis/mTByahCjiwAgYjA8UdzkR3pJqEQJu1eVDhpjan/H+3sOCR2MXKBf2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BLAWQ6yfjjH+zrhNVdBBLkdFOwyxm1qwHqPXZrGfj3Q=;
	b=b8KN8gbzzzaj19hZc+gDgE+NFccFWRsIPgEoBGuCHjbgg+PurG7WjSaZsSONMDGOvQo5
	 lfVRODH1M2Bb3GTjrkMv2UxdMXRgSQ3t64UQE7Csv1qo4o2osP11rCKQcfexJDs3R6+Iw
	 bUzHcVBEktYlq5kZ2wJ5zYkye8EzOKp/idTkbIgCvxphIx0mgkoZ4gtBbqAiv49lSC+sC
	 NI3JntWqIDBmdErhFd7GxkZM/knj64VVw1dzqdFuzRBJYSnCuNZ5BrbzU59mHa5ML7fhR
	 AmV7ILIxURhyoQ9BUZuV4DMit1obRLlL2k/yx2xMmAeBNRRq7TRGHu7zhqaMA8h0EVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+CegGMX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5B4606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 03:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+CegGMX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222D91F000D9;
	Tue, 22 Dec 2026 03:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911134;
	bh=BLAWQ6yfjjH+zrhNVdBBLkdFOwyxm1qwHqPXZrGfj3Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a+CegGMXtZ7paFcN+sp3w4LJ8qnzMlU5EAOZ7jC3fLkKescS/ICl1D+c+Jl6ddJsF
	 SnunHM1QYWtYpaPYSalewzbIRk4dXmdvqlzisNS8be5gKLyMiJl9F/SohilEaZyPS6
	 KrP0Zn59GrZqM4bl9s3L7iDVgYM0oOWySHSDiyS9UBlWz9wXsOjqemDDaxReI2igEK
	 QlsFJxokBmzD3atQ1j7ui8NVaDnkhNoV0reIoD253rgGJDNfQK5c15CA4aRLE/p2wD
	 JB8tQ/W7ofBmqNs5beB/e2J7fv00n3EtxHfUgVAFOrowOUYy/MlClfdaH+lvC3oVPP
	 siD9EpH3t4nZw==
Message-ID: <sashiko-outbox-283715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] PCI: Fix dedicated WAKE# IRQ handling
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2hlcnJ5IFN1biAoT1NTKQ==?= <sherry.sun@oss.nxp.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
References: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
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
Date: Tue, 22 Dec 2026 03:45:33 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI: Resume ports with dedicated WAKE# IRQs before s..."): 3
  potential issues (3 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-pci_wake-v=
1-0-1079aef6697d@nxp.com

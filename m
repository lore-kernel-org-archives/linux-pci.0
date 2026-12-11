Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954565;
	b=uuJhhbhaxjAWV0o9YJKGQOln4aCaD6F3/51ljS3D6LSdbSw3pWiI0TXpThOW5HQxszDz
	 k5GsOviNRV8XmrEbLu/VDf8IfR4PGSzRakfK6Ay3LesaQZodS8oW4pavEQGtkYQUGiEca
	 T96pwq6W65m9zgy5ew3SYUu4m94SSGb9enwhv75YjJEz267n2F0DU0tPba44WFvCm6ByH
	 Nu4IDeJ689NrJud1ajXs95dqn91pDtTJ7tQPUwtZgTsP8aJrdUJVJGmqk7fF3Wt68zcKf
	 vkOyuHvPEwNjNzrTg8wTEHHb2zHCuoBu+X9qrWuO9Z+oBl3iy8FaJbdHzvDoASy8WHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ep24sczZgJVrBoOrCX2mkbkgjYwQdt4pJu9F7LsEqBI=;
	b=WLuJuhRaIgExw+UVI0CkN3CzsVStUJEDiJkIWY9VQsVy8e3mDrMOg2LDCMvYAT/sQCeo
	 UrE9ALiY7nC5cAIRbfhnrdD+nBQ1BN9Qw8QzZyTvQXt+POowzjbvX9geYTOQFNrW3ViVC
	 GAkRxFoJGW/3LTjv+3hrRUHF4Hrie7Mv711g9Srg5cy4A7wT0QYK438tZbMpYBRncyzAH
	 rVyEDKdT8trDGx4A9IXA4GF7UTPpFPpG2DJr4OPe8R4oNkLVMls1SkOO33iFLkF8dW7Hc
	 y2QJ4cxcUKfbRohessv8TSmXxXvOhojsh+oKrfDmHRmP8wSD+1nC0GkJV9S2wVGAw+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey0vNsLU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3281B606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 02:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey0vNsLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16981F0092B;
	Fri, 11 Dec 2026 02:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954564;
	bh=Ep24sczZgJVrBoOrCX2mkbkgjYwQdt4pJu9F7LsEqBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ey0vNsLUscewFG1rXhfC8B6IY6gZNc5+wJ0ue5Y/LYv24pPt721rG4vPzlryjgTGW
	 PSDaBY6gRtyDWS65bEB3fJt2jm1clBjkG5jB899vEQmn5Vjd/HLjAdwRUk2Eoij1p5
	 AEpIa5+//04i1YW2Kv9Jgfc+hsMi9yFu1IG3GM6s3f/IDnDc1QhV6Wedncdu534yov
	 Eh7TPFlYEQFCSQgWf1piNnlN9Rlc9afqZ1TkLtGBEdIbQHkTB0YklcHCaMNd0Fvrb0
	 EEXj7WshWmHIRkUYU8Xa36iRKtfRF+lgM5+4O7PK52OuFtO61w3uzRdHisq7rgI12G
	 X0X3WKYpmCY1Q==
Message-ID: <sashiko-outbox-262330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: mediatek-gen3: Fix inverted max-link-speed
 comparison
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yanghan Ye" <yyh94306@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261211014906.2957119-1-yyh94306@gmail.com>
References: <20261211014906.2957119-1-yyh94306@gmail.com>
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
Date: Fri, 11 Dec 2026 02:02:44 +0000

> In mtk_pcie_setup(), the controller capability check tests
> `max_speed <=3D err` instead of `err <=3D max_speed`. As a result, a valid
> max-link-speed limit lower than the controller maximum (such as Gen2 on
> a Gen3 controller) is silently ignored, while a speed higher than the
> controller maximum is accepted and programmed into pcie->max_link_speed.
>=20
> Invert the comparison to `err <=3D max_speed` so pcie->max_link_speed is
> only overridden when the requested link speed is within the controller's
> supported capability.
>=20
> Fixes: ade7da14954a ("PCI: mediatek-gen3: Add support for setting max-lin=
k-speed limit")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211014906.2957=
119-1-yyh94306@gmail.com?part=3D1

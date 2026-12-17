Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474067;
	b=Eh9abRniOdhO5WSRiPr2XmBeEY3QP0HkuCZPDiKl43UhTN+0IgqwLZsrNwpTvPUN6OA/
	 aZUEkN7/1CNY+rTqvqC/cctYXFDIpcWcLK04xRsUVGq8GHg7JH5S3BiJ4tx0mwOr2Lk8o
	 ZCgFJOvGgpixaE860rUEo1NGuhwm/qAhz7PgD2GEEaCOF3vUBDWVqSXfzrQIXnR3lqv2r
	 rpDIfQ5BHaqwDFW3yDYOfgT8Gmtm9Rw0LCcxc9ZZtxtIfT88Y3/yZxTN54tzymqSfFP4X
	 sw3h0Cf5p8tERgrq7JVTAJBo4Ien2UsP31FM3CSlOyLhedAJl6+DmlhaJfPymWzunsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UlMaO70nPuD/7U4lpI5gqgUfy+wzbIclpnKl0OfuZZU=;
	b=Ss/KWDhDCOUu3y7ncfcCn65/6a2ya2gBhuo7MOOwhpeZS5Puss9K04ru5Sroi2xErXcx
	 XXUZZXMUuy0uLnTTKlRLvOVnaBQY9vjSEg1uQCY5qbtfM3sUkSfFgDfYRdXf6C4/FMyvD
	 wMfZvO1Ikq6mmQP/hCt7wnFd/z6rhY9zRUxliJ6eHqhJC6JzuHTwhql1QSY/GU3sHVSYt
	 j7+xD0ojwav2V+neyzVqRiITIAqdQ20K3neMKMblFKS1OPhiT2gNHnTE/fuIU0rAJnw+Q
	 hRViriCWehroW2Ar1DZBceqiAL53bvOtPmiwg6cEmc6sz0T4jAXVl87j4jcw/Pw2Zcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTMhnabl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D64606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 02:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTMhnabl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849561F00936;
	Thu, 17 Dec 2026 02:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474067;
	bh=UlMaO70nPuD/7U4lpI5gqgUfy+wzbIclpnKl0OfuZZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iTMhnablgKK3EUYuzPtfdzWbd0UywB6A2h61ljCGx9w8nahe4jOWCnJ/RtnHd/qb1
	 UdHSpgdDbqmos9nmKz2DRryX6GuZKOUW+Xgyj+RoSLqT11CIzlUdTeS3Z31djzpETb
	 GKiEQf+GAx83kO2siCwCluyI/Om15L+rUrB/kXuUEeG28veziAldgQzMV3DimHQRra
	 DJ9gxP91GIhoKWGjbWI4p2o4sCn581KR1ubSYijjuOKcyaEo6mw4/KFbaOLmjWM+oL
	 cqtUORRIfPcDIB1tukt3aCFmNn35ZeRnTGhR/dZARYcepI1NzTguhL7u9r+GtHFhRI
	 4TzeBzT0vJNYw==
Message-ID: <sashiko-outbox-274359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/DPC: Don't inherit firmware ERR_COR signaling
 settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217021529.2588799-2-rathodpriyank@google.com>
References: <20261217021529.2588799-2-rathodpriyank@google.com>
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
Date: Thu, 17 Dec 2026 02:21:07 +0000

> dpc_enable() preserves all DPC Control bits other than DPC Trigger
> Enable and DPC Interrupt Enable, so ERR_COR signaling configured by
> firmware stays in effect after the OS takes control of DPC:
>=20
> - If DPC ERR_COR Enable is Set, and either Correctable Error Reporting
>   Enable in Device Control or DPC SIG_SFW Enable is Set, the port sends
>   an ERR_COR Message each time DPC is triggered (PCIe r7.0 sec
>   6.2.11.2).  DPC SIG_SFW Enable alone sends nothing; it is an
>   alternative to Correctable Error Reporting Enable for gating DPC and
>   DL_Active ERR_COR signaling (sec 7.9.14.3, Table 7-281).
> - If DL_Active ERR_COR Enable is Set, and either Correctable Error
>   Reporting Enable or DPC SIG_SFW Enable is Set, the port sends an
>   ERR_COR Message each time the Link transitions to DL_Active (sec
>   6.2.11.5).
>=20
> [ ... ]
> and Poisoned TLP Egress Blocking Enable are left unchanged, and firmware
> that handles DPC itself via EDR is unaffected because dpc_enable() is
> only used when the OS controls DPC natively.
>=20
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217021529.2588=
799-2-rathodpriyank@google.com?part=3D1

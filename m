Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293978;
	b=Y4WjJo/a4Px/TvwTTgl6eYhGBjxa7RA7Zg5wuy9kAXyj95Ic26ARPTFmD8opa5QViiI0
	 SZYB+kCd+Ww9idN8bgTYP0kNYTE64X1iCS1CZl+pzme3HfedS399mkMYnohRhMOBJyyvt
	 X/otNZ2B3Z1312LKS3yprdEGTwC5Zu03ijPxs2z8mjBfK/zcRMqOSy5dhCI3mXxBa4oBu
	 0ucN0hRVfI0s1+ww4fOYsrBAy+qmcJIXJRKltdIn5AZU7Uw+4EMWHV5r9NW13/oGaNrfN
	 wSX2RxxKMs/CFTDGdzWTL+9Xn+AguklBSYUXk47KoJxVmHG53RNI02fwP8kOcEv3X6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293978;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=G3NclLZ+w6OLDmsgjDD8aiEfOqCnl3SFeX7WeZw4X6E=;
	b=fsc1j+hV5/E+7DWTSiYLI/xnOBNbF9KrLIJR3EGvSMS5MYHHvWEqlOZzLsCXaEVTQeUA
	 u4ll6u4ZFXbckPjmXNPKPr4SEwRttTnB26A00JcMBzQF5dMfkz8T5fVSID0drrt6UhNoD
	 4j5tujvW6NOcxI+CIdwkn4/CwlfgNh9dVT0oGi3K24qVI6f+3XkZSGKvemCMJP+uSUF5x
	 6E5mzpph1fLQ4CPNWJfdGWdZQBkPze97hZgO+pxVx+h44Ldm+osnz06LLq36hPs5ryZ0u
	 PlZO94wh4HWVJ5/76WXL2GTajQpeYex5CHT+bVFYcWZT6QvNlKeOaTzxsu8dvE3Z3LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=UAVLeEHM;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7DD606A32C
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 10:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=UAVLeEHM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=G3Nc
	lLZ+w6OLDmsgjDD8aiEfOqCnl3SFeX7WeZw4X6E=; b=UAVLeEHMAwrpqBd44QeW
	ZtuN++He7CeTidoNbRaOP9MWnkNmBrv0X4FsmypYTfApYia3AtECS7vyKPlJJAMD
	3sG1iwmGAJP8eM+Tje97ZdK3B4QtIG4QJQQ/c3qi5+pnMY2pzH3ajqNVyczNH1LR
	NlxBACFmyH5ZKFepZWQ4MSkLySsUxVts/7gwhO2HbOCfKa6SUT9YKiSm0k3xBRn6
	b+yPO5BPqxRtrF9P/RgWtu/+V/VHfHPpFGS+axKcVXRSc9VU7yQ0ZBX/NFFksddc
	gmN4NulsHYw78idRY3+6Je9jIf28D4OOyDKBcdNeaYHnaJ47Tdpc72XEaA2aVPQ8
	FQ==
Received: (qmail 235154 invoked from network); 3 Dec 2026 11:32:48 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 3 Dec 2026 11:32:48 +0100
X-UD-Smtp-Session: l3s3148p1@ABzbR7hhtnZUhszu
Date: Thu, 3 Dec 2026 11:32:47 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Claudiu Beznea <claudiu.beznea@kernel.org>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org,
	robh@kernel.org, bhelgaas@google.com, p.zabel@pengutronix.de,
	claudiu.beznea@tuxon.dev, linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Ovidiu Panait <ovidiu.panait.rb@renesas.com>,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: Re: [PATCH 6/6] PCI: rzg3s-host: Fix NVMe resume errors after s2idle
Message-ID: <axFFS5mFx8GwDpNs@shikoro>
References: <20261203093224.247349-1-claudiu.beznea@kernel.org>
 <20261203093224.247349-7-claudiu.beznea@kernel.org>
 <axE56diEdsHlzMbm@shikoro>
 <840984d5-d93f-4936-8f34-e81c3efdfba3@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="BoFROUYZyV4CSv/C"
Content-Disposition: inline
In-Reply-To: <840984d5-d93f-4936-8f34-e81c3efdfba3@kernel.org>

--BoFROUYZyV4CSv/C
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


> Hm... I have nothing against it. Just that, I tried to keep it simple taking
> into account that this will eventually be removed

Ah, okay. I don't mind then. Thanks for the heads up!


--BoFROUYZyV4CSv/C
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsRRUsACgkQFA3kzBSg
KbY0OQ//R9fcgoROQMGsaeMwGLLsf8MJxMXTIaLlPGh5PSq4JUzls0qW9HaJQTGD
Eegw6eLUkd2eLyU+Kis0VkcTW557xV+NZS0RYsjAPTKtHFM9cR0TDMA9wXbZXbXG
qNqFLv3FjnmRppX3Vlw9z6HjQAOyhaKm6pBTK0BqCG7GwtjeVd6EuoRP1+iHdQMx
4jtbzIdkys1ys4XdKI6ckpaQhDWyfFHwjZuXBgc/A9GJEpOMjVX/riKgBK8irCZL
OXI9Ap3dGoXEtxT/+Nq4hYzmPz4DUs1g+rGncfKR2u/rW7ZzZOgLMraR4KafiQtk
RRjnIfOMfzpVTFOwJaCgqEtH1ftkkqS3b9LkqfNpsJeOtLvaRCn0u5LXtvOLVbBs
CJFFJlgG2Y7NFPaAoCpYdMm1iSNVRB4LP7Nra290M5C8mbOnouIGuNs2xCRYDMYZ
YLlgeiXaCmpstoUb6LjZ+8qDUCHr+2xfNTeYtAkFEsQERynVP0/5tkW9ug2xGlgi
m/xDiXq5mZUQLnNAEkaKicngSGHU/bL846R+HyBBIRtzrwaccfe15r3Hf8XuUcf1
aUdofT/1+agNeJn+ycJumZM/bdMz2tH3jO0Ry623rWEsBu9Ys1AF5UQkB0PbE8Qg
APoIp68XPz20MxJ068WL0mnTRG2ZjsHoGdMgKMrHkLLqVyp7Uac=
=zw0s
-----END PGP SIGNATURE-----

--BoFROUYZyV4CSv/C--

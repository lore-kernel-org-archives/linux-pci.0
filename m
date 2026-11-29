Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967540;
	b=UhLH3sjs9X9LACKYR5aGBDO3Wj0UemnloBZ2lRmuDnu/iC6jRYYy8JuFHGZOkcat16a9
	 eEu0puMezJ9XTyM1T5YDN4aepKMK9wLc59PwTbJfPYJMep8rCOMB3xlb6nv1z7Ao2vUm2
	 s+Deg4xdMF/+m6qg7WMbt2nCiCwFJqWkltaQczUYaKoMr2yercLsYxeYHajd55nWPKPk6
	 jBdjlT41ci2c6GCPGY43QwPNahWIKkjyP9mh2ksYuy+5Pj3l7llxDuf3VwRA+RU3fgY4V
	 omV+JAHkIaF2wuiEtMvwnbct5b1E7Q1sVj27oYGFW6a8Moz6J2T+LZWZMPPVld/q4uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=38t/3cklrCeVxdqoWhaEdquDVCnYh61v8qFzBv2alwA=;
	b=lcUYfncufuE1uplwam2P9rEhLpLADAKg3+sPQyiS35lFznlH0GrrmlurzHUxmVyTPYbf
	 HQDHkW/5ITHIykmfW3d0npikh4K3G8wEsBRMdPzjmkBWPVcHslW+mPLZTwofy6MDI1L5E
	 l98ag7ne64zUWqnIkhMeZz80HRdG7T8pHf1xbo/WxaGTMTz9ouA1RCDcbJlKPfPhhhS+l
	 taa0hpOWP3arpLBAeABlyaRyxEt7LUUyL+xDT+ZD534dDks8oshQc6itUrSEviVkWf/mR
	 CiQA/RdyFdTMP2bgBE1qYNa2TayGcxeCgBOBGm8N34bHT/TE/E1RaRIaugfyiv3Cv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwGlV0lI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4F0606A31C
	for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 15:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwGlV0lI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE0E41F00897;
	Sun, 29 Nov 2026 15:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795967539;
	bh=38t/3cklrCeVxdqoWhaEdquDVCnYh61v8qFzBv2alwA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mwGlV0lISkpMT2QqwMriVbKX6k0JfQRBq7UDGbiOpS835GRELVv7vQ4pXsbnRI/PF
	 nTduvxIWTB++r5XgU6S9WDxZ+Ajl33ovYPrmXDfvQTdPzl6DH7ZOt6IPHy36apqX30
	 lJ+xebZdZZUqxYdz4c4PxlrtRvCJ//cNpf7lpBWCx1d8qS9ZUNCW81ISUIZE3uhcHb
	 sTbmmtugYunDh4XT10KdpLch1CHJhIZPwjrqumW1GArLoEee8hKIBEJP36FYZ03Vug
	 3UWRlHlu9QReuRnNEcIZuBjUkRcClpsUrB69ssu30ucJDUDnOcc0moaa8g6W5c4Epz
	 gLubpD2Q06gjg==
Message-ID: <sashiko-outbox-239776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: rcar-gen4: Clear common clock bit on R-Car Gen5
 SoC controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-pci@vger.kernel.org
In-Reply-To: <20261129154046.277849-1-marek.vasut+renesas@mailbox.org>
References: <20261129154046.277849-1-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 15:52:18 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> The R-Car Gen5 SoC uses the controller in SRIS mode, without common
> clock. Clear the common clock bit from link control register.
>=20
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129154046.2778=
49-1-marek.vasut+renesas@mailbox.org?part=3D1

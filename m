Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874563;
	b=K6k+/mm0JHegsiF5Dmu/8MzSxkAMtEjVkMrkveBfFGMWuOnwqvBEYipL8x3hhN2fxHdN
	 177LY94ntTjSX7E2f1tpZbB+Hm+S3eE+MXElTgMfoeDlSuIme4Wo/E7Ixurky7jICua/+
	 GrVBfE6hTvmXMqtbeojXmzuzLoImNIHqy5BVUwaaH5hOEbe+8/mwV+1dRIlGj/tPGOOOx
	 ocJKFPP5K28Ajsd2QXU6GAwgeZ8dpYOSXtymazHjCieMQMx4Gr3u5kLoVXsIOjq+jHH7/
	 pbZuhYeWwrMrpjAdhcPX9KmNafDxUrcGUcB+svtD0Ypr5vw5wHgAZlzGBhTqIZRcKww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=593hENugNQlAgIMTWlyAip44ocgKc1Q0DpNUszI6RBI=;
	b=mvb0v2IKehk3xtoMatJ8mXRNzOsin4tuu0njTOlRryp+yUZ6U4d7wNLWoD2lyOHvHFG8
	 41Uv2FmK2XFblpK4taT2dWHkj3qQPkjcpkHQXnvMI/gdfeWb0P8ekSf/R4f87bZDSdAvS
	 9QfGxriOH+Ts5LG3vEMEAyjft8KljX2SwO/xICcxy5aO4hLK5PU1n64V8q/XOG0ZJP7dS
	 wO5ZohJh7026QhMjVd4behDaSDrKdfluB25Vmol4bax0hVziglfmKIcchEEglsgXuwaLo
	 grb8yIkeS/Hn43R0pHsKrLmyCJHPQrXc889FW49sOyWthwyyuzUukt6VUUYGqVkRq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUcZyHMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C1F612A730
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 17:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUcZyHMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 295C71F000E7;
	Mon, 21 Dec 2026 17:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874563;
	bh=593hENugNQlAgIMTWlyAip44ocgKc1Q0DpNUszI6RBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kUcZyHMfjo8XuIlSXSjq8PAExlBEJDoWPb2qrOZOoAmIp4yDzwvOzBOvgzcQmV8oZ
	 mfLl9tVmmPiR9mCb31DCdI5T8os8a53j1ZJgJVFiJhvSBWx4XHik8Lp5rrDw/9Sf4V
	 L/X19DLEWO5kAbF9TUhfdr3IFTzmZnNPEB4+zwfPCIRpRvElLLdlNF/7hBTqdroukJ
	 6qxHXanCbw2W8GeRLfmT771EZV7q/YqaVVt8ZX0SGjWizfOOD4atMj0hKtqhluDADq
	 MkocgDy1WqbRvgPmOizGcQs8OjufcZa33lrj1+MWLcQaHk6bE8dhj+SCO4EKrIAGXF
	 9PHesKXqC3BRQ==
Message-ID: <sashiko-outbox-282133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] PCI: Add ACS quirk for Pericom
 PI7C9X2G304 switches [12d8:b304]
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221171316.1184659-142-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-142-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:36:02 +0000

> From: Hans de Goede <johannes.goede@oss.qualcomm.com>
>=20
> [ Upstream commit 7bff67d3d686be285b31b8b3d2b3739a5d4402b4 ]
>=20
> According to the existing quirk the Pericom E5 errata for ACS P2P applies
> to PI7C9X2G404, PI7C9X2G304 and PI7C9X2G303 models.
>=20
> The Arduino Ventuno Q board has a PI7C9X2G304 switch (verified from chip
> markings) with a product-id of 0xb304. Add 12d8:b304 to the existing list
> of quirks for this erratum.
>=20
> Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
> Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
> Link: https://patch.msgid.link/20260820082041.13470-1-johannes.goede@oss.=
qualcomm.com
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-142-sashal@kernel.org?part=3D1

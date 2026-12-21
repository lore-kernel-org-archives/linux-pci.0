Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879778;
	b=2FrX+V45pVqw8RcBQjNGq2Hk0Wy3ltKSuvGRsOx+bqiUt9s0+DERTCoM/LHSj71rcU4I
	 Y4punXIBF+1QkSxbIL7YJs1Cn4mxpr9SdNTzdcwYz3k2JhARK9J1N/I3Q+7f+6P5Tvf7D
	 g7TlmGv6GrkSvzrqz/88weKQrNifwDBX7JfPMiWlWrURlB3hqpPyoTbtschDNg+3xzf3M
	 N5h6a+X8+96ab1H4VT7LDRQeJU8YX2FinT8VRiIxnYNdgnqH725ziMABrwYLFN7Mx3vdl
	 lGUXKb8Y92XIq3gjwksz8PwxLvL5+5XD/Dmtstb5cq4B21eS7pQtQ/Je0Pcm0Sl5shA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JR1m4bjf3LBKEg7IDKY92AGYoVotOTQ1oRa+CYDYt1s=;
	b=oUFPNkXbxd2SpPbpubaNQoKQcsAUcyigvvemYed+90kOkrPrdF7F5t1n3ewDC6d6NHpd
	 tYeRD+0NyBj780XVdfImnJW+oRq4R/lPjaHVIfFbuV/T4Mm0yBPJ1jSrmDiZGCSFfGy53
	 Vo4JmNjS8QDaalEuYkgsvHyidjEjMuYfogchTdcCZplO//Sgb3h48gz9quisk9rjzcm5B
	 eVyoZtQ5QjePWlxmvSTgxqOawoLg/hYrnUvdd5XPlTgq637Juu1MBLIuXAISi8gLLtIdc
	 46QGK9efQ8TNryY4N4E3xITF2lnbwe5CYk5oS6eXFgrg+P/HPPXkNCh5BCe/Z3bL6nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAX3wOcr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFA5606BA5B
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAX3wOcr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043051F000D9;
	Mon, 21 Dec 2026 19:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879778;
	bh=JR1m4bjf3LBKEg7IDKY92AGYoVotOTQ1oRa+CYDYt1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cAX3wOcrwt/2hePV7ail+NTk2pVIQm7UrqgqRA5dxXL3yhHyNA6WZ6aEg9cSKuSmh
	 PDZAdLYuIWy5NaPvb/7etZrThYy4HnyKaFeP99JA9LALLks5RloJvgd1lvLzXbd833
	 7/HxwBpJdZ0miXg/B81W6R1laElnOsQoHVOy+8WhZa1WqbqHWQ9wIzg0iXl1ybgOW3
	 G3a0Mzv1R6DTcZ3u2BHlIWVn1Vp+NV6goNHh4A1O6zRwZOFyIojphjNqhA9vxNgaBH
	 wm1VWYhdNXO+ZLk7OuMVmnKCcfQRVxXc8sYcTIeRH9ZeFzBJoW4O61riBzv2aWwDJh
	 6dTJSZ1BWTY/g==
Message-ID: <sashiko-outbox-282683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] PCI: imx6: Update MPLLB bandwidth to
 improve i.MX95 Gen3 PCIe stability
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221171316.1184659-639-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-639-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:02:57 +0000

> From: Richard Zhu <hongxing.zhu@nxp.com>
>=20
> [ Upstream commit 5a642c81b31bbd426edceb071ba50839c225220a ]
>=20
> Poor bandwidth margins are observed during i.MX95 Gen3 PCIe tests with the
> default MPLLB_BANDWIDTH value (120). The margins worsened across voltage
> and temperature (VT) variations and different test matrices, potentially
> causing link stability issues.
>=20
> Testing with MPLLB_BANDWIDTH value of 140 (0x8c) shows significant
> improvement in bandwidth margins across all VT conditions and test
> scenarios.
>=20
> Implement PHY register write helper function and configure:
>=20
>   - MPLLB_BW_OVRD_IN =3D 140 (0x8c) for improved bandwidth margin
>=20
>   - MPLLB_BW_OVRD_EN to enable the override
>=20
> This ensures robust PCIe Gen3 performance across all operating conditions.
>=20
> Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
> [mani: added regmap_read() to flush IMX95_PCIE_PHY_CR_PARA_SEL update]
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Link: https://patch.msgid.link/20260803034319.992323-1-hongxing.zhu@oss.n=
xp.com
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-639-sashal@kernel.org?part=3D1

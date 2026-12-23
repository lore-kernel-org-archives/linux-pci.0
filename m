Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006642;
	b=Dc33QeDhQLXt2qMNlb43qB8eggFaH2cy9swMRbaFk06TVjENWTrABzQmxZ/mbQLN+DI7
	 8f3tcc0jZBIX+vSwljbUNV2HcYwzvdz1EQZJel6UtTJd52/VOsMoNCfzJXtYyOuoSvFKc
	 Jj9uRnHOZc9zduvRj95RgIpHtzCE0jujg1VgGAam5l6LsquiKc6u3gKun+IhfViMVvG8P
	 Akus/CUifgToITkqJkWh2lGZAB9UyrEFgDgC0N/McSkO4uXPI3+CXUcfRur0HZz9nRdCh
	 2e4wP1+0FmU490W1AcpXSgvS8f8kp7Jx6LrkDxPgv6vdZGafJMslYhwbl5mdjKmp75Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006642;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eqE1OiA+FAYJPZUxxCGPtU+NS3BUNtcTy7lny0usFxU=;
	b=ES6Zhd9D8+s11QTN/Enbj3r8hOc4qi1zlUB/F0MuKAlPfPY64OItNiGYG67RPxr44LlV
	 moomTXzScyG+vsKdN5rAkGsOGaTdALtddpGHV5obJIxjIZ126ipQmQYbp59c8R2/+TbAR
	 peYvzgy1ozH3/gip3uVTdrXnQYkIasVhTtvDq7lumQGKy78403hKQeDsysuubMlQqtGAY
	 uNYqKaiSk2hAgQF3ZItgYS/faXSUCuPoXE+mJo+3v0rcfxZOT1TOtL8jUQBzvgZ02ACqI
	 q3J3F5G6K6aITsu8qeq/9WRTLUXCSbaNY/W5GA052b5WikU6SGIFIgNG1HcBMeoWLNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhL9Ddm6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EC5606A31A
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 06:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhL9Ddm6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 847871F000D9;
	Wed, 23 Dec 2026 06:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006641;
	bh=eqE1OiA+FAYJPZUxxCGPtU+NS3BUNtcTy7lny0usFxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fhL9Ddm6dfGB8DQtgAieLQuJUQY2y8YGfRLp03q0AIhyWLG4dkyl4uoX3Q5+SnWso
	 URmMMr8oiGLuP7C0vI1Y7m4lgOaQY3sBYtafUkFHGCfFe1Bu/P3Hdp8KG1EGpWdl5O
	 GNnOf5Z+Z/FhyG5A35FVK0lI4PEI7t4gzyVkZW5kn4SZfRNNOkpwcTghFlUvbgKzee
	 JA9dOP2G5qiFtwXRgsC7ifNTMEEQK0AUn7gLBFakwjhPE9r5l42NbI7lSwX0NOZoYU
	 c4i6pS62v7c3eiFvxDsq364gtc3TMNT1aoaFUw6JOn9nM6rqTq0paj5EPHPyEImm1j
	 BJxZQVH0nRrTQ==
Message-ID: <sashiko-outbox-285635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: vmd: Do not remove IRQ domains during shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261223061100.13255-1-manivannan.sadhasivam@oss.qualcomm.com>
References: <20261223061100.13255-1-manivannan.sadhasivam@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 06:17:21 +0000

> Commit b61cf04c49c3 ("PCI: vmd: Reset VMD config register between soft
> reboots") intended to just enable MSI remapping during shutdown to
> workaround remapping issues with some BIOS versions. But it accidentally
> removed the IRQ domains, leading to orphaning the MSI descriptors used by
> the PCI client drivers.
>=20
> So during shutdown, just enable MSI remapping and not remove IRQ domains.
>=20
> Cc: stable@vger.kernel.org
> Cc: Jonathan Derrick <jonathan.derrick@linux.dev>
> Cc: Nirmal Patel <nirmal.patel@linux.intel.com>
> Fixes: b61cf04c49c3 ("PCI: vmd: Reset VMD config register between soft re=
boots")
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223061100.1325=
5-1-manivannan.sadhasivam@oss.qualcomm.com?part=3D1

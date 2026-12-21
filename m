Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878716;
	b=G7pBjvtpRe+LtBQNp3DTe/xYsUrcfCjJcm1oAXr1TRFENJCvaNQAHMDSVjafu9IGNnJL
	 4kVgBTrbOhaFWksPboRbaUXQe3FAvqjn2U5uJ9BqMPqrRQqY6ZZeNRBCkfW6kEsQFlUlw
	 n069XdH9jWRvGR18Wbmdf443IKmVVYHkAzCHUc0fYZ0Wt6IEcXZZ72wN8JfU6UTIz5csx
	 t6MRPZcWXKvleN/fdzAvkCQUZ4UeMxCoRMVsEQAe7ZoGFwAYEUR53PHrnMKYl3de8rHUD
	 gjs2+HLeY3DwjoruRiMnpPqOB3iJZ69nlmsXpHKAFcaNH1J87W/KSPfZbf63exSu2/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yb2q8vnb6VsfKv7jRJlOtFzDauGyVtlPNsFlBhIU7BI=;
	b=PdcZ/OSc9Cnrw21UfT6gZtl8VRtSNcIQEEjtmmixmtY314WW/DxHZUgtb2r55llS6ANp
	 i5ALbWNuM0Da6VFoQdd/UnAp7pW1TnKZX4EMmSxC6b1UiDl42fvy+drmunFScsk3lImTF
	 NHEWJXLKlRtkR77aRXJVyMuTSJ4wHEb/E62TSX6GKZVer1WJy/nTCflJN4XBWy2L051BD
	 Zv+4hcFJkxTBC/fu/+BveoW/YXtwKaXeBTxESJCkJkyLyRiOgZPBjyBeufeHmefkX/Zxe
	 WoxNMXNUgmR0uyMAKYBihmtSziDGDF5Iq0gLEbfot+0MmHPqY07E2uwwABJ4iu+61ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SY2ggC6H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D746073D13
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 18:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SY2ggC6H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20FD1F000DC;
	Mon, 21 Dec 2026 18:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878715;
	bh=yb2q8vnb6VsfKv7jRJlOtFzDauGyVtlPNsFlBhIU7BI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SY2ggC6HlhFq4Jw6knXSTO3TvTsL90zpsg8y/LUS5lZKeGJVdaTghFaDnlRtFbpCJ
	 u9Kz30mSRJlMYFJjhgSvGH3Wz1AOR2TU/A4bVYlv3qFAiND1sUDamC0cZ5kAdMxpGy
	 B+9i9g1Ko0rF07cQUsi7BgLqDjOsvnxYIX1ixw4HyGEK8xSy4sHQPESNPzZkghXa6s
	 lo9eelhNnjoFruDsLFca7Di7vSjGVti/JV+L4HhqhFgm6RSDC7WiieDpC44MQcuy3I
	 w6gMAX+KkuABa0FgALm9xm/hBpXuc25ITfxf9jdiOmTHYMbl7zxMzj5ILGKU58+kKZ
	 F3qXiNwQ9pW9g==
Message-ID: <sashiko-outbox-282540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] PCI: imx6: Fix pwrctrl device leak on PM
 runtime setup failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221171316.1184659-549-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-549-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:45:15 +0000

> From: hanzhijian <hanzhijian1991@gmail.com>
>=20
> [ Upstream commit 0031f76f73b86f711d0e4e95a967aea1821fb867 ]
>=20
> In imx_pcie_probe(), after pci_pwrctrl_create_devices() creates the
> pwrctrl devices, the error paths for imx_add_pcie_ep() and
> dw_pcie_host_init() both jump to err_pwrctrl_destroy to tear them down.
> However, the error path for devm_pm_runtime_set_active_enabled() returns
> directly, leaking the pwrctrl devices.
>=20
> Jump to err_pwrctrl_destroy instead so the pwrctrl devices are cleaned
> up on this error path too.
>=20
> Signed-off-by: hanzhijian <hanzhijian1991@gmail.com>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Link: https://patch.msgid.link/20260822012205.2459806-1-hanzhijian1991@gm=
ail.com
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-549-sashal@kernel.org?part=3D1

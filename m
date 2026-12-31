Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698050;
	b=YY4qsHg0C2smVRsnrI0xAk8cuT84tQaYjsx4fsxeo9odsqc1oKIHjLO8ODUUp5k3j1dT
	 QSyV7+dbE4/Y47lXj6iEKDV0Gl9PYEJOlYsqD0oOo2pOh14pkW79EB8LWKHYaE6Yq4VT6
	 K9ykedfrtOTpNVsOVabjRnR+EOs3FlgP0L8dfFH16IsWmIk0AmaXSrFVLxbAlc+tQXtCx
	 f5nQJJ3LXnXjHSZ1kbnzrkPDE9YMUjSa8qRICjsUAgmwpdr2BuVPfen1Wibydj7RefEVu
	 2OY7VlBt1fyumJsVp2OWnrDz7v316bD7RFN7knwu3Ce5e4eDRzUmcusznSBrz/0bNLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fxVJtPaHtEe2WuT7jEiNZrE2OO0RQ+yjk3miIxQ6RpQ=;
	b=yBFjxPHVtYPfCi3BUmehF2iTOn936B6379n6zsP/hKTotQApIANLBoKN2tdg6PFCWnFa
	 AZR24P/D1MJhmbHcRPjzDsKNwPIkir0S0e7aeZfunD45AYR/69ju4RiTTTp4Uhi4FNpUC
	 msTyg47oQ+PMg65ip6K3ZCJMHAedYL/tE5K+ZL12mHUPQnk7vvBJy6+jmdjZMWECVM+g5
	 6u1x6nl0COwPi9Sv41hPMhNAGd9gYwC8SPMzcHRdJJYCWOna5N3S1Z1NHvV2BR/wgnl6u
	 YgoN5+ci8vNkocYXby+FCnUaR8wzvjtLrPG/jEHwAAwmb55fhxFQVZBgnALu4v9ZmPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddVlYLXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5804D606A31F
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 06:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddVlYLXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80671F000DA;
	Thu, 31 Dec 2026 06:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798698049;
	bh=fxVJtPaHtEe2WuT7jEiNZrE2OO0RQ+yjk3miIxQ6RpQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ddVlYLXMrNDFdViptUWOn4Xe2lL8FyURyo4INuUDx639HnI6ZqExseRGJTiY4+opw
	 x7Z4hlyYmPZKBXBDYK+h0nlBLa4icsFWZvcNV/jvSNFChUqxrJywEqNqQTNFGbI6Aa
	 9/9uf5FHXeBDm7bUkZrJhY0G+zzZGlXLRp+f7pVk6Lzyc9thDZBKuFdFw5yHcDQ8eE
	 I5kUP7MtBx9q9rEe0j3YHDf2WDle2e9oEneiUzinU4JDybg0I3B8PaYO5ZD4SlvsRa
	 vCIIYcjOVEbH27DEmApH60tPsi6D8WtLl0XBbSsalOV4TPCEgM97dEQyqKiLboqnxg
	 7WfWP6Ylhux/A==
Message-ID: <sashiko-outbox-293628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/pwrctrl: tc9563: Don't power off the switch in the
 probe error path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhishek Kumar" <abhishek.kumar15@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261231-tc9563-pwrctrl-fixes-v1-1-2f0e572443a1@oss.qualcomm.com>
References: <20261231-tc9563-pwrctrl-fixes-v1-1-2f0e572443a1@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 06:20:49 +0000

> Since commit b921aa3f8dec ("PCI/pwrctrl: Switch to pwrctrl create, power
> on/off, destroy APIs"), probe no longer powers the switch on. The host
> controller driver does it later through the pwrctrl power_on() callback.
>=20
> The probe error path still jumps to power_off when
> devm_pci_pwrctrl_device_set_ready() fails, and tc9563_pwrctrl_power_off()
> then disables supplies that were never enabled, which triggers
> "unbalanced disables" warnings from the regulator core.
>=20
> Jump to remove_i2c instead and drop the now unused power_off label.
>=20
> Fixes: b921aa3f8dec ("PCI/pwrctrl: Switch to pwrctrl create, power on/off=
, destroy APIs")
> Cc: stable@vger.kernel.org # 7.0
> Signed-off-by: Abhishek Kumar <abhishek.kumar15@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-tc9563-pwr=
ctrl-fixes-v1-1-2f0e572443a1@oss.qualcomm.com?part=3D1

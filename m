Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245741;
	b=e1HFYnBAeisk0MfGbijAfV4d23zB+lv2xl501KtbXAPK+lcrTTYuErFEZPy3xS/NTdp4
	 YFEEsecsk8LMutUHNRu9grvI1V+/hPAwXzuoSwiYTwB/YkSZuu+A0HI+i4QkX64nmj3yS
	 NMJppPMOuP97VxsqLFzlv7YxIq5t8DV6eOaI7tITMtL39UOmBcbkSbLNPPN7r38yg6rAR
	 Tk+kYBM5a3+n9NAlARKo4raJDWNUjzyzlZgyWkbj4c6Duy0OwOaJQn+Hnm3nvClVlq9Ea
	 eq0f2M1sn11hIq4cj+McBo4dsKXgTzSfFjpjv4cjhTackOn+8Rcht1hGX7hRUYvM8LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ERt29K9GRc7U271yUKu3hngdIQqPIXKG3J6FO3Clyyw=;
	b=49rEQLpKqcmJBX9guZk7gllfnkuikcAkjug9zonWnAdkV8Prht0BQJxEGBhIRP+kxFRZ
	 gcQTRCPnWFcLKstpqJ/p4AhO2h06HUuaDoQCwjFh+wEXEvHaL3WXd+cKodrQgiBUqxJ8T
	 4DEF/06/hMjpOT30nwkgVNPyn8ELtfjtImfZ83MZBrP9Y4oBRB0CoIEinZLiOhze7LEpL
	 Wc4iwfg8ZwSsJ+a7wXClR2xU30lIn/UwOk8mt6LkKjc7CAjMt5KD+iFdRciPdl/0hKNAi
	 Tm/7fF9k9FvmOW3kNoZqKwPCy7lxn4U8S6/e8WraE5HFtrxeDvjuO1PkLRU8XB/2W6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGmKqtRC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60558606A31A
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 00:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGmKqtRC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240901F000D9;
	Sat, 26 Dec 2026 00:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798245741;
	bh=ERt29K9GRc7U271yUKu3hngdIQqPIXKG3J6FO3Clyyw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UGmKqtRCiopYBeDCpPbJNaIE8ru2ykrY0iXh2jC35xRHc+TyPwAsqVP5svMfkxxqr
	 k/GAUoecmK1j/wvh+nPE/s7zDwXBAMckR08G0uKPNa8XkMbPdDuu5z9vRiBRttNT7Y
	 VlzMljdM8NgNQluFhokb4r9JjptwIUisUUumxPeUjKFzzI5RdVTzbifyAXClhtoPLE
	 W7qPBWtxnA+OcJXix9RWg7kRVOcsOF7nStQ6ScRiPa32cMqXwDZ0m/97IMzFpr6mM6
	 1N7nz5HmxF2utJjn01nsLSp96YJ2+kSRjm+/TwPKWeHR3JXdQ2cPDQ+83F1Rp7QC9+
	 GtYn58EltNPGg==
Message-ID: <sashiko-outbox-288565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] PCI: brcmstb: Unmask the MSIs in CPU_INTR1 on
 BCM4908
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kordian Chmielewski" <kudzo51@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261226003226.2560732-3-kudzo51@gmail.com>
References: <20261226003226.2560732-1-kudzo51@gmail.com>
 <20261226003226.2560732-3-kudzo51@gmail.com>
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
Date: Sat, 26 Dec 2026 00:42:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: brcmstb: missing Fixes trailer for BCM4908 CPU_INTR1 MSI
  fix
--

commit 502773b06bcc353ad5aee5dd0f6a0171018e3bb3
Author: Kordian Chmielewski <kudzo51@gmail.com>

> PCI: brcmstb: Unmask the MSIs in CPU_INTR1 on BCM4908
>
> The PCIe core of BCM4908 has an interrupt controller of its own,
> CPU_INTR1, between its interrupt blocks and its line to the GIC.
> Everything in it is masked after a reset. The MSI block latches an MSI,
> CPU_INTR1 shows it as pending, and the CPU does not get an interrupt.
>
> Unmask the output of the MSI block. INTx stays masked: it would raise the
> same line, and the MSI handler does not look at it.
>
> The register and the bit are the ones that Broadcom's GPL driver for the
> bcm963xx SoCs uses for CPU_INTR1.
>
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

[Severity: Low]
This fixes a bug where MSIs on BCM4908 never reach the GIC after reset
since BCM4908 support was added.  Should this include:

  Fixes: 0cdfaceb9889 ("PCI: brcmstb: support BCM4908 with external PERST# =
signal controller")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226003226.2560=
732-1-kudzo51@gmail.com?part=3D2

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245700;
	b=o4KNJbbckN9JRr4Ubf0qKEf8e6LjLOOie7qCRbgq9FaisLSjHKUpcaCA9kADpEeV86cq
	 7e0K/uO8K2jm1VLM0wyErseymX3gpuuAdNunnf4QWccOXiGieTy1Vitq71uq9LpmkuoFv
	 qZnZvJNIUERlTpwRGDlqN9+WiQRXoxom1cuwbjUXsM8NZTUN5Vf/y+PAUr8VmmKyS4Wlk
	 8Ja7DwxzH/xzlIkZPi8zQchL1JnLNBfDYp0zENZ99BLy+q4tYqF5dI90AbWTNT935xOsa
	 s5torK9tb9078u5R8w3kj036mDxX0usTXrocohwlEiu6OhYpk7wJB8fXDKbP4PWkqBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MC113Q/FMvIlPWVFYt8f+LKhf3koT7HVJcks830qRb0=;
	b=TMG6M4Skeu1ToVepn4Rl/wiEA9lSy0S1NQTtnEpkXqRcoeBb8/pqR+Us20Nbk5yzc0BH
	 lshXJog29YZ7YqNAGBqfHciPwI49IgoL1lLQesUDAlLhPRYFTxzBRcPDGRA3qpyuto3Wy
	 3dPZ0nZoLhcQd5wkLs/WQyVJ9eTgaPgeEMR01GmmY3xHwVwbG6SFI3pHtfO/Ul9XWdKru
	 0W9CEuh7QdKy71kV+3cluNQ5f9wbV4YcSYLHibit7U+UlBjauZhDqwfST0Wjafbh7Mg0b
	 zrLs9CqGPjWUCJ6NfgzC+CzU0+qO6mNP7LiYvcOn3dO+00KwHTRUHJllO0OjW7Ge4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dywZTHRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D22606A31A
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 00:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dywZTHRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0A9C1F000D9;
	Sat, 26 Dec 2026 00:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798245699;
	bh=MC113Q/FMvIlPWVFYt8f+LKhf3koT7HVJcks830qRb0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dywZTHRfM4w8uxyS+tCHlfL2nK/9ieA8Y0w/BL8vEvw6TxQTlTNei92kvfAjL/pn6
	 mdjLqSin85W0MAmNYB1Mb7R7JTY8WwkfaDEBs/w6FK9H5loKoic34yncrX1P2vy/0G
	 aMOyha3TXrDZ5sLbDAM0umrd//fIpsXQt5IoQK/h6XNnfrGtz2vGCY40NjfF7oKdG4
	 c3L2U9a7GdXFMU+v5q85xF60rR0JOhvlu5ALrH8ANwcysQicM/d8lqV/Jz/uDKK38z
	 TDH8DwDsApnanm//6C+weteam3p0BhIm/317RD/2DdV9o4PSMjHo1LdRAy+T9tZD9s
	 LIM1+FKNyBo6Q==
Message-ID: <sashiko-outbox-288564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] PCI: brcmstb: Enable the inbound windows on BCM4908
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kordian Chmielewski" <kudzo51@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261226003226.2560732-2-kudzo51@gmail.com>
References: <20261226003226.2560732-1-kudzo51@gmail.com>
 <20261226003226.2560732-2-kudzo51@gmail.com>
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
Date: Sat, 26 Dec 2026 00:41:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: brcmstb: missing Fixes trailer for BCM4908 inbound window
  bug fix
--

commit eaa205bf1d8d4064ad6ed48964bba26db7d243ae
Author: Kordian Chmielewski <kudzo51@gmail.com>

> PCI: brcmstb: Enable the inbound windows on BCM4908
>
> On BCM4908, an inbound window stays closed until the access enable bit in
> its UBUS remap register is set. The driver sets this bit on BCM7712 and
> BCM2712 only. On BCM4908, the link comes up and the device behind the port
> is found, but its DMA does not reach the memory.
>
> Make the check for these two SoCs a flag and set it for BCM4908, too. Skip
> the windows of size zero: on BCM4908, these are the ones that the driver
> keeps disabled, and the other two do not have any.
>
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

[Severity: Low]
This looks like a bug fix for broken inbound DMA on BCM4908, which has been
missing UBUS remap enablement since BCM4908 support was added.  Should this
include a Fixes tag for stable backport tracking?

  Fixes: 0cdfaceb9889 ("PCI: brcmstb: support BCM4908 with external PERST# =
signal controller")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226003226.2560=
732-1-kudzo51@gmail.com?part=3D1

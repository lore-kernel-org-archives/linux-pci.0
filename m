Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108961;
	b=BVD7Z74W12MEEaOrqKYmQuNLmOAnScveWqrcVFi4W55VLgPlURs9Iby6kwJB+s36kA3b
	 t/tbZKnhhflgm4X7COdw7IeokcvFR9pbsfVcvwrg4RGBWu9BUI+HnxMpXGhzTcqQ72X8o
	 JZNBf2Yrma5rcz965lFAazyiKdRbnZ0Y3UFyKvdSkEH5OWdUjHOpRItsAOw//UZ+e8AEu
	 7/SMd95sLnjfQZ8tyQ2FPotVGKA6fLrkpBUqtP0mMJKIA8NYApy76qA1fV/W2bKA/pwAp
	 MgIIrKjUTcGvRsBNcRZixE+3oPfM1EZShtFpwpPXUIDXpjulzg1Q4szjODTakbjbOkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F1RQLC6w8iy+xklMzze8X7le3Ut4ECRFQwWjT6Nl2Ic=;
	b=wYCjnx64DYiRQw+tBFjoqdhT/xqdW40k7aDO5TbrLxw0wYdsPFeZ1+fdWAoeiJjRiUk8
	 1nOce6w59U6GQeJ44JfTfygcDlJxD8jTnoAvez6mLUuKlo3a01NDgvQzo2vqFYhirzW0a
	 8lV/wxDfWHabpDfFtOVsSJHorXzA8qYWu6uSvRMfnoSB+FHBitVguaUoLQIubhhFpMzyV
	 0lC7LYEQsCaYCK7YIpqB6pD932tbLI8EElPddEDGVFG4wEuPBA7P4gzWxQ/ApJun2Vh6z
	 omwrDCQgAFT+/8X+GzqJiVzzS6PjbOJac4fnhDeHlLx99GSzqOWcevX/Qf9JrFn7l3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwS3srwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A339606A326
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 10:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwS3srwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DE771F000D9;
	Thu, 24 Dec 2026 10:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108961;
	bh=F1RQLC6w8iy+xklMzze8X7le3Ut4ECRFQwWjT6Nl2Ic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WwS3srwvKb2Z+++BOelHvkSYYHP4wZHxbJdOXk9z01LM3hJg4icz1XqAgy624Jmn6
	 jdBBDCflGhNrjf3lmY5bj5bQlMTuke2XK8CflLOC4AZS0gTkYvLB0mIAXpmx8eKTA5
	 6eQw4SMUJysSgfqb5rAH0eHFjJ4e1V/GiiGLeFTHyXrpn9hjUoJcuvYBhg6NzdwPPw
	 DtaqzSrCwkVuLtJrspRhrzMpI+WMAr5Aed0SRiGOoySbS6cnU7RXrGzUUDxNLm3Pcv
	 pTYAU+pdnAucoK5Ur1DivrbSDhjyLWIczd51x65FBfEqLYscir1kbXgna/0G4HOKqg
	 nlVFx2AWN4Jhw==
Message-ID: <sashiko-outbox-287203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2hlcnJ5IFN1biAoT1NTKQ==?= <sherry.sun@oss.nxp.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261224-pci_wake-v2-1-9f7f9d86029a@nxp.com>
References: <20261224-pci_wake-v2-1-9f7f9d86029a@nxp.com>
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
Date: Thu, 24 Dec 2026 10:42:40 +0000

> From: Sherry Sun <sherry.sun@nxp.com>
>=20
> pci_configure_of_wake_gpio() stores the GPIO descriptor before setting
> up the dedicated wake IRQ. If IRQ setup fails, the device retains the
> GPIO until removal and pdev->wake remains set even though no WAKE# IRQ
> is available.
>=20
> Return the setup error from pci_configure_wake_irq() and release the
> GPIO on failure. Store the descriptor in pdev->wake only after the IRQ
> has been registered and its trigger type configured successfully.
>=20
> Fixes: 071e245ab749c ("PCI: Add support for PCIe WAKE# interrupt")
> Signed-off-by: Sherry Sun <sherry.sun@nxp.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-pci_wake-v=
2-1-9f7f9d86029a@nxp.com?part=3D1

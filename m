Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596113;
	b=kzsfxNzLU4UbJXsdAA6reXbsZFzgoFUt7LfcGjAnEN623WqJZVWZWtj4NpH1XZ2DYVXB
	 7PrR1KbnH3cBQpCBf+kGbTkSrxWDgbaY20IsvgBrdjQ/bhurDcMLBZDKxCADSU4rr1PKS
	 IZbWIemXH8/9/BVCVyJ0bFaJD5LAaWKPrtiAHDHjxvCOnJ6lswwyc+qnX9bnEG1c696sB
	 uJKJAmg1f2RssGbHjZmZSwga+WzpMVTy5onTtxMfF9cK4JAI2sY23/L7onjLUgU7Roxz7
	 JKatNJ9FhsyzxCZkPbdrG80sWL5RE2IAgMmOeCTIKlPRFIVgEJP/I+XFmRhg7bPQPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596113;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3R7a+EraE450MfvOu2VZY+OvX9d6WsDNOsf8rNMv+J8=;
	b=x6FbJS2rtFaq7QM4nozgqeWxzxK8VTRUIRehQh7OcbaJnyMyKK8kekjUjNJBHd+a+cIT
	 WHMmKBXlSqnlRrsDx07xj2fwM+tjAfiNrZ0xKs9fhRUUod3NykkAuC8pfJWO1emIV+17+
	 cMDTpHW5pRpDs/vQjZQMiL/a9CQwc3xJBBS8spfS6HyLASboGXUITkkbsaH4pPF23E5q5
	 iSEfQXDyNSnWE9j4MMBm4wHkNCzW/Gw1id2sJ8NoWD3dM0BbJUdP+t/tCdtUFujuV8pj9
	 OiKXRnl5FCccI9LJVX0K/PuZ5ZTLrO93KjSoWgtLZEKm3IjGb9ZWDDGd0g7K6+r79Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kI/rxGHK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49EA606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 02:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kI/rxGHK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACDA61F000D9;
	Wed, 30 Dec 2026 02:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596112;
	bh=3R7a+EraE450MfvOu2VZY+OvX9d6WsDNOsf8rNMv+J8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kI/rxGHKGb5KDqoPw+GCEFIQkWnPPGyVxG4+s0Beb6nIGj4qyQpd9dhTYXX610+jW
	 aEY8V0vWU82+vFDTu4nMOpHZSf4FXmhjIxC+fbIePEEu7PCegPZi0ekkYxbkWRnFac
	 MoN8gbTY9Sg6VID78m9UK51OgU4oarUnDyyYzIRoQPq/kRXVKYevXH97JMq/D1z6m/
	 WMG1bq/EW3q4nOabORXCe42bukpmclscfveiSXvoPD2fwBkqAsPtQkk3msk9mphNva
	 70hhmDlBiL6bgsUUuchPyoruwbKJTO/MObMg6GlQRXXRGzJ1ZjQXn5sm5VJxpEy5Ol
	 M/P2mt3RG0vqg==
Message-ID: <sashiko-outbox-292245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2hlcnJ5IFN1biAoT1NTKQ==?= <sherry.sun@oss.nxp.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261230-pci_wake-v4-1-a12ade18c1d9@nxp.com>
References: <20261230-pci_wake-v4-1-a12ade18c1d9@nxp.com>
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
Date: Wed, 30 Dec 2026 02:01:52 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-pci_wake-v=
4-1-a12ade18c1d9@nxp.com?part=3D1

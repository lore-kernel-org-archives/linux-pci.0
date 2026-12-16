Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416169;
	b=joFh+xzautKfu6KB5uI5wvq7v4IeqBmTEyg5Ap9mMdbCLg3KBQqzRrF+kXUTy10HyH3i
	 ZTJrGJyXLg9v0w1TwamPZe31zwd7u4CXjGsPZrN76WvksC0fDlkB7A6vcJUKJnwfd2EK/
	 PFvGBYV8yDogaByY+qgYC2dom6+tjToaXibZdc0vhfnf/7gRqm+aYMLxHNwwMdC8ohItq
	 6vsd8V4ySCumG6MqI2ycVlQhzQU20xX4/IneilVtS87RbRTAqoTTu6Xh+DtzOPSF8imvd
	 xZONWQPlF+rgi5qLde7wmTvrVsHy2qAOrs+rps92IClIBNPwewONuvY1qSQgnkrRTyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416169;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/I+BQh8oKaZaZVPJX6DGSgJ3GXFvqNToAEFlKTjgqvw=;
	b=BaLtmz05Wq3KUBPEQ6mj+xg5SdhXnq4YBchxoBBKsuw06fLsiSthqCYFs03jiZOhfZaF
	 SCR0R808bvp8FiYn3DJ0Um8HxX4C2tkCiIq7UWbP3Hnmj6fg5eWGz2VOcOr2NkK0rM+yA
	 QWCwERRGxhUOKIuRRnSAYFxRiBe1az1ypFaicxCkwlhvCR8+MpprCmN5aQMjY3SYPgjCr
	 ScrAIdM4h8Mke73IB+laZmiyJuLcQhyO3cS6u7VtvlFj84+wQLUXKefOtGThOIm96IsId
	 LIw7OlxjMe9+oOB9G/U+z8S99TV5fDtn4zV7vRbjV32NnOuJK8+tp4ULoiHakNQWb8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 344BA606A31F
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 10:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 344BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id EF68E67A;
	Wed, 16 Dec 2026 11:15:59 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id DAAE9603E03F; Wed, 16 Dec 2026 11:15:59 +0100 (CET)
Date: Wed, 16 Dec 2026 11:15:59 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Jeremy Collin <jeremy.collin@ovhcloud.com>
Cc: "bhelgaas@google.co" <bhelgaas@google.co>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	Louis Sautier <louis.sautier@ovhcloud.com>
Subject: Re: [REGRESSION] PCI/AER: freeze during enumeration after ANFE
 unmask (Broadwell-EP + BCM57414)
Message-ID: <ayJk37h_N9pr364z@wunner.de>
References: <d1795e8711024163b79fafbf01278b8b@ovhcloud.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d1795e8711024163b79fafbf01278b8b@ovhcloud.com>

On Wed, Dec 16, 2026 at 09:53:35AM +0000, Jeremy Collin wrote:
>   Quanta Leopard ORv2-DDR4, BIOS F06_3B17_OVH_2 02/19/2021, UEFI
[...]
> so it looks like the platform firmware does not handle this error, but
> we have no log from that side.

Right, it does sound like platform firmware is misbehaving and likely
was never validated for ANFE support.  Is there a newer BIOS version
available than 2021?  A quick web search finds one from 2022:

https://bioshelp.com/thread-quanta-f06a-f06d-f06g-rackgo-x-leopard-cave-bios-ver-3c12.html

You seem to be running an OVH-specific BIOS, so you may have better
options than I do to locate newer BIOS versions or get the BIOS fixed.

> This is the second device after the Apple T2 Secure Enclave
> (7209846a169f) where unmasking ANFE takes the machine down. We can test
> a no_aer_anfe quirk for [14e4:16d7], or for the root port if you think
> the issue belongs there. We are also asking Broadcom whether newer
> firmware fixes the ARI Next Function value.

Since this appears to be BIOS-related, a DMI blacklist might be
the right approach (if it can't be resolved with a BIOS update).

Getting Broadcom to fix the incorrect Next Function Number is also
a good option, though there's a risk that the issue re-appears when
something else raises an Advisory Non-Fatal Error.

Thanks,

Lukas

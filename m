Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497079;
	b=VPX283zEdHbdIZhGGLmugMStfqdbufV6T4/liTsVJ7Z6O2asE1uBFi/ICeQ5I5jeaHGU
	 xdFqcw7OOD+ySBvVMqK/l1n57/1PjpBJ/WZWiCt1ewd5O34nE5Klwn0rmM8p/c5iSNFrP
	 QUg7oAHHO6hbE9u45tnpRcjd4thaCudT4RXai0QMvArl7e99HWDTavBs4KGKrbPvBhgkp
	 80SlavKJv7uLngnvcHF+VaYXcnVOlzaQoLhaGP8P9lfpnAqOpjwVaxyvv6sYuY3Zv9EqH
	 XlxF8BgozHniB7XZCK/jahC9WwOh2sv3YK88iCs1m9sfgT2Yu0IC3wlANK9Bxt8I2Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497079;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=mmZwX+bSPx2yMzfwUrZ6cRkVfYpf/c0OsmwlbeeSE78=;
	b=nFASF8zzH2WShLPxevQs9XuAKss+D/Hl5Z02sGNvzxsNjzRhq+WigP8tYWaami0IiUzW
	 KNPO61gVtPdb38Lz6bCpzK8LfUg1cNYRhGNPKavXiynxLMRAPdgKqQ9qka9rvfZeuB8ra
	 SPWlidMv7w19rDuvl5Aj3KI+ANC406UvHGFzvxLqp/Lb7FOHqQBBPmn7vB53AfUsBkP5M
	 cP/VpSe+n6AhImBRnoXakJMJ9aThJrILjzw2hXz2txBhdHAn+2sZ6hsBoHCDdXwE5HJDC
	 xFXPjS8sVumnTPcsUpd8X9sN52a3LP3KA4T9HmAIwCMDmHDyRZyenQFIU2PvUT+u+KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=XEeXQ2vI;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D020606A692
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 08:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D020606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=XEeXQ2vI
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 0491B240105
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 09:44:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1797497074;
	bh=mmZwX+bSPx2yMzfwUrZ6cRkVfYpf/c0OsmwlbeeSE78=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=XEeXQ2vI+RNqZAiVDATVeILr8ftCek3zNDjhtmyzf6EZUPDik5y7PL5FX/wel34H5
	 ycHJMEzdldOmoKdwQAJEclY0QuYza16p8wSBQX1N1K6waxsH5aEIoWotYKar1M6hcg
	 hI2f2tjkueqIKN6b0ysPfZxgRmxNkhMPJSdiVYkzuFGhsRd7IYVBIh83p+D8KqAztc
	 7phv1l+m33UXC3fYoCOqa8eQd3NIT3RpfsIZ4n2iYTOaU543+tX7Q9MOtnwCDSP3A5
	 LxWnYQYQQLnxiPPM7BIziSRHhKF/L9KHYZ+unuNE7bgcMDkUL7VF4LQ9yWKeRcuI4g
	 N+bkYcQmZl9uw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jqkqK4pfsz9rxL;
	Thu, 17 Dec 2026 09:44:29 +0100 (CET)
Message-ID: <30618f5ecb404a25c7aacd7843561d653667145a.camel@posteo.de>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
From: Markus Probst <markus.probst@posteo.de>
To: Gary Guo <gary@garyguo.net>, Igor Korotin <igor.korotin@linux.dev>, 
 Danilo Krummrich	 <dakr@kernel.org>, Daniel Almeida
 <daniel.almeida@collabora.com>, Miguel Ojeda	 <ojeda@kernel.org>, Boqun
 Feng <boqun@kernel.org>, =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas
 Hindborg	 <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross	 <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot	 <acourbot@nvidia.com>, Onur =?ISO-8859-1?Q?=D6zkan?=
 <work@onurozkan.dev>,  Bjorn Helgaas <bhelgaas@google.com>, Krzysztof
 =?UTF-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Johan Hovold	 <johan@kernel.org>, Michal Wilczynski
 <m.wilczynski@samsung.com>
Cc: rust-for-linux@vger.kernel.org, linux-pci@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-pwm@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-usb@vger.kernel.org
Date: Thu, 17 Dec 2026 08:44:32 +0000
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
References: <20261216200806.1110049-1-gary@garyguo.net>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-L+ldKwRuvSakw/FtCXAZ"
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt


--=-L+ldKwRuvSakw/FtCXAZ
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2026-12-16 at 20:08 +0000, Gary Guo wrote:
> Rustdoc strips shared common indentation from code blocks. These code
> blocks have a "///```" instead of "/// ```", causing the common indentati=
on
> to be zero and thus the leading space of code block is not stripped. As a
> result, the rendered docs have a spurious leading space. Fix it by adding
> the missing space.
>=20
> Signed-off-by: Gary Guo <gary@garyguo.net>
> ---
> I leave this as a single commit as they look like copy-pasted from a
> single place, and trivial enough to be taken via rust tree or
> driver-core tree. I can split this up if people prefer.
> ---
>  rust/kernel/i2c.rs      | 4 ++--
>  rust/kernel/pci.rs      | 8 ++++----
>  rust/kernel/platform.rs | 4 ++--
>  rust/kernel/pwm.rs      | 4 ++--
>  rust/kernel/serdev.rs   | 4 ++--
>  rust/kernel/usb.rs      | 4 ++--
>  6 files changed, 14 insertions(+), 14 deletions(-)

Reviewed-by: Markus Probst <markus.probst@posteo.de>

Also, thanks to this patch I discovered the incorrect use of "# use" on
the `serdev::Driver` example [1]. I will later send a patch to address
that.

Thanks
- Markus Probst

[1] https://rust.docs.kernel.org/kernel/serdev/trait.Driver.html

--=-L+ldKwRuvSakw/FtCXAZ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsjoOYbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPS9MsP/0SpqaUrKT0LtHfLMto0
YMKASSnrov2v5fvFFZNIQTA+oWpE8gjxXjWMxXIk45Dv6KJwSN3gwKIycXgw3a73
FdQqA6EKMbfDgzZhKEJ9I8UGWI3ZmIGmBM+JWStiUn4GnZqADTcMnG3j9nAcAFML
JvkyTZndJW9WZB3/OG/ypYbL0puwcwBjeInpPPd9ISyUYS1s/GXh+jaO5cYELiz+
V28d54RUiGMndKRudWmTK7n3bTgoX4yOkpvp8rnAH8cte6dv3pRVvkPUHXvq1E6G
wQUrsjaOsiWnOVoFIerGR/1baVBbdCjc9EQAXI5pC4C/7zxazwpfUgzKYd+ezdns
JrDQ2KKRcHdauIxDiqsvI1nmG0M2Qnl3/iUH41S0B24dc9HFP/0u1sj8NiW87KfR
iYRuWh+xmawZ5gUoMaxf8HcbhyhqRs0DsMLleeUG8B3+tvZRODqMIBMCvol8WizK
OzpK4a9T+lieKX/kXAKdHF0hRGO3DKkWi3jdUrAaV+MvafKVVdnTGZ2GSPRm/Wj6
El9T9TkKPxsGqj8l/lHa95f11oiLfNo5fdkm7c3JtKTI5e2X1itoyly6LtCEfUKT
+3XBIikHsR4kizeXzSGK9k14IPTKa1IM2KKpRFPxpDnaLnU+Yjor9aANmBDyNLRV
qUl8HwLrGE9u6YOiVxliFv5x
=1Ep1
-----END PGP SIGNATURE-----

--=-L+ldKwRuvSakw/FtCXAZ--

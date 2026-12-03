Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291059;
	b=PSR5zVevzLWHEL46/pMi3yJstQzzr54/ulNaGpfxxJS3KOW503ZlfAivKysQ3AnW/6hj
	 lGiRDF61343tWmisk/lR0eZ5r7guiakjjDXFXaijGk9j0SETWjr/2zW8cif62MkWTHFKe
	 qqB950HMZZz27wBwGlyjCGM6MFSB168jnu0FvKyKfSyoaykgD0q1oE5VC5YR5WbYBgbDt
	 DNYsBZZgWFc8NBw/SBZJ8sDq6KMRAqqxF+LWC3MWnCa2AYNQ9Y78e3lDKoccK7O0Z93ee
	 2AK6hhEQPBpQ6BlpW/O7MIMBSKZGkuTmt7Yd7/eA6EGBeo5plnjTCWoGLoTzgP/5AQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291059;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aZPkr8b93S10BAHQ2BOaNG3npxe71SiiLWnnE1JlElA=;
	b=RHJqDUQvzR04OorY76pK5bUGH5GXsFlqlNlhl0wPqcuHp+9gY6XDQpydyKau35o3cnBU
	 3A6ZsBNqcKeTlx2ggdNMrNPNbwRbFPFsf2aM1p9aiqWhc5qkknjRfCXnMot/gFzZ4SiZG
	 GoN8fOhaWQMERsVXI2jnAKa9H9cXgyCNIHAsV46RMSgXv0gtky9XrGwbN3FwwyhcNpcZO
	 EhO4PmWSRDn08E5UYqA4PaoH7VKQ63Lnb/7TkkHzGYw4vnR8dtmE35WdsPyJ8NcMYjaUJ
	 qh5f7XpPGXqlby8w8lBJsmxieeIKGOrq2WrLOPya2T52NRlEVExZeBAnwFZ0tEfifnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=C015Z1Gr;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57731606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 09:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57731606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=C015Z1Gr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=aZPk
	r8b93S10BAHQ2BOaNG3npxe71SiiLWnnE1JlElA=; b=C015Z1GrGE7tJDEbsutb
	i6cdNgAV2irt4oamWcYKt82hUclaJlIKVBjSIOC0PyfR0xrByUtzeKvEQikp6aTr
	imra5R6Rr1Tk9veb1HbDWxEalN4wrQMGbVDnxRzsxQJWxzZv+Rqz70EW4NKCHXIr
	TE5Fbh6EJfQnxJaLgyL7lmkqedBtFEHfu3RVYLVrfd3hUbKIQ9GW/o1LP+kCFr5q
	q1DM+vtRge1eAyMG0fCJstNANLDYjreA0Nw2xTRuqcfxpVlZF7gh1IWvjXdeb9ZC
	pv7ryCDST+o8Sc6vjL/icm7/a8Owyb3b1isUGsilCdZsWILsCvFiDRfdh69iLYeG
	3A==
Received: (qmail 215091 invoked from network); 3 Dec 2026 10:44:14 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 3 Dec 2026 10:44:14 +0100
X-UD-Smtp-Session: l3s3148p1@zxYtmrdhYsIujnuT
Date: Thu, 3 Dec 2026 10:44:13 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Claudiu Beznea <claudiu.beznea@kernel.org>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org,
	robh@kernel.org, bhelgaas@google.com, p.zabel@pengutronix.de,
	claudiu.beznea@tuxon.dev, linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Ovidiu Panait <ovidiu.panait.rb@renesas.com>,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: Re: [PATCH 6/6] PCI: rzg3s-host: Fix NVMe resume errors after s2idle
Message-ID: <axE56diEdsHlzMbm@shikoro>
References: <20261203093224.247349-1-claudiu.beznea@kernel.org>
 <20261203093224.247349-7-claudiu.beznea@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="v7RSPxiSq2vfgKm0"
Content-Disposition: inline
In-Reply-To: <20261203093224.247349-7-claudiu.beznea@kernel.org>

--v7RSPxiSq2vfgKm0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


> + * @suspended: true if the controller was suspended in suspend_noirq()

Then, maybe 'suspended_in_noirq' would be a better variable name?


--v7RSPxiSq2vfgKm0
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsROekACgkQFA3kzBSg
KbbQJA//XlDRJlD6qv7KSFmNgzZ9A/en1p86iP6no00aJWilisiGPKl6BkNOndxN
+d61N+ITIIGTeonToxfbCxBDldKa22fufCNQzTTau6L32+FkjBG8Eecm2CmgjGfk
hN9x8Gj0RXJa2igoYGaqMyVhP9ugStppZasaIYnH/fz/VEJtifLyOu2C6Vo37UtO
66zwAFosT5G3pxBcwK2j5LBwGaQH+g7nhOL+L1tgbvYCINZm9STYAwuj1HZtiGVG
VcDnA/2lPcTLiFh7V17jlrlc1NVjzmnXcPd44kuXvqF3+t/71a6b4W/PkjrpDu7/
hxDHgeotZC7hFiz+4h1D9Sno/ClPHp+lDIYwHc2HlrMPhvCYTSMBZyTlEqACY4eU
Gn7tRf0wstbicDV33f/VsvDQOs9bUnGgQd+Au1oU/V+H20RZYMqAlZCjfqn8Nmz7
qwJfpUQlTK0WmymDjUXNfd9ASI0rLhWPD3rvoth1np3jRppBo7wiYZ+D0qUw8d5f
zB5Z8TZoQHtzR8JGEWeP66ILEYGYLDKG+6A3xvENvL5B0NQ56zeNdoQQp0Qoamee
+faas5P9DOaprNIOMMJqQ5mdKN4SljfcooAeq74/bTBXrPV8S8VblBbg/CVX/rjr
jz3W/RavJW/Y3IN872hXg1k03IsWi291VpzOsYVgjMMJ2WRRFGQ=
=/BlX
-----END PGP SIGNATURE-----

--v7RSPxiSq2vfgKm0--

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.183.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887137;
	b=XNagT2eGIrwJ6FqUalrxuBV4sKQll0tRH8z0c77LyyNWzZ376zI/AmHQGkYZoU12u4cN
	 zY9Fa70wpK7i9ZSWl/tQNZZWmP13zeMPCCbjyctvsbUN5E63wGnKWBnrHX/+jTxObEd2U
	 rcsyPmlCFTWVVTHeLZnpB/YTGyycJ+pXYWlDDrncqNLz9o39KpMbgDZQ5qbOmJfwdyAJZ
	 rbMjb5yCPtyT9RKsAlzIwsOyY0ZPJC/OzNEHjZK8FKxApT9w8XeedGpq6OO5gIEjxn2tm
	 J4BRkjvbe6pcL3sSxnCV6Khc1RjfpJQku6R2ofvFQEgTt8HhtZDG01JvhC/dYXoVzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887137;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type;
	bh=XXQB3uYr4oxgmsVNHiL4aZlTGENlYUOdnRVXCiVG09M=;
	b=T1VImCaDq9ie2BNvt92qDlpDyB/eds8ZL6OFlkfB6rDUNzwcy8z6pQoQr5cyFyTOMufw
	 fyMC1JMmgFq5UjvvTI4IuNacRjf2cKRz3vjztfvNGBr6NqJJMIoDHpp5UNE66auh8esAY
	 Rp8a55bt9qJIkVYkU2Xmfxf+/tky1xxBY5s6SkjltHN/fKOm79BdItswRMWc6fVUZ45na
	 R4AVgBuiC61zZJKqkNwRU2qq0+XV7iFVsKg84JpDgwWBVwdea0PT3meyq2ANYPQ9XJicl
	 bdoR6ogLUoN1op7c2DTmZBYvZ6cBjyVRuaenBea9P+gCNdUU2YU1t+aaT5pH5ZYw8Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=erebion.eu;
	spf=pass smtp.mailfrom=erebion.eu;
	dkim=pass header.d=erebion.eu header.i=@erebion.eu header.a=ed25519-sha256 header.s=202508e header.b="bKSj26l/";
	dkim=pass header.d=erebion.eu header.i=@erebion.eu header.a=rsa-sha256 header.s=202508r header.b=eeboPqJJ;
	arc=none smtp.remote-ip=142.132.183.134
Received: from erebion.eu (erebion.eu [142.132.183.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008B3606A31A;
	Thu, 10 Dec 2026 07:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=erebion.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erebion.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=erebion.eu header.i=@erebion.eu header.a=ed25519-sha256 header.s=202508e header.b=bKSj26l/;
	dkim=pass (2048-bit key, unprotected) header.d=erebion.eu header.i=@erebion.eu header.a=rsa-sha256 header.s=202508r header.b=eeboPqJJ
DKIM-Signature: v=1; a=ed25519-sha256; s=202508e; d=erebion.eu; c=relaxed/relaxed; r=y;
	h=From:Subject:To:Date:Message-ID; t=1796887128; bh=XXQB3uYr4oxgmsVNHiL4aZl
	TGENlYUOdnRVXCiVG09M=; b=bKSj26l/rZP73KikwhWTLQY+cRHMVthk0MTkUphsihO76FovGU
	8JtlILtOtT9UzwHX51z3kHG1lGt/BUWk+CAw==;
DKIM-Signature: v=1; a=rsa-sha256; s=202508r; d=erebion.eu; c=relaxed/relaxed; r=y;
	h=From:Subject:To:Date:Message-ID; t=1796887128; bh=XXQB3uYr4oxgmsVNHiL4aZl
	TGENlYUOdnRVXCiVG09M=; b=eeboPqJJhmgEpnZISvjO2NT04Tu7TGMHd6JrvEmWz3xBPKNurr
	qcHS0VhIFJA/e+ZNDE0rRcLD9PkF2K1CQrdZzqBse7uJspSp1BXL3aVUbW5GNpdxiTg9LOqaCdM
	jbEU/0hN7G4hRatzkg58GGuy5F6zFGLcnHbWEauGzjAjRS6jrC8A3sw7r1QubWGXxiucuAthREv
	CMQ5jufSZrmxStMtn30QYvUr78mUlgWS25Bn9KBcLsma6lorV4sQy/7MLPpobyDDJHFh2hin6Xz
	Q+R/uSzRucWBatS/Lv4rNgemYjJHk52p93aPg+AEIN6UGTG4h6f7UuwDL9bfhzY6zsg==;
Message-ID: <e6c167ed-de86-46e0-9ad1-53a06b1e4b31@erebion.eu>
Date: Thu, 10 Dec 2026 08:18:47 +0100
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: alex@ironrobin.net
Cc: bhelgaas@google.com, jens.glathe@oldschoolsolutions.biz,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-pci@vger.kernel.org, mani@kernel.org, threeway@gmail.com
References: <20261208213516.3216-2-alex@ironrobin.net>
Subject: Re: [PATCH] PCI: Avoid bridge D3 on Qualcomm SC8280XP
Content-Language: en-GB
From: erebion <erebion@erebion.eu>
Autocrypt: addr=erebion@erebion.eu; keydata=
 xjMEY7S2FRYJKwYBBAHaRw8BAQdAUf0YlT6sBQSunZeO44bgAPe+ndqTifGaNjw7vzJ2KPHN
 HGVyZWJpb24gPGVyZWJpb25AZXJlYmlvbi5ldT7CjwQTFggANxYhBJyMprURw7/YpjH7646v
 QDJuAq59BQJrGlJKBQkJRlrbAhsDBAsJCAcFFQgJCgsFFgIDAQAACgkQjq9AMm4Crn09wAD/
 dNd159nv8e9JlkjSV4Sw3JuOdF8y+97iWqKLNuwL4/cA/R9FEV/Pz9QeN32e7FEGux84l5PN
 vNbBwbiENm3YSBgCzjgEY7S2FRIKKwYBBAGXVQEFAQEHQN6NPWcyqKdecGU1vN8FVXBwYEUd
 OAhF5jpmd7M0Ybx8AwEIB8J+BBgWCAAmFiEEnIymtRHDv9imMfvrjq9AMm4Crn0FAmsaUkoF
 CQlGWtsCGwwACgkQjq9AMm4Crn3b6QEA0FxAwoav38BgtbsLrLY2WpWV5FA1H2ibMowJwuxy
 23MBAIJRGNogvD7rP1aSXt9scjLKcJZ/qBdTEFWiJhy1lOwG
In-Reply-To: <20261208213516.3216-2-alex@ironrobin.net>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------g3mEiPmKCJHd15WBHZWbNFr5"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------g3mEiPmKCJHd15WBHZWbNFr5
Content-Type: multipart/mixed; boundary="------------mHUGXUVdwQBqGlaXeSd3fhE7";
 protected-headers="v1"; hp="clear"
Message-ID: <e6c167ed-de86-46e0-9ad1-53a06b1e4b31@erebion.eu>
Date: Thu, 10 Dec 2026 08:18:47 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: alex@ironrobin.net
Cc: bhelgaas@google.com, jens.glathe@oldschoolsolutions.biz,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-pci@vger.kernel.org, mani@kernel.org, threeway@gmail.com
References: <20261208213516.3216-2-alex@ironrobin.net>
Subject: Re: [PATCH] PCI: Avoid bridge D3 on Qualcomm SC8280XP
Content-Language: en-GB
From: erebion <erebion@erebion.eu>
Autocrypt: addr=erebion@erebion.eu; keydata=
 xjMEY7S2FRYJKwYBBAHaRw8BAQdAUf0YlT6sBQSunZeO44bgAPe+ndqTifGaNjw7vzJ2KPHN
 HGVyZWJpb24gPGVyZWJpb25AZXJlYmlvbi5ldT7CjwQTFggANxYhBJyMprURw7/YpjH7646v
 QDJuAq59BQJrGlJKBQkJRlrbAhsDBAsJCAcFFQgJCgsFFgIDAQAACgkQjq9AMm4Crn09wAD/
 dNd159nv8e9JlkjSV4Sw3JuOdF8y+97iWqKLNuwL4/cA/R9FEV/Pz9QeN32e7FEGux84l5PN
 vNbBwbiENm3YSBgCzjgEY7S2FRIKKwYBBAGXVQEFAQEHQN6NPWcyqKdecGU1vN8FVXBwYEUd
 OAhF5jpmd7M0Ybx8AwEIB8J+BBgWCAAmFiEEnIymtRHDv9imMfvrjq9AMm4Crn0FAmsaUkoF
 CQlGWtsCGwwACgkQjq9AMm4Crn3b6QEA0FxAwoav38BgtbsLrLY2WpWV5FA1H2ibMowJwuxy
 23MBAIJRGNogvD7rP1aSXt9scjLKcJZ/qBdTEFWiJhy1lOwG
In-Reply-To: <20261208213516.3216-2-alex@ironrobin.net>

--------------mHUGXUVdwQBqGlaXeSd3fhE7
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

ID5TaW5jZSBjb21taXQgZDRjNzliNjNkODJkICgiUENJOiBBbGxvdyBEMyBmb3IgbmF0aXZl
IGhvdHBsdWctY2FwYWJsZQ0KID5Sb290IFBvcnRzIG9uIG5vbi14ODYgcGxhdGZvcm1zIiks
IHN1c3BlbmQgZW50cnkgY3Jhc2hlcyBvbiBRdWFsY29tbQ0KID5TQzgyODBYUCBzeXN0ZW1z
IHdoZW4gYSBSb290IFBvcnQgZW50ZXJzIEQzLg0KID4NCiA+S2VlcCBQQ0kgYnJpZGdlcyBp
biBEMCBvbiBTQzgyODBYUCB1bnRpbCB0aGUgY29udHJvbGxlci1zcGVjaWZpYyBpc3N1ZQ0K
ID5pcyB1bmRlcnN0b29kIGFuZCBmaXhlZC4NCiA+DQogPkZpeGVzOiBkNGM3OWI2M2Q4MmQg
KCJQQ0k6IEFsbG93IEQzIGZvciBuYXRpdmUgaG90cGx1Zy1jYXBhYmxlIFJvb3QgDQogPlBv
cnRzIG9uIG5vbi14ODYgcGxhdGZvcm1zIikNCiA+U2lnbmVkLW9mZi1ieTogQWxleCBSb2Jp
bnNvbiA8YWxleEBpcm9ucm9iaW4ubmV0Pg0KDQpUZXN0ZWQtYnk6IGVyZWJpb24gPGVyZWJp
b25AZXJlYmlvbi5ldT4NCg0KSSBoYXZlIG5vdCBvYnNlcnZlZCBhbnkgc3VzcGVuZCBlbnRy
eSBjcmFzaGVzIGZvciBhIGNvdXBsZSBkYXlzIG9uIGEgDQpUaGlua3BhZCBYMTNzIHdpdGgg
dGhpcyBwYXRjaCBhcHBsaWVkLg0KDQpUaGFuayB5b3UuDQotLSANCmVyZWJpb24NCg0KWE1Q
UDogZXJlYmlvbkBlcmViaW9uLmV1DQoNCkFjY2VwdGVkIGxhbmd1YWdlczogR2VybWFuLCBF
bmdsaXNoLCBTd2VkaXNoLCBOb3J3ZWdpYW4sIERhbmlzaA0KDQo=

--------------mHUGXUVdwQBqGlaXeSd3fhE7--

--------------g3mEiPmKCJHd15WBHZWbNFr5
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQScjKa1EcO/2KYx++uOr0AybgKufQUCaxpSVwUDAAAAAAAKCRCOr0AybgKufXm6
AQDrSJrwdLCIh7LtaiRd1SvIhdPAAG7fSWrsRHn2afs6cwD9EzSuoUlUairUgKdmFIvxlbX4qoCf
b4/Cjd2OXVjF/gE=
=iQeL
-----END PGP SIGNATURE-----

--------------g3mEiPmKCJHd15WBHZWbNFr5--

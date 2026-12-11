Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983047;
	b=W7os1Q7+6AgHMwgLTqYBz0ZfF+P1+jZ8PiRjkldgNQ7fha9PakpI8g1OC62iI8I6e0RU
	 +J5q/o50xGvYnXSp0cqnuU8iNeQ5Sh+Q7ItI5FGEv2o/d1e6eN86wb7AFE32+iGkw8dw1
	 C+VGn1LqvZoOkOi5dJ5NqdBGhGsP2yV0Tu3f4eRe3uAcMls8rhy0WuZ1Tou58ck1k0Enq
	 wO00WAPWGHqlxeigFkB/MhABDdA0BuYH9F3eBAvR2SzCoNgDclS6lUqhU7c7brX34Ntvq
	 k/UPaD0AyRiR/3nORLFquQsrGJVip6el1+9cwFSbwtr43ZPF6NuQlVBGk8/t39H6eBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983047;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=jBGJtWZGThhsaBRy6aPJCn+aL8V1IVzlF2lXGgpGHyg=;
	b=ONq5WqV5JUdWFdlXsCmkB7tmnBOYoOE2AUrCXvIB8wgUKEFlJJ3dJVA288Q+ecOT/+Po
	 CivUoQt9suMXCOq4DLzT2q7hNG/ESGYOdnqFRwyswnB0lfbUgAtElMIGjPlhG5dNyZNHS
	 34UMdh9MINtBZRddn5Ng6ek+HyfRSjbvRYngHpOK5Ucv23aTUjUlV3Fevy/m6C8AA19c1
	 lMppvE1S4IOTm6q4y5OIG2xqE6e/BDb+/XcfKPeKme6CGhoA6l/W8Z6oUVsFUB90yCoXs
	 tNaprk7Azu9RsBDc6LW6/UCYOfxDY5cov0Sjd5mOW0rcevSkcspWaUaWtZaajT+xtRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="rnTh8M//";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B1A606A33F;
	Fri, 11 Dec 2026 09:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B1A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=rnTh8M//
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 24BEF407A6;
	Fri, 11 Dec 2026 20:57:22 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796983042;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=jBGJtWZGThhsaBRy6aPJCn+aL8V1IVzlF2lXGgpGHyg=;
	b=rnTh8M//5FHm3WDLSBkX2hth9OrwQMTARzkc5xq7Gw9a71ScmPWwo6+4ubv0Es1uydF/Uq
	f0OSJcGUNRH70dlIpA5W+bpWbHtJ49TgyIApb6REOyRzPY3UAy8S2y0aAPIJuztlnDqI85
	6xqaEJa04oOiYWVtUL5dXLUTFrxjW9eGSq68sDcEhxR3eMaWlFImj81sQ/0fw9nWvazZOm
	bywDt2G2+aNGvw4Q4anAeQ4nqbclPXPYcyCC3Qc20P5jP//zNclhDwd4BbZS7YIzO4rLuL
	3KxZmU5B/5BftB1rCNGZJ8+qUUoaSeyVBLgFYODKaTuA6QNUOocix2WJF8gm7g==
Message-ID: <fb8593014bf0788ca6d27fe056a1583a4e5bd12f.camel@d-silva.org>
Subject: Re: [PATCH v2 2/9] phy: allwinner: Add Allwinner A733 Cadence Combo
 PHY driver
From: Alastair D'Silva <alastair@d-silva.org>
To: Jernej =?UTF-8?Q?=C5=A0krabec?= <jernej.skrabec@gmail.com>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof
 =?UTF-8?Q?Wilczy=C5=84ski?=	 <kwilczynski@kernel.org>, Manivannan
 Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Vinod
 Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,  Samuel Holland
 <samuel@sholland.org>, Lee Jones <lee@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Liam Girdwood
 <lgirdwood@gmail.com>,  Mark Brown <broonie@kernel.org>, Enzo Adriano
 <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 20:57:21 +1100
In-Reply-To: <OA4p68yPQAmPSl3Nd8Jg0Q@gmail.com>
References: <20261130052450.177136-1-alastair@d-silva.org>
	 <20261130052450.177136-3-alastair@d-silva.org>
	 <OA4p68yPQAmPSl3Nd8Jg0Q@gmail.com>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 20:27 +0100, Jernej =C5=A0krabec wrote:
> Hi Alastair,
>=20
> Dne ponedeljek, 30. november 2026 ob 06:24:43 Srednjeevropski standardni =
=C4=8Das je Alastair D'Silva
> napisal(a):
> > Add a generic PHY driver for the Allwinner A733 (sun60i) Cadence Combo
> > PHY in PCIe Gen3 mode.
>=20
> thanks for working on this. Before going into details, two architectural
> points. They also apply to the combophy0 part of your USB3 series.
>=20

Hi Jernej,

Thanks for the detailed review and for sharing your a733-serdes branch.

Reusing phy-cadence-torrent.c with a single allwinner,sun60i-a733-serdes
glue driver makes much more sense, and resolves Rob's syscon feedback.

On your two open questions:
- Power domain: In my testing on Orange Pi 4 Pro, placing PD_PCIE on
  comb1 and pcie (and none on serdes) works on both cold and warm boot.
- USB3 PIPE routing: 0x6100/0x6104 are indeed used by comb0 in our USB3
  bringup, so keeping both PHYs under one SerDes node avoids lock
  splitting.

I plan to rework this series onto your Torrent/SerDes structure as an RFC
v3 against current mainline phy-cadence-torrent, and rebase once
phy-cadence-torrent-ng lands.

Cheers,

--=20
Alastair D'Silva

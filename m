Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445023;
	b=oxX/3UjePLqKEaLDNu8qcHse5Q6wVXl0LoU7vx0M9XaK5UCEMSFB0xTOwf4D9zF/zYp1
	 VoXDi/sjMZrYOxAE+HFpT+6FG8/mAOELgV0XUtRXmpmFo6pXgCj6/qXEJMT3rYgeJPKCS
	 WPJYRlnaFtD+GDlOlUQxzY8ws+qv2lL58NTavxa4PJaRqsA+/zXfuUahEa+5M6nk+DpMM
	 4IRcdPLMJijC1ULNkNHU1Xe8DnKSs4VMcBSwazurIBZi67u3ag4bM2u7YIIZowmfRdYEC
	 rqVqfbFoNg3WGKs8Hq9tbWxNPsnKQW+JOpwcyibNYyUOFiQH98Rt2ceMcaw+Pj84V5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445023;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c67QXuS2bc4/9JXFm0zkEiMbBFFt3jK13K87wr4KdE4=;
	b=DemxMPEY1i4ochBD+lBr/Z2p1Yn6oEptmTS366xn0NEjDg5cdEL+VJCReskoXiHo3uKs
	 COyyHBInqPmXDfGBJFPnazWtSWFkbb7CVgek1DTrAcRqXahKOC405Lnv75iA98dL7y7iZ
	 ozyxRu6i4rdq0O0cdd9aZOhZcwE//jQ7zckQKp3datn+I9kVtStGsT5ouwMm6D0oBoIk3
	 uyH9Hxl7rsY0n/NqFFzRVMVxvJYezt0AUeiXl4YJkKM81A1tsuBVqTmubKbP/NwRJepKV
	 6VCFjDthsv0IaKBDRSChCQTHDcaS/iJNADqw/daUaf9WzEiecU+dnTGsBtV1HkQRu3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th2X5nRh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3D8606A322;
	Wed, 16 Dec 2026 18:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th2X5nRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604FC1F00936;
	Wed, 16 Dec 2026 18:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445023;
	bh=c67QXuS2bc4/9JXFm0zkEiMbBFFt3jK13K87wr4KdE4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Th2X5nRhJgBCBs9gtKhZsOS0Ohdqykucp/AkBPCd16RRrFcbo+Da32nlme4tjdY21
	 BwzvZ94JONHm2UObQZt+OysqhREXn6zXrx769vOSdczlpvLLUXgzaNXCZ5t10iexKw
	 pLK/W+wBEB+SyfMJYSHiqOsG/i8Pj0hNrP7+agoFhI0y8v7URIYuyPEeQykJrvxQgn
	 GbL84W37IZoHUFZIuXaX4IYAVnvUORRL6oiHIsl5hkhay9NOyOBZE2j9LVVa/B2efW
	 vvwefY4CspEnpOzTdLZVJ9Lt/xnxvo6Nz9UBFRbSPq/ICwsnm4wa81OhJhk/V71vgP
	 Wjp5ujsT2CzsQ==
Date: Wed, 16 Dec 2026 18:16:55 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>,
	Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Richard Cochran <richardcochran@gmail.com>,
	Chen Wang <unicorn_wang@outlook.com>, devicetree@vger.kernel.org,
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-riscv@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>,
	Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket
 SG2042 and the Pisces board
Message-ID: <20261216-skimmer-blanching-56ef0d77319d@spud>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-1-f0466c2bda53@iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="7xeK2OX5I5CUT2hF"
Content-Disposition: inline
In-Reply-To: <20261216-sg2042-pisces-v1-1-f0466c2bda53@iscas.ac.cn>

--7xeK2OX5I5CUT2hF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 08:45:34PM +0800, Han Gao via B4 Relay wrote:
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
> a dual-socket SG2042 board from Sophgo.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml b/D=
ocumentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fedeeec4=
fcc367fa1e017d8 100644
> --- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> +++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> @@ -50,6 +50,12 @@ properties:
>                - sophgo,sg2042-evb-v1
>                - sophgo,sg2042-evb-v2
>            - const: sophgo,sg2042
> +      - description: Boards with two SG2042 sockets
> +        items:
> +          - enum:
> +              - sophgo,sg2042-pisces

> +          - const: sophgo,sg2042-dual

Does this actually serve a purpose? What will ever consume it?

> +          - const: sophgo,sg2042
>        - items:
>            - enum:
>                - sophgo,srd3-10
>=20
> --=20
> 2.47.3
>=20
>=20

--7xeK2OX5I5CUT2hF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLVlwAKCRB4tDGHoIJi
0ngGAQCNst5Aoq4IeNhqt6VvkhaswFPLe2SrAzYhSPqted9ZrAEAm9/RSy8mS9qh
ntMeVYQgAlw5272QtzX1o9CokcIyBQY=
=S6H/
-----END PGP SIGNATURE-----

--7xeK2OX5I5CUT2hF--

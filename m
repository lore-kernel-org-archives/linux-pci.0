Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444945;
	b=qHIyk+VuY0q1NrA7aKE4DO0oZFKrlEYMa3CnVukkaI4FjImsaB+mvL3hHPeNLPzhtYpm
	 3UbFSjqVJFsqGXCTkdtBz05JDcPnBlUoKR0uUpmnS//9pJV+ZDgTYEDQEObGO4vC+SQRT
	 jKxQjnpl2PSpAjl7dEVnVbOGy5eG82TwR353sh25nkDQ3sKHxC/8LSRh6O70ri8W2UiaK
	 28lipWe9tK8qzxclLRFZ23VozSYiKZ+e66xbUgWF6qryh1zOwvuGjn1n2mZnwvEmTNcwF
	 Yqd4o0zY9NEEn7fPjd2xo+LlRhoUHJzb1t1ezv9Ro+FPGITZm1oyer1UdPwemuyNWdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444945;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oupT8XOTt8orP9b1rOQciCVCZ4iBTDlwmZIWGy4Ngs4=;
	b=1nwLIvUF3UrQSXKlcVuGxS8BfcUOxyXL1/HZg4u6La/FgjL1uHvH5GJPpfZmQmDbLRcE
	 /iQFLLSxa4aWm+9lhcZpmCjXohIlYMFgy6sD0HFCMaQesaVqPYDammvt4/a3d4gPMQqfl
	 W+tnsA32zv0bIPVbjHYAWH/0bqoQlLB4uN+ZNcg3WYQOIZ+U8aFkuLYykJY4Re4jZbJZ7
	 LwtMBzSQ0218hUrjHLb2e9BsWUCgo+oY4RfJvyi2jyKQYQ5SIowubtJAAn4zbWxTefW2p
	 WquXzvyraIxSgasckKnhr19rzzsOpk1BY+TJ2y4c6dEpQPmQ7Bbfn6rhqCgcsMwchkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV5UawPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F0B606A32E;
	Wed, 16 Dec 2026 18:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV5UawPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72BF51F01562;
	Wed, 16 Dec 2026 18:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444945;
	bh=oupT8XOTt8orP9b1rOQciCVCZ4iBTDlwmZIWGy4Ngs4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EV5UawPhj4buPcJWQucHLgAGYEwLvC8yoJ6CcI7ixuWrDbNZ6mUv7f1JQhv6ABUr6
	 fdfLaIeU18NMNu8M7wR0+wiMhTPfJvHyXIm7u6o1X4ZUAWn8DK83KcMQ3aqoDVFDt6
	 P2BiLIjI4tuzI5TAticqXY+io2reqUckvqrmmuMpJ1qikCrBgIQ2tIl9RfQoWCIVW2
	 HXxW3x7OxGweC6ZHtNQzJSlxHJUU0mHiOLg96PflDMiYhzBkD2pkQaxqiCdLqIbkls
	 BqOlooh/pNobYyke7lRTuG02Jq9zXa6Da2e43Okgqibcph588dbfitZhSxx1YNUAtj
	 jI9fFLk5NccRg==
Date: Wed, 16 Dec 2026 18:15:37 +0000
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
Subject: Re: [PATCH 02/12] dt-bindings: timer: snps,dw-apb-timer: Add the
 Sophgo SG2042 timer
Message-ID: <20261216-thong-gentleman-7dc887c3b4d8@spud>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-2-f0466c2bda53@iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="lKrdwkU17EpWU+re"
Content-Disposition: inline
In-Reply-To: <20261216-sg2042-pisces-v1-2-f0466c2bda53@iscas.ac.cn>

--lKrdwkU17EpWU+re
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--lKrdwkU17EpWU+re
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLVRgAKCRB4tDGHoIJi
0uK6AQDwiG0arRxVmmg/cUW9nFwoyCjPj9ACp3qT/nAoMSPjlQEAvdjFgvb7fsVB
dIa9HZCLJV/clnAnFd2a3FaJ2oxpgw0=
=DppY
-----END PGP SIGNATURE-----

--lKrdwkU17EpWU+re--

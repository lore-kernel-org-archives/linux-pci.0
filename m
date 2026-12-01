Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151176;
	b=UyISliyyTPawkPwZXkBh9Mbb+iTQw3jEsmXPCfTGJzL2sBflwVHxkB8irjqGxzQKm9/8
	 SIv+x0dgHJQ+TUJhHK22jMNQebsCNCMHq9sg58m+ePu9osx8HGDLGPRr/zqjL1uf7rrBA
	 yZMhuqCGbzAAB8Xot8bBJ2vlHriY26CtW5F2dRd8F5U6uY+pksQXhn1QQ3ESYlG2PT8sj
	 rJ8fBNMWksCYCqbIWuxD1rC+HFgx7s8ftjqzMC14rLxPu/NidoFMFRRnA8hREyauDjUT4
	 RtgS/vbY2EFkJDqZcMn+U8UQ8ZYvlG9xj0XhNf8Z6fl/lZM8H/zJcw45HX8Dantx+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151176;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q35jCoCap1XpfcI3qssVXeprpdVsP0YtfpGLqIPbbdA=;
	b=nRez7OXjMbr+oo54YfT1fPsrlMIQVZhuWR+/MCJ8OF+8XkJs2y0yqPgJYyil5plZR8hD
	 GnM3hCpFzakrBrPL14Sb9Smza70SxRoJx3/r9GRFTFR7rAyd8VQ5Ff8SQJAARhBx6r04X
	 vYRw+oWWMGEKQsnFFf9l+xFpxNa56e73yWXKIKnt/BvIsU008XV2TYBGihaZdYEWdfEZG
	 wD42uO1oQxzjVrLrBjyTj65tTjGpdZYIhBJ0li+ThyOJiTj0zAQA4ROecFueZcJN+MzkN
	 Z3/Gdc5iA1grmkHjpbmgrgXIsZ5GgNauaYaclxp6TD1YrqacQxSdxb1faPpY/aUc2Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0g3GS1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7EC606A31A;
	Tue,  1 Dec 2026 18:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0g3GS1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D02E1F008A0;
	Tue,  1 Dec 2026 18:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151175;
	bh=q35jCoCap1XpfcI3qssVXeprpdVsP0YtfpGLqIPbbdA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z0g3GS1mCzwowE0yUZaeiPTh/MVhnC3ZowxcyLxu0YuwkQhTdsIOUzXNarNvv6FtD
	 3bknSv41X7bbKghJtMQtRm79lsDnmIAJqfjLAmnT4TDchFNAEd4Wtayer27ryzT0JJ
	 dSsWWXPf94Z89dQoTze3LuwvMg1tQa+SB/z0MH/dFHMQUCllQqRyrYgzpnXSKTS9Hk
	 78ALCnftGfFBKTLBkoFWtJxGm4TJk8NhlZq+0bHJyEl2XX2FOS8gatbVSVnxNIutnq
	 /pKqHGBH/veQIpJG7tmdMTiSHhYCSPc9rIfrkF9dxSJoKsPr9hHnl+NODUjIphfSm6
	 4dFkwdjJqr2+Q==
Date: Tue, 1 Dec 2026 18:52:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Conor Dooley <conor.dooley@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	linux-riscv@lists.infradead.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: microchip: handle clock cleanup registration
 failures
Message-ID: <20261201-visa-gradation-c5bca8c4784e@spud>
References: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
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
	protocol="application/pgp-signature"; boundary="R7rFTcSDFMZHRd3K"
Content-Disposition: inline
In-Reply-To: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>

--R7rFTcSDFMZHRd3K
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>

--R7rFTcSDFMZHRd3K
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaw8XgwAKCRB4tDGHoIJi
0p1qAP9QGQQh+8SPNmiRqbmribkxBNM64ivKObzhuc252BRv/gEAu6Kj30l95FVf
pu7mKZ2+F7TCTRYZNpKEibHWhjuRegY=
=ZTht
-----END PGP SIGNATURE-----

--R7rFTcSDFMZHRd3K--

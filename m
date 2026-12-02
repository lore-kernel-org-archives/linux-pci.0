Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172661;
	b=omRmohsCbdlsjKnHMe/SvCaDRrVGTkpYchn6sVfI9DRFSsmUhs1yH5zvWUPFVPXxc4OS
	 khBsH6ZejvwMAnC8qhhmcRWifMeNut3wDxExtnHW5AqZggpJTAd5o2zORa4325yd3pmj0
	 bktqW+EyrpBxKTutZwFL9YUBjPGM2xHYj26YDiwbyc8pjuhIgsUy1yNkei9kVFq3tHJ2/
	 5gActaK+4Hwsr6Qdgq39W8E7Cv4gNsbyR6krbkhmkbJwthMtE73BOGBe0iI37iTF2RnAI
	 PJZ/pt8DY3MUBpPfH9utqhoc/LL8Ot2RbMjmnHQTXiTZyEObe8oX+ckP2VC0PzW6jhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sit2Z3MWsYU4CEno5Vh/pIeSegYpCnLSH4C+MoAoL3o=;
	b=axxJ9GF5s9zBWe/P2igYVI3CebRXI0fYxcv2oUUahxUQAaRNQQ7h8wOb5tzYZENcDTJn
	 oS+/9rJ8Uu/rPP3VGyaV8OgcUORSZgPNldCekZEWJMqZHJsphq90kX6porM7f5T3+EvKp
	 5OGvXi2e+Ib+dd81ubr8QdZLQmduJj5O/42sLTX9xCeS89EjEoywjpxDX8k84YlFjQjwh
	 VcD/rGGk1NCRJBZhgGyzLseXNFMDA8fskOwHJDDkZIN0Auj2tl9fR1TkCIP0Vuz/SvcAi
	 Q6U+0YkxzVDp2td5lT7tOQZmjNvgd3/acF9ClmG83imFMKZU7knCHa2nmL7vlvVIhiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tp7/+v3H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A554A606A31A
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 00:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp7/+v3H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BF681F000C1;
	Wed,  2 Dec 2026 00:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172661;
	bh=sit2Z3MWsYU4CEno5Vh/pIeSegYpCnLSH4C+MoAoL3o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tp7/+v3H8nrg28uUb/zuWA2c96euiI2UcIRvauOeFCme0PlUfT94Zj1cv8EuB/FsW
	 YOPCLat4FiscNvSX+YipI4cXToI3CypW12KDNgIk5J81dWOXT5AfhJrTiVB9m3iHnL
	 DVKmjLP4WykS6lBVj/H6l2Q2L5IzdqSfzYJHqj+vniTsCmzh7kNZTothIfgTe6cxdu
	 Q4wWwBb+WS094Xtn1AsdK0/CiUniB5VmF6LCBV9WU0i+ZRFQvGHttUF9PYyKrlw54s
	 R3PSa/AYgJx9xw/jJDf8N4Yjvrcau2kRAyD1eBK6VYC4WkijNsVj9W0nQd+zAQ9EUj
	 WQU+3EDHaY3ug==
Message-ID: <sashiko-outbox-244546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/18] selftests/liveupdate: Add PCI Live Update
 selftests
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, kexec@lists.infradead.org, linux-pci@vger.kernel.org
Cc: "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>, "Jacob
 Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe" <jgg@nvidia.com>, "Josh
 Hilke" <jrhilke@google.com>, "Lukas Wunner" <lukas@wunner.de>, "Mike
 Rapoport" <rppt@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Parav
 Pandit" <parav@nvidia.com>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Paul
 Walmsley" <pjw@kernel.org>, "Pranjal Shrivastava" <praan@google.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Samiullah Khawaja" <skhawaja@google.com>, "Shuah
 Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 00:50:59 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 18-patch series:

- Patches 3-18: no issues found.
- Patch 1 ("liveupdate: Export symbols needed by modules"): 1 related
  pre-existing bug noted
- Patch 2 ("selftests/liveupdate: Exit with KSFT_SKIP when vmtes..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202003955.3607=
156-1-dmatlack@google.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185314;
	b=HsjTY7zvWtLimZHN7BAVestmM8wfYxBpYIXavBI1iGRyqQlcfF6TyLAslOPxBw017sCc
	 i9lWHumTFz1tfDnE4n0t9EGeUBx+xiyHLnCk5yX1d6XAseVXv/sPSU5sopSD3AIedrBWa
	 G14lSIvtPP1fXw+taxRrfHmcahn+xCFTk91HdNEng8jEIOdFj5h9VYwoLA/WBqWhugLHl
	 jExETQwtXLgwzgYQLyUoiFpGKrieoOV2992wdid8HNS/D3L9WQBZH0lMOuZXg2rLbRaNG
	 Cvbl37blS66LQUNmj7AS3taIUeHHmybr5/L7RnBM6VJjmUqD1WTTtwAk02HnXJjMhWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185314;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nMTqCecb+RQNV6sz9QvBiXuZYb3rqaSE1Hi6BLpDcxc=;
	b=Dtx2EEjeTxphUFd86E8Xa93DxlSoc9TMmdNzVYhsrDKAowVnaQfRF62THyeq28bkIVC8
	 1pL6J4pI9DzRwA54Ph2akLFHEU9gXOHoOoMLmAxA9N+OTn0mvDTXT4DlxbEjYbQhIdaFx
	 lrKkf85NGy3i1PNPe1r7QeX3yQR3a+mCXZSp8V4G4jYFZ9/xaKqFssL+0yzbA+UOG2ohR
	 J2SfD1s5AXNWUg9MONeH6B0VUZvzaeQB81zbxeZwtSq0+izXe4zOg0dAkeo/k4w20Mwwe
	 Ry/g19FiinKUgaJHa77eK460MUIfMr5d/SPA3+6YCvNOWAJgUy7uxF0uL4R5S8K+BxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kF83dGUy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68DA606A32D;
	Sun, 13 Dec 2026 18:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kF83dGUy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F16EB1F0156D;
	Sun, 13 Dec 2026 18:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185314;
	bh=nMTqCecb+RQNV6sz9QvBiXuZYb3rqaSE1Hi6BLpDcxc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kF83dGUyF0KiUz1mPzr1G/VZ6QIcIJQJ8HTmOvQLitPA+xWw/9ImnMH7KS9uvdd53
	 Y+EYs1nG7YRTdiWzboSmX+90M/rC7bRsdNyt+cefX+ZblY0o3D2LvwqpWdxP7mVhux
	 ejjxFui74UFLTv2Nk2VlT0vSyHfACfikgW5PoGB8OWOrvJ05gCsVZ7XDscsXwIoCyP
	 9pNwWHsVI1EV8A6dYw7QtRAEqmTEB8qQWmFJC/658wjqgRckMMFNSnsu/uFNluAiEq
	 382+TtHWc3ol07OKRokr6/YBdrjJW75Ll0C9iJzOJ4mH35XHzwY/60MbNkkdmFizee
	 7b46uODFjSfxQ==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 15/18] selftests/liveupdate: pci: Test bus numbers with
 pci=assign-busses
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-16-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-16-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527493.320979.14005030775738117030.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=706; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=pCwkJijb15D9n3NGT0XDdVlx+80IjGwQAeiYbZHEi6o=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8DSoBAzr0Sqcs8FWzucerhpdpfaBQyZqnKh
 cXhv+O2RbWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAwAKCRC7dyhM23N6
 3u5GD/4sH0E/eIFMunyvYC1v9vTeZSG2Jji2TSK2MB1os4vTxvE6B0ZcY2tD1oYPIwFxH6OBqYZ
 tirhtXf+dPVhyNFqBGe7Vb0lj0OuJPl4skhE5h7bsPuGEGlQ54aoPNifrg4Rmg1maz6Yfi7JrY4
 elFlM6q9UDTTcEBJBZAXrtZy19jqUmAJxD2ukMyy8WBcMRZ61Q6GGItBg/0XUI3lbgg3jhY94PK
 nRtNjNDUiP2qhFtWo24g8Lu9OWpcYHkMbxuxpr9LZZyy4zqTJowGQGwkYwkVIVbojV3xRRTysRn
 J+vMDVi6gVOI0vThIb3qFqMaKHrrs/LcbOLXqIZXuuQkfctJOJn/f+EQFwkgpB6Pq8Cj0YWG7Ej
 kMWcyrLD+UGtOlLrYqDYto2Yl7SpGjyyIFtuSlKw0nGAdX5GVZv7g/EZWuygqzh8Pd4+0ZzHsl4
 3lGVbbwcq4PxjQKSmZ9F/r/sdjoz+n/i6aijW8p9DODCwYrZtBKymVAxRK5+6ZUiuYehTlSSqlm
 OD2bOa+WT215V5Q3sPgwyMJ8jjFOCplYJezIAmTkbHERDiQnrsAEY/4k3d0FFd6VYyJavIlzBIv
 KUxBUqXFb6h340//Mm0DHQo6lGE2zrafJk9NLMasIdwXYpa0VTyZ6V33YEFMwrke/uYL4bkvS5q
 VQkQm72AbMAVqSA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:52 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that boots the next kernel with
> pci=assign-busses, which makes x86 assign all bus numbers itself rather
> than keep the ones it finds. The next kernel must still keep the bus
> numbers of the bridges above a preserved endpoint, which the test
> checks with the switch topology.
> 
> pci=assign-busses only exists on x86. On arm64 and riscv64, the generic
> host bridge driver used by QEMU's virt machine reassigns all bus numbers
> anyway, so every test there already covers this, and the test is
> skipped.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


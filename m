Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185309;
	b=A0NqguqXLj5zGNlyYRQfExhy0HMKqtBVazQghbnfdsTasJGL4ntNazKvP0PPhH4Ro3fp
	 G76KbOo5h7cD10RzfqNDqrmLu893EO7K4ilaFe1PQnzED5egT7JhdyPeRUiCJFLBJQJOE
	 fbMw+5K9Voer5ty75Ha5Rvr4qRMSYZtVpZ6Suob/GgvmwwNvebjkei0ereyz8lP0PJ0gn
	 2S4w5O78A59Jxn5nctTnJAK+UJaZlLVQdmYc1DK6tymSCS3QkwvivDSn/7dpj9uCWu+vU
	 Nv9w1E0gvXyTiWxi8K31oa0n67l2Ld2WiGyE3LtyzF/cFG99Go7BcYZa5y+eRYNv2ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185309;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ajudFkrtQx+/RVtqR9kYMowKbzFiKtlEtm8E0ozraw4=;
	b=WkE9xOZj23/LLU80kWhjLQeSOM5h/yzpaWukz3AhSAOuybKOvDIQeTvpV2nUbJGf4ifr
	 U4hX4Y/qvCGt9/HNaWGdhklNdSKV6DyBQUzArahghpPexGmb8wHmlL35GgGNqgyrP+ojy
	 D0svLfCzbDqXVn2GDTHy572+ybCIIL8iJNiw+0IA2gcMWWOEz6JYBOELzp7EGQc89R7PI
	 IDkTW+g4kfJqgI+oBa3DjYp2riAf8sn/MD3/koD8LDOP8MnwAjkcS18rRZcs+T3uSgH/9
	 qKF0DyFwYSt+OCMQjvAFoapKTJ5m6lKxHAmh6XGnWU0Ml2HtoD9qOy10tfQB9vG6+eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkNI63hL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DD1606A6A0;
	Sun, 13 Dec 2026 18:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkNI63hL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F38F1F01579;
	Sun, 13 Dec 2026 18:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185309;
	bh=ajudFkrtQx+/RVtqR9kYMowKbzFiKtlEtm8E0ozraw4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=AkNI63hLWhm80M5WoiiWSzG2MUO/GF/dUfwFloq+NOChS+65L7Vc0IMTydCSq7Fdu
	 A4r86RwmxyvQSIjw56oeQvkG1Ax7gXuPrXLiT6RoPJ2hnJSSfdZTIdElr6JlL9vd6W
	 1SKBq+Nbw34vP2TETwCdc91aS3bREv3CHMnina2jyaLhRs7ai9zrjgCXGIqDk7u/1S
	 8pJEhGv4sqJZDvrOuBL2/FK5kgWx1C/apyyHGKTcwu7qshBAojcPgFX8WHfQURq2pJ
	 LnO4ym67ryqzknkFNDqauLhhCLEHjpKqahLLAhX5L/gr/9ja81TDE1GZLFUKTRQqgu
	 mJ4/LrtPm55Zw==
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
Subject: Re: [PATCH 12/18] selftests/liveupdate: pci: Check PCI config
 writes with QEMU tracing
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
In-Reply-To: <20261202003955.3607156-13-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-13-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527479.320979.13359780804330989617.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=727; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=FOlKWdOtCIjPyOyQHWekx9qEpkd3b/Twv7pJG68N4iQ=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8CWF7Wirj426OKKlVfXtoP2Ui3n3us+KCKA
 TKRaochFlmJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAgAKCRC7dyhM23N6
 3jeoEACV+c0cYBo7zqosV7u3ITDi3BEBS5xYOxEMUiJMobR6sPebspFagw8NUr6icV9Ja/GVjec
 ruGN/z1C5dpWd0PR9LIK49tM/RK0j6+eKjjtE0B09nfg+rAuPbTXK4K0BmnhJ9t/65cXExQtGzC
 TgTP6ulaacyT4ag4aBp/+qIqrQgKhExER+5j/p8W7k1JGV+yBnnEJ+l1qqy5IGp3apJdrUSdlW/
 dibexz22h8TTtvqT/AYMHimOIA9IP+Hrg8gHyFcoeUrC5RrkJRrx4rwrF7wTLJ9dIrzZyJHa5ox
 Jbg5zR+zr645NUUFHmGrWlYUfXd4bBotXOliXx6RtbQIQfkgBYMOVLqT3UFoHhKjcWvoLx0GFmF
 xBmDwl3VhLWgCr6VWnhT1EC6Oi4dJQjYPeCmF3l2aOctrpzL2LcipgijMk6/ZPttn1I2g4wFG01
 nBE3o5l6qGn8JwZLbj8nL4A5vHmpcoqq1ZOoVekA6ikvDevMoZRa1seN4eNnvvKZKBf9q3nnnZN
 6jM4NwqRj5DH5a+YO8YQmHPz4wVlG1UvXeNfKsWVhZYBRi8zsabKJVJEqZp0P2h38zczSakhb3x
 sqoFvCBwNcfoHsJe7EdsNITTl62DMHCv9n80Mdc7ShkgXXaunpZQvBK6pkC3k5QQwIMeIN6fKHK
 yQnWiAIPNqe67pw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:49 +0000, David Matlack <dmatlack@google.com> wrote:
> Trace PCI config writes in QEMU, and check that none of them disrupts a
> preserved device, or a bridge above it, between the end of stage 1 and
> the end of stage 2, i.e. while the previous kernel shuts down, the next
> kernel enumerates PCI, and the test driver probes and finishes the
> device.
> 
> The checks in the next kernel only see the end state. The trace also
> catches transient changes, e.g. Bus Master Enable being cleared and set
> again, and resets that leave no trace in the end state, e.g. a
> Secondary Bus Reset or Function Level Reset.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


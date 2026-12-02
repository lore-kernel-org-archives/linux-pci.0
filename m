Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199677;
	b=qI/2gmrogEwdjZrd66D0vPJ//LoSrakajOrPGXfiBICXrLqQzgrSwP94OIQM09VcjqSn
	 5vxGxszaPyLdd0BOKWJGOgOz2PXNrKuJsr4CfhOdRO3boY8hHtO/oMXJOQ3ZiVOnMybEA
	 6GMcnJ5/ujBZa4fvdD5OHeFloWkDQ1h6r1emBX1eOAeareq5gokXTmA/UV7Kj7GWTy2b6
	 TrwNOZyuiTia2CFF2NtFsqchVnyuAC+v/0l2VG1iXpejREqmR6VfgXiogYI6rVmHEF7g/
	 o6MaNppF0sPiSYpq/bbeJPgr6sPupPQ2bm3p4ZwjExtyRchX0lMaHrdF7LfjiJe1MCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0SAHOqTXDc1On7kV9m0I9Lp/3PM1ZlqT4uR7B2aG0LM=;
	b=jH7rm7faPWhYyjkJ0IS8XDUcnAtrIggky5+VhkM+LgvslQGQbOQIEZFVhvhQcHxiv7xd
	 Zb+tEO1ylTbfVxWowMvIsvt2o2nb727iKCQG+38sDCqrDotFmIs3KXEXKvOTNTaG8BRgc
	 YVZ6iSHOzB85WJkrRNIr+mtvrZqxgkDbJ8mykCLE7u8HVKlP2HQMVOvusaxu0mJHJ5dhQ
	 U9lsPe+0xq3m6rs2f+Kg2/fS8FBkYU1vaVilQh5icA6LDw1N5Z5zuGs8FT2aP+dZRvGxa
	 CwtdsKnDnWJg1s4BN+XwJc7ZpskgqDysCerl5Qeej4NlSyT0rApspkSFY13ff4peS2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk8jQVjH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE64606A323;
	Wed,  2 Dec 2026 08:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk8jQVjH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928E81F00896;
	Wed,  2 Dec 2026 08:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199676;
	bh=0SAHOqTXDc1On7kV9m0I9Lp/3PM1ZlqT4uR7B2aG0LM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uk8jQVjHXVH8OtvJfZ6v1KKC1FlRg7hiawwhTHiAVLwpmwwNba+m1DM5VP6Phi/N2
	 DQAeq3SHfn8MDz2GDRMh4nn+YFYZzLv7fK1/DfYANZQahyTDcSxOMsl4+J3BbzU4yx
	 DRchNkvebkqol0NQhjezKCQY8myZtZZu+akMO00w5tvNw7pR8z1IBOGybXf3T6ZogP
	 7AD3Wo6v0Bvmx0lTh15VaXtkUBZUkPD3QYifYV+vOHXIa47GeOBgxjd3uttv1zmZ2u
	 lI5iIn8LXoGxYVzf83IArSUry0AUQBEpXj8kk9RKISjAHW5WvhVfmq75E+KUtYaRcG
	 56yC7gMYm5SRw==
From: Mike Rapoport <rppt@kernel.org>
To: linux-pci@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	dmatlack@google.com,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: add irc channel for live update and kexec
Date: Wed,  2 Dec 2026 10:21:11 +0200
Message-ID: <179619962353.1024940.5403058615872760608.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
References: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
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
Content-Transfer-Encoding: 8bit

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Mon, 30 Nov 2026 14:57:43 -0500, Pasha Tatashin wrote:
> Add the #liveupdate irc channel (irc://irc.oftc.net/liveupdate) to the
> MAINTAINERS entries for KDUMP, KEXEC, KHO, LIVE UPDATE, and PCI LIVE
> UPDATE.
> 
> This came out of a discussion at the Live Update upstream meeting to
> help sync the Live Update roadmap.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] MAINTAINERS: add irc channel for live update and kexec
      commit: 88f18405adcff6de40bf1a2c41fd94008d6e67bc

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


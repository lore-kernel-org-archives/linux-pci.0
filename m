Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278962;
	b=ysyGaodNkKsMW5FvmdzD/KDGfGrloO5QTJLfMCQDA1seSNDvo2ct/AuGJKHzw2IPrnrU
	 WeqK21zZN0iOJktNU6OD9/LExVecEfC8NKLr4NeofArujHJZkWh2NqBmLpmqmHaE7ksqd
	 CsHFIcNWKpHyDXOX0DpuKMU5b9u43E/sEUdbikIlyz28/s6k21+rG71YCQOf9RB0yUXVu
	 31mqFufkJAxUR9tF6Ipzq8e1uIh/t/x2OXZlqpt854zZVaJXk7tN3wqFb6wX62CPoDqnm
	 tTVMBwaiR1bcHRAGJj2ckCADnlSwGW/JkiPtuhxSL1XKWzkGB+wmDpRyfcCAUPpeAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278962;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mojmle/Gblmq8ALlqe9yOEHg2UUb5bfaCUiS9Xv4I5U=;
	b=O7pxl5FneEK+jzQU8izgWLar8z4UNqwxmg0pMVCANZYDPKm5UgVkW5vmiqFi/arKwRya
	 AfVqHPzjuL7OjtpTJgvzIpulIYuBR4NOYkWNpmZXrQGPfimp8cIQljjWHPnXxSqthSe5W
	 QgqAuAg8Z3JQ7CqAYn9tn74X/5KlU/WqLArYHGHLKsUypfYqA9YPPBIMf2IWeZTFo4fjj
	 9gNiEbGBEvVfgEwlHedtRqInfzBJ33BuTJwCACic19sWRgV6wR0Hss5/ZBDf+3I0Og74P
	 Z0WBWCvfQr4hufNll0/RCgOoKJADeiBnR8rK4khhjkCUDqbjgNkhMsgwhjstLGVX5Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHIkIZvR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28E6606A32E;
	Mon, 14 Dec 2026 20:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHIkIZvR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3AA71F01564;
	Mon, 14 Dec 2026 20:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278962;
	bh=mojmle/Gblmq8ALlqe9yOEHg2UUb5bfaCUiS9Xv4I5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dHIkIZvRiDW2AsCn7lK8C3NiMeuz6bHaZ5vNh40b6sPABblGp+cCk7U8Z9ecwUc+G
	 f9LtpRsu4rtu55BFm/GHNPReHQXSXTk6rBxp5m6SWC+PilnIvwjmsPSn5JqMe9eMbJ
	 pQ7YnLPHqGDzfu2Vr7zmMEbDnp2+RhIrXmjeyLUwNj4QrBmYl4djpmzNjCLRlWR14Y
	 TMK46VoHtLXj2pTxvpwu1lIFSJr9Dzl3ZPtjfKjHvaPDN8F4gc1iMapC+RgljfpT8T
	 fkY7t1NnJSunQ41dG2bmM+AIFKKGi9jsM9vvHd0tnfp7aaXea8mX0WZCRBdfnQBShi
	 oqgkRIM44Ehvw==
From: Sasha Levin <sashal@kernel.org>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	"macro@orcam.me.uk" <macro@orcam.me.uk>,
	"matt.doerr" <matt.doerr@proton.me>,
	linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: Regression due to e9e726107170
Date: Mon, 14 Dec 2026 15:09:04 -0500
Message-ID: <2026-12-14-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <fspGJefcb1lIGeuOswT1bKIsloYOL0r-wtq3O1oIGggfjtvuhW1J-9EYjkxRWmU12W-BgDRKYNTyGoTZNHpPu0DFb0GaCLuYmaVMaUFey6o=@proton.me>
References: <fspGJefcb1lIGeuOswT1bKIsloYOL0r-wtq3O1oIGggfjtvuhW1J-9EYjkxRWmU12W-BgDRKYNTyGoTZNHpPu0DFb0GaCLuYmaVMaUFey6o=@proton.me>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> I can confirm that linux-image-6.12.95+deb13-amd64 works just fine,
> while linux-image-6.12.96+deb13-amd64 through at least
> linux-image-6.12.121+deb13-amd64 fail to boot.
[...]
> The issue starts with this patch: e9e726107170

Thanks for bisecting this. The same change is in mainline as 72780f796468
("PCI: Always lift 2.5GT/s restriction in PCIe failed link retraining"), and
v7.4-rc7 still has it. It is already tracked upstream as a regression on a
similar Intel PCH root port [1], and there is a proposed fix that restores the
device allowlist [2], which has no maintainer reply yet. I'd rather take the
upstream fix on every stable tree than revert in 6.12 alone.

Could you check that v7.4-rc7 hangs the same way on these machines, and whether
[2] fixes it?

> I tested v6.12.121 with the same `pcie_capability_write_word()` call
> commented out, however it fails to boot.

That points at a second change between 6.12.96 and 6.12.121. Could you bisect
that range with the write still commented out?

Adding linux-pci and Bjorn.

[1] https://lore.kernel.org/all/CALJR0nehJ5+d7MrPk8rxkNmee_1L5FFsvuF+-swK1nyJ7oJJ8A@mail.gmail.com/
[2] https://lore.kernel.org/all/179543878283.1348.10115969159184460350@gmail.com/

-- 
Thanks,
Sasha

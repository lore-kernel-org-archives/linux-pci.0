Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844098;
	b=sOEvEti5cMbOT3eHlCw2X/2JJpdSCGOnKRROrGXozA+qxQJeAkXEzV2sR1FA58G6/JF2
	 w3KME98j4dDhLxgcP0nll7gMOjjwuAsD35egj9Q5yHWFVK36l6k8zrvLSZs+yMYOH9FiM
	 u+v66nMFNRLA0Xi6ku6ITIpGs7tRww/EZOASFU8iC/s0Z/0KpAPORZF3ox+hIDqDCmSrq
	 fVi8gU5mB4CQivEuYZ/tWXYvHJgNNNStahibegmbvJVsX6bzZaoWZ5NoNkdIbffYT/EsV
	 QDoEuAv+gizquwpe8LPAfnApUb6ajtnXNomYNiUzeHJqA4kHPrVozdBKh0Miu7qd0yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844098;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R5K52y/hDlOHoPgREL15do878tTrc7J1vqsfsCrJMd0=;
	b=hoCu7q9uOL60sy8CtYt2Ue3gwSts8uz1xXQ2j6R/jrgGjsSGdOFJlg4m72VcBmXkGIsg
	 7/dIdPJlTMABUhVgHKK1pOjD+Q8D+SQtCieImmblcCf5r0ANKnj4N5OQIGG/aFea+ssH+
	 59AvXmDXohp5h6Tvj80sX2QQzfI4E/f+SvnbrXGW87EyJsGg73g7CDGIAJmKsGW6QM6KD
	 4GMX/kcZIemxWEQkmbzsy/rpqPN9WqB+b/FHSNNqdBq3T7SYvYDgFi06GZkX26r6fowyA
	 COyG4fn780sLO3+w6QbMBB5uhncLR0Xl60K/zgRNBpL5xfOQg9X8s5coqybswi9uppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tx80vdCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A725E606A323
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 19:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tx80vdCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257A11F00A07;
	Wed,  9 Dec 2026 19:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844098;
	bh=R5K52y/hDlOHoPgREL15do878tTrc7J1vqsfsCrJMd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tx80vdCNx0Iq4Z5zzT3IFY5awcnhsxadQ2fq6zzwjvtW1NOBS5sc6rC1hqWMcQIOb
	 ypyjPbzfYzQ5bMwIdAzPfE4XXnk1LkPzIPRjaPVmqE6C1bG0Jm3BMfXvmeOB3W4xP1
	 /9mwAtgfpE3mhPH53IqiFZ1D+h89tfXdQKEXIZ1n3hBQBaJ8VuY+sywwsCbaw0+lrS
	 P1H4SiSoHk8JfFBUmbNKX9R8PfD+cgD/Xlll3mbNT9y0PjWt50F8DokwkrpbtHjMZH
	 2lHe2cHEDFJ8AOU0YMYR0O7eqcZokFRYYUK9YguwOhORB3XuNKbzf3DQzQ9nwtS6oK
	 TR9LXFYG+4KjA==
Message-ID: <sashiko-outbox-259438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/sysfs: Move lockdown check to pci_write_legacy_io()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261209190745.3877408-1-kwilczynski@kernel.org>
References: <20261209190745.3877408-1-kwilczynski@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:21:37 +0000

> Currently, pci_write_legacy_io() lacks the security_locked_down() check,
> so writes to legacy I/O ports would succeed even while the kernel is
> locked down.
>=20
> Commit dc76258d0132 ("PCI/sysfs: Fix out-of-bounds read in
> pci_write_legacy_io()") changed the context lines around the first hunk
> of the patch for commit 747b9bbbbdfd ("PCI/sysfs: Add lockdown checks to
> legacy I/O and memory handlers").  Each hunk then applied with fuzz to
> the next function:
>=20
>   - the hunk for pci_write_legacy_io() applied to pci_mmap_legacy_mem(),
>   - the hunk for pci_mmap_legacy_mem() applied to pci_mmap_legacy_io(),
>   - the hunk for pci_mmap_legacy_io() applied to __pci_legacy_is_visible(=
).
>=20
> While the kernel is locked down, __pci_legacy_is_visible() returns
> [ ... ]
>=20
> Fixes: 747b9bbbbdfd ("PCI/sysfs: Add lockdown checks to legacy I/O and me=
mory handlers")
> Reported-by: Jiri Slaby <jirislaby@kernel.org>
> Closes: https://lore.kernel.org/all/8a8fc5b8-cccf-4849-a0f4-b7878f1de511@=
kernel.org/
> Signed-off-by: Krzysztof Wilczy=C5=84ski <kwilczynski@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190745.3877=
408-1-kwilczynski@kernel.org?part=3D1

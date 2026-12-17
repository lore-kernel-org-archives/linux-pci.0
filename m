Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513718;
	b=jCbJpG1UHxCJ3bg2N4R26omeoancwz5Qi1EGuAD9lkrzuK6KZt0OE5bMJllTgAR+wyj0
	 5arDi7sZjVqin6fSMdzUGv7IbPWwRvWhY9zFu8bYYOIl2yhsXRZbkruI8fP5tAMhWF90t
	 4TzEXSJvph4dLYYX3V12ulvEt5wsZOUMPm2rOSbsbPkJINGMGB2nM2s1+5GOrTbSaPsSp
	 nF+Pjo2RZ6SRB/FSk95hrKVsSDaJhsQfltBJsekiOhAEypmhe+tL/DNZnCLhiNgQZjags
	 VfXBjOuaoaoovy39JFpvxYQZ00TKDqIAHYQCwZ1MnzjbR8lf7q2QgpaITWUuUQ1VVZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nDBbmA7OuKaRHS9r4S5YJFqA5d3RGAUZLC9x4nj5+Pg=;
	b=thgCN7f6TerIzfHpCrGXO9pkr+yATxjAwqA+TtLqHO/++/DLy08WZxivwlSbrqTGfNH1
	 WgegQE4m7zJLuNm/tRJd2Po4wKq0zWePwBK5MjSB6zaU7TlUcgZWNj8ugYvHxTnM37W5r
	 BFq10UytAK16ianpxZprjNYboz7YG8MZYFcuVAmOzgox/OCbBsyNSBV1ygAtfCniWszZM
	 bKzsNA17vEbpEzUFVUBfihqvfk+nu8dyL8Cd/UarkCGJG777EDNvI+vV95Nu0/4CoYbzW
	 rjSVImNljsNnLVGynL7eZSyxQBgZyY75xYMUuKGqfM4oyKbESXIN07X5nPF+wUJvC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpRSuVsq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9552C606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 13:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpRSuVsq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B48931F00936;
	Thu, 17 Dec 2026 13:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513717;
	bh=nDBbmA7OuKaRHS9r4S5YJFqA5d3RGAUZLC9x4nj5+Pg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QpRSuVsq2ZgKA9xUeV/lhfyj2TLoeRzgS0OEcDzPXHcUg+NXs0x3mKHeqU/lCfUgA
	 uP6YrE+qme7jGIK+1WeVK6yjlgahpwpeuY5VLBii/cii558hFgkpdaiofpkmqfzh6i
	 VJ5iJ+OJqfHETXk1Qbws2U5K3CyV+AoaYOjJ0/5XDQUIuqSHBC7ymkX3+9V0KQ6NyG
	 /gFCwSYCY4Vb5OsD/QXiAzo9YHUMGHMMjylPcH4NaduaOt2O/i/C/+glUgCiwHAEU3
	 aFFn7xVhJN8E7Jjo1mK+U6XlbEo0QcFeCpPGiLRtc7yFZ17aNW7XE7L5tSCowJq2zO
	 ewlx3a7xyGEKA==
Message-ID: <sashiko-outbox-275342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xen/pcifront: make sh_info_lock a raw spinlock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217130440.2742547-1-sashal@kernel.org>
References: <20261217130440.2742547-1-sashal@kernel.org>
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
Date: Thu, 17 Dec 2026 13:21:57 +0000

> Reading or writing the config space of a passed-through device in a Xen
> PV guest through sysfs (lspci, or any user reading
> /sys/bus/pci/devices/*/config, which is world readable) goes through
> pci_user_read_config_*() or pci_user_write_config_*(). Those hold the
> raw pci_lock with interrupts disabled and call pcifront_bus_read() or
> pcifront_bus_write(), which take sh_info_lock in do_pci_op(). That is a
> spinlock_t, so on PREEMPT_RT it is a sleeping lock taken in atomic
> context, and it can really block, because do_pci_op() is also called
> without pci_lock from the lockless config accessors and the MSI paths.
> On other kernels lockdep reports an invalid wait context on the first
> such access when PROVE_RAW_LOCK_NESTING is enabled, which is the default
> on x86 with PROVE_LOCKING.
>=20
> Make sh_info_lock a raw_spinlock_t. The section it protects copies the
> request to the shared page, notifies the backend and polls the event
> channel with hypercalls, may print and may queue the AER work. None of
> that sleeps. Without PREEMPT_RT the section already runs with interrupts
> disabled, and under pci_lock it does so on PREEMPT_RT as well.
>=20
> Found with slockdep.
>=20
> Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130440.2742=
547-1-sashal@kernel.org?part=3D1

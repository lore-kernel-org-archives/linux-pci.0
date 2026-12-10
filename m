Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945417;
	b=s0SJIQHzL7NCv6cf2fwEDKuoaJ0ASYC/bfDhi2XfF9AffVSA2NiJkK4dKxuP7NtmnTke
	 W0kmyR55uhOL77Ueh6VjXvxONjuRz9F24ED+R7eDqBI75dFKAa9IRKo1zGyv/DGwR8WX9
	 8HA/pfWcZ2X/nty6ff2a93OH4msrdKnfqe0VmkA+2FEhQTtwnVvh0NcuyVfwG3fTPMjWu
	 yRwhdt31qp56q7JaKLWHutiRJ7XQKwStm5usHNlKV2jEWDZSclPwIGQbLDpPfsqtYnMUg
	 cHacyRmW2jmcfVCAB/8fp8BxaBzK/ySyxRLbTRFKS66LKPVfV+49/+2iOKTc6PGV74w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945417;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZTK2czJ81AYafeJWo5Vz8qdteLdVwvdX07vaXtx4oGc=;
	b=KTvAHMJr9a+MiPnnA+o+GO2lBC5oAtebxN+K0m4RuzXQ3DU0B5Gnik1hXBqFIamg/g9Z
	 VeLrGB4xe56cZLbN8nCpGU2nDL6l/dhdP4H0hbLsAs/ABt7efz8dcxdq9Nry9nqcbv3ih
	 j2ZRj8jP53P/514Wm7xdY5t2xIMTHwxXiNTN5w9qAEGZfuncnSl1bqZNP0XDkC9+OOUkG
	 hVmeYMjUkeX8ME8WPc2A9FeV27RYkzvNbumH/oAzB8D8cIN5gK7/5mYR5JN7UbSQJQKzx
	 8qhiaJM5JVVhbit+8eGLu5Coo9Od0O4GCa7s7u398psqR3lBqswc83PU4Y/XkJCQPJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBm6EXEI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696E6606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 23:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBm6EXEI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C431F0092B;
	Thu, 10 Dec 2026 23:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945417;
	bh=ZTK2czJ81AYafeJWo5Vz8qdteLdVwvdX07vaXtx4oGc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eBm6EXEICgWL29oaGICmotIEKR2j+PF5LU6UUf1cIRGlQ/DGL8K7+vUR9J7vXNWav
	 /NDvjidaNMZVwIASqbLAEETkUdA7sxbMC73bxuBZD6PcVgPYvbAIAlkE+FhjGFmbG/
	 g/xX+z4feP7hP/oDXZJ4+ajzEtXH3H8BAMOyMucP0Xb5iVFMRMqttVLPw5qOGwc0vu
	 sG9exdcACXtw+aTy1LaO3bVQC2hqWu2z9sMr9iFpiZTiQ/7lMhcEewcBkxbbBWPwgm
	 Gx3FmqBiSN5KRmXIL7Dn7DBCMpJONQ16TukEWm5I8QGvmfzDjyaohGw5Q4UirSuLFZ
	 YUu4WI0ilOqyg==
Message-ID: <sashiko-outbox-262195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/3] PCI/P2PDMA: Rename whitelist -> allowlist,
 blacklist -> denylist
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bjorn Helgaas" <helgaas@kernel.org>, linux-pci@vger.kernel.org
In-Reply-To: <20261210232256.2020426-2-bhelgaas@google.com>
References: <20261210232256.2020426-1-bhelgaas@google.com>
 <20261210232256.2020426-2-bhelgaas@google.com>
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
Date: Thu, 10 Dec 2026 23:30:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/P2PDMA: commit message claims nonexistent
  blacklist-to-denylist rename
--

commit ec4ff0635d1228841bc28b9edf283f191a6ec777
Author: Bjorn Helgaas <helgaas@kernel.org>

> PCI/P2PDMA: Rename whitelist -> allowlist, blacklist -> denylist
>
> Rename "whitelist" to "allowlist" and "blacklist" to "denylist".
> No functional changes intended.
>
> Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>

[Severity: Low]
Should the "blacklist -> denylist" mention be dropped from the subject and
commit message?  The diff only renames whitelist/whitelisted to
allowlist/allowlisted in drivers/pci/p2pdma.c, and there are no blacklist
or denylist occurrences in the file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210232256.2020=
426-1-bhelgaas@google.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049059;
	b=pvIJycgxzN/g86mKsqYqpAJwzaARwgtWJqRExpLtm4mh6V696J/0QzGnv4Z6UQyCytbL
	 7ndRip18wtxIKMDVHE8g1p+I0Fr+X4lAyal1aHtqnNn51sg3CKGC0aYWDJQ96MGEERsa8
	 aSBvbFC4t2p8gdKVjJuFvEEb2uYWHmMXfe3/ad42SceSsSiFHNtZy/eVxdepOGCttgIy6
	 SrXc3oi+1+vWzXUb+WOdF42ljsmtjA7Z10nPFniCJQ+DsbSetlS93OTGkOICQv7/N7CNe
	 dT6whHn3wLMybxx27LB806CriD6x3FBh5SviY0rvSFa5AEKMll8fknvBJii5KNkAX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mkgNJApeufvOu23zq/jjH3xEHyXIWR2ZJFn55UMNRqc=;
	b=wvokb2C442pJ7eRLB6Q0xBC/tM7yRSywRBSudW+Yp6EmHcSb+8UToN4oTW4+kGkQ6yQf
	 ZShE7udvGhQXwt7wmDRfTreG4i+vHIJO/8qAOB/Dvy4uFZbJOhrGQNX/DxR3CLTlwbxzH
	 pt15+HD92W4OyphZbu0Ij8rxk61krIXIaWgP1Q3cyiAbm3+4B3feGx+RarsJmXX6MBaxe
	 RaLoPTUnyPEdk9cZeyv6TqRGg4BWdVbxngq+u9GS4rNCWNSDzcvBISRFNxHAE0sjFHEi9
	 7Zr2LXaTODSdjeeWgm4l7iX5V8Dgn/ThB/XTRnzJs+yXwv8ZJj7M0aGKqCZdf7uqcGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUl33eSv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113BB606A31A
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 18:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUl33eSv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962AE1F000D9;
	Wed, 23 Dec 2026 18:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049058;
	bh=mkgNJApeufvOu23zq/jjH3xEHyXIWR2ZJFn55UMNRqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LUl33eSv/47pSvDsEhrzTYwymALqXMuHV65dRRdkc0IangWlvWp/xxT5VlD8q9ryj
	 1SXmv8YHAtvgzrm5buyhay7DcC9XBier32Nx+sPAHcGaRJJqQJKvRL/qESBgWe6Iqv
	 s2E3GQK7Lvdt+2UdygbpWPY9uilFLQwa7B+nRAUA6ggNZoMNhY3XIumriOBwiBBGNh
	 jyQgVoBgqWT4buxm5BF5mX13PGGP8+MMHm40FZnzm88J9fsJFqE+EKUa+qBx618m47
	 OIefYVUv1ZVeoQ9FzxCZnDDV1vdaLypb0VPgTyFWdX4W/IXvxw5CUsJsYTAFddPzZU
	 CWrAz5o9FIeBA==
Message-ID: <sashiko-outbox-286518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4] net: atlantic: drop redundant PCI state restore
 in atl_resume_common
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Warren" <joshua.s.warren@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261223-atlantic-net-v4-v4-1-ede15a635648@gmail.com>
References: <20261223-atlantic-net-v4-v4-1-ede15a635648@gmail.com>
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
Date: Wed, 23 Dec 2026 18:04:18 +0000

> From: Joshua Warren <joshua.s.warren@gmail.com>
>=20
> aq_pm_ops uses generic dev_pm_ops callbacks and relies on the PCI PM core
> to save and restore PCI configuration space and power state across sleep.
> aq_suspend_common() never calls pci_save_state(), yet atl_resume_common()
> unconditionally calls pci_set_power_state(pdev, PCI_D0) and
> pci_restore_state(pdev), originally added by commit 8aaa112a57c1 ("net:
> atlantic: refactoring pm logic").
>=20
> Before commit a2f1e22390ac ("PCI/ERR: Ensure error recoverability at all
> times"), those redundant calls were harmless: pci_pm_suspend() cleared
> pci_dev->state_saved before calling aq_suspend_common(), and
> pci_restore_state() returned early whenever !dev->state_saved. That commit
> removed the early return from pci_restore_state() and added
> pci_save_state(dev) in pci_bus_add_device() at enumeration time, before
> [ ... ]
> driven by atlantic, where it reproduced on every sleep cycle. The fix
> was tested on the same hardware and resolves the resume failure.
>=20
> Fixes: a2f1e22390ac ("PCI/ERR: Ensure error recoverability at all times")
> Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-atlantic-n=
et-v4-v4-1-ede15a635648@gmail.com?part=3D1

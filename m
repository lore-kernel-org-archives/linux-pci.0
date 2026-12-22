Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944810;
	b=3tkA5O65pk+Odc1SMkp3c259KfyFUUguqb2TM41WYUaTqXa7oCCKmz42a+nk6T0nXX31
	 uXhC2U1pLaq97WU1WqwhJkQl5DWYyaLLvEqfD+OEPnVdIYgG9Tu7tjoZO5MBlsnr2oCa3
	 0G2chFdHEhihEX/uGsd6AV9OaYnSYyA5erOWURaHWca2L/EblbT9lqJmmA5NYUsnTvVsQ
	 c9apMLNcY0B8Uon2DSzLD//eaEvZ/08VFVa1LXZRtHG8DhKX1cil8H/Va3gLzUnV5YQwq
	 8dFE4XADPx8OAR4EOSg7zXbwiZoxiaqnGxYma5ijGy9qPF5DZ7p/0G4OffTxtMwSAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Tg9eFsfnXvfACKiS/pFR3peXFB9ssSjxjC3eXgxyho=;
	b=nlDmPOGl+VSNSs7OTtDdPVdsGoj0CqUC93Tz9EkBPOorJR3yyQzJgB8HAgso3E8TqMtj
	 1qsfIgRztIum8MOM9SxS6t+MKQo59MYL4glQBXDV5E6mf6ufjHyrX67vxuxCr+N6phlLY
	 79/h3H9H3aObQi7wudvRboF7TPfzTNzrHQZdKbgp/AIQR/rrHhB4uJIPRCR/KCEwHRK+V
	 eY9ZraQD2Zotg7OJn+C0l/dolDIKSdKzNFR29LNS1k7n7seUVuukFruD9xUe16nLsj5mu
	 DmatKWFb4/Im5F97lT6ZgJivCdggHi4s2WKCYGzD4kA65ngXfy3AvsDOhVIlNatId0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HT/Qt4A0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57D6606A333
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 13:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HT/Qt4A0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DED31F000DA;
	Tue, 22 Dec 2026 13:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944810;
	bh=6Tg9eFsfnXvfACKiS/pFR3peXFB9ssSjxjC3eXgxyho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HT/Qt4A01le/6Ra5ULyIwebBFSih7GqE+RYVODTRGhhMPBD8zafqX54Q2jHkHAtJs
	 RcEymbfoEqdzpAA1mZf1QqI6QiRixQ0Np7XwSrRtEy1g/6fsC/CcyIsMXtQ3a3dKyP
	 vpgr3QIuOVBtSVKqtmvku0IQnh+OHGNvjtTo9w8A1aOLfHAdANmRoiA8ARtqemTeFe
	 5qEztzVlbJPZnZl1Rn+i1I/ZAgQk+7cYYvBqGtEnZCMDiNXlMb4vWLMeNUofCNPqV4
	 7s5xXewX4G8l7p+moscyudH9tmFKVSITEB1FZ5EfFO/XuwLrJoKyjeBIwsNd765Kfc
	 L6WzomCXEG3YA==
Message-ID: <sashiko-outbox-284351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] PCI: Improve devres documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Philipp Stanner" <phasta@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222125739.777603-1-phasta@kernel.org>
References: <20261222125739.777603-1-phasta@kernel.org>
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
Date: Tue, 22 Dec 2026 13:06:50 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("PCI: Deprecate pcim_pin_device()"): 1 potential issue (1
  Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222125739.7776=
03-1-phasta@kernel.org

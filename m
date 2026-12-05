Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446490;
	b=PhYHH/CNv5FbY64yZyFCsm01+gR8efOukCveTBHqZvghZTHkZybPEnII8lDWC6fB/dhO
	 hZJ/CQIXxQ6wayTUqLZ/MqGfS+nbQZvQzlR6rvpil4fwt2A7ArK1AZsiV3fuPAgU1k6Hq
	 RuYZ/7m4UQjN2foI9jlAd6MLvYyK5AutwsAKvYh7RwkguifRHChCpr1bqo9wGQflglK1P
	 Vdfxf95g8CuHgKzktpB8La6tJ5hZac/kh1gYbVrF3MJKQa31nbw7fidM828jSl5cnR772
	 MslDAL8eB5cD5eKVRKLw8/DwfdjT+wKH2aJ00wnKILrR2dSqR04hZNav8ZojB2mIuiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mGdqbosHJSFZuCfXWL/cOwUd7Y4pO09T24iLwYuhXNI=;
	b=Hx1QqaJKW1szrEIUK7mBwzPFo6fNH4QxrK5NZ3de3aCW5NYUY5YV3LRoa+ILAEpqmgtJ
	 fRC0YnJnIQYBjb0nx8Wo9uP3YuAPylLFl8B++IdeofHd1Hvr3IK/EKetDXNC/9c0LbpPw
	 vf+dccoptYmqteXyscokl5Gdi3TWxkxPg9hl81fS3j+uxcg9Q5rkc6Igx6r2g6cMJwTG8
	 8r2jV5LpWIZs2K2C5MeYOS6V+h3RdTMCiQ41FS5pH2End/JljeCqoU9op6A7rVZ3kOTKm
	 +rWITBSlwfNl5wmYsDauHakiEL1MFZ+ApD3AckUYLPmfvcQJkfGnBAEz4oc5RhL8MTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eefGf8pd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEEE606A322
	for <linux-pci@vger.kernel.org>; Sat,  5 Dec 2026 04:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eefGf8pd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B5B61F0092B;
	Sat,  5 Dec 2026 04:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796446490;
	bh=mGdqbosHJSFZuCfXWL/cOwUd7Y4pO09T24iLwYuhXNI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eefGf8pdbCT/UravgTIxHhvObaaiWKxe8wV/PMVhwRly8rM9y1ZDynVkEfGlVZq9B
	 rTKN5h198IpN2nDaFc4Inz8eu52UO9OjzD8rjEfCRGNEmApgEg6zHtabcCJL/JcyVO
	 Boucp8t5r2e05OVNx+fJp9zMrNvjD+CSNsXHSx1ZQNwQZstNZCI6KVnMf5/Ug24ORL
	 A8pp3fbn3fdV4EX55MV/n4yo5SVeJt1twYDUMu1ibWHF3uy2a3f6b4vDWMNbPh0rrd
	 9r0eHOwzb+v2cKDKHDD0o5EJAPaxs3ghMOfw+lV/yVzSmsVb2dxWUFOp09R8grN8nR
	 MUMcRuZbcmkkA==
Message-ID: <sashiko-outbox-251106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 00/19] PCI/CXL: Add CXL reset support for Type 2
 devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srirangan Madhavan" <smadhavan@nvidia.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261205041453.3946529-1-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:54:49 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 19-patch series:

- Patches 1-4, 6, 8, and 10: no issues found.
- Patch 5 ("cxl: Introduce endpoint HDM decoder settings"): 1 potential
  issue (1 Low)
- Patch 7 ("cxl: Share HDM decoder register unpacking"): 2 potential
  issues (2 Low)
- Patch 9 ("cxl: Refresh cached PCI HDM decoder settings"): 4 potential
  issues (3 Medium, 1 Low)
- Patch 11 ("PCI/CXL: Cache endpoint HDM state during PCI enumera..."):
  7 potential issues (3 High, 4 Medium)
- Patch 12 ("PCI/CXL: Add CXL Device Reset sequencing"): 4 potential
  issues (4 Medium)
- Patch 13 ("cxl: Validate and synchronize HDM ranges around reset"): 9
  potential issues (2 High, 6 Medium, 1 Low)
- Patch 14 ("PCI/CXL: Reject reset with unsafe function scope"): 7
  potential issues (1 High, 3 Medium, 3 Low)
- Patch 15 ("PCI/CXL: Restore CXL state after PCI reset"): 7 potential
  issues (7 Medium)
- Patch 16 ("PCI/CXL: Expose CXL Reset as a PCI reset method"): 11
  potential issues (5 High, 6 Medium)
- Patch 17 ("PCI/CXL: Restore CXL state after CXL bus reset"): 4
  potential issues (1 High, 3 Medium)
- Patch 18 ("PCI/CXL: Flush host and device caches for CXL bus reset"):
  7 potential issues (2 High, 5 Medium)
- Patch 19 ("cxl: Add KUnit checks for HDM decoder unpacking"): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 5, 7, 9,
and 11-19.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205041453.3946=
529-1-smadhavan@nvidia.com
